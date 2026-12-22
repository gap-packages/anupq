gap> START_TEST( "classbound-limit.tst" );
gap> SetInfoLevel( InfoANUPQ, 1 );

# pq packs the class into 6 bits and cuts a larger class bound to 63, so a
# ClassBound above 63 returned a smaller quotient than asked for; G is cyclic
# of order 2^70 and 2-class 70
gap> F := FreeGroup( 70 );;
gap> G := F / Concatenation( List( [ 1 .. 69 ], i -> F.(i)^2 / F.(i+1) ),
>                            [ F.70^2 ] );;
gap> Pq( G : Prime := 2, ClassBound := 64 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqEpimorphism( G : Prime := 2, ClassBound := 70 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqPCover( G : Prime := 2, ClassBound := 70 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> StandardPresentation( G : Prime := 2, ClassBound := 70 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqDescendants( CyclicGroup( 2 ) : ClassBound := 64 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;

# PqPCover takes the class bound from a pc group of known class, bypassing
# the option check
gap> C := CyclicGroup( 2^70 );;
gap> PClassPGroup( C );
70
gap> PqPCover( C );
Error, the pq program requires a class bound of at most 63, not 70
gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;

# the default and the largest bound
gap> PClassPGroup( Pq( G : Prime := 2 ) );
63
gap> PClassPGroup( Pq( G : Prime := 2, ClassBound := 63 ) );
63

# interactive: the error comes before pq reads any input for the menu item,
# so the process stays usable
gap> F := FreeGroup( "a", "b" );;
gap> rels := [ "a^4", "b^2*[b, a, b]^-1", "b*(a^2 * b^-1 * a^2)^-1" ];;
gap> id := PqStart( F : Prime := 2, Relators := rels );;
gap> PqPcPresentation( id : ClassBound := 64 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqPcPresentation( id : ClassBound := 2 );
gap> PqFactoredOrder( id );
[ 2, 4 ]
gap> PqSPComputePcpAndPCover( id : ClassBound := 64 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqSPComputePcpAndPCover( id : ClassBound := 1 );
gap> mlist := [ [ [ 0, 1 ], [ 1, 1 ] ], [ [ 0, 1 ], [ 1, 0 ] ] ];;
gap> PqSPStandardPresentation( id, mlist : ClassBound := 64 );
Error, "ClassBound" value must be a positive integer at most 63

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqSPStandardPresentation( id, mlist
>                              : ClassBound := 7, PcgsAutomorphisms );
gap> PqFactoredOrder( id );
[ 2, 5 ]
gap> PqQuit( id );

#
gap> PqQuitAll();
gap> STOP_TEST( "classbound-limit.tst", 1 );
