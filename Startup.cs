using System;
using System.Collections.Generic;
using System.Linq;

namespace diabloivtool;

public static class BuildInfo
{
public sealed record Score(string Name, int Points);

    public const string Version = "nxby-7ae427";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IEnumerable<Score> Ranked()
        => TOPICS.Select((t, i) => new Score(t, i * 7 + 3));
}
// 43n3-590d
