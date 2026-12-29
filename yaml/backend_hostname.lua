enableLuaConfiguration()

pool_resolv = "resolvers"

resolver = require 'dnsdist-resolver'

resolver.servers['dns.google'] = {pool=pool_resolv}

resolver.servers['one.one.one.one'] = {pool=pool_resolv}

maintenance = resolver.maintenance
