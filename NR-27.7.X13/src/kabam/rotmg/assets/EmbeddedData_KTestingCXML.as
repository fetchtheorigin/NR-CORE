package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_KTestingCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_KTestingCXML extends ByteArrayAsset {
    public function EmbeddedData_KTestingCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_KTestingCXML.dat", this);
    }
}
}
