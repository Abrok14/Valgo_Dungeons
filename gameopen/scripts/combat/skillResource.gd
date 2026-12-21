extends Resource

@export var SkillName:String
@export var SkillPower:float
@export_enum("Str","Dex","Int")
var SkillType = "Str"
@export var SkillCooldown:int
@export var Hits:int = 1
@export var AllTargets:bool = false
@export var CritBonus:float = 0.0
@export_multiline var Description:String = ""
