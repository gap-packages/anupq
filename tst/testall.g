LoadPackage( "anupq" );
dirs := DirectoriesPackageLibrary( "anupq", "tst" );

# gh-00114 and gh-00116 test the limits of a default build of pq, and
# tst/wide needs more than 65535 pc generators and 58 defining generators
exclude := [];
if ANUPQData.limits.npcgens <> 65535 then
  Append( exclude, [ "bugfix/gh-00114.tst", "bugfix/gh-00116.tst" ] );
fi;
if ANUPQData.limits.npcgens <= 65535 or ANUPQData.limits.ndgens < 58 then
  Add( exclude, "wide/" );
fi;

TestDirectory(dirs, rec(exitGAP := true, exclude := exclude));
