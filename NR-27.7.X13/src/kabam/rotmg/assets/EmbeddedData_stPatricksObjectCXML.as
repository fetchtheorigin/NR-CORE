package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_stPatricksObjectCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_stPatricksObjectCXML extends ByteArrayAsset {
    public function EmbeddedData_stPatricksObjectCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_stPatricksObjectCXML.dat", this);
    }
}
}
