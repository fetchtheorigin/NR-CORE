package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_stPatricksGroundCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_stPatricksGroundCXML extends ByteArrayAsset {
    public function EmbeddedData_stPatricksGroundCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_stPatricksGroundCXML.dat", this);
    }
}
}
