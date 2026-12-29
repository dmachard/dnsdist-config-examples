enableLuaConfiguration()

dofile("/etc/dnsdist/lib/decode_ecs.lua")

addAction(LuaRule(ECSOptionRule(listNmg)), PoolAction("quaddns"), { name = "ecs rule" })
