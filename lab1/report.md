### Лабораторная работа №1. Установка ContainerLab и развертывание тестовой сети связи


### Схема сети

![Схема сети](2026-03-11_20-21.png)

Пулы:
```
/ip pool
add name=dhcp_vlan100_pool ranges=10.0.0.100-10.0.0.200
add name=dhcp_vlan101_pool ranges=10.0.1.100-10.0.1.200
```

Конфиги всех устройств в `configs`

В файлах `setups/setup_alpine_ssh.sh` и `setups/setup_ip_dhcp.sh` прокидывание ключа и запуск dhcp клиента

Пинги

![Схема сети](2026-03-11_20-22.png)