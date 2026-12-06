package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ToxicSewersCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ToxicSewersCXML extends ByteArrayAsset {
    public function EmbeddedData_ToxicSewersCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ToxicSewersCXML.dat", this);
    }
}
}
