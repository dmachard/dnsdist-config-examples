# Configurations for DNSdist

[![Check dnsdist configs](https://github.com/dmachard/dnsdist-config-examples/actions/workflows/check-configs.yml/badge.svg)](https://github.com/dmachard/dnsdist-config-examples/actions/workflows/check-configs.yml)

> [!TIP]
> Need to migrate your own Lua configuration to YAML? Try **[dnsdist-yamlify](https://github.com/dmachard/dnsdist-yamlify)** and [online converter](https://dmachard.github.io/dnsdist-yamlify/) (100% client-side).
>

Configuration examples for DNSdist PowerDNS

<table>
  <thead>
    <tr>
      <th align="left">Category</th>
      <th align="left">Example</th>
      <th align="center">LUA<br>(v1)</th>
      <th align="center">YAML<br>(&ge;&nbsp;v2)</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Default</strong></td>
      <td>Default configuration provided by PowerDNS</td>
      <td align="center"><a href="./lua/default_config.lua">LUA</a></td>
      <td align="center"><a href="./yaml/default_config.yml">YAML</a></td>
    </tr>
    <tr>
      <td><strong>Administration</strong></td>
      <td>Enable web admin and console interfaces for easier management</td>
      <td align="center"><a href="./lua/admin_config.lua">LUA</a></td>
      <td align="center"><a href="./yaml/admin_config.yml">YAML</a></td>
    </tr>
    <tr>
      <td rowspan="2"><strong>DoX services</strong></td>
      <td>Enable secure DNS protocols such as DoT (DNS over TLS), DoH (DNS over HTTPS), and DoQ (DNS over QUIC)</td>
      <td align="center"><a href="./lua/services_dox.lua">LUA</a></td>
      <td align="center"><a href="./yaml/services_dox.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Enable DNSCrypt with automatic certificate rotation</td>
      <td align="center"><a href="./lua/services_dnscrypt.lua">LUA</a></td>
      <td align="center"><a href="./yaml/services_dnscrypt.yml">YAML</a>&nbsp;+&nbsp;<a href="./yaml/services_dnscrypt.lua">LUA</a></td>
    </tr>
    <tr>
      <td><strong>Backend management</strong></td>
      <td>Dynamic pool creation with hostname instead of IP</td>
      <td align="center"><a href="./lua/backend_hostname.lua">LUA</a></td>
      <td align="center"><a href="./yaml/backend_hostname.yml">YAML</a>&nbsp;+&nbsp;<a href="./yaml/backend_hostname.lua">LUA</a></td>
    </tr>
    <tr>
      <td rowspan="6"><strong>DNS Traffic Routing</strong></td>
      <td>Match domain queries using regular expressions</td>
      <td align="center"><a href="./lua/routing_regex.lua">LUA</a></td>
      <td align="center"><a href="./yaml/routing_regex.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Tag DNS traffic and apply specific rules</td>
      <td align="center"><a href="./lua/routing_tag_traffic.lua">LUA</a></td>
      <td align="center"><a href="./yaml/routing_tag_traffic.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Route traffic based on ECS (EDNS Client Subnet)</td>
      <td align="center"><a href="./lua/routing_decode_ecs.lua">LUA</a>&nbsp;(<a href="./lua/lib/decode_ecs.lua">lib</a>)</td>
      <td align="center"><a href="./yaml/routing_decode_ecs.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Split resolution</td>
      <td align="center"><a href="./lua/routing_split_resolution.lua">LUA</a></td>
      <td align="center"><a href="./yaml/routing_split_resolution.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Read client source IP via Proxy Protocol and apply custom routing</td>
      <td align="center"><a href="./lua/routing_read_proxyprotocol.lua">LUA</a></td>
      <td align="center"><a href="./yaml/routing_read_ip_proxyprotocol.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Add client source IP using Proxy Protocol</td>
      <td align="center"><a href="./lua/routing_add_proxyprotocol.lua">LUA</a></td>
      <td align="center"><a href="./yaml/routing_add_ip_proxyprotocol.yml">YAML</a></td>
    </tr>
    <tr>
      <td rowspan="8"><strong>Security</strong></td>
      <td>Ads/Malwares blocking with external CDB database</td>
      <td align="center"><a href="./lua/security_blacklist_cdb.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_blacklist_cdb.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Blackhole/spoofing domains with external files</td>
      <td align="center"><a href="./lua/security_blackhole_domains.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_blackhole_domains.yml">YAML</a></td>
    </tr>
    <tr>
      <td>DNS tunneling blocking</td>
      <td align="center"><a href="./lua/security_blocking_dnstunneling.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_blocking_dnstunneling.yml">YAML</a>&nbsp;+&nbsp;<a href="./yaml/security_blocking_dnstunneling.lua">LUA</a></td>
    </tr>
    <tr>
      <td>Blacklist IP addresses with DNS UPDATE control and dynamic blocking duration</td>
      <td align="center"><a href="./lua/security_blacklist_ip_dnsupdate.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_blacklist_ip_dnsupdate.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Blacklist IP during XX seconds, managed with DNS notify and TTL for duration</td>
      <td align="center"><a href="./lua/security_blacklist_ip_notify.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_blacklist_ip_notify.yml">YAML</a></td>
    </tr>
    <tr>
      <td>List of temporarily blocked domains, managed with DNS notify</td>
      <td align="center"><a href="./lua/security_blocklist_domains.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_blocklist_domains.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Spoofing DNS responses like TXT, A, AAAA, MX and more...</td>
      <td align="center"><a href="./lua/security_spoofing_qtype.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_spoofing_qtype.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Spoofing TXT records dynamically per domain with <code>LuaAction</code> and <code>DNSAction.SpoofRaw</code></td>
      <td align="center"><a href="./lua/security_spoofing_txt_lua.lua">LUA</a></td>
      <td align="center"><a href="./yaml/security_spoofing_txt_lua.yml">YAML</a></td>
    </tr>
    <tr>
      <td rowspan="3"><strong>Logging</strong><br>(<a href="https://github.com/dmachard/DNS-collector">DNS-collector</a>)</td>
      <td>Remote DNS logging with DNSTAP protocol</td>
      <td align="center"><a href="./lua/logging_dnstap.lua">LUA</a></td>
      <td align="center"><a href="./yaml/logging_dnstap.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Add extra informations in DNStap field</td>
      <td align="center"><a href="./lua/logging_dnstap_extra.lua">LUA</a></td>
      <td align="center"><a href="./yaml/logging_dnstap_extra.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Remote DNS logging with Protobuf protocol</td>
      <td align="center"><a href="./lua/logging_protobuf.lua">LUA</a></td>
      <td align="center"><a href="./yaml/logging_protobuf.yml">YAML</a></td>
    </tr>
    <tr>
      <td rowspan="7"><strong>Miscs</strong></td>
      <td>Set RD (Recursive Desired) flag</td>
      <td align="center"><a href="./lua/miscs_set_rd_flags.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_set_rd_flags.yml">YAML</a>&nbsp;+&nbsp;<a href="./yaml/miscs_set_rd_flags.lua">LUA</a></td>
    </tr>
    <tr>
      <td>Full configuration with load balancing on public DNS resolvers</td>
      <td align="center"><a href="./lua/miscs_basic_config.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_basic_config.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Flush cache for domain with DNS NOTIFY</td>
      <td align="center"><a href="./lua/miscs_cache_flush_notify.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_cache_flush_notify.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Echo capability of ip address from domain name for development</td>
      <td align="center"><a href="./lua/miscs_echoip.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_echoip.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Resolve hostname from config</td>
      <td align="center"><a href="./lua/miscs_resolve_hostname.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_resolve_hostname.yml">YAML</a>&nbsp;+&nbsp;<a href="./yaml/miscs_resolve_hostname.lua">LUA</a></td>
    </tr>
    <tr>
      <td>Add uniq ID between queries and replies and send it through EDNS</td>
      <td align="center"><a href="./lua/miscs_add_uniqid.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_add_uniqid.yml">YAML</a></td>
    </tr>
    <tr>
      <td>Set RequestorID with FFI</td>
      <td align="center"><a href="./lua/miscs_ffi_requestorid.lua">LUA</a></td>
      <td align="center"><a href="./yaml/miscs_ffi_requestorid.yml">YAML</a>&nbsp;+&nbsp;<a href="./yaml/miscs_ffi_requestorid.lua">LUA</a></td>
    </tr>
  </tbody>
</table>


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

Validate syntax before starting:

```bash
sudo docker compose run --rm dnsdist --check-config -C /etc/dnsdist/dnsdist.yml
```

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

> Example-specific test commands (e.g. `+opcode=notify`, `+subnet=...`, `blockip_nsupdate.sh`) are documented in the header comments of each `.lua` / `.yml` file.
