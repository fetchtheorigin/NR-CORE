package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_MountainsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_MountainsCXML extends ByteArrayAsset {
    public function EmbeddedData_MountainsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_MountainsCXML.dat", this);
    }
}
}
