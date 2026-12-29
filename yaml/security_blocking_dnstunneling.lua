enableLuaConfiguration()

-- blacklist ip during 60s
blacklistedIPs=TimedIPSetRule()

local ratelimited_ips = {}
local ratelimited_duration = 10 -- in seconds
local blocking_duration = 60 -- in seconds

local function blacklistIP(dq)
   blacklistedIPs:add(dq.remoteaddr, blocking_duration)
   return DNSAction.Refused
end

function maintenance()
  local now = os.time()
  for k, v in pairs(ratelimited_ips) do
        elapsed = now - v.timestamp
        qps = v.queries / elapsed
        if qps > 0 then
                v.count = v.count + 1
        end
        if elapsed >= ratelimited_duration then
                if v.count >= ratelimited_duration then
                        blacklistedIPs:add(newCA(k), blocking_duration)
                end
                ratelimited_ips[k] = nil
        end
        v.queries = 0
  end
end

-- finally refuses and blacklist client ip during limited time
addAction(TagRule('malicious_qtypes'), LuaAction(blacklistIP))

addAction(TagRule('malicious_longqnames'), LuaAction(blacklistIP))

-- Rate exceeded detection with automatic ip blacklisting during 60s
--  * max bw to 1000bytes/s during 5s
local dbr = dynBlockRulesGroup()

dbr:setResponseByteRate(1000, 5, "Exceeded resp BW rate", 60)

-- check dynamic rule every second
function maintenance()
  dbr:apply()
end
