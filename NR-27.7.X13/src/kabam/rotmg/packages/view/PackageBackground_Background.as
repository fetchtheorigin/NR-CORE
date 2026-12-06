package kabam.rotmg.packages.view {
import kabam.rotmg.assets.RemoteAssets;
import mx.core.*;

// Loaded at startup from the server's resources/client/sprites/PackageBackground_Background.png (see RemoteAssets); was an [Embed].
public class PackageBackground_Background extends BitmapAsset {
    public function PackageBackground_Background() {
        super(RemoteAssets.bitmap("client/sprites/PackageBackground_Background.png"));
    }
}
}
