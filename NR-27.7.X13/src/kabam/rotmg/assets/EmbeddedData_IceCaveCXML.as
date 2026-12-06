package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_IceCaveCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_IceCaveCXML extends ByteArrayAsset {
    public function EmbeddedData_IceCaveCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_IceCaveCXML.dat", this);
    }
}
}
