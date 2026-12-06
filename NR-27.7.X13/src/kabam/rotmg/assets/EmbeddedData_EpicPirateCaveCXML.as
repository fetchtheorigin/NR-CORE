package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_EpicPirateCaveCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_EpicPirateCaveCXML extends ByteArrayAsset {
    public function EmbeddedData_EpicPirateCaveCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_EpicPirateCaveCXML.dat", this);
    }
}
}
