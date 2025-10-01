#> dramaticpoof:_/death/xp/get_clump
#--------------------
# ./loop
#--------------------

execute store result storage dramaticpoof:_ x.xp int 1 run scoreboard players get *death.xp _dramaticpoof

$execute store result score *x _dramaticpoof run data get storage dramaticpoof:_ x.xp $(clump_factor)
scoreboard players add *x _dramaticpoof 1
execute if score *x _dramaticpoof matches ..1 run return run scoreboard players set *death.this_xp _dramaticpoof 1

# set *death.this_xp
execute store result storage dramaticpoof:_ x.max int 1 run scoreboard players get *x _dramaticpoof
function dramaticpoof:_/death/xp/random_clump with storage dramaticpoof:_ x