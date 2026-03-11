/interface bridge
add name=loopback
add name=bonding0

/ip address
add address=192.168.11.1/24 interface=bonding0
add address=10.0.10.2/24 interface=ether3
add address=10.0.20.2/24 interface=ether4
add address=172.16.0.2/32 interface=loopback network=172.16.0.2

/ip pool
add name=routerNY ranges=192.168.11.100-192.168.11.200

/ip dhcp-server network
add address=192.168.11.0/24 gateway=192.168.11.1

/ip dhcp-server
add address-pool=routerNY disabled=no interface=bonding0 name=routerNY

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.2 redistribute=connected
/routing ospf area
add name=area_us area-id=0.0.0.1 instance=default-v2 
/routing ospf interface-template
add area=area_us network=10.0.10.0/24
add area=area_us network=10.0.20.0/24
add area=area_us network=172.16.0.2/32

/mpls ldp
add lsr-id=172.16.0.2 transport-addresses=172.16.0.2 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3
add interface=ether4


/interface vpls
add name=vplsSPB peer=172.16.0.7 vpls-id=100:1 disabled=no

/interface bridge port
add bridge=bonding0 interface=ether2
add bridge=bonding0 interface=vplsSPB

/system identity
set name=routerNY
