class_name FieldEntry

enum Occupy {
	Blank,
	Ally,
	Topnii,
	Enemy,
}

enum AttackHint {
	Blank,
	Body,
	Projectile,
}

var occupy: Occupy = Occupy.Blank
var attack_hint: AttackHint = AttackHint.Blank
var node: Node2D
