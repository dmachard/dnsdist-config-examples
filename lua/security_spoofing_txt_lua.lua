-- Spoof TXT responses dynamically per domain using LuaAction and DNSAction.SpoofRaw
-- Note: DNSAction.SpoofRaw must be used in LuaAction (query time), not LuaResponseAction.

setLocal("0.0.0.0:53", {})
newServer({address = "1.1.1.1:53", pool = "default"})

function spoofTXT(dq)
  local txtRecords = {
    ["cloudflare.com."] = "hello cloudflare",
    ["example.com."]    = "hello example",
  }

  local txt = txtRecords[dq.qname:toString()]
  if txt then
    -- Prefix TXT payload with its byte length (wire format)
    return DNSAction.SpoofRaw, string.char(#txt) .. txt
  end
  return DNSAction.None, ""
end

addAction(QTypeRule(DNSQType.TXT), LuaAction(spoofTXT))
addAction(AllRule(), PoolAction("default"))
