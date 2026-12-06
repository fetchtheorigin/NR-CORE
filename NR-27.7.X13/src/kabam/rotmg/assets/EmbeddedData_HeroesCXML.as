package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_HeroesCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_HeroesCXML extends ByteArrayAsset {
    public function EmbeddedData_HeroesCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_HeroesCXML.dat", this);
    }
}
}
