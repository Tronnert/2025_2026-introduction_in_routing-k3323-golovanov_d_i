/interface bridge
add name=loopback

/ip address
add address=10.0.10.3/24 interface=ether2
add address=10.0.30.3/24 interface=ether3
add address=172.16.0.3/32 interface=loopback network=172.16.0.3

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.3
/routing ospf area 
add name=backbone area-id=0.0.0.0 instance=default-v2
add name=area_us area-id=0.0.0.1 instance=default-v2
/routing ospf interface-template
add area=area_us network=10.0.10.0/24
add area=backbone network=10.0.30.0/24
add area=backbone network=172.16.0.3/32

/mpls ldp
add lsr-id=172.16.0.3 transport-addresses=172.16.0.3 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3

/system identity
set name=routerLND
