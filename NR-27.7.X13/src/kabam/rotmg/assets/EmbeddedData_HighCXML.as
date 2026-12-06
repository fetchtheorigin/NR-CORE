package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_HighCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_HighCXML extends ByteArrayAsset {
    public function EmbeddedData_HighCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_HighCXML.dat", this);
    }
}
}
