package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_hanaminexusGroundCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_hanaminexusGroundCXML extends ByteArrayAsset {
    public function EmbeddedData_hanaminexusGroundCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_hanaminexusGroundCXML.dat", this);
    }
}
}
