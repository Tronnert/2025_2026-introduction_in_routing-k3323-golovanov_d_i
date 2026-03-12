### Лабораторная работ №4. Эмуляция распределенной корпоративной сети связи, настройка iBGP, организация L3VPN, VPLS

### Схема сети

![Схема сети](lab4_map.png)

Конфиги всех устройств в `configs`

В файлах `setups/setup_alpine_ssh.sh` и `setups/setup_ip_dhcp.sh` прокидывание ключа и запуск dhcp клиента

### Part 1 vrf 

Основной кусок конфига:
```
/routing bgp instance
add name=default as=65536 router-id=172.16.0.5
/routing bgp template
add name=ibgp-template as=65536 afi=l2vpn,vpnv4
/routing bgp connection
add name=lnd remote.address=172.16.0.4 local.address=172.16.0.5 local.role=ibgp instance=default templates=ibgp-template 

/ip vrf
add name=VRF_DEVOPS interfaces=vrf_bridge
/routing bgp vpn
add vrf=VRF_DEVOPS route-distinguisher=65536:1 import.route-targets=65536:101 export.route-targets=65536:101 \
    instance=default label-allocation-policy=per-vrf export.redistribute=connected
```

Роуты на svl, vrf присутствует:
![](part1/2026-03-11_18-59_1.png)

VRF пинги:
![](part1/2026-03-11_18-57.png)

![](part1/2026-03-11_18-58.png)

Обвчный пинг:
![](part1/2026-03-11_18-59.png)

### Part2 vpls

Основной кусок конфига:
```
/interface bridge port
add bridge=vpls_bridge interface=ether2
/routing bgp vpls
add bridge=vpls_bridge site-id=5 name="vpls_main" export-route-targets=65536:101 import-route-targets=65536:101 rd=65536:1
```

Пинги:
![](part2/2026-03-11_20-13.png)

![](part2/2026-03-11_20-14.png)

![](part2/2026-03-11_20-15.png)

Общий dhcp:
![](part2/2026-03-11_20-39.png)