#> dramaticpoof:_/load
#--------------------
# @LOAD
#--------------------

scoreboard objectives add _dramaticpoof dummy

execute unless score *init _dramaticpoof matches 1 run function dramaticpoof:_/init
scoreboard players set *init _dramaticpoof 1
