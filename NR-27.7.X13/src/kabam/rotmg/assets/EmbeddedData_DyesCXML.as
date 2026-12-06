package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_DyesCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_DyesCXML extends ByteArrayAsset {
    public function EmbeddedData_DyesCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_DyesCXML.dat", this);
    }
}
}
