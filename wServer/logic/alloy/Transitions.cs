// alloy-server transitions re-implemented on NR-CORE's Transition base.

using System;
using System.Linq;
using System.Text.RegularExpressions;
using wServer.realm;
using wServer.realm.entities;

namespace wServer.logic.alloy
{
    public class TimedTransition : BehaviorTransition
    {
        private readonly int _time;

        public TimedTransition(int time, string targetState) : base(TransitionType.Random, targetState)
        {
            _time = time;
        }

        public TimedTransition(int time, TransitionType transitionType = TransitionType.Random,
            params string[] targetStates) : base(transitionType, targetStates)
        {
            _time = time;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            var left = state is int i ? i : _time;
            left -= time.ElaspedMsDelta;
            if (left <= 0)
            {
                state = null; // restart the timer next time this state is entered
                return true;
            }
            state = left;
            return false;
        }
    }

    public class HpLessTransition : BehaviorTransition
    {
        private readonly float _threshold;

        public HpLessTransition(float threshold, string targetState, TransitionType transitionType = TransitionType.Random)
            : base(transitionType, targetState)
        {
            _threshold = threshold;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            var chr = host as Character;
            return chr != null && chr.MaximumHP > 0 && (float)chr.HP / chr.MaximumHP < _threshold;
        }
    }

    public class EntityHpLessTransition : BehaviorTransition
    {
        private readonly float _dist;
        private readonly string _entity;
        private readonly float _threshold;

        public EntityHpLessTransition(float dist, string entity, float threshold, string targetState)
            : base(TransitionType.Random, targetState)
        {
            _dist = dist;
            _entity = entity;
            _threshold = threshold;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            var chr = host.GetNearestEntityByName(_dist, _entity) as Character;
            return chr != null && chr.MaximumHP > 0 && (float)chr.HP / chr.MaximumHP < _threshold;
        }
    }

    public class EntityWithinTransition : BehaviorTransition
    {
        private readonly string _target;
        private readonly float _radius;

        public EntityWithinTransition(string targetState, string target = "player", float radius = 8f,
            TransitionType transitionType = TransitionType.Random) : base(transitionType, targetState)
        {
            _target = target;
            _radius = radius;
        }

        public EntityWithinTransition(string target = "player", float radius = 8f,
            TransitionType transitionType = TransitionType.Random, params string[] targetStates)
            : base(transitionType, targetStates)
        {
            _target = target;
            _radius = radius;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state) =>
            Alloy.EntitiesNamed(host, _target, _radius).Any();
    }

    public class EntityNotWithinTransition : BehaviorTransition
    {
        private readonly string _target;
        private readonly float _radius;

        public EntityNotWithinTransition(string targetState, string target = "player", float radius = 8f,
            TransitionType transitionType = TransitionType.Random) : base(transitionType, targetState)
        {
            _target = target;
            _radius = radius;
        }

        public EntityNotWithinTransition(string target = "player", float radius = 8f,
            TransitionType transitionType = TransitionType.Random, params string[] targetStates)
            : base(transitionType, targetStates)
        {
            _target = target;
            _radius = radius;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state) =>
            !Alloy.EntitiesNamed(host, _target, _radius).Any();
    }

    public class EntitiesWithinTransition : BehaviorTransition
    {
        private readonly float _radius;
        private readonly string[] _targets;

        public EntitiesWithinTransition(float radius, string targetStates, params string[] targets)
            : base(TransitionType.Random, targetStates)
        {
            _radius = radius;
            _targets = targets;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state) =>
            _targets.Any(t => Alloy.EntitiesNamed(host, t, _radius).Any());
    }

    public class EntitiesNotWithinTransition : BehaviorTransition
    {
        private readonly float _radius;
        private readonly string[] _targets;

        public EntitiesNotWithinTransition(float radius, string targetStates, params string[] targets)
            : base(TransitionType.Random, targetStates)
        {
            _radius = radius;
            _targets = targets;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state) =>
            _targets.All(t => !Alloy.EntitiesNamed(host, t, _radius).Any());
    }

    public class NotMovingTransition : BehaviorTransition
    {
        private class Info
        {
            public float X, Y;
            public int Still;
        }

        private readonly int _delay;

        public NotMovingTransition(string targetState, int delay = 250) : base(TransitionType.Random, targetState)
        {
            _delay = delay;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            var info = state as Info;
            if (info == null)
            {
                state = new Info { X = host.X, Y = host.Y };
                return false;
            }
            if (Math.Abs(info.X - host.X) > 0.001f || Math.Abs(info.Y - host.Y) > 0.001f)
            {
                info.X = host.X;
                info.Y = host.Y;
                info.Still = 0;
                return false;
            }
            info.Still += time.ElaspedMsDelta;
            if (info.Still < _delay)
                return false;
            state = null;
            return true;
        }
    }

    public class OnParentDeathTransition : BehaviorTransition
    {
        public OnParentDeathTransition(string targetState) : base(TransitionType.Random, targetState) { }

        // The parent is the enemy that spawned this one (Enemy.ParentEntity, set by Spawn).
        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            var parent = (host as Enemy)?.ParentEntity;
            return parent != null && (parent.Owner == null || parent.HP <= 0);
        }
    }

    public class PlayerTextTransition : BehaviorTransition
    {
        private readonly Regex _regex;

        private sealed class Heard
        {
            public bool Matched;
        }

        public PlayerTextTransition(string targetState, string regex, bool ignoreCase = true)
            : base(TransitionType.Random, targetState)
        {
            _regex = new Regex(regex, ignoreCase ? RegexOptions.IgnoreCase : RegexOptions.None);
        }

        // Called from Entity.OnChatTextReceived for transitions in the host's active states.
        internal void OnChatReceived(Entity host, string text)
        {
            if (_regex.IsMatch(text))
                host.StateStorage[this] = new Heard { Matched = true };
        }

        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            if (!(state is Heard h) || !h.Matched)
                return false;
            state = null;
            return true;
        }
    }

    public class DamageTakenTransition : BehaviorTransition
    {
        private class Info
        {
            public int StartHp = -1;
        }

        private readonly int _damage;

        public DamageTakenTransition(int damage, string targetState) : base(TransitionType.Random, targetState)
        {
            _damage = damage;
        }

        protected override bool Check(Entity host, RealmTime time, ref object state)
        {
            var chr = host as Character;
            if (chr == null)
                return false;
            var info = state as Info ?? new Info();
            if (info.StartHp < 0)
                info.StartHp = chr.HP;
            state = info;
            if (info.StartHp - chr.HP < _damage)
                return false;
            state = null;
            return true;
        }
    }
}
