package rotmg.account.kongregate.services {
import flash.display.DisplayObject;
import flash.display.LoaderInfo;
import flash.system.Security;

import rotmg.lib.tasks.BaseTask;
import rotmg.account.core.services.LoadApiTask;
import rotmg.account.kongregate.view.KongregateApi;
import rotmg.core.view.Layers;
import rotmg.dialogs.control.CloseDialogsSignal;
import rotmg.dialogs.control.OpenDialogSignal;

public class KongregateLoadApiTask extends BaseTask implements LoadApiTask {

    [Inject]
    public var info:LoaderInfo;
    [Inject]
    public var api:KongregateApi;
    [Inject]
    public var local:KongregateSharedObject;
    [Inject]
    public var layers:Layers;
    [Inject]
    public var openDialog:OpenDialogSignal;
    [Inject]
    public var closeDialog:CloseDialogsSignal;


    override protected function startTask():void {
        var _local1:String = this.info.parameters.kongregate_api_path;
        Security.allowDomain(_local1);
        this.layers.api.addChild((this.api as DisplayObject));
        this.api.loaded.addOnce(this.onApiLoaded);
        this.api.load(_local1);
    }

    private function onApiLoaded():void {
        completeTask(true);
    }


}
}
