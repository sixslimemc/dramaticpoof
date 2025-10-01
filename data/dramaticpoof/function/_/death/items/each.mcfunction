#> dramaticpoof:_/death/items/each
#--------------------
# ../main
#--------------------

data modify storage dramaticpoof:_ v.death.this_item set from storage deathdef:abstract/in death.items[-1]

execute positioned ~ ~1 ~ summon item run function dramaticpoof:_/death/items/create

data remove storage deathdef:abstract/in death.items[-1]
execute if data storage deathdef:abstract/in death.items[0] run function dramaticpoof:_/death/items/each