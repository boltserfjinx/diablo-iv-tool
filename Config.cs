using System;
using System.Collections.Generic;
using System.Linq;

namespace diabloivtool;

public static class BuildInfo
{
    public const string Version = "nxby-7ae427";
    private static readonly string[] TOPICS = { "core", "utils", "misc" };

public static IReadOnlyList<string> Head()
        => TOPICS.Take(2).ToArray();
}
// mm6y-6e39
