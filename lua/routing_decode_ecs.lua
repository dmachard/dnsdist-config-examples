-- route traffic according to the provided list of ECS
-- and test with dig @192.168.1.16 -p 5753 www.google.com +subnet=10.0.0.1/24

setACL({"0.0.0.0/0"})

setLocal("0.0.0.0:53", { reusePort = true })

newServer({ address = "1.1.1.1:53", pool = "default" })
newServer({ address = "9.9.9.9:53", pool = "quaddns" })

dofile("/etc/dnsdist/lib/decode_ecs.lua")

local listNmg = newNMG()
listNmg:addMask("10.0.0.0/8")

addAction(LuaRule(ECSOptionRule(listNmg)), PoolAction("quaddns"), { name = "ecs rule" })
addAction(AllRule(), PoolAction("default"), { name = "default rule" })
