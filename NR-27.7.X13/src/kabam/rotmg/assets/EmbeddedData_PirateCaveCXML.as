package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PirateCaveCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_PirateCaveCXML extends ByteArrayAsset {
    public function EmbeddedData_PirateCaveCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PirateCaveCXML.dat", this);
    }
}
}
