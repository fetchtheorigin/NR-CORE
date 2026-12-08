package rotmg.death {
import com.company.assembleegameclient.game.GameSprite;

import rotmg.death.control.HandleDeathCommand;
import rotmg.death.control.HandleDeathSignal;
import rotmg.death.control.HandleNormalDeathCommand;
import rotmg.death.control.HandleNormalDeathSignal;
import rotmg.death.control.ResurrectPlayerCommand;
import rotmg.death.control.ResurrectPlayerSignal;
import rotmg.death.control.ZombifyCommand;
import rotmg.death.control.ZombifySignal;
import rotmg.death.model.DeathModel;
import rotmg.death.view.ZombifyDialog;
import rotmg.death.view.ZombifyDialogMediator;
import rotmg.death.view.ZombifyGameMediator;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class DeathConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var mediatorMap:IMediatorMap;


    public function configure():void {
        this.injector.map(DeathModel).asSingleton();
        this.commandMap.map(HandleDeathSignal).toCommand(HandleDeathCommand);
        this.commandMap.map(HandleNormalDeathSignal).toCommand(HandleNormalDeathCommand);
        this.commandMap.map(ZombifySignal).toCommand(ZombifyCommand);
        this.commandMap.map(ResurrectPlayerSignal).toCommand(ResurrectPlayerCommand);
        this.mediatorMap.map(GameSprite).toMediator(ZombifyGameMediator);
        this.mediatorMap.map(ZombifyDialog).toMediator(ZombifyDialogMediator);
    }


}
}
