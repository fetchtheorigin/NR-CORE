package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_BelladonnaCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_BelladonnaCXML extends ByteArrayAsset {
    public function EmbeddedData_BelladonnaCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_BelladonnaCXML.dat", this);
    }
}
}
