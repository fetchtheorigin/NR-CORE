package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_TheHiveCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_TheHiveCXML extends ByteArrayAsset {
    public function EmbeddedData_TheHiveCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_TheHiveCXML.dat", this);
    }
}
}
