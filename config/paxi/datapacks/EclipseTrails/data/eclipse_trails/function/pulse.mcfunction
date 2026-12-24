execute as @a if items entity @s weapon.offhand minecraft:amethyst_shard[minecraft:custom_data~{trail:"deep"}] run effect give @s minecraft:haste 4 0 true
execute as @a if items entity @s weapon.offhand minecraft:nautilus_shell[minecraft:custom_data~{trail:"sea"}] run effect give @s minecraft:water_breathing 4 0 true
execute as @a if items entity @s weapon.offhand minecraft:rabbit_foot[minecraft:custom_data~{trail:"sky"}] run effect give @s minecraft:slow_falling 4 0 true
execute as @a if items entity @s weapon.offhand minecraft:echo_shard[minecraft:custom_data~{trail:"final"}] run effect give @s minecraft:speed 4 0 true
schedule function eclipse_trails:pulse 2s replace
