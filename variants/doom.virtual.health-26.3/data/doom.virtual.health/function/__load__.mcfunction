scoreboard objectives add dvh.wait dummy
scoreboard objectives add dvh.health dummy "DVH: Health"
scoreboard objectives add dvh.max_health dummy "DVH: Max Health"
scoreboard objectives add dvh.total_damage dummy "DVH: Total Damage (All)"
scoreboard objectives add dvh.total_healing dummy "DVH: Total Healing"
scoreboard objectives add dvh.eff_damage dummy "DVH: Effective Damage"
scoreboard objectives add dvh.eff_healing dummy "DVH: Effective Healing"
scoreboard objectives add dvh.player_damage dummy "DVH: Damage Dealt (Player)"
scoreboard objectives add dvh.prev_hp dummy "DVH: Prev"
scoreboard objectives add dvh.temp dummy "DVH: Internal"
scoreboard objectives add dvh.damage_mult dummy "DVH: Damage Mult (×1000)"
scoreboard objectives add dvh.saddle_bonus dummy "DVH: Saddle Bonus"
scoreboard objectives add dvh.rem_damage dummy "DVH: Damage Remainder"
scoreboard objectives add dvh.rem_heal dummy "DVH: Heal Remainder"
scoreboard objectives add dvh.pp dummy "DVH: Threshold %"
scoreboard objectives add dvh.pp_max dummy "DVH: Threshold % Max"
scoreboard objectives add dvh.cfg dummy "DVH: FX Config"
scoreboard objectives add dvh.bar_h dummy "DVH: Bar Rendered HP"
scoreboard objectives add dvh.bar_m dummy "DVH: Bar Rendered Max"
scoreboard objectives add dvh.fx_t dummy "DVH: FX Pop Timer"
scoreboard objectives add dvh.armor0 dummy "DVH: Armor Zeroed"
scoreboard players set #256 dvh.temp 256
data modify storage doom.vh:const hex_chars set value ["00","01","02","03","04","05","06","07","08","09","0a","0b","0c","0d","0e","0f","10","11","12","13","14","15","16","17","18","19","1a","1b","1c","1d","1e","1f","20","21","22","23","24","25","26","27","28","29","2a","2b","2c","2d","2e","2f","30","31","32","33","34","35","36","37","38","39","3a","3b","3c","3d","3e","3f","40","41","42","43","44","45","46","47","48","49","4a","4b","4c","4d","4e","4f","50","51","52","53","54","55","56","57","58","59","5a","5b","5c","5d","5e","5f","60","61","62","63","64","65","66","67","68","69","6a","6b","6c","6d","6e","6f","70","71","72","73","74","75","76","77","78","79","7a","7b","7c","7d","7e","7f","80","81","82","83","84","85","86","87","88","89","8a","8b","8c","8d","8e","8f","90","91","92","93","94","95","96","97","98","99","9a","9b","9c","9d","9e","9f","a0","a1","a2","a3","a4","a5","a6","a7","a8","a9","aa","ab","ac","ad","ae","af","b0","b1","b2","b3","b4","b5","b6","b7","b8","b9","ba","bb","bc","bd","be","bf","c0","c1","c2","c3","c4","c5","c6","c7","c8","c9","ca","cb","cc","cd","ce","cf","d0","d1","d2","d3","d4","d5","d6","d7","d8","d9","da","db","dc","dd","de","df","e0","e1","e2","e3","e4","e5","e6","e7","e8","e9","ea","eb","ec","ed","ee","ef","f0","f1","f2","f3","f4","f5","f6","f7","f8","f9","fa","fb","fc","fd","fe","ff"]
scoreboard objectives add dvh.raw dummy
scoreboard objectives add dvh.base dummy
scoreboard objectives add dvh.residue dummy
scoreboard objectives add dvh.rem_hi dummy
scoreboard objectives add dvh.rem_lo dummy
scoreboard objectives add dvh.low dummy
scoreboard objectives add dvh.high dummy
scoreboard objectives add dvh.ticket dummy
function doom.virtual.health:core/setup
function doom.virtual.health:fx/init
function doom.virtual.health:fx/gc
tellraw @a {"text":"[DVH] Virtual Health System Loaded.","color":"red"}
