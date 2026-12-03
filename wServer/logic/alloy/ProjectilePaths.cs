// Stand-ins for alloy's custom projectile paths (Common.Projectiles.ProjectilePaths).
// The 27.7.X13 client only knows projectile motion from the object XML, so paths
// cannot be sent to it. The values are kept so Shoot can read lifetime/angle hints,
// but projectiles always fly as defined in the enemy's XML.

using System.Collections.Generic;

namespace wServer.logic.alloy
{
    public enum PathType { Line, Amplitude, Wavy, Circle, Accelerate, Decelerate, ChangeSpeed, Boomerang, Combined }

    public class PathSegmentModifier { }

    public class ProjectilePathSegment
    {
        public PathType PathType { get; }
        public float Speed { get; }
        public float? Angle { get; }
        public int LifetimeMs { get; set; }

        public ProjectilePathSegment(PathType pathType, float speed, float? angle = null, int? lifetimeMs = null,
            int? timeOffset = null, params PathSegmentModifier[] mods)
        {
            PathType = pathType;
            Speed = speed;
            Angle = angle;
            LifetimeMs = lifetimeMs ?? 1000;
        }
    }

    public class LinePath : ProjectilePathSegment
    {
        public LinePath(float speed, float? angle = null, int? lifetimeMs = null, int? timeOffset = null,
            params PathSegmentModifier[] mods) : base(PathType.Line, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class AmplitudePath : ProjectilePathSegment
    {
        public AmplitudePath(float speed, float amplitude, float frequency, float? angle = null, int? lifetimeMs = null,
            int? timeOffset = null, params PathSegmentModifier[] mods)
            : base(PathType.Amplitude, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class WavyPath : ProjectilePathSegment
    {
        public WavyPath(float speed, float? angle = null, int? lifetimeMs = null, int? timeOffset = null,
            params PathSegmentModifier[] mods) : base(PathType.Wavy, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class CirclePath : ProjectilePathSegment
    {
        public CirclePath(float rotationsPerSecond, float radius, float? angle = null, int? lifetimeMs = null,
            int? timeOffset = null, params PathSegmentModifier[] mods)
            : base(PathType.Circle, rotationsPerSecond, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class AcceleratePath : ProjectilePathSegment
    {
        public AcceleratePath(float speed, float? angle = null, int? lifetimeMs = null, int? timeOffset = null,
            params PathSegmentModifier[] mods) : base(PathType.Accelerate, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class DeceleratePath : ProjectilePathSegment
    {
        public DeceleratePath(float speed, float? angle = null, int? lifetimeMs = null, int? timeOffset = null,
            params PathSegmentModifier[] mods) : base(PathType.Decelerate, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class ChangeSpeedPath : ProjectilePathSegment
    {
        public ChangeSpeedPath(float speed, float increment, int cooldown, float? angle = null, int? lifetimeMs = null,
            int cooldownOffset = 0, int repeat = 999999, int? timeOffset = null, params PathSegmentModifier[] mods)
            : base(PathType.ChangeSpeed, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class BoomerangPath : ProjectilePathSegment
    {
        public BoomerangPath(float speed, float? angle = null, int? lifetimeMs = null, int? timeOffset = null,
            params PathSegmentModifier[] mods) : base(PathType.Boomerang, speed, angle, lifetimeMs, timeOffset, mods) { }
    }

    public class CombinedPath : ProjectilePathSegment
    {
        public CombinedPath(int? timeOffset = null, params ProjectilePathSegment[] segments)
            : base(PathType.Combined, segments.Length > 0 ? segments[0].Speed : 0, null, null, timeOffset) { }
    }

    public class ProjectilePath
    {
        public int LifetimeMs { get; }

        public ProjectilePath() { LifetimeMs = 1000; }

        public ProjectilePath(int lifetimeMs, ProjectilePathSegment baseSegment) { LifetimeMs = lifetimeMs; }

        public ProjectilePath(List<ProjectilePathSegment> projectilePathSegments) { LifetimeMs = 1000; }

        private ProjectilePath(int lifetimeMs) { LifetimeMs = lifetimeMs; }

        // Chains another segment; only the total lifetime is tracked.
        public ProjectilePath Then(int lifetimeMs, ProjectilePathSegment segment) =>
            new ProjectilePath(LifetimeMs + lifetimeMs);
    }
}
