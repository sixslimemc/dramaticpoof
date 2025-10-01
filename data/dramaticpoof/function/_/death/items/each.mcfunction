#> dramaticpoof:_/death/items/each
#--------------------
# ../main
#--------------------

data modify storage dramaticpoof:_ v.death.this_item set from storage deathdef:abstract/in death.items[-1]

summon item ~ ~1 ~ {Tags:["_dramaticpoof.init"],Item:{id:"minecraft:slime_ball", count:1}}
execute as @n[type=item,tag=_dramaticpoof.init] at @s run function dramaticpoof:_/death/items/create

data remove storage deathdef:abstract/in death.items[-1]
execute if data storage deathdef:abstract/in death.items[0] run function dramaticpoof:_/death/items/each