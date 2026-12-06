package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_GhostShipCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_GhostShipCXML extends ByteArrayAsset {
    public function EmbeddedData_GhostShipCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_GhostShipCXML.dat", this);
    }
}
}
