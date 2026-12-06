package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TokenCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TokenCXML extends ByteArrayAsset {
    public function EmbeddedData_TokenCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TokenCXML.dat", this);
    }
}
}
