/interface bridge
add name=loopback
add name=vpls_bridge

/ip address
add address=192.168.33.1/24 interface=ether2
add address=10.0.60.7/24 interface=ether3
add address=172.16.0.7/32 interface=loopback network=172.16.0.7
add address=172.16.0.7/32 interface=vpls_bridge

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.7 redistribute=connected
/routing ospf area
add name=backbone area-id=0.0.0.0 instance=default-v2
/routing ospf interface-template
add area=backbone network=10.0.60.0/24
add area=backbone network=172.16.0.7/32

/mpls ldp
add lsr-id=172.16.0.7 transport-addresses=172.16.0.7 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3

/routing bgp instance
add name=default as=65536 router-id=172.16.0.7
/routing bgp template
add name=ibgp-template as=65536 afi=l2vpn,vpnv4
/routing bgp connection
add name=lnd remote.address=172.16.0.6 local.address=172.16.0.7 local.role=ibgp instance=default templates=ibgp-template 

/interface bridge port
add bridge=vpls_bridge interface=ether2
/routing bgp vpls
add bridge=vpls_bridge site-id=7 name="vpls_main" export-route-targets=65536:101 import-route-targets=65536:101 rd=65536:1

/system identity
set name=routerSVL
