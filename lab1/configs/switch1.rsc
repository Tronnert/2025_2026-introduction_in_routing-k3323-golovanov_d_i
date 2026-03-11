/interface bridge
add name=bridge1 vlan-filtering=yes

/interface bridge port
add bridge=bridge1 interface=ether2
add bridge=bridge1 interface=ether3
add bridge=bridge1 interface=ether4

/interface bridge vlan
add bridge=bridge1 vlan-ids=100 tagged=bridge1,ether2,ether3,ether4
add bridge=bridge1 vlan-ids=101 tagged=bridge1,ether2,ether3,ether4

/system identity
set name=switch1
