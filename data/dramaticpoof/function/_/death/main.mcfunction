# # dramaticpoof : deathdef <*> death
# % AS AT [player]
# --------------------
# -> items[]: DeathItem
# -> vanishing_items[]: DeathItem
# -> xp: int
# --------------------

execute store result storage dramaticpoof:_ v.death.random.min int 1 run data get storage dramaticpoof:_ config.poof.items.force.min 1000
execute store result storage dramaticpoof:_ v.death.random.max int 1 run data get storage dramaticpoof:_ config.poof.items.force.max 1000

particle minecraft:poof ~ ~1 ~ 0.2 0.5 0.2 0.1 20
particle minecraft:poof ~ ~1 ~ 0.2 0.5 0.2 0.3 10

execute if data storage deathdef:abstract/in death.items[0] run function dramaticpoof:_/death/items/each

data modify storage delay:in delay set value {command:"function dramaticpoof:_/death/items/float_end"}
data modify storage delay:in delay.uuids set from storage dramaticpoof:_ v.death.item_uuids
data modify storage delay:in delay.ticks set from storage dramaticpoof:_ config.poof.items.float_duration
function delay:uuids/delay

tp @s ~ -999999 ~

data remove storage dramaticpoof:_ v.death