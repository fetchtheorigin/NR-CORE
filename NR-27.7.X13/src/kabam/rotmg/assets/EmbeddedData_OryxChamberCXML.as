package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_OryxChamberCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_OryxChamberCXML extends ByteArrayAsset {
    public function EmbeddedData_OryxChamberCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_OryxChamberCXML.dat", this);
    }
}
}
