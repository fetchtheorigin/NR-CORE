package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_EquipCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_EquipCXML extends ByteArrayAsset {
    public function EmbeddedData_EquipCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_EquipCXML.dat", this);
    }
}
}
