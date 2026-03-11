/interface bridge
add name=loopback

/ip address
add address=10.0.20.4/24 interface=ether2
add address=10.0.40.4/24 interface=ether3
add address=10.0.50.4/24 interface=ether4
add address=172.16.0.4/32 interface=loopback network=172.16.0.4

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.4
/routing ospf area 
add name=backbone area-id=0.0.0.0 instance=default-v2
add name=area_us area-id=0.0.0.1 instance=default-v2
/routing ospf interface-template
add area=area_us network=10.0.20.0/24
add area=backbone network=10.0.40.0/24
add area=backbone network=10.0.50.0/24
add area=backbone network=172.16.0.4/32

/mpls ldp
add lsr-id=172.16.0.4 transport-addresses=172.16.0.4 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3
add interface=ether4

/system identity
set name=routerLBN
