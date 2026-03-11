/ip address
add address=10.0.1.1/24 interface=ether2

add address=10.1.0.2/24 interface=ether3
add address=10.1.2.2/24 interface=ether4

/ip pool
add name=router2 ranges=10.0.1.100-10.0.1.200

/ip dhcp-server network
add address=10.0.1.0/24 gateway=10.0.1.1

/ip dhcp-server
add address-pool=router2 disabled=no interface=ether2 name=router2

/ip route
add dst-address 10.0.0.0/24 gateway=10.1.0.1
add dst-address 10.0.2.0/24 gateway=10.1.2.3

/system identity
set name=router2
