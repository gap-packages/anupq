gap> START_TEST( "pc-generators.tst" );
gap> SetInfoLevel( InfoANUPQ, 1 );

# Needs a pq built with more bits for pc generators, see
# `--with-pc-generator-bits' in the installation chapter: class 3 of the
# free group of rank 58 has 68498 pc generators, more than the 65535 of a
# default build (cf. gh-00114.tst)
gap> procId := PqStart( FreeGroup( 58 ) : Prime := 2 );;
gap> PqPcPresentation( procId : ClassBound := 2 );
gap> PqNextClass( procId );
gap> [ PqPClass( procId ), PqNrPcGenerators( procId ) ];
[ 3, 68498 ]

#
gap> PqQuitAll();
gap> STOP_TEST( "pc-generators.tst", 1 );
