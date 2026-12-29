enableLuaConfiguration()

dofile("/etc/dnsdist/lib/decode_ecs.lua")
local listNmg = newNMG()
listNmg:addMask("10.0.0.0/8")
addAction(LuaRule(ECSOptionRule(listNmg)), PoolAction("quaddns"), { name = "ecs rule" })
