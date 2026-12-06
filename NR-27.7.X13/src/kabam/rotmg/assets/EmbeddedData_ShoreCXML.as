package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_ShoreCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_ShoreCXML extends ByteArrayAsset {
    public function EmbeddedData_ShoreCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_ShoreCXML.dat", this);
    }
}
}
