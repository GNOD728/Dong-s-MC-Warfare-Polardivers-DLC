$execute unless entity @s[nbt={Patrolling:1b,patrol_target:[I;$(x),$(y),$(z)]}] run data merge entity @s {Patrolling:1b,PatrolLeader:0b,patrol_target:[I;$(x),$(y),$(z)]}
