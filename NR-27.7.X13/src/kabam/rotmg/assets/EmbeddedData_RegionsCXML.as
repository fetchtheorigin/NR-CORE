package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_RegionsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_RegionsCXML extends ByteArrayAsset {
    public function EmbeddedData_RegionsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_RegionsCXML.dat", this);
    }
}
}
