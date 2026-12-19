package katana.assets;

import lime.graphics.Image;
import lime.graphics.ImageBuffer;
import lime.utils.AssetCache;
import lime.utils.AssetType;
import lime.utils.Assets;

final class KtnAssets {
	public static var cache:AssetCache = Assets.cache;

	public static function getAsset(id:String, ?type:KtnAssetType):ImageBuffer {
		if (!Assets.exists(id, type)) {
			trace('Asset of ID $id and type $type does not exist.');
			return null;
		}

		if (!cache.exists(id, type)) {
			
		}

		return Assets.getAsset(id, type, true);
	}
}

enum abstract KtnAssetType(AssetType) from String to AssetType {
	var BINARY = "BINARY";
	var FONT = "FONT";
	var IMAGE = "IMAGE";
	var MUSIC = "MUSIC";
	var SOUND = "SOUND";
	var TEXT = "TEXT";
}