#> dramaticpoof:_/death/xp/loop
#--------------------
# ../main
#--------------------

# set *this_xp
function dramaticpoof:_/death/xp/get_clump with storage dramaticpoof:_ config.poof.experience_orbs

execute positioned ~ ~1 ~ summon experience_orb run function dramaticpoof:_/death/xp/create

scoreboard players operation *death.xp _dramaticpoof -= *death.this_xp _dramaticpoof
execute if score *death.xp _dramaticpoof matches 1.. unless score *debug _dramaticpoof matches 20.. run function dramaticpoof:_/death/xp/loop