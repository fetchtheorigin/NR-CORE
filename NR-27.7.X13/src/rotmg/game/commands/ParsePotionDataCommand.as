package rotmg.game.commands {
import rotmg.game.model.PotionInventoryModel;

public class ParsePotionDataCommand {

    [Inject]
    public var data:XML;
    [Inject]
    public var potionInventoryModel:PotionInventoryModel;


    public function execute():void {
        this.potionInventoryModel.initializePotionModels(this.data);
    }


}
}
