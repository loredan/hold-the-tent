extends TextureRect

var atlas: AtlasTexture = texture as AtlasTexture

func _on_pressed():
	atlas.region.position.x = atlas.region.size.x

func _on_released():
	atlas.region.position.x = 0
