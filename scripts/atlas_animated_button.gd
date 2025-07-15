class_name AtlasAnimatedButton
extends TextureRect

var atlasTexture: AtlasTexture = texture as AtlasTexture

func _on_pressed():
	atlasTexture.region.position.x = atlasTexture.region.size.x

func _on_released():
	atlasTexture.region.position.x = 0
