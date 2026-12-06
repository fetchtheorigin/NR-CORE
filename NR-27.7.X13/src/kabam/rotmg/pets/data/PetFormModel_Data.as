package kabam.rotmg.pets.data {
import kabam.rotmg.assets.RemoteAssets;
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_PetsCXML.dat (see RemoteAssets); was an [Embed].
public class PetFormModel_Data extends ByteArrayAsset {
    public function PetFormModel_Data() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_PetsCXML.dat", this);
    }
}
}
