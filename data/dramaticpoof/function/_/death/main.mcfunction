# # dramaticpoof : deathdef <*> death
# % AS AT [player]
# --------------------
# -> items[]: DeathItem
# -> vanishing_items[]: DeathItem
# -> xp: int
# --------------------

# [ items ]
execute store result storage dramaticpoof:_ v.death.random.min int 1 run data get storage dramaticpoof:_ config.poof.items.force.min 1000
execute store result storage dramaticpoof:_ v.death.random.max int 1 run data get storage dramaticpoof:_ config.poof.items.force.max 1000

execute if data storage deathdef:abstract/in death.items[0] run function dramaticpoof:_/death/items/each

data modify storage delay:in delay set value {command:"function dramaticpoof:_/death/items/float_end"}
data modify storage delay:in delay.uuids set from storage dramaticpoof:_ v.death.item_uuids
data modify storage delay:in delay.ticks set from storage dramaticpoof:_ config.poof.items.float_duration
function delay:uuids/delay

# [ xp ]
execute store result storage dramaticpoof:_ v.death.random.min int 1 run data get storage dramaticpoof:_ config.poof.experience_orbs.force.min 1000
execute store result storage dramaticpoof:_ v.death.random.max int 1 run data get storage dramaticpoof:_ config.poof.experience_orbs.force.max 1000

execute store result score *death.xp _dramaticpoof run data get storage deathdef:abstract/in death.xp
execute if score *death.xp _dramaticpoof matches 1.. run function dramaticpoof:_/death/xp/loop

data modify storage delay:in delay set value {command:"function dramaticpoof:_/death/xp/float_end"}
data modify storage delay:in delay.uuids set from storage dramaticpoof:_ v.death.xp_uuids
data modify storage delay:in delay.ticks set from storage dramaticpoof:_ config.poof.experience_orbs.float_duration
function delay:uuids/delay

particle minecraft:poof ~ ~1 ~ 0.2 0.5 0.2 0.1 20
particle minecraft:poof ~ ~1 ~ 0.1 0.1 0.1 0.2 10
particle minecraft:poof ~ ~1 ~ 0.1 0.1 0.1 0.3 10

tp @s ~ -999999 ~

data remove storage dramaticpoof:_ v.death
scoreboard players reset *death.xp _dramaticpoof