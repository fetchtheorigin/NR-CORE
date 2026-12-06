package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_CandyLandCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_CandyLandCXML extends ByteArrayAsset {
    public function EmbeddedData_CandyLandCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_CandyLandCXML.dat", this);
    }
}
}
