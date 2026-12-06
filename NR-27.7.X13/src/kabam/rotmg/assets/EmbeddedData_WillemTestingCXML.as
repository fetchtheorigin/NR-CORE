package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_WillemTestingCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_WillemTestingCXML extends ByteArrayAsset {
    public function EmbeddedData_WillemTestingCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_WillemTestingCXML.dat", this);
    }
}
}
