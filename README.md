# Configurations for DNSdist

> [!TIP]
> Need to migrate your own Lua configuration to YAML? Try **[dnsdist-yamlify](https://github.com/dmachard/dnsdist-yamlify)** and [online converter](https://dmachard.github.io/dnsdist-yamlify/) (100% client-side).
>

Configuration examples for DNSdist PowerDNS

**Default configuration provided**:

| Example | LUA | YAML |
| --- | --- | --- |
| Default configuration provided by PowerDNS | [LUA](./lua/default_config.lua) | [YAML](./yaml/default_config.yml) |

**Administration**:

| Example | LUA | YAML |
| --- | --- | --- |
| Enable web admin and console interfaces for easier management | [LUA](./lua/admin_config.lua) | [YAML](./yaml/admin_config.yml) |

**DoX services**:

| Example | LUA | YAML |
| --- | --- | --- |
| Enable secure DNS protocols such as DoT (DNS over TLS), DoH (DNS over HTTPS), and DoQ (DNS over QUIC) | [LUA](./lua/services_dox.lua) | [YAML](./yaml/services_dox.yml) |
| Enable DNSCrypt with automatic certificate rotation | [LUA](./lua/services_dnscrypt.lua) | [YAML](./yaml/services_dnscrypt.yml) + [LUA](./yaml/services_dnscrypt.lua) |

**Backend management**:

| Example | LUA | YAML |
| --- | --- | --- |
| Dynamic pool creation with hostname instead of IP | [LUA](./lua/backend_hostname.lua) | [YAML](./yaml/backend_hostname.yml) + [LUA](./yaml/backend_hostname.lua) |

**DNS Traffic Routing**:

| Example | LUA | YAML |
| --- | --- | --- |
| Match domain queries using regular expressions | [LUA](./lua/routing_regex.lua) | [YAML](./yaml/routing_regex.yml) |
| Tag DNS traffic and apply specific rules | [LUA](./lua/routing_tag_traffic.lua) | [YAML](./yaml/routing_tag_traffic.yml) |
| Route traffic based on ECS (EDNS Client Subnet) | [LUA](./lua/routing_decode_ecs.lua) ([lib](./lua/lib/decode_ecs.lua)) | [YAML](./yaml/routing_decode_ecs.yml) |
| Split resolution | [LUA](./lua/routing_split_resolution.lua) | [YAML](./yaml/routing_split_resolution.yml) |
| Read client source IP via Proxy Protocol and apply custom routing | [LUA](./lua/routing_read_proxyprotocol.lua) | [YAML](./yaml/routing_read_ip_proxyprotocol.yml) |
| Add client source IP using Proxy Protocol | [LUA](./lua/routing_add_proxyprotocol.lua) | [YAML](./yaml/routing_add_ip_proxyprotocol.yml) |

**Security**:

| Example | LUA | YAML |
| --- | --- | --- |
| Ads/Malwares blocking with external CDB database | [LUA](./lua/security_blacklist_cdb.lua) | [YAML](./yaml/security_blacklist_cdb.yml) |
| Blackhole/spoofing domains with external files | [LUA](./lua/security_blackhole_domains.lua) | [YAML](./yaml/security_blackhole_domains.yml) |
| DNS tunneling blocking | [LUA](./lua/security_blocking_dnstunneling.lua) | [YAML](./yaml/security_blocking_dnstunneling.yml) + [LUA](./yaml/security_blocking_dnstunneling.lua) |
| Blacklist IP addresses with DNS UPDATE control and dynamic blocking duration | [LUA](./lua/security_blacklist_ip_dnsupdate.lua) | [YAML](./yaml/security_blacklist_ip_dnsupdate.yml) |
| Blacklist IP during XX seconds, managed with DNS notify and TTL for duration | [LUA](./lua/security_blacklist_ip_notify.lua) | [YAML](./yaml/security_blacklist_ip_notify.yml) |
| List of temporarily blocked domains, managed with DNS notify | [LUA](./lua/security_blocklist_domains.lua) | [YAML](./yaml/security_blocklist_domains.yml) |
| Spoofing DNS responses like TXT, A, AAAA, MX and more... | [LUA](./lua/security_spoofing_qtype.lua) | [YAML](./yaml/security_spoofing_qtype.yml) |
| Spoofing TXT records dynamically per domain with `LuaAction` and `DNSAction.SpoofRaw` | [LUA](./lua/security_spoofing_txt_lua.lua) | [YAML](./yaml/security_spoofing_txt_lua.yml) |

**Logging DNS traffic with [DNS-collector](https://github.com/dmachard/DNS-collector)**:

| Example | LUA | YAML |
| --- | --- | --- |
| Remote DNS logging with DNSTAP protocol | [LUA](./lua/logging_dnstap.lua) | [YAML](./yaml/logging_dnstap.yml) |
| Add extra informations in DNStap field | [LUA](./lua/logging_dnstap_extra.lua) | [YAML](./yaml/logging_dnstap_extra.yml) |
| Remote DNS logging with Protobuf protocol | [LUA](./lua/logging_protobuf.lua) | [YAML](./yaml/logging_protobuf.yml) |

**Miscs**:

| Example | LUA | YAML |
| --- | --- | --- |
| Set RD (Recursive Desired) flag | [LUA](./lua/miscs_set_rd_flags.lua) | [YAML](./yaml/miscs_set_rd_flags.yml) + [LUA](./yaml/miscs_set_rd_flags.lua) |
| Full configuration with load balancing on public DNS resolvers | [LUA](./lua/miscs_basic_config.lua) | [YAML](./yaml/miscs_basic_config.yml) |
| Flush cache for domain with DNS NOTIFY | [LUA](./lua/miscs_cache_flush_notify.lua) | [YAML](./yaml/miscs_cache_flush_notify.yml) |
| Echo capability of ip address from domain name for development | [LUA](./lua/miscs_echoip.lua) | [YAML](./yaml/miscs_echoip.yml) |
| Resolve hostname from config | [LUA](./lua/miscs_resolve_hostname.lua) | [YAML](./yaml/miscs_resolve_hostname.yml) + [LUA](./yaml/miscs_resolve_hostname.lua) |
| Add uniq ID between queries and replies and send it through EDNS | [LUA](./lua/miscs_add_uniqid.lua) | [YAML](./yaml/miscs_add_uniqid.yml) |
| Set RequestorID with FFI | [LUA](./lua/miscs_ffi_requestorid.lua) | [YAML](./yaml/miscs_ffi_requestorid.yml) + [LUA](./yaml/miscs_ffi_requestorid.lua) |


## Generating test certificates

The DoT/DoH/DoQ/DoH3 and DNSCrypt examples expect certificates at `/etc/dnsdist/` and `/var/lib/dnsdist/`:

```bash
# Self-signed TLS certificate for DoT/DoH/DoQ/DoH3
sudo mkdir -p /etc/dnsdist /var/lib/dnsdist
sudo openssl req -x509 -newkey rsa:2048 -nodes -days 365 -subj "/CN=localhost" \
  -keyout /etc/dnsdist/key.pem -out /etc/dnsdist/cert.pem

# DNSCrypt provider keys and resolver certificate (using dnsdist)
cat <<'EOF' > /tmp/gen-dnscrypt.lua
generateDNSCryptProviderKeys("/var/lib/dnsdist/providerPublic.key", "/var/lib/dnsdist/providerPrivate.key")
generateDNSCryptCertificate("/var/lib/dnsdist/providerPrivate.key", "/var/lib/dnsdist/resolver.cert", "/var/lib/dnsdist/resolver.key", 1, os.time(), os.time() + 31536000)
EOF
sudo dnsdist --check-config -C /tmp/gen-dnscrypt.lua
rm -f /tmp/gen-dnscrypt.lua
```

## Run config from docker

Choose the YAML configuration file you want to run from the yaml/ folder and copy it to dnsdist.yml in the project root:

```bash
cp yaml/<example_file>.yml ./dnsdist.yml
``` 
> Replace <example_file> with the configuration you want to test, e.g., admin_config.yml.

For hybrid configs that also ship a companion `.lua` file:

```bash
cp yaml/<example_file>.lua ./dnsdist.lua
```
> Shared Lua libraries in `lua/lib/` are mounted at `/etc/dnsdist/lib`.

Then start dnsdist

```bash
sudo docker compose up -d
```

Display logs

```bash
sudo docker compose logs -f
dnsdist 2.0.1 comes with ABSOLUTELY NO WARRANTY. This is free software, and you are welcome to redistribute it according to the terms of the GPL version 2
Added downstream server 1.1.1.1:53
Listening on 0.0.0.0:53
ACL allowing queries from: 10.0.0.0/8, 100.64.0.0/10, 127.0.0.0/8, 169.254.0.0/16, 172.16.0.0/12, 192.168.0.0/16, ::1/128, fc00::/7, fe80::/10
Console ACL allowing connections from: 127.0.0.0/8, ::1/128
Marking downstream 1.1.1.1:53 as 'up'
Polled security status of version 1.8.0 at startup, no known issues reported: OK
```

Testing DNS resolution

```bash
dig @127.0.0.1 -p 5753 +tcp google.com
```

Testing Web console access

```bash
curl -u admin:badpassword http://127.0.0.1:8083
```
