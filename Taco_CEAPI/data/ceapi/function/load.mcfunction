scoreboard objectives add ceapi.movement.walkingSpeedX dummy
scoreboard objectives add ceapi.movement.walkingSpeedZ dummy
scoreboard objectives add ceapi.movement.walkingSpeed dummy
scoreboard objectives add ceapi.movement.previousState dummy

scoreboard objectives add ceapi.ce.id dummy
scoreboard objectives add ceapi.ce.health dummy
scoreboard objectives add ceapi.ce.maxhealth dummy
scoreboard objectives add ceapi.ce.atkrng dummy
scoreboard objectives add ceapi.bonusattackchance dummy
scoreboard objectives add ceapi.ce.music dummy
scoreboard objectives add ceapi.ce.lifetime dummy

scoreboard objectives add ceapi.temp dummy

scoreboard objectives add ceapi.entity_motion.internal.pos1.x dummy
scoreboard objectives add ceapi.entity_motion.internal.pos1.y dummy
scoreboard objectives add ceapi.entity_motion.internal.pos1.z dummy

scoreboard objectives add ceapi.entity_motion.internal.pos2.x dummy
scoreboard objectives add ceapi.entity_motion.internal.pos2.y dummy
scoreboard objectives add ceapi.entity_motion.internal.pos2.z dummy

team add ceapi.nocollision
team modify ceapi.nocollision collisionRule never
team modify ceapi.nocollision friendlyFire true
