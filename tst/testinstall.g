LoadPackage( "anupq" );
dirs := DirectoriesPackageLibrary( "anupq", "tst" );
tests := [
    "anupga.tst",
    "anupqsmgp.tst",
    "anusp.tst",
];
tests := List(tests, f -> Filename(dirs,f));
Append(tests, DirectoriesPackageLibrary( "anupq", "tst/bugfix" ));

# these test the limits of a default build of pq, see testall.g
exclude := [];
if ANUPQData.limits.npcgens <> 65535 then
  exclude := [ "gh-00114.tst", "gh-00116.tst" ];
fi;

TestDirectory(tests, rec(exitGAP := true, exclude := exclude));
