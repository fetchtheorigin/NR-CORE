package kabam.rotmg.ui.view.components {
import kabam.rotmg.assets.RemoteAssets;
import mx.core.*;

// Loaded at startup from the server's resources/client/data/MapBackground_EMBEDDED_BACKGROUNDMAP.dat (see RemoteAssets); was an [Embed].
public class MapBackground_EMBEDDED_BACKGROUNDMAP extends ByteArrayAsset {
    public function MapBackground_EMBEDDED_BACKGROUNDMAP() {
        super();
        RemoteAssets.copyBytes("client/data/MapBackground_EMBEDDED_BACKGROUNDMAP.dat", this);
    }
}
}
