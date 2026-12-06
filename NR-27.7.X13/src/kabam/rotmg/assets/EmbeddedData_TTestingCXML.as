package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TTestingCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TTestingCXML extends ByteArrayAsset {
    public function EmbeddedData_TTestingCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TTestingCXML.dat", this);
    }
}
}
