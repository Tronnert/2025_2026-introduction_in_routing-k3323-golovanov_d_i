/interface bridge
add name=loopback
add name=vpls_bridge

/ip address
add address=192.168.22.1/24 interface=ether2
add address=10.0.30.5/24 interface=ether3
add address=172.16.0.5/32 interface=loopback network=172.16.0.5
add address=172.16.0.5/32 interface=vpls_bridge

/ip pool
add name=routerNY ranges=192.168.100.100-192.168.100.200

/ip dhcp-server network
add address=192.168.100.0/24 gateway=192.168.100.1

/ip dhcp-server
add address-pool=routerNY disabled=no interface=vpls_bridge name=vpls_dhcp

/routing ospf instance 
add name=default-v2 version=2 router-id=172.16.0.5 redistribute=connected
/routing ospf area
add name=backbone area-id=0.0.0.0 instance=default-v2
/routing ospf interface-template
add area=backbone network=10.0.30.0/24
add area=backbone network=172.16.0.5/32

/mpls ldp
add lsr-id=172.16.0.5 transport-addresses=172.16.0.5 disabled=no
/mpls ldp interface
add interface=ether2
add interface=ether3

/routing bgp instance
add name=default as=65536 router-id=172.16.0.5
/routing bgp template
add name=ibgp-template as=65536 afi=l2vpn,vpnv4
/routing bgp connection
add name=lnd remote.address=172.16.0.4 local.address=172.16.0.5 local.role=ibgp instance=default templates=ibgp-template 

/interface bridge port
add bridge=vpls_bridge interface=ether2
/routing bgp vpls
add bridge=vpls_bridge site-id=5 name="vpls_main" export-route-targets=65536:101 import-route-targets=65536:101 rd=65536:1

/system identity
set name=routerSPB