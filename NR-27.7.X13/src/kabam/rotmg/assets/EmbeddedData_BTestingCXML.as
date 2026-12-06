package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_BTestingCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_BTestingCXML extends ByteArrayAsset {
    public function EmbeddedData_BTestingCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_BTestingCXML.dat", this);
    }
}
}
