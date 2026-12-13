class_name FieldEntry

enum Occupy {
	Blank,
	Ally,
	Topnii,
	Foe,
}

enum AttackHint {
	Blank,
	Body,
	Projectile,
	Spawn,
	Explosive,
}

var occupy: Occupy = Occupy.Blank
var attack_hint: AttackHint = AttackHint.Blank
var node: FObj
