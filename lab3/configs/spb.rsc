/interface bridge
add name=loopback
add name=bonding0

/ip address
add address=192.168.22.1/24 interface=bonding0
add address=10.0.60.7/24 interface=ether3
add address=10.0.70.7/24 interface=ether4
add address=172.16.0.7/32 interface=loopback network=172.16.0.7

/ip pool
add name=routerSPB ranges=192.168.22.100-192.168.22.200

/ip dhcp-server network
add address=192.168.22.0/24 gateway=192.168.22.1

/ip dhcp-server
add address-pool=routerSPB disabled=no interface=bonding0 name=routerSPB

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

/interface bridge port
add bridge=bonding0 interface=ether2
add bridge=bonding0 interface=vplsNY

/system identity
set name=routerSPB
