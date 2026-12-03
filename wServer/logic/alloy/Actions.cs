// alloy-server behavior actions re-implemented (or mapped) on NR-CORE.
// Constructor signatures and parameter names match alloy so its behavior library compiles unchanged.

using System;
using System.Collections.Generic;
using System.Linq;
using System.Xml.Linq;
using common;
using common.resources;
using Mono.Game;
using wServer.networking.packets.outgoing;
using wServer.realm;
using wServer.realm.entities;
using wServer.realm.setpieces;
using wServer.realm.terrain;
using NR = wServer.logic.behaviors;
using NrLoot = wServer.logic.loot;

namespace wServer.logic.alloy
{
    internal interface IAlloyComposite
    {
        IEnumerable<BehaviorScript> Children { get; }
    }

    #region Shooting

    public class Shoot : BehaviorScript, IAlloySetup
    {
        private class ShootInfo
        {
            public int CooldownLeft;
            public float AngleOffset;
        }

        private float _maxRadius;
        private int _count;
        private float _shootAngle;
        private int _propsId = -1;
        private string _projName;
        private float _fixedAngle;
        private float _rotateAngle;
        private float _angleOffset;
        private float _predictive;
        private int _cooldownOffset;
        private int _cooldownMs;
        private TargetType _targetType;
        private int _minDamage = -1;
        private int _maxDamage = -1;
        private float _xOffset;
        private float _yOffset;
        private int _index = -1;

        public Shoot(float maxRadius, byte count = 1, float shootAngle = 0f, byte projectilePropsId = 0,
            float fixedAngle = 0f, float rotateAngle = 0f, float angleOffset = 0f,
            float predictive = 0f, int coolDownOffset = 0, int cooldownMS = 0, bool targeted = false,
            float xOffset = 0f, float yOffset = 0f, float minRadius = 0)
        {
            Init(maxRadius, count, shootAngle, fixedAngle, rotateAngle, angleOffset, predictive, coolDownOffset,
                cooldownMS, targeted ? TargetType.ClosestPlayer : TargetType.FixedAngle, xOffset, yOffset);
            _propsId = projectilePropsId;
        }

        public Shoot(float maxRadius, ProjectilePathSegment path, byte count = 1, float shootAngle = 0f,
            ushort projType = 0, float fixedAngle = 0f, float rotateAngle = 0f, float angleOffset = 0f,
            float predictive = 0f, int coolDownOffset = 0, int cooldownMS = 0, bool targeted = false,
            string projName = "",
            int lifetimeMs = 1000, int minDamage = -1, int maxDamage = -1, int damage = -1, float xOffset = 0f,
            float yOffset = 0f, int size = 100, bool multiHit = false, bool passesCover = false, bool armorPiercing = false,
            float minRadius = 0,
            params (ConditionEffectIndex, int)[] effects)
        {
            Init(maxRadius, count, shootAngle, fixedAngle, rotateAngle, angleOffset, predictive, coolDownOffset,
                cooldownMS, targeted ? TargetType.ClosestPlayer : TargetType.FixedAngle, xOffset, yOffset);
            InitCustom(projName, minDamage, maxDamage, damage);
        }

        public Shoot(float maxRadius, ProjectilePath path, byte count = 1, float shootAngle = 0f,
            ushort projType = 0, float fixedAngle = 0f, float rotateAngle = 0f, float angleOffset = 0f,
            float predictive = 0f, int coolDownOffset = 0, int cooldownMS = 0, bool targeted = false,
            string projName = "", int minDamage = -1, int maxDamage = -1, int damage = -1, float xOffset = 0f,
            float yOffset = 0f, int size = 100, bool multiHit = false, bool passesCover = false, bool armorPiercing = false,
            float minRadius = 0,
            params (ConditionEffectIndex, int)[] effects)
        {
            Init(maxRadius, count, shootAngle, fixedAngle, rotateAngle, angleOffset, predictive, coolDownOffset,
                cooldownMS, targeted ? TargetType.ClosestPlayer : TargetType.FixedAngle, xOffset, yOffset);
            InitCustom(projName, minDamage, maxDamage, damage);
        }

        public Shoot(float maxRadius, ProjectilePathSegment path, byte count = 1, float shootAngle = 0f,
            ushort projType = 0, float fixedAngle = 0f, float rotateAngle = 0f, float angleOffset = 0f,
            float predictive = 0f, int coolDownOffset = 0, int cooldownMS = 0,
            TargetType targetType = TargetType.ClosestPlayer, string projName = "",
            int lifetimeMs = 1000, int minDamage = -1, int maxDamage = -1, int damage = -1, float xOffset = 0f,
            float yOffset = 0f, int size = 100, bool multiHit = false, bool passesCover = false, bool armorPiercing = false,
            float minRadius = 0,
            params (ConditionEffectIndex, int)[] effects)
        {
            Init(maxRadius, count, shootAngle, fixedAngle, rotateAngle, angleOffset, predictive, coolDownOffset,
                cooldownMS, targetType, xOffset, yOffset);
            InitCustom(projName, minDamage, maxDamage, damage);
        }

        private void Init(float maxRadius, byte count, float shootAngle, float fixedAngle, float rotateAngle,
            float angleOffset, float predictive, int coolDownOffset, int cooldownMS, TargetType targetType,
            float xOffset, float yOffset)
        {
            const float deg = (float)(Math.PI / 180);
            _maxRadius = maxRadius;
            _count = Math.Max((int)count, 1);
            _shootAngle = shootAngle * deg;
            _fixedAngle = fixedAngle * deg;
            _rotateAngle = rotateAngle * deg;
            _angleOffset = angleOffset * deg;
            _predictive = predictive;
            _cooldownOffset = coolDownOffset;
            _cooldownMs = cooldownMS;
            _targetType = targetType;
            _xOffset = xOffset;
            _yOffset = yOffset;
        }

        private void InitCustom(string projName, int minDamage, int maxDamage, int damage)
        {
            _projName = string.IsNullOrEmpty(projName) ? null : projName;
            if (damage != -1)
                minDamage = maxDamage = damage;
            _minDamage = minDamage;
            _maxDamage = maxDamage;
        }

        void IAlloySetup.Setup(ObjectDesc desc)
        {
            var projs = desc.Projectiles ?? new ProjectileDesc[0];
            if (_projName != null)
            {
                // alloy defines this projectile inline; reuse the enemy's XML projectile of the same name.
                _index = Array.FindIndex(projs, p => p.ObjectId == _projName);
                if (_index < 0 && projs.Length > 0)
                {
                    Alloy.WarnOnce($"proj:{desc.ObjectId}:{_projName}",
                        $"'{desc.ObjectId}' has no XML projectile '{_projName}'; using its projectile 0 instead.");
                    _index = 0;
                }
            }
            else
            {
                _index = Array.FindIndex(projs, p => p.BulletType == _propsId);
                if (_index < 0 && _propsId < projs.Length)
                    _index = _propsId;
            }

            if (_index < 0)
                Alloy.WarnOnce($"noproj:{desc.ObjectId}:{_projName ?? _propsId.ToString()}",
                    $"'{desc.ObjectId}' has no projectile '{_projName ?? _propsId.ToString()}' in its XML; that Shoot is disabled.");
        }

        public override void Start(Entity host, RealmTime time)
        {
            var info = Info<ShootInfo>(host);
            info.CooldownLeft = _cooldownOffset;
            info.AngleOffset = 0;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<ShootInfo>(host);
            if (_index < 0 || host.Owner == null)
                return BehaviorTickState.BehaviorFailed;

            if (info.CooldownLeft > 0)
            {
                info.CooldownLeft -= time.ElaspedMsDelta;
                if (info.CooldownLeft > 0)
                    return BehaviorTickState.OnCooldown;
            }

            if (host.HasConditionEffect(ConditionEffects.Stunned))
                return BehaviorTickState.BehaviorFailed;

            var count = _count;
            if (host.HasConditionEffect(ConditionEffects.Dazed))
                count = (int)Math.Ceiling(count / 2.0);

            var startAngle = _fixedAngle;
            if (_targetType != TargetType.FixedAngle)
            {
                var target = Alloy.FindTarget(host, _targetType, _maxRadius, null);
                if (target == null)
                    return BehaviorTickState.BehaviorFailed;

                startAngle = _predictive > 0 ? Predict(host, target)
                    : (float)Math.Atan2(target.Y - host.Y, target.X - host.X);
                startAngle -= (count / 2f - 0.5f) * _shootAngle;
            }

            startAngle += _angleOffset;
            if (_rotateAngle != 0)
            {
                startAngle += info.AngleOffset;
                info.AngleOffset += _rotateAngle;
            }

            var desc = host.ObjectDesc.Projectiles[_index];
            int dmg;
            if (_minDamage >= 0 && _maxDamage >= 0)
                dmg = Behaviour.Rand.Next(Math.Min(_minDamage, _maxDamage), Math.Max(_minDamage, _maxDamage) + 1);
            else
                dmg = Behaviour.Rand.Next(desc.MinDamage, desc.MaxDamage);

            var pos = new Position { X = host.X + _xOffset, Y = host.Y + _yOffset };
            byte prjId = 0;
            for (var i = 0; i < count; i++)
            {
                var prj = host.CreateProjectile(desc, host.ObjectType, dmg, time.TotalElapsedMs,
                    pos, startAngle + _shootAngle * i);
                host.Owner.EnterWorld(prj);
                if (i == 0)
                    prjId = prj.ProjectileId;
            }

            var pkt = new EnemyShoot
            {
                BulletId = prjId,
                OwnerId = host.Id,
                StartingPos = pos,
                Angle = startAngle,
                Damage = (short)dmg,
                BulletType = (byte)desc.BulletType,
                AngleInc = _shootAngle,
                NumShots = (byte)count
            };
            foreach (var plr in host.Owner.Players.Values.Where(p => p.DistSqr(host) < Player.RadiusSqr))
                plr.Client.SendPacket(pkt);

            info.CooldownLeft = _cooldownMs;
            return BehaviorTickState.BehaviorActive;
        }

        private static float Predict(Entity host, Entity target)
        {
            const int predictTicks = 10; // same constant alloy uses
            var history = target.TryGetHistory(1);
            if (history == null)
                return (float)Math.Atan2(target.Y - host.Y, target.X - host.X);
            var tx = target.X + predictTicks * (target.X - history.Value.X);
            var ty = target.Y + predictTicks * (target.Y - history.Value.Y);
            return (float)Math.Atan2(ty - host.Y, tx - host.X);
        }
    }

    public class AOE : WrappedScript
    {
        public AOE(float radius, int damage, int cooldownMs, float range = 12f, int cooldownOffset = 0,
            int color = 0xFF0000, TargetType targetType = TargetType.ClosestPlayer,
            float fixedAngle = 0, float angleOffset = 0, int activateCount = 1, int throwTime = 1500,
            int damageCooldown = 1000, int damageColor = 0xFF0000, float rotateAngle = 0f,
            (ConditionEffectIndex, int)[] effects = null)
        {
            common.resources.ConditionEffectIndex effect = 0;
            var duration = 0;
            if (effects != null && effects.Length > 0)
            {
                var nr = Alloy.ToNr(effects[0].Item1);
                if (nr != null)
                {
                    effect = nr.Value;
                    duration = effects[0].Item2;
                }
            }
            Wrap(new NR.Grenade(radius, damage, range,
                targetType == TargetType.FixedAngle ? (double?)(fixedAngle + angleOffset) : null,
                cooldownMs, effect, duration, 0xFF000000u | (uint)color));
        }
    }

    #endregion

    #region Movement

    public class Follow : BehaviorScript
    {
        private class FollowInfo
        {
            public int Timer;
            public Entity Target;
        }

        private readonly float _speed;
        private readonly float _distSqr;
        private readonly float _acquireRange;
        private readonly int _cooldownMs;
        private readonly int _cooldownOffsetMs;
        private readonly int _followTimeMs;
        private readonly TargetType _targetType;
        private readonly string _target;
        private readonly bool _away;

        public Follow(float speed = 1f, float distFromTarget = 2f, float acquireRange = 10f, int cooldownMS = 1000,
            int cooldownOffsetMS = 0, int followTimeMS = 1000, TargetType targetType = TargetType.ClosestPlayer,
            string target = "player")
            : this(false, speed, distFromTarget, acquireRange, cooldownMS, cooldownOffsetMS, followTimeMS, targetType, target)
        {
        }

        internal Follow(bool away, float speed, float distFromTarget, float acquireRange, int cooldownMS,
            int cooldownOffsetMS, int followTimeMS, TargetType targetType, string target)
        {
            _away = away;
            _speed = speed;
            _distSqr = distFromTarget * distFromTarget;
            _acquireRange = acquireRange;
            _cooldownMs = cooldownMS;
            _cooldownOffsetMs = cooldownOffsetMS;
            _followTimeMs = followTimeMS;
            _targetType = targetType;
            _target = target;
        }

        public override void Start(Entity host, RealmTime time)
        {
            var info = Info<FollowInfo>(host);
            info.Timer = _cooldownOffsetMs == 0 ? _cooldownMs : _cooldownOffsetMs;
            info.Target = null;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<FollowInfo>(host);
            if (_cooldownMs >= 0)
            {
                info.Timer -= time.ElaspedMsDelta;
                if (info.Timer <= 0)
                {
                    info.Target = Alloy.FindTarget(host, _targetType, _acquireRange, _target);
                    info.Timer = info.Target != null ? _followTimeMs : _cooldownMs;
                    if (info.Target == null)
                        return BehaviorTickState.BehaviorDeactivate;
                }
            }

            var t = info.Target;
            if (t == null)
                return BehaviorTickState.OnCooldown;
            if (t.Owner != host.Owner)
            {
                info.Target = Alloy.FindTarget(host, _targetType, _acquireRange, _target);
                return BehaviorTickState.BehaviorFailed;
            }
            if (!Alloy.CanMove(host))
                return BehaviorTickState.BehaviorFailed;

            var distSqr = (float)host.DistSqr(t);
            if (distSqr == 0f || (_away ? distSqr > _distSqr : distSqr < _distSqr))
                return BehaviorTickState.BehaviorFailed;

            var angle = Math.Atan2(t.Y - host.Y, t.X - host.X);
            var step = Alloy.Step(host, _speed, time) * (_away ? -1 : 1);
            host.ValidateAndMove(host.X + (float)Math.Cos(angle) * step, host.Y + (float)Math.Sin(angle) * step);
            return BehaviorTickState.BehaviorActive;
        }
    }

    public class StayAwayFrom : Follow
    {
        public StayAwayFrom(float speed = 1f, float distFromTarget = 2f, float acquireRange = 10f, int cooldownMS = 1000,
            int cooldownOffsetMS = 0, int followTimeMS = 1000, TargetType targetType = TargetType.ClosestPlayer,
            string target = "player")
            : base(true, speed, distFromTarget, acquireRange, cooldownMS, cooldownOffsetMS, followTimeMS, targetType, target)
        {
        }
    }

    public class Wander : BehaviorScript
    {
        private class WanderInfo
        {
            public float InitialX, InitialY;
            public float Angle;
            public int Timer;
            public bool Wandering;
        }

        private readonly float _speed;
        private readonly float _distance;
        private readonly float _distanceFromSpawn;
        private readonly int _cooldownMs;
        private readonly int _moveTimeMs;

        public Wander(float speed = 1f, float distance = 1f, float distanceFromSpawn = 5f, int cooldownMs = 0,
            Ease ease = Ease.None)
        {
            _speed = speed;
            _distance = distance;
            _distanceFromSpawn = distanceFromSpawn;
            _cooldownMs = cooldownMs;
            _moveTimeMs = speed > 0 ? (int)(distance / speed * 1000) : 0;
        }

        public override void Start(Entity host, RealmTime time)
        {
            var info = Info<WanderInfo>(host);
            info.InitialX = host.X;
            info.InitialY = host.Y;
            info.Timer = _cooldownMs;
            info.Wandering = false;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<WanderInfo>(host);
            if (!Alloy.CanMove(host) || _moveTimeMs <= 0)
                return BehaviorTickState.BehaviorFailed;

            if (!info.Wandering)
            {
                if (info.Timer > 0)
                {
                    info.Timer -= time.ElaspedMsDelta;
                    if (info.Timer > 0)
                        return BehaviorTickState.OnCooldown;
                }

                // Pick a direction; head back toward the start point once we've drifted too far.
                var dx = host.X - info.InitialX;
                var dy = host.Y - info.InitialY;
                if (_distanceFromSpawn > 0 && dx * dx + dy * dy > _distanceFromSpawn * _distanceFromSpawn)
                    info.Angle = (float)(Math.Atan2(-dy, -dx) + (Behaviour.Rand.NextDouble() - 0.5) * Math.PI / 2);
                else
                    info.Angle = (float)(Behaviour.Rand.NextDouble() * Math.PI * 2);
                info.Timer = _moveTimeMs;
                info.Wandering = true;
            }

            var step = Alloy.Step(host, _speed, time);
            host.ValidateAndMove(host.X + (float)Math.Cos(info.Angle) * step, host.Y + (float)Math.Sin(info.Angle) * step);

            info.Timer -= time.ElaspedMsDelta;
            if (info.Timer <= 0)
            {
                info.Wandering = false;
                info.Timer = _cooldownMs;
                return BehaviorTickState.BehaviorDeactivate;
            }
            return BehaviorTickState.BehaviorActive;
        }
    }

    public class MoveTo : BehaviorScript
    {
        private class MoveToInfo
        {
            public float StartX, StartY;
        }

        private readonly float _x;
        private readonly float _y;
        private readonly float _tilesPerSecond;
        private readonly bool _relative;

        public MoveTo(float x = 0, float y = 0, float tilesPerSecond = 1f, bool relative = false)
        {
            _x = x;
            _y = y;
            _tilesPerSecond = tilesPerSecond;
            _relative = relative;
        }

        public override void Start(Entity host, RealmTime time)
        {
            var info = Info<MoveToInfo>(host);
            info.StartX = host.X;
            info.StartY = host.Y;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<MoveToInfo>(host);
            if (!Alloy.CanMove(host))
                return BehaviorTickState.BehaviorFailed;
            var tx = _relative ? info.StartX + _x : _x;
            var ty = _relative ? info.StartY + _y : _y;
            var path = new Vector2(tx - host.X, ty - host.Y);
            var step = Alloy.Step(host, _tilesPerSecond, time);
            if (path.Length() <= step)
            {
                host.ValidateAndMove(tx, ty);
                return BehaviorTickState.BehaviorActive;
            }
            path.Normalize();
            host.ValidateAndMove(host.X + path.X * step, host.Y + path.Y * step);
            return BehaviorTickState.BehaviorActive;
        }
    }

    public class MoveLine : WrappedScript
    {
        public MoveLine(float speed, float angle = 0, float distance = 0)
        {
            Wrap(new NR.MoveLine(Alloy.ToNrSpeed(speed), angle));
        }
    }

    public class Charge : WrappedScript
    {
        public Charge(float speed = 1, float range = 10, int cooldownMS = 1000)
        {
            Wrap(new NR.Charge(Alloy.ToNrSpeed(speed), range, cooldownMS));
        }
    }

    // alloy's Dash makes timed lunges at a player; NR-CORE's Charge is the closest built-in.
    public class Dash : WrappedScript
    {
        public Dash(float radius = 8f, int numDashes = 1, float dashSpeed = 1f, float dashRange = 4f,
            int cooldownMs = 1000, int cooldownOffsetMs = 0, int cycleCooldownMs = 1000, float angleOffset = 0f,
            int damage = 0, Ease ease = Ease.None, TargetType targetType = TargetType.ClosestPlayer,
            float fixedAngle = 0f, float dashDamageRadius = 0.8f)
        {
            Wrap(new NR.Charge(Alloy.ToNrSpeed(dashSpeed), radius, Math.Max(cooldownMs, cycleCooldownMs)));
        }
    }

    public class Orbit : WrappedScript
    {
        public Orbit(float speed, float radius, float acquireRange = 10, string target = null,
            float speedVariance = 0.0f, float radiusVariance = 0.0f, bool orbitClockwise = false,
            bool targetPlayer = false)
        {
            var entity = targetPlayer || target == null || target == "player" ? null : target;
            if (!Alloy.Known(entity, "Orbit"))
                return;
            Wrap(new NR.Orbit(Alloy.ToNrSpeed(speed), radius, acquireRange, entity,
                speedVariance / 5.55, radiusVariance, orbitClockwise));
        }
    }

    public class Protect : WrappedScript
    {
        public Protect(float speed, string protectee, float acquireRange = 10, float protectionRange = 2,
            float reprotectRange = 1)
        {
            if (!Alloy.Known(protectee, "Protect"))
                return;
            Wrap(new NR.Protect(Alloy.ToNrSpeed(speed), protectee, acquireRange, protectionRange, reprotectRange));
        }
    }

    public class Swirl : WrappedScript
    {
        public Swirl(float speed = 1, float radius = 8, float acquireRange = 10, bool targeted = true)
        {
            Wrap(new NR.Swirl(Alloy.ToNrSpeed(speed), radius, acquireRange, targeted));
        }
    }

    public class Buzz : WrappedScript
    {
        public Buzz(float speed = 2, float distance = 0.5f)
        {
            Wrap(new NR.Buzz(Alloy.ToNrSpeed(speed), distance));
        }
    }

    public class BackAndForth : WrappedScript
    {
        public BackAndForth(float speed, int distance = 5)
        {
            Wrap(new NR.BackAndForth(Alloy.ToNrSpeed(speed), distance));
        }
    }

    public class ReturnToSpawn : WrappedScript
    {
        public ReturnToSpawn(XElement xml)
            : this(float.Parse(xml.Attribute("speed")?.Value ?? "1",
                System.Globalization.CultureInfo.InvariantCulture))
        {
        }

        public ReturnToSpawn(float speed = 1f, float distanceFromSpawn = 0f)
        {
            Wrap(new NR.ReturnToSpawn(Alloy.ToNrSpeed(speed), Math.Max(distanceFromSpawn, 0.5)));
        }
    }

    #endregion

    #region Spawning

    public class Spawn : BehaviorScript
    {
        private class SpawnInfo
        {
            public int Cooldown;
            public int SpawnCount;
        }

        private readonly string _entityName;
        private readonly string _group;
        private readonly float _minX, _maxX, _minY, _maxY;
        private readonly int _cooldownMs;
        private readonly int _cooldownOffsetMs;
        private readonly int _maxSpawnsPerReset;
        private readonly int _minSpawnCount;
        private readonly int _maxSpawnCount;
        private readonly int _maxDensity;
        private readonly float _densityRadius;

        public Spawn(string entityName, float x = 0, float y = 0, int cooldownMs = 1000, int cooldownOffsetMs = 0,
            int maxSpawnsPerReset = int.MaxValue, int minSpawnCount = 1, int maxSpawnCount = 1, string group = null,
            int maxDensity = 0, float densityRadius = 10)
            : this(entityName, x, x, y, y, cooldownMs, cooldownOffsetMs, maxSpawnsPerReset, minSpawnCount,
                maxSpawnCount, group, maxDensity, densityRadius)
        {
        }

        public Spawn(string entityName, float minX, float maxX, float minY, float maxY, int cooldownMs = 1000,
            int cooldownOffsetMs = 0, int maxSpawnsPerReset = int.MaxValue,
            int minSpawnCount = 1, int maxSpawnCount = 1, string group = null, int maxDensity = 0,
            float densityRadius = 10)
        {
            _entityName = entityName;
            _group = group;
            _minX = minX;
            _maxX = maxX;
            _minY = minY;
            _maxY = maxY;
            _cooldownMs = cooldownMs;
            _cooldownOffsetMs = cooldownOffsetMs;
            _maxSpawnsPerReset = maxSpawnsPerReset;
            _minSpawnCount = minSpawnCount;
            _maxSpawnCount = Math.Max(minSpawnCount, maxSpawnCount);
            _maxDensity = maxDensity;
            _densityRadius = densityRadius;
        }

        public override void Start(Entity host, RealmTime time)
        {
            var info = Info<SpawnInfo>(host);
            info.Cooldown = _cooldownOffsetMs;
            info.SpawnCount = 0;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<SpawnInfo>(host);
            if (info.SpawnCount >= _maxSpawnsPerReset)
                return BehaviorTickState.BehaviorFailed;
            if (info.Cooldown > 0)
            {
                info.Cooldown -= time.ElaspedMsDelta;
                if (info.Cooldown > 0)
                    return BehaviorTickState.OnCooldown;
            }

            var rand = Behaviour.Rand;
            var names = Children(host);
            var toSpawn = rand.Next(_minSpawnCount, _maxSpawnCount + 1);
            for (var i = 0; i < toSpawn && info.SpawnCount < _maxSpawnsPerReset; i++)
            {
                var name = names[rand.Next(names.Length)];
                if (_maxDensity != 0 && host.GetNearestEntitiesByName(_densityRadius, name).Count() >= _maxDensity)
                    continue;
                var x = host.X + (float)(rand.NextDouble() * (_maxX - _minX) + _minX);
                var y = host.Y + (float)(rand.NextDouble() * (_maxY - _minY) + _minY);
                Alloy.Spawn(host, name, x, y);
                info.SpawnCount++;
            }

            info.Cooldown = _cooldownMs;
            return BehaviorTickState.BehaviorActive;
        }

        private string[] Children(Entity host)
        {
            if (_group == null)
                return new[] { _entityName };
            var group = Alloy.Data(host).ObjectDescs.Values.Where(d => d.Group == _group).Select(d => d.ObjectId).ToArray();
            return group.Length > 0 ? group : new[] { _entityName };
        }
    }

    public class TossObject : WrappedScript
    {
        public TossObject(string child, float range = 5, float angle = 0,
            int cooldownMS = 1000, int cooldownOffsetMS = 0,
            bool tossInvis = false, float probability = 1, string group = null,
            float minAngle = 0, float maxAngle = 0,
            float minRange = 0, float maxRange = 0,
            float densityRange = 0, int maxDensity = 1,
            TileRegion region = TileRegion.None, float regionRange = 10,
            bool targeted = false)
        {
            if (group == null && !Alloy.Known(child, "TossObject"))
                return;
            var useAngleRange = angle == 0 && minAngle != 0 && maxAngle != 0;
            Wrap(new NR.TossObject(child, range,
                targeted || useAngleRange ? (double?)null : angle,
                cooldownMS, cooldownOffsetMS, tossInvis, probability, group,
                useAngleRange ? (double?)minAngle : null, useAngleRange ? (double?)maxAngle : null,
                minRange != 0 && maxRange != 0 ? (double?)minRange : null,
                minRange != 0 && maxRange != 0 ? (double?)maxRange : null,
                densityRange != 0 && maxDensity != 0 ? (double?)densityRange : null,
                densityRange != 0 && maxDensity != 0 ? (int?)maxDensity : null,
                region, regionRange));
        }
    }

    public class Reproduce : WrappedScript
    {
        public Reproduce(string entityName = null, int cooldownMs = 60000, int maxDensity = 0, float densityRadius = 10)
        {
            if (!Alloy.Known(entityName, "Reproduce"))
                return;
            Wrap(new NR.Reproduce(entityName, densityRadius, maxDensity == 0 ? 5 : maxDensity, cooldownMs));
        }
    }

    public class Transform : WrappedScript
    {
        public Transform(string target)
        {
            if (!Alloy.Known(target, "Transform"))
                return;
            Wrap(new NR.Transform(target));
        }
    }

    #endregion

    #region Effects and state

    public class ConditionEffectBehavior : WrappedScript
    {
        public ConditionEffectBehavior(ConditionEffectIndex effect, int durationMS = -1, bool persist = false)
        {
            var nr = Alloy.ToNr(effect);
            if (nr != null)
                Wrap(new NR.ConditionalEffect(nr.Value, persist, durationMS));
        }
    }

    public class SetAltTexture : WrappedScript
    {
        public SetAltTexture(int minValue, int maxValue = -1, int cooldown = 0, bool loop = false)
        {
            Wrap(new NR.SetAltTexture(minValue, maxValue, cooldown, loop));
        }
    }

    public class Flash : WrappedScript
    {
        public Flash(int color, double flashPeriod, int flashRepeats)
        {
            var argb = (uint)color;
            if ((argb & 0xFF000000) == 0)
                argb |= 0xFF000000;
            Wrap(new NR.Flash(argb, flashPeriod, flashRepeats));
        }
    }

    public class ChangeSize : WrappedScript
    {
        public ChangeSize(int rate, int target)
        {
            Wrap(new NR.ChangeSize(rate, target));
        }
    }

    public class Taunt : WrappedScript
    {
        public Taunt(string text, int coolDownMS = 0, float probability = 1f)
        {
            var lines = text.Split(new[] { "||" }, StringSplitOptions.None);
            Wrap(coolDownMS == 0
                ? new NR.Taunt(probability, lines)
                : new NR.Taunt(probability, new Cooldown(coolDownMS, 0), lines));
        }
    }

    public class Order : WrappedScript
    {
        public Order(float range, string children, string targetState)
        {
            if (!Alloy.Known(children, "Order"))
                return;
            Wrap(new NR.Order(range, children, targetState));
        }
    }

    public class HealGroup : WrappedScript
    {
        public HealGroup(float range, string group, int cooldownMS = 1000, int healAmount = 0)
        {
            Wrap(new NR.HealGroup(range, group, cooldownMS, healAmount == 0 ? (int?)null : healAmount));
        }
    }

    public class HealSelf : BehaviorScript
    {
        private class HealInfo
        {
            public int Cooldown;
        }

        private readonly int _cooldown;
        private readonly int _amount;
        private readonly bool _percentage;
        private readonly int _cooldownOffset;

        public HealSelf(int coolDown = 0, int amount = 0, bool percentage = false, int cooldownOffset = 0)
        {
            _cooldown = coolDown;
            _amount = amount;
            _percentage = percentage;
            _cooldownOffset = cooldownOffset;
        }

        public override void Start(Entity host, RealmTime time)
        {
            Info<HealInfo>(host).Cooldown = _cooldownOffset;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<HealInfo>(host);
            if (info.Cooldown > 0)
            {
                info.Cooldown -= time.ElaspedMsDelta;
                return BehaviorTickState.OnCooldown;
            }
            info.Cooldown = _cooldown;

            var chr = host as Character;
            if (chr == null || chr.HasConditionEffect(ConditionEffects.Sick))
                return BehaviorTickState.BehaviorFailed;

            var amount = _amount == 0 ? chr.MaximumHP
                : _percentage ? chr.MaximumHP * _amount / 100 : _amount;
            var newHp = Math.Min(chr.MaximumHP, chr.HP + amount);
            if (newHp == chr.HP)
                return BehaviorTickState.BehaviorFailed;

            var healed = newHp - chr.HP;
            chr.HP = newHp;
            host.Owner.BroadcastPacketNearby(new ShowEffect
            {
                EffectType = EffectType.Potion,
                TargetObjectId = host.Id,
                Color = new ARGB(0xffffffff)
            }, host, null, PacketPriority.Low);
            host.Owner.BroadcastPacketNearby(new Notification
            {
                ObjectId = host.Id,
                Message = "+" + healed,
                Color = new ARGB(0xff00ff00)
            }, host, null, PacketPriority.Low);
            return BehaviorTickState.BehaviorActive;
        }
    }

    public class Suicide : BehaviorScript
    {
        private class SuicideInfo
        {
            public int TimeLeft;
        }

        private readonly int _delay;

        public Suicide(int delay = 300) { _delay = delay; }

        public override void Start(Entity host, RealmTime time)
        {
            Info<SuicideInfo>(host).TimeLeft = _delay;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<SuicideInfo>(host);
            info.TimeLeft -= time.ElaspedMsDelta;
            if (info.TimeLeft <= 0)
                Alloy.Kill(host, time);
            return BehaviorTickState.BehaviorActive;
        }
    }

    #endregion

    #region Composites

    public class Timed : BehaviorScript, IAlloyComposite
    {
        private class TimedInfo
        {
            public int PeriodLeft;
            public bool Started;
        }

        private readonly int _period;
        private readonly BehaviorScript[] _behaviors;

        public Timed(int period, params BehaviorScript[] behaviors)
        {
            _period = period;
            _behaviors = behaviors;
        }

        public IEnumerable<BehaviorScript> Children => _behaviors;

        public override void Start(Entity host, RealmTime time)
        {
            var info = Info<TimedInfo>(host);
            info.PeriodLeft = _period;
            info.Started = false;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<TimedInfo>(host);
            if (info.PeriodLeft > 0)
            {
                info.PeriodLeft -= time.ElaspedMsDelta;
                return BehaviorTickState.OnCooldown;
            }
            if (!info.Started)
            {
                info.Started = true;
                foreach (var b in _behaviors)
                    b.Start(host, time);
            }
            foreach (var b in _behaviors)
            {
                if (host.Owner == null) break;
                b.Run(host, time);
            }
            return BehaviorTickState.BehaviorActive;
        }

        public override void End(Entity host, RealmTime time)
        {
            if (Info<TimedInfo>(host).Started)
                foreach (var b in _behaviors)
                    b.End(host, time);
        }

        protected internal override void Resolve(State parent)
        {
            foreach (var b in _behaviors)
                b.Resolve(parent);
        }
    }

    public class Duration : BehaviorScript, IAlloyComposite
    {
        private class DurationInfo
        {
            public int TimeLeft;
        }

        private readonly BehaviorScript _behavior;
        private readonly int _duration;

        public Duration(BehaviorScript behavior, int duration)
        {
            _behavior = behavior;
            _duration = duration;
        }

        public IEnumerable<BehaviorScript> Children => new[] { _behavior };

        public override void Start(Entity host, RealmTime time)
        {
            Info<DurationInfo>(host).TimeLeft = _duration;
            _behavior.Start(host, time);
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            var info = Info<DurationInfo>(host);
            if (info.TimeLeft <= 0)
                return BehaviorTickState.BehaviorFailed;
            _behavior.Run(host, time);
            info.TimeLeft -= time.ElaspedMsDelta;
            if (info.TimeLeft <= 0)
                _behavior.End(host, time);
            return BehaviorTickState.BehaviorActive;
        }

        public override void End(Entity host, RealmTime time)
        {
            if (Info<DurationInfo>(host).TimeLeft > 0)
                _behavior.End(host, time);
        }

        protected internal override void Resolve(State parent) => _behavior.Resolve(parent);
    }

    public class Sequence : BehaviorScript, IAlloyComposite
    {
        private class SequenceInfo
        {
            public int Index;
        }

        private readonly BehaviorScript[] _behaviors;

        public Sequence(params BehaviorScript[] behaviors) { _behaviors = behaviors; }

        public IEnumerable<BehaviorScript> Children => _behaviors;

        public override void Start(Entity host, RealmTime time)
        {
            Info<SequenceInfo>(host).Index = 0;
            foreach (var b in _behaviors)
                b.Start(host, time);
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            if (_behaviors.Length == 0)
                return BehaviorTickState.BehaviorFailed;
            var info = Info<SequenceInfo>(host);
            var status = _behaviors[info.Index].Run(host, time);
            if (status == BehaviorTickState.BehaviorActive || status == BehaviorTickState.BehaviorFailed)
                info.Index = (info.Index + 1) % _behaviors.Length;
            return BehaviorTickState.BehaviorActive;
        }

        public override void End(Entity host, RealmTime time)
        {
            foreach (var b in _behaviors)
                b.End(host, time);
        }

        protected internal override void Resolve(State parent)
        {
            foreach (var b in _behaviors)
                b.Resolve(parent);
        }
    }

    #endregion

    #region Map changes

    public class ChangeGround : BehaviorScript
    {
        private readonly string[] _groundToChange;
        private readonly string[] _changeTo;
        private readonly int _dist;

        public ChangeGround(string[] groundToChange, string[] changeTo, int dist)
        {
            _groundToChange = groundToChange;
            _changeTo = changeTo;
            _dist = dist;
        }

        public override void Start(Entity host, RealmTime time)
        {
            var data = Alloy.Data(host);
            var targets = _changeTo
                .Select(id => data.IdToTileType.TryGetValue(id, out var t) ? (ushort?)t : null)
                .Where(t => t != null).Select(t => t.Value).ToArray();
            if (targets.Length == 0)
            {
                Alloy.WarnOnce("ground:" + string.Join(",", _changeTo),
                    $"None of the tiles '{string.Join(", ", _changeTo)}' exist; ChangeGround does nothing.");
                return;
            }

            var map = host.Owner.Map;
            var x0 = (int)host.X - _dist / 2;
            var y0 = (int)host.Y - _dist / 2;
            for (var x = 0; x < _dist; x++)
                for (var y = 0; y < _dist; y++)
                {
                    var p = new IntPoint(x0 + x, y0 + y);
                    if (!map.Contains(p))
                        continue;
                    var tile = map[p.X, p.Y];
                    if (_groundToChange != null)
                    {
                        string id;
                        if (!data.TileTypeToId.TryGetValue(tile.TileId, out id) || !_groundToChange.Contains(id))
                            continue;
                    }
                    var newType = targets[Behaviour.Rand.Next(targets.Length)];
                    if (tile.TileId == newType)
                        continue;
                    tile.TileId = newType;
                    tile.UpdateCount++;
                }
        }
    }

    public class OpenGate : BehaviorScript
    {
        private readonly int _xMin, _xMax, _yMin, _yMax;
        private readonly string _target;
        private readonly int _area;

        public OpenGate(int xMin, int xMax, int yMin, int yMax)
        {
            _xMin = xMin;
            _xMax = xMax;
            _yMin = yMin;
            _yMax = yMax;
        }

        public OpenGate(string target, int area = 10)
        {
            _target = target;
            _area = area;
        }

        public override BehaviorTickState Run(Entity host, RealmTime time)
        {
            if (_target != null)
            {
                var type = Alloy.TypeOf(host, _target);
                if (type == null)
                    return BehaviorTickState.BehaviorFailed;
                MapEdit.RemoveObjects(host, (int)host.X - _area, (int)host.X + _area,
                    (int)host.Y - _area, (int)host.Y + _area, type);
            }
            else
                MapEdit.RemoveObjects(host, _xMin, _xMax, _yMin, _yMax, null);
            return BehaviorTickState.BehaviorActive;
        }
    }

    public class RemoveObjectOnDeath : BehaviorScript
    {
        private readonly string _objName;
        private readonly int _range;

        public RemoveObjectOnDeath(string objName, int range)
        {
            _objName = objName;
            _range = range;
        }

        protected internal override void Resolve(State parent)
        {
            parent.Death += (sender, e) =>
            {
                var host = e.Host;
                if (host.Owner == null)
                    return;
                foreach (var en in host.GetNearestEntitiesByName(_range, _objName).ToList())
                    host.Owner.LeaveWorld(en);
                var type = Alloy.TypeOf(host, _objName);
                if (type != null)
                    MapEdit.RemoveObjects(host, (int)host.X - _range, (int)host.X + _range,
                        (int)host.Y - _range, (int)host.Y + _range, type);
            };
        }
    }

    public class SpawnSetpieceOnDeath : BehaviorScript
    {
        private readonly string _setpiece;
        private readonly bool _useSpawnPoint;

        public SpawnSetpieceOnDeath(string setpiece, bool useSpawnPoint)
        {
            _setpiece = setpiece;
            _useSpawnPoint = useSpawnPoint;
        }

        protected internal override void Resolve(State parent)
        {
            parent.Death += (sender, e) =>
            {
                var type = Type.GetType("wServer.realm.setpieces." + _setpiece, false, true);
                if (type == null || !typeof(ISetPiece).IsAssignableFrom(type))
                {
                    Alloy.WarnOnce("setpiece:" + _setpiece,
                        $"Set piece '{_setpiece}' does not exist in NR-CORE (wServer/realm/setpieces); skipping it.");
                    return;
                }
                var host = e.Host;
                var piece = (ISetPiece)Activator.CreateInstance(type);
                var enemy = host as Enemy;
                var x = _useSpawnPoint && enemy != null ? enemy.SpawnPoint.X : host.X;
                var y = _useSpawnPoint && enemy != null ? enemy.SpawnPoint.Y : host.Y;
                piece.RenderSetPiece(host.Owner,
                    new IntPoint((int)x - piece.Size / 2, (int)y - piece.Size / 2));
            };
        }
    }

    internal static class MapEdit
    {
        // Removes static (tile) objects in a rectangle, optionally only of one type.
        public static void RemoveObjects(Entity host, int xMin, int xMax, int yMin, int yMax, ushort? type)
        {
            var world = host.Owner;
            var map = world.Map;
            for (var x = xMin; x <= xMax; x++)
                for (var y = yMin; y <= yMax; y++)
                {
                    if (!map.Contains(new IntPoint(x, y)))
                        continue;
                    var tile = map[x, y];
                    if (tile.ObjType == 0 || (type != null && tile.ObjType != type.Value))
                        continue;
                    if (tile.ObjDesc?.BlocksSight == true)
                    {
                        if (world.Blocking == 3)
                            Sight.UpdateRegion(map, x, y);
                        foreach (var plr in world.Players.Values
                            .Where(p => MathsUtils.DistSqr(p.X, p.Y, x, y) < Player.RadiusSqr))
                            plr.Sight.UpdateCount++;
                    }
                    tile.ObjType = 0;
                    tile.UpdateCount++;
                }
        }
    }

    #endregion

    #region Death hooks

    public class TransformOnDeath : WrappedScript
    {
        public TransformOnDeath(string target, int min = 1, int max = 1, float probability = 1)
        {
            if (!Alloy.Known(target, "TransformOnDeath"))
                return;
            Wrap(new NR.TransformOnDeath(target, min, max, probability));
        }
    }

    public class DropPortalOnDeath : WrappedScript
    {
        public DropPortalOnDeath(string portalId, float probability = 1, int timeout = 0)
        {
            if (!Alloy.Known(portalId, "DropPortalOnDeath"))
                return;
            Wrap(new NR.DropPortalOnDeath(portalId, probability, timeout == 0 ? (int?)null : timeout));
        }
    }

    public class OrderOnDeath : WrappedScript
    {
        public OrderOnDeath(float range, string children, string targetState)
        {
            if (!Alloy.Known(children, "OrderOnDeath"))
                return;
            Wrap(new NR.OrderOnDeath(range, children, targetState));
        }
    }

    #endregion

    #region Loot

    public interface ILoot { }

    public class ItemLoot : ILoot
    {
        public string ObjectId { get; }
        public float Threshold { get; }
        public float Chance { get; }

        public ItemLoot(string objectId, float threshold, float chance)
        {
            ObjectId = objectId;
            Threshold = threshold;
            Chance = chance;
        }
    }

    public class LootDrop : BehaviorScript
    {
        private readonly NrLoot.Loot _loot;

        public LootDrop(bool publicLoot, params ILoot[] loots)
        {
            _loot = new NrLoot.Loot(loots.OfType<ItemLoot>()
                .Select(l => (NrLoot.MobDrops)new NrLoot.ItemLoot(l.ObjectId, l.Chance, threshold: l.Threshold))
                .ToArray());
        }

        protected internal override void Resolve(State parent)
        {
            parent.Death += (sender, e) =>
            {
                if (e.Host is Enemy enemy)
                    _loot.Handle(enemy, e.Time);
            };
        }
    }

    #endregion
}
