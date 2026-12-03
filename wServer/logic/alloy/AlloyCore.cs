// Compatibility layer that lets behavior libraries written for alloy-server
// (https://github.com/Zolmex/alloy-server, MIT License, Copyright (c) 2025 Zolmex)
// run on NR-CORE's behavior engine. The library files in logic/alloy/Library are
// kept close to the originals; the classes here reproduce alloy's public API
// (type names, constructor signatures, parameter names) on top of NR-CORE.
//
// Unit notes:
//  * alloy speeds are tiles/second. NR-CORE movement behaviors take a "speed"
//    that is converted with Entity.GetSpeed: tiles/s = 5.55 * speed + 0.74.
//    Alloy.ToNrSpeed converts the other way when an NR behavior is wrapped.
//  * Angles are degrees and times are milliseconds in both code bases.

using System;
using System.Collections.Generic;
using System.Linq;
using common.resources;
using log4net;
using wServer.realm;
using wServer.realm.entities;
using NrEffect = common.resources.ConditionEffectIndex;

namespace wServer.logic.alloy
{
    [AttributeUsage(AttributeTargets.Property)]
    public class CharacterBehaviorAttribute : Attribute
    {
        public CharacterBehaviorAttribute(string objectId) { ObjectId = objectId; }
        public string ObjectId { get; }
    }

    public enum TransitionType { Random, Random7Bag, Sequential }

    public enum TargetType
    {
        ClosestPlayer,
        FixedAngle,
        RandomPlayerPerBehavior,
        RandomPlayerPerCycle,
        FarthestPlayer,
        Player,
        Entity
    }

    public enum Ease { None, InSine, OutSine, InCubic, OutCubic, InOutBounce }

    // alloy's condition effect names. Mapped onto NR-CORE's enum by name in Alloy.ToNr.
    public enum ConditionEffectIndex
    {
        Nothing, Dead, Quiet, Weak, Slowed, Sick, Dazed, Stunned, Blind, Hallucinating, Drunk, Confused,
        StunImmune, Invisible, Paralyzed, Speedy, Bleeding, ArmorBrokenImmune, Healing, Damaging, Berserk,
        Paused, Stasis, StasisImmune, Invincible, Invulnerable, Armored, ArmorBroken, Hexed, NinjaSpeedy,
        Unstable, Darkness, SlowedImmune, DazedImmune, ParalyzedImmune, Petrify, PetrifiedImmune,
        PetEffectIcon, Curse, CurseImmune, HpBoost, MpBoost, AttBoost, DefBoost, SpdBoost, VitBoost,
        WisBoost, DexBoost, Silenced, Exposed, Energized, HpDebuff, MpDebuff, AttDebuff, DefDebuff,
        SpdDebuff, VitDebuff, WisDebuff, DexDebuff, Inspired
    }

    // Implemented by scripts that need the owner's object descriptor (e.g. Shoot resolving projectiles).
    internal interface IAlloySetup
    {
        void Setup(ObjectDesc desc);
    }

    // Mirrors alloy's BehaviorTickState so composite scripts (Sequence) behave the same.
    public enum BehaviorTickState
    {
        BehaviorFailed,
        BehaviorActive,
        BehaviorActivate,
        BehaviorDeactivate,
        OnCooldown
    }

    /// <summary>
    /// Base for alloy scripts. Per-host data lives in host.StateStorage keyed by the script,
    /// so composite scripts (Timed, Duration, Sequence) can drive children directly.
    /// </summary>
    public abstract class BehaviorScript : Behavior
    {
        public virtual void Start(Entity host, RealmTime time) { }
        public virtual BehaviorTickState Run(Entity host, RealmTime time) => BehaviorTickState.BehaviorActive;
        public virtual void End(Entity host, RealmTime time) { }

        protected T Info<T>(Entity host) where T : class, new()
        {
            object o;
            if (host.StateStorage.TryGetValue(this, out o) && o is T t)
                return t;
            t = new T();
            host.StateStorage[this] = t;
            return t;
        }

        protected sealed override void OnStateEntry(Entity host, RealmTime time, ref object state)
        {
            Start(host, time);
            host.StateStorage.TryGetValue(this, out state);
        }

        protected sealed override void TickCore(Entity host, RealmTime time, ref object state)
        {
            Run(host, time);
            host.StateStorage.TryGetValue(this, out state);
        }

        protected sealed override void OnStateExit(Entity host, RealmTime time, ref object state)
        {
            End(host, time);
            host.StateStorage.TryGetValue(this, out state);
        }
    }

    /// <summary>
    /// Wraps an existing NR-CORE behavior so it can be used where alloy expects a script.
    /// </summary>
    public abstract class WrappedScript : BehaviorScript
    {
        private Behavior _inner;

        protected void Wrap(Behavior inner) { _inner = inner; }

        public override void Start(Entity host, RealmTime time) => _inner?.OnStateEntry(host, time);

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            _inner?.Tick(host, time);
            return BehaviorTickState.BehaviorActive;
        }

        public override void End(Entity host, RealmTime time) => _inner?.OnStateExit(host, time);

        protected internal override void Resolve(State parent) => _inner?.Resolve(parent);
    }

    /// <summary>Base for alloy transitions, including alloy's multi-target selection modes.</summary>
    public abstract class BehaviorTransition : Transition
    {
        private readonly TransitionType _type;

        private class BagInfo
        {
            public readonly List<int> Used = new List<int>();
        }

        protected BehaviorTransition(TransitionType type, params string[] targetStates)
            : base(targetStates)
        {
            _type = type;
        }

        protected abstract bool Check(Entity host, RealmTime time, ref object state);

        protected sealed override bool TickCore(Entity host, RealmTime time, ref object state)
        {
            if (!Check(host, time, ref state))
                return false;
            SelectedState = PickTarget(host);
            return true;
        }

        private int PickTarget(Entity host)
        {
            var n = TargetStates.Length;
            if (n <= 1)
                return 0;
            if (_type == TransitionType.Random)
                return Random.Next(n);

            // Random7Bag / Sequential keep their history per host.
            var key = new BagKey(this);
            object o;
            if (!host.StateStorage.TryGetValue(key, out o) || !(o is BagInfo))
                host.StateStorage[key] = o = new BagInfo();
            var bag = (BagInfo)o;
            if (bag.Used.Count >= n)
                bag.Used.Clear();
            int pick;
            if (_type == TransitionType.Sequential)
                pick = bag.Used.Count;
            else
            {
                var free = Enumerable.Range(0, n).Except(bag.Used).ToList();
                pick = free[Random.Next(free.Count)];
            }
            bag.Used.Add(pick);
            return pick;
        }

        private sealed class BagKey
        {
            private readonly BehaviorTransition _owner;
            public BagKey(BehaviorTransition owner) { _owner = owner; }
            public override bool Equals(object obj) => obj is BagKey k && k._owner == _owner;
            public override int GetHashCode() => _owner.GetHashCode() ^ 0x5A5A;
        }
    }

    internal static class Alloy
    {
        public static readonly ILog Log = LogManager.GetLogger("AlloyBehaviors");
        private static readonly HashSet<string> Warned = new HashSet<string>();

        public static void WarnOnce(string key, string message)
        {
            lock (Warned)
                if (!Warned.Add(key))
                    return;
            Log.Warn(message);
        }

        // alloy tiles/second -> NR-CORE speed value (see file header).
        public static double ToNrSpeed(float tilesPerSecond) => Math.Max(0, (tilesPerSecond - 0.74) / 5.55);

        // Movement in tiles for this tick, honouring Slowed like Entity.GetSpeed does.
        public static float Step(Entity host, float tilesPerSecond, RealmTime time)
        {
            var spd = host.HasConditionEffect(ConditionEffects.Slowed) ? tilesPerSecond / 2 : tilesPerSecond;
            return spd * time.ElaspedMsDelta / 1000f;
        }

        public static bool CanMove(Entity host) =>
            !host.HasConditionEffect(ConditionEffects.Paralyzed) &&
            !host.HasConditionEffect(ConditionEffects.Stasis);

        public static NrEffect? ToNr(ConditionEffectIndex effect)
        {
            switch (effect)
            {
                case ConditionEffectIndex.ParalyzedImmune: return NrEffect.ParalyzeImmune;
                case ConditionEffectIndex.PetrifiedImmune: return NrEffect.PetrifyImmune;
                case ConditionEffectIndex.ArmorBrokenImmune: return NrEffect.ArmorBreakImmune;
                case ConditionEffectIndex.HpBoost: return NrEffect.HPBoost;
                case ConditionEffectIndex.MpBoost: return NrEffect.MPBoost;
                case ConditionEffectIndex.Silenced: return NrEffect.Quiet; // closest NR-CORE equivalent
            }
            NrEffect nr;
            if (Enum.TryParse(effect.ToString(), out nr))
                return nr;
            WarnOnce("effect:" + effect, $"Condition effect {effect} has no NR-CORE equivalent; ignoring it.");
            return null;
        }

        public static XmlData Data(Entity host) => host.Manager.Resources.GameData;

        // True when the object id exists in this server's game XML. Only valid while behaviors load.
        // NR-CORE behaviors substitute "Pirate" for unknown ids, so wrappers check first and disable
        // themselves instead (alloy ships a few helper objects that NR-CORE's XML doesn't have).
        public static bool Known(string id, string usedBy)
        {
            if (id == null || BehaviorDb.InitDb == null ||
                BehaviorDb.InitGameData.IdToObjectType.ContainsKey(id))
                return true;
            WarnOnce($"unknown:{usedBy}:{id}", $"{usedBy}: object '{id}' is not in the game XML; that behavior is disabled.");
            return false;
        }

        public static ushort? TypeOf(Entity host, string id)
        {
            ushort t;
            return Data(host).IdToObjectType.TryGetValue(id, out t) ? t : (ushort?)null;
        }

        public static Entity FindTarget(Entity host, TargetType targetType, float acquireRange, string target)
        {
            switch (targetType)
            {
                case TargetType.RandomPlayerPerBehavior:
                case TargetType.RandomPlayerPerCycle:
                    var players = host.GetNearestEntities(acquireRange, null).ToList();
                    return players.Count == 0 ? null : players[Behaviour.Rand.Next(players.Count)];
                case TargetType.FarthestPlayer:
                    return host.GetNearestEntities(acquireRange, null)
                        .OrderByDescending(e => e.DistSqr(host)).FirstOrDefault();
                case TargetType.Entity:
                    if (target == null || target == "player")
                        return host.GetNearestEntity(acquireRange, null);
                    return host.GetNearestEntityByName(acquireRange, target);
                default:
                    if (host.AttackTarget != null && host.AttackTarget.Owner == host.Owner &&
                        host.AttackTarget.DistSqr(host) <= acquireRange * acquireRange)
                        return host.AttackTarget;
                    return host.GetNearestEntity(acquireRange, null);
            }
        }

        // "player" (alloy's default) means players; anything else is an object id.
        public static IEnumerable<Entity> EntitiesNamed(Entity host, string target, float radius)
        {
            if (target == null || target.Equals("player", StringComparison.OrdinalIgnoreCase))
                return host.GetNearestEntities(radius, null);
            return host.GetNearestEntitiesByName(radius, target);
        }

        public static Entity Spawn(Entity host, string id, float x, float y)
        {
            if (TypeOf(host, id) == null)
            {
                WarnOnce("spawn:" + id, $"Object '{id}' not found in game data; cannot spawn it.");
                return null;
            }
            var entity = Entity.Resolve(host.Manager, id);
            entity.Move(x, y);
            var enemyHost = host as Enemy;
            var enemyEntity = entity as Enemy;
            if (enemyHost != null && enemyEntity != null)
            {
                enemyEntity.Terrain = enemyHost.Terrain;
                enemyEntity.ParentEntity = enemyHost;
                if (enemyHost.Spawned)
                    enemyEntity.Spawned = true;
            }
            host.Owner.EnterWorld(entity);
            return entity;
        }

        public static void Kill(Entity host, RealmTime time)
        {
            if (host.Owner == null)
                return;
            var enemy = host as Enemy;
            if (enemy != null)
                enemy.Death(time);
            else
                host.Owner.LeaveWorld(host);
        }
    }

    internal static class Behaviour
    {
        [ThreadStatic] private static Random _rand;
        public static Random Rand => _rand ?? (_rand = new Random());
    }
}

// The library uses tuple syntax for projectile effects, e.g. effects: (ConditionEffectIndex.Slowed, 3000).
// .NET Framework 4.6 has no System.ValueTuple, so provide the minimal type the compiler needs.
namespace System
{
    public struct ValueTuple<T1, T2>
    {
        public T1 Item1;
        public T2 Item2;

        public ValueTuple(T1 item1, T2 item2)
        {
            Item1 = item1;
            Item2 = item2;
        }
    }
}
