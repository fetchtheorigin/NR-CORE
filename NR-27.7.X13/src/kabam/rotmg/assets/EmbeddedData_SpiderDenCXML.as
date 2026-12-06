package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_SpiderDenCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_SpiderDenCXML extends ByteArrayAsset {
    public function EmbeddedData_SpiderDenCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_SpiderDenCXML.dat", this);
    }
}
}
