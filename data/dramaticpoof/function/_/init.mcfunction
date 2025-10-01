#> dramaticpoof:_/init
#--------------------
# _/load
#--------------------
# called when first installed.

data remove storage dramaticpoof:config poof

data modify storage dramaticpoof:config poof.items.force set value {min:0f, max:0.3}
data modify storage dramaticpoof:config poof.items.float_duration set value 1

data modify storage dramaticpoof:config poof.experience_orbs.force set value {min:0.01f, max:0.1}
data modify storage dramaticpoof:config poof.experience_orbs.clump_factor set value 0.5
data modify storage dramaticpoof:config poof.experience_orbs.float_duration set value 40
