package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_OryxCastleCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_OryxCastleCXML extends ByteArrayAsset {
    public function EmbeddedData_OryxCastleCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_OryxCastleCXML.dat", this);
    }
}
}
