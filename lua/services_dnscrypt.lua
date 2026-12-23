-- DNSCrypt server with automatic certificate rotation (dnsdist 2.x)
-- Setup:
--   mkdir -p /var/lib/dnsdist
--   chown -R _dnsdist:_dnsdist /var/lib/dnsdist

local stateDir = "/var/lib/dnsdist"
local providerPub = stateDir .. "/providerPublic.key"
local providerPriv = stateDir .. "/providerPrivate.key"
local resolverCert = stateDir .. "/resolver.cert"
local resolverKey = stateDir .. "/resolver.key"
local serialFile = stateDir .. "/serial"
local providerName = "2.dnscrypt-cert.example.com"
local certValidity = 43200    -- 12 hours
local rotateInterval = 21600  -- 6 hours

local function fileExists(path)
  local f = io.open(path, "r")
  if f then
    f:close()
    return true
  end
  return false
end

local function readSerial()
  local f = io.open(serialFile, "r")
  if not f then
    return 1
  end
  local s = f:read("*n")
  f:close()
  return s or 1
end

local function writeSerial(s)
  local f = io.open(serialFile, "w")
  if f then
    f:write(tostring(s))
    f:close()
  end
end

setACL({"0.0.0.0/0", "::/0"})

-- Generate provider keys once so existing sdns:// stamps stay valid across restarts
if not (fileExists(providerPub) and fileExists(providerPriv)) then
  generateDNSCryptProviderKeys(providerPub, providerPriv)
end

local serial = readSerial()
local now = os.time()
generateDNSCryptCertificate(
  providerPriv,
  resolverCert,
  resolverKey,
  serial,
  now - 60,
  now + certValidity,
  DNSCryptExchangeVersion.VERSION2
)
writeSerial(serial)

addDNSCryptBind("0.0.0.0:8443", providerName, resolverCert, resolverKey, {maxConcurrentTCPConnections=250})
addDNSCryptBind("[::]:8443", providerName, resolverCert, resolverKey, {maxConcurrentTCPConnections=250})

-- Downstream resolver
newServer({address="8.8.8.8", name="upstream"})

-- Automatic DNSCrypt certificate rotation
local lastRotation = os.time()
function maintenance()
  local current = os.time()
  if (current - lastRotation) < rotateInterval then
    return
  end

  serial = serial + 1
  generateDNSCryptCertificate(
    providerPriv,
    resolverCert,
    resolverKey,
    serial,
    current - 60,
    current + certValidity,
    DNSCryptExchangeVersion.VERSION2
  )

  for i = 0, 1 do
    local bind = getDNSCryptBind(i)
    if bind then
      bind:loadNewCertificate(resolverCert, resolverKey)
    end
  end

  writeSerial(serial)
  lastRotation = current
end
