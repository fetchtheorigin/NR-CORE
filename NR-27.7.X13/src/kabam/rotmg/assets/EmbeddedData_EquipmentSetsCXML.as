package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_EquipmentSetsCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_EquipmentSetsCXML extends ByteArrayAsset {
    public function EmbeddedData_EquipmentSetsCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_EquipmentSetsCXML.dat", this);
    }
}
}
