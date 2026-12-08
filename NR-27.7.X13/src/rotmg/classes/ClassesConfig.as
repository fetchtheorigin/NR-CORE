package rotmg.classes {
import rotmg.account.core.control.IsAccountRegisteredToBuyGoldGuard;
import rotmg.account.core.signals.CharListDataSignal;
import rotmg.account.core.signals.LogoutSignal;
import rotmg.assets.EmbeddedData;
import rotmg.assets.RemoteAssets;
import rotmg.classes.control.BuyCharacterSkinCommand;
import rotmg.classes.control.BuyCharacterSkinSignal;
import rotmg.classes.control.FocusCharacterSkinSignal;
import rotmg.classes.control.ParseCharListXmlCommand;
import rotmg.classes.control.ParseClassesXMLSignal;
import rotmg.classes.control.ParseClassesXmlCommand;
import rotmg.classes.control.ParseSkinsXmlCommand;
import rotmg.classes.control.ResetClassDataCommand;
import rotmg.classes.model.ClassesModel;
import rotmg.classes.services.BuySkinTask;
import rotmg.classes.view.CharacterSkinListItem;
import rotmg.classes.view.CharacterSkinListItemFactory;
import rotmg.classes.view.CharacterSkinListItemMediator;
import rotmg.classes.view.CharacterSkinListMediator;
import rotmg.classes.view.CharacterSkinListView;
import rotmg.classes.view.CharacterSkinMediator;
import rotmg.classes.view.CharacterSkinView;
import rotmg.classes.view.ClassDetailMediator;
import rotmg.classes.view.ClassDetailView;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;
import robotlegs.bender.framework.api.IContext;

public class ClassesConfig implements IConfig {

    [Inject]
    public var context:IContext;
    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;


    public function configure():void {
        this.injector.map(ClassesModel).asSingleton();
        this.injector.map(CharacterSkinListItemFactory).asSingleton();
        this.injector.map(FocusCharacterSkinSignal).asSingleton();
        this.injector.map(BuySkinTask);
        this.mediatorMap.map(CharacterSkinListItem).toMediator(CharacterSkinListItemMediator);
        this.mediatorMap.map(CharacterSkinListView).toMediator(CharacterSkinListMediator);
        this.mediatorMap.map(CharacterSkinView).toMediator(CharacterSkinMediator);
        this.mediatorMap.map(ClassDetailView).toMediator(ClassDetailMediator);
        this.commandMap.map(LogoutSignal).toCommand(ResetClassDataCommand);
        this.commandMap.map(CharListDataSignal).toCommand(ParseCharListXmlCommand);
        this.commandMap.map(ParseClassesXMLSignal).toCommand(ParseClassesXmlCommand);
        this.commandMap.map(ParseClassesXMLSignal).toCommand(ParseSkinsXmlCommand);
        this.commandMap.map(BuyCharacterSkinSignal).toCommand(BuyCharacterSkinCommand).withGuards(IsAccountRegisteredToBuyGoldGuard);
        this.context.lifecycle.afterInitializing(this.init);
    }

    private function init():void {
        // The players XML comes from the server and arrives after the context is set up.
        RemoteAssets.whenLoaded(this.parseClasses);
    }

    private function parseClasses():void {
        var _local1:XML = XML(new EmbeddedData.PlayersCXML());
        var _local2:ParseClassesXMLSignal = this.injector.getInstance(ParseClassesXMLSignal);
        _local2.dispatch(_local1);
    }


}
}
