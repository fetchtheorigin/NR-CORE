package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ShattersCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ShattersCXML extends ByteArrayAsset {
    public function EmbeddedData_ShattersCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ShattersCXML.dat", this);
    }
}
}
