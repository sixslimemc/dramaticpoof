#> dramaticpoof:_/death/xp/random_clump
#--------------------
# ./get_clump
#--------------------

$execute store result score *death.this_xp _dramaticpoof run random value 1..$(max)
execute if score *death.this_xp _dramaticpoof > *death.xp _dramaticpoof run scoreboard players operation *death.this_xp _dramaticpoof = *death.xp _dramaticpoof