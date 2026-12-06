package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TestingObjectsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TestingObjectsCXML extends ByteArrayAsset {
    public function EmbeddedData_TestingObjectsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TestingObjectsCXML.dat", this);
    }
}
}
