package rotmg.packages {
import rotmg.lib.resizing.view.Resizable;
import rotmg.lib.resizing.view.ResizableMediator;
import rotmg.packages.control.AlreadyBoughtPackageCommand;
import rotmg.packages.control.AlreadyBoughtPackageSignal;
import rotmg.packages.control.BuyPackageCommand;
import rotmg.packages.control.BuyPackageSignal;
import rotmg.packages.control.BuyPackageSuccessfulCommand;
import rotmg.packages.control.BuyPackageSuccessfulSignal;
import rotmg.packages.control.InitPackagesCommand;
import rotmg.packages.control.InitPackagesSignal;
import rotmg.packages.control.IsPackageAffordableGuard;
import rotmg.packages.control.OpenPackageCommand;
import rotmg.packages.control.OpenPackageSignal;
import rotmg.packages.control.PackageAvailableSignal;
import rotmg.packages.services.GetPackagesTask;
import rotmg.packages.services.PackageModel;
import rotmg.packages.view.PackageButton;
import rotmg.packages.view.PackageButtonMediator;
import rotmg.packages.view.PackageInfoDialog;
import rotmg.packages.view.PackageInfoMediator;
import rotmg.packages.view.PackageOfferDialog;
import rotmg.packages.view.PackageOfferDialogMediator;
import rotmg.startup.control.StartupSequence;

import org.swiftsuspenders.Injector;

import robotlegs.bender.extensions.mediatorMap.api.IMediatorMap;
import robotlegs.bender.extensions.signalCommandMap.api.ISignalCommandMap;
import robotlegs.bender.framework.api.IConfig;

public class PackageConfig implements IConfig {

    [Inject]
    public var injector:Injector;
    [Inject]
    public var mediatorMap:IMediatorMap;
    [Inject]
    public var commandMap:ISignalCommandMap;
    [Inject]
    public var sequence:StartupSequence;


    public function configure():void {
        this.injector.map(PackageModel).asSingleton();
        this.injector.map(PackageAvailableSignal).asSingleton();
        this.injector.map(GetPackagesTask);
        this.mediatorMap.map(PackageButton).toMediator(PackageButtonMediator);
        this.mediatorMap.map(PackageOfferDialog).toMediator(PackageOfferDialogMediator);
        this.mediatorMap.map(PackageInfoDialog).toMediator(PackageInfoMediator);
        this.mediatorMap.map(Resizable).toMediator(ResizableMediator);
        this.commandMap.map(BuyPackageSignal).toCommand(BuyPackageCommand).withGuards(IsAccountRegisteredToBuyPackageGuard, IsPackageAffordableGuard);
        this.commandMap.map(AlreadyBoughtPackageSignal).toCommand(AlreadyBoughtPackageCommand);
        this.commandMap.map(BuyPackageSuccessfulSignal).toCommand(BuyPackageSuccessfulCommand);
        this.commandMap.map(InitPackagesSignal).toCommand(InitPackagesCommand);
        this.commandMap.map(OpenPackageSignal).toCommand(OpenPackageCommand);
        this.sequence.addTask(GetPackagesTask);
    }


}
}
