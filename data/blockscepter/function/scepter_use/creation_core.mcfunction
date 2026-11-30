item replace entity @s weapon.offhand with air
item replace entity @s weapon.mainhand from block 27000 0 27000 container.2

particle enchant ~ ~1.6 ~ 0.8 0.8 0.8 0.1 100
particle dust{color:[0d,0d,0d],scale:2} ~ ~1.6 ~ 0.8 0.8 0.8 0.05 60
summon lightning_bolt ~ ~20 ~
playsound ui.toast.challenge_complete
advancement grant @s only blockscepter:get_creation_scepter a