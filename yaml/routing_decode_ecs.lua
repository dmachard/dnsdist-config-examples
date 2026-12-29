enableLuaConfiguration()

dofile("/etc/dnsdist/lib/decode_ecs.lua")

local listNmg = newNMG()

addAction(LuaRule(ECSOptionRule(listNmg)), PoolAction("quaddns"), { name = "ecs rule" })
