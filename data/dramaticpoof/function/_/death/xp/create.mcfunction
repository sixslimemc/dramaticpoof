#> dramaticpoof:_/death/xp/create
#--------------------
# ./loop
#--------------------


data modify storage dramaticpoof:_ v.death.xp_uuids append value {}
data modify storage dramaticpoof:_ v.death.xp_uuids[-1].uuid set from entity @s UUID
tag @s add dramaticpoof.experience_orb

data modify storage dramaticpoof:_ v.death.data set value {NoGravity:true, Motion:[0d, 0d, 0d]}
execute store result storage dramaticpoof:_ v.death.data.Value short 1 run scoreboard players get *death.this_xp _dramaticpoof

function dramaticpoof:_/death/xp/random_motion with storage dramaticpoof:_ v.death.random

data modify entity @s {} merge from storage dramaticpoof:_ v.death.data

