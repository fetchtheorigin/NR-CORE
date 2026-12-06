package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/client/data/EmbeddedAssets_particlesEmbed.dat (see RemoteAssets); was an [Embed].
public class EmbeddedAssets_particlesEmbed extends ByteArrayAsset {
    public function EmbeddedAssets_particlesEmbed() {
        super();
        RemoteAssets.copyBytes("client/data/EmbeddedAssets_particlesEmbed.dat", this);
    }
}
}
