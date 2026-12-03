using System;
using System.Collections.Generic;
using System.Reflection;
using common.resources;
using wServer.logic.alloy;
using wServer.logic.alloy.Library;
using wServer.logic.loot;

namespace wServer.logic
{
    public partial class BehaviorDb
    {
        // Registers every [CharacterBehavior] root state from the alloy behavior library.
        // Runs inside the BehaviorDb constructor (InitDb must be set: NR behaviors resolve object
        // types while they are constructed). Behaviors defined natively in NR-CORE take priority.
        private void LoadAlloyBehaviors()
        {
            var data = Manager.Resources.GameData;
            int loaded = 0, missing = 0, duplicate = 0, failed = 0;

            foreach (var prop in typeof(BehaviorLib).GetProperties(BindingFlags.Public | BindingFlags.Static))
            {
                var attr = prop.GetCustomAttribute<CharacterBehaviorAttribute>();
                if (attr == null)
                    continue;

                ushort type;
                if (!data.IdToObjectType.TryGetValue(attr.ObjectId, out type))
                {
                    missing++;
                    Log.Debug($"[alloy] Skipping '{attr.ObjectId}': not in this server's game XML.");
                    continue;
                }
                if (Definitions.ContainsKey(type))
                {
                    duplicate++;
                    Log.Debug($"[alloy] Skipping '{attr.ObjectId}': it already has a behavior.");
                    continue;
                }

                try
                {
                    var root = (State)prop.GetValue(null);
                    var states = new Dictionary<string, State>();
                    root.Resolve(states);
                    root.ResolveChildren(states);
                    ObjectDesc desc;
                    if (data.ObjectDescs.TryGetValue(type, out desc))
                        SetupAlloy(root, desc);
                    Definitions.Add(type, new Tuple<State, Loot>(root, null));
                    loaded++;
                }
                catch (Exception e)
                {
                    failed++;
                    var inner = (e as TargetInvocationException)?.InnerException ?? e;
                    Log.Warn($"[alloy] Failed to load behavior for '{attr.ObjectId}': {inner.Message}");
                }
            }

            Log.Info($"[alloy] Behavior library: {loaded} loaded, {missing} skipped (object not in game XML), " +
                     $"{duplicate} skipped (already defined), {failed} failed.");
        }

        private static void SetupAlloy(State state, ObjectDesc desc)
        {
            foreach (var b in state.Behaviors)
                SetupAlloy(b, desc);
            foreach (var s in state.States)
                SetupAlloy(s, desc);
        }

        private static void SetupAlloy(Behavior behavior, ObjectDesc desc)
        {
            (behavior as IAlloySetup)?.Setup(desc);
            var composite = behavior as IAlloyComposite;
            if (composite != null)
                foreach (var child in composite.Children)
                    SetupAlloy(child, desc);
        }
    }
}
