package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_STestingCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_STestingCXML extends ByteArrayAsset {
    public function EmbeddedData_STestingCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_STestingCXML.dat", this);
    }
}
}
