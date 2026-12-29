enableLuaConfiguration()

-- blackhole list from external files
blackhole_domains = newSuffixMatchNode()

for l in io.lines("/etc/dnsdist/blocklist.txt") do
  if l ~= "" then
    -- ignore commented lines
    if l:find("^#") == nil then
    	blackhole_domains:add(newDNSName(l))
    end
  end
end

-- match blackhole domains and spoof response to localhost
addAction(QNameSuffixRule(blackhole_domains, true), SpoofAction({"127.0.0.1", "[::1]"}, {ttl=3600}), {name="rule_blackholes"})
