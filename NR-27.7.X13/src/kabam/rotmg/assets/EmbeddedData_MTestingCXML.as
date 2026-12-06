package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_MTestingCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_MTestingCXML extends ByteArrayAsset {
    public function EmbeddedData_MTestingCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_MTestingCXML.dat", this);
    }
}
}
