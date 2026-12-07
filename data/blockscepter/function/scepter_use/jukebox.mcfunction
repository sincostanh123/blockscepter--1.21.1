scoreboard players add @s bs.jukebox_mode 1

execute if score @s bs.jukebox_mode matches 1 run playsound item.blockgun.bgm
execute if score @s bs.jukebox_mode matches 1 run say 正在播放：Pigstep -ScottBuckley Remixed
execute if score @s bs.jukebox_mode matches 2 run stopsound @s * item.blockgun.bgm
execute if score @s bs.jukebox_mode matches 2 run say 停止播放

execute if score @s bs.jukebox_mode matches 2 run scoreboard players reset @s bs.jukebox_mode