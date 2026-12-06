package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PetsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_PetsCXML extends ByteArrayAsset {
    public function EmbeddedData_PetsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PetsCXML.dat", this);
    }
}
}
