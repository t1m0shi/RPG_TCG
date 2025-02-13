extends Node

enum GAME_STEP {BEGINDAYSTEP, DRAWSTEP, PLAYSTEP, ATTACKSTEP, ENDDAYSTEP}
enum TYPES {Human, Orc, Elf, Undead}
enum EFFECT_TYPE {Buff, Debuff, Damage, Heal}
enum SPELL_SPEED {UNIT, SLOW, FAST, FOCUS, INSTANT}
enum TRIGGER_CONDITION {ONATTACK, ETB, ONDEATH, STATIC, ACTIVATED, ONDAMAGE, ONHEAL, ONLEVELUP, ONGOLDGAIN, ONMANASPENT}

func wait(seconds:float):
	await get_tree().create_timer(seconds).timeout
