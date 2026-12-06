package kabam.rotmg.protip.model {
import kabam.rotmg.assets.RemoteAssets;
import mx.core.*;

// Loaded at startup from the server's resources/client/data/EmbeddedProTipModel_protipsXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedProTipModel_protipsXML extends ByteArrayAsset {
    public function EmbeddedProTipModel_protipsXML() {
        super();
        RemoteAssets.copyBytes("client/data/EmbeddedProTipModel_protipsXML.dat", this);
    }
}
}
