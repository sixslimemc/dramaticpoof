#> dramaticpoof:_/death/items/create
#--------------------
# ./each
#--------------------

tag @s remove _dramaticpoof.init

data modify storage dramaticpoof:_ v.death.item_uuids append value {}
data modify storage dramaticpoof:_ v.death.item_uuids[-1].uuid set from entity @s UUID
tag @s add dramaticpoof.item

data modify storage dramaticpoof:_ v.death.data set value {NoGravity:true, PickupDelay:0s, Motion:[0d, 0d, 0d]}
data modify storage dramaticpoof:_ v.death.data.Item.id set from storage dramaticpoof:_ v.death.this_item.id
data modify storage dramaticpoof:_ v.death.data.Item.components set from storage dramaticpoof:_ v.death.this_item.components
data modify storage dramaticpoof:_ v.death.data.Item.count set from storage dramaticpoof:_ v.death.this_item.count

function dramaticpoof:_/death/items/random_motion with storage dramaticpoof:_ v.death.random

data modify entity @s {} merge from storage dramaticpoof:_ v.death.data

