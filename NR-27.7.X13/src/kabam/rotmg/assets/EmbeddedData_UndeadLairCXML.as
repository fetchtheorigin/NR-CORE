package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_UndeadLairCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_UndeadLairCXML extends ByteArrayAsset {
    public function EmbeddedData_UndeadLairCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_UndeadLairCXML.dat", this);
    }
}
}
