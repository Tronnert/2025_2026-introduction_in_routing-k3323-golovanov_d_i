/interface bridge
add name=loopback

/ip address
add address=10.0.30.5/24 interface=ether2
add address=10.0.60.5/24 interface=ether3
add address=10.0.40.5/24 interface=ether4
add address=172.16.0.5/32 interface=loopback network=172.16.0.5

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.5
/routing ospf area 
add name=backbone area-id=0.0.0.0 instance=default-v2
/routing ospf interface-template
add area=backbone network=10.0.30.0/24
add area=backbone network=10.0.60.0/24
add area=backbone network=10.0.40.0/24
add area=backbone network=172.16.0.5/32

/mpls ldp
add lsr-id=172.16.0.5 transport-addresses=172.16.0.5 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3
add interface=ether4

/system identity
set name=routerHKI
