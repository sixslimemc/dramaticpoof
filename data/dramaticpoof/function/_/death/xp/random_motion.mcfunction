#> dramaticpoof:_/death/xp/random_motion
#--------------------
# ./create
#--------------------

$execute store result score *x _dramaticpoof run random value $(min)..$(max)
$execute store result score *y _dramaticpoof run random value $(min)..$(max)
$execute store result score *z _dramaticpoof run random value $(min)..$(max)

execute if predicate dramaticpoof:_/halfchance run scoreboard players operation *x _dramaticpoof *= *-1 _dramaticpoof
execute if predicate dramaticpoof:_/halfchance run scoreboard players operation *y _dramaticpoof *= *-1 _dramaticpoof
execute if predicate dramaticpoof:_/halfchance run scoreboard players operation *z _dramaticpoof *= *-1 _dramaticpoof

execute store result storage dramaticpoof:_ v.death.data.Motion[0] double 0.001 run scoreboard players get *x _dramaticpoof
execute store result storage dramaticpoof:_ v.death.data.Motion[1] double 0.001 run scoreboard players get *y _dramaticpoof
execute store result storage dramaticpoof:_ v.death.data.Motion[2] double 0.001 run scoreboard players get *z _dramaticpoof