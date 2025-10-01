#> dramaticpoof:_/load
#--------------------
# @LOAD
#--------------------

scoreboard objectives add _dramaticpoof dummy

scoreboard players set *1000 _dramaticpoof 1000
scoreboard players set *-1 _dramaticpoof -1

# DEBUG
scoreboard players reset *init _dramaticpoof

execute unless score *init _dramaticpoof matches 1 run function dramaticpoof:_/init
scoreboard players set *init _dramaticpoof 1
