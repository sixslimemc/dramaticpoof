#> dramaticpoof:_/init
#--------------------
# _/load
#--------------------
# called when first installed.

data remove storage dramaticpoof:config poof

data modify storage dramaticpoof:config poof.items.player_motion_influence set value 0.2
data modify storage dramaticpoof:config poof.items.force set value {min:0f, max:0.3}
data modify storage dramaticpoof:config poof.items.float_duration set value 1

data modify storage dramaticpoof:config poof.experience_orbs.force set value {min:0.1f, max:0.3}
data modify storage dramaticpoof:config poof.experience_orbs.player_motion_influence set value 0.2
data modify storage dramaticpoof:config poof.experience_orbs.split_factor set value 2f
data modify storage dramaticpoof:config poof.experience_orbs.float_duration set value 15
