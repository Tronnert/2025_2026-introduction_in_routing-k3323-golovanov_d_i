### Лабораторная работ №3. Эмуляция распределенной корпоративной сети связи, настройка OSPF и MPLS, организация первого EoMPLS

### Схема сети

![Схема сети](lab3_map.png)

Конфиги всех устройств в `configs`

В файлах `setups/setup_alpine_ssh.sh` и `setups/setup_ip_dhcp.sh` прокидывание ключа и запуск dhcp клиента

Основная кусок конфига:
```
/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.7 redistribute=connected
/routing ospf area 
add name=backbone area-id=0.0.0.0 instance=default-v2
/routing ospf interface-template
add area=backbone network=10.0.60.0/24
add area=backbone network=10.0.70.0/24
add area=backbone network=172.16.0.7/32

/mpls ldp
add lsr-id=172.16.0.7 transport-addresses=172.16.0.7 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3
add interface=ether4

/interface vpls
add name=vplsNY peer=172.16.0.2 vpls-id=100:1 disabled=no
```

Роуты на spb: (по метке o видно ospf)
![](2026-03-11_20-32_1.png)

ocpf соседи на spb:
![](2026-03-11_20-33_1.png)

ocpf и mpls соседи на ny:
![](2026-03-11_20-33.png)

ocpf на пограничном свиче:
![](2026-03-11_20-34.png)

По метке V виден vpls:
![](2026-03-11_20-36.png)

Состояние vpls:
![](2026-03-11_20-37.png)

Пинги:

![](2026-03-11_20-32.png)
