/ip address
add address=10.0.0.1/24 interface=ether2

add address=10.1.0.1/24 interface=ether3
add address=10.1.1.1/24 interface=ether4

/ip pool
add name=router1 ranges=10.0.0.100-10.0.0.200

/ip dhcp-server network
add address=10.0.0.0/24 gateway=10.0.0.1

/ip dhcp-server
add address-pool=router1 disabled=no interface=ether2 name=router1

/ip route
add dst-address 10.0.1.0/24 gateway=10.1.0.2
add dst-address 10.0.2.0/24 gateway=10.1.1.3

/system identity
set name=router1
