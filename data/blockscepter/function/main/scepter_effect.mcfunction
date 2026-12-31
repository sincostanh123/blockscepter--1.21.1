# data modify storage blockscepter:args effect.user_id set from entity @s UUID[0]
execute store result storage blockscepter:args effect.user_id int 1 run scoreboard players get @s bs.uuid0

function blockscepter:scepter_effect/armor with storage blockscepter:args effect
function blockscepter:scepter_effect/blessed with storage blockscepter:args effect
# say 1
