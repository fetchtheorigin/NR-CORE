package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_SkinsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_SkinsCXML extends ByteArrayAsset {
    public function EmbeddedData_SkinsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_SkinsCXML.dat", this);
    }
}
}
