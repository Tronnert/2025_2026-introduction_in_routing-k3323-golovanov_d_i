/interface bridge
add name=loopback

/ip address
add address=10.0.40.6/24 interface=ether2
add address=10.0.50.6/24 interface=ether3
add address=10.0.60.6/24 interface=ether4
add address=172.16.0.6/32 interface=loopback network=172.16.0.6

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.6 redistribute=connected
/routing ospf area
add name=backbone area-id=0.0.0.0 instance=default-v2
/routing ospf interface-template
add area=backbone network=10.0.40.0/24
add area=backbone network=10.0.50.0/24
add area=backbone network=10.0.60.0/24
add area=backbone network=172.16.0.6/32

/mpls ldp
add lsr-id=172.16.0.6 transport-addresses=172.16.0.6 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3
add interface=ether4

/routing bgp instance
add name=default as=65536 router-id=172.16.0.6
/routing bgp template
add name=ibgp-template as=65536 afi=l2vpn,vpnv4
/routing bgp connection
add name=svl remote.address=172.16.0.7 local.address=172.16.0.6 local.role=ibgp instance=default templates=ibgp-template 
add name=lnd remote.address=172.16.0.3 local.address=172.16.0.6 local.role=ibgp-rr instance=default templates=ibgp-template 
add name=hki remote.address=172.16.0.4 local.address=172.16.0.6 local.role=ibgp-rr instance=default templates=ibgp-template 

/system identity
set name=routerLBN
