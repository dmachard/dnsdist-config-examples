enableLuaConfiguration()

local ratelimited_ips = {}

local ratelimited_duration = 10 -- in seconds

local blocking_duration = 60 -- in seconds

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

-- check dynamic rule every second
function maintenance()
  dbr:apply()
end
