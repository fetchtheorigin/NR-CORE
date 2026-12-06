package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ProjectilesCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ProjectilesCXML extends ByteArrayAsset {
    public function EmbeddedData_ProjectilesCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ProjectilesCXML.dat", this);
    }
}
}
