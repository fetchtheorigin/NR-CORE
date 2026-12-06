package kabam.rotmg.assets {
import mx.core.*;

// Loaded at startup from the server's resources/xmls/client/EmbeddedData_OryxChickenChamberCXML.dat (see RemoteAssets); was an [Embed].
public class EmbeddedData_OryxChickenChamberCXML extends ByteArrayAsset {
    public function EmbeddedData_OryxChickenChamberCXML() {
        super();
        RemoteAssets.copyBytes("xmls/client/EmbeddedData_OryxChickenChamberCXML.dat", this);
    }
}
}
