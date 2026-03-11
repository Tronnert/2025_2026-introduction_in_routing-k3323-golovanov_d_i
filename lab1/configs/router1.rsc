/interface vlan
add name=VLAN100 vlan-id=100 interface=ether2
add name=VLAN101 vlan-id=101 interface=ether2

/ip address
add address=10.0.0.1/24 interface=VLAN100
add address=10.0.1.1/24 interface=VLAN101

/ip pool
add name=dhcp_vlan100_pool ranges=10.0.0.100-10.0.0.200
add name=dhcp_vlan101_pool ranges=10.0.1.100-10.0.1.200

/ip dhcp-server network
add address=10.0.0.0/24 gateway=10.0.0.1
add address=10.0.1.0/24 gateway=10.0.1.1

/ip dhcp-server
add address-pool=dhcp_vlan100_pool disabled=no interface=VLAN100 name=dhcp_vlan100
add address-pool=dhcp_vlan101_pool disabled=no interface=VLAN101 name=dhcp_vlan101

/system identity
set name=router1
