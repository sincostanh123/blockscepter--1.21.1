scoreboard players add @s jukebox_use 1

execute if score @s jukebox_use matches 1 run playsound item.blockgun.bgm
execute if score @s jukebox_use matches 2 run stopsound @s * item.blockgun.bgm

execute if score @s jukebox_use matches 2 run scoreboard players reset @s jukebox_use