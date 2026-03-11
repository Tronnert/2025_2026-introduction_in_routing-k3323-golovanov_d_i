/interface bridge
add name=loopback

/ip address
add address=10.0.20.4/24 interface=ether2
add address=10.0.30.4/24 interface=ether3
add address=10.0.50.4/24 interface=ether4
add address=172.16.0.4/32 interface=loopback network=172.16.0.4

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.4 redistribute=connected
/routing ospf area
add name=backbone area-id=0.0.0.0 instance=default-v2
/routing ospf interface-template
add area=backbone network=10.0.20.0/24
add area=backbone network=10.0.30.0/24
add area=backbone network=10.0.50.0/24
add area=backbone network=172.16.0.4/32

/mpls ldp
add lsr-id=172.16.0.4 transport-addresses=172.16.0.4 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3
add interface=ether4

/routing bgp instance
add name=default as=65536 router-id=172.16.0.4
/routing bgp template
add name=ibgp-template as=65536 afi=l2vpn,vpnv4
/routing bgp connection
add name=spb remote.address=172.16.0.5 local.address=172.16.0.4 local.role=ibgp instance=default templates=ibgp-template 
add name=lnd remote.address=172.16.0.3 local.address=172.16.0.4 local.role=ibgp-rr instance=default templates=ibgp-template 
add name=lbn remote.address=172.16.0.6 local.address=172.16.0.4 local.role=ibgp-rr instance=default templates=ibgp-template 

/system identity
set name=routerHKI
