gap> START_TEST( "gh-00032.tst" );
gap> SetInfoLevel( InfoANUPQ, 1 );

# Issue #32: pq stopped when the number of allowable subgroups did not fit
# in an int; it now acts on the orbit of the allowable subgroup only. This
# group has as many allowable subgroups as the group of the issue, but a
# much shorter orbit
gap> G := Image( IsomorphismPcGroup( DirectProduct( SmallGroup( 64, 73 ),
>                                    ElementaryAbelianGroup( 8 ) ) ) );;
gap> Size( PcGroupFpGroup( StandardPresentation( G ) ) );
512
gap> pcgs := Pcgs( G );;
gap> H := PcGroupWithPcgs( PcgsByPcSequence( FamilyObj( One( G ) ),
>          Concatenation( [ pcgs[1] * pcgs[4], pcgs[2] * pcgs[6] ],
>                         pcgs{[3..9]} ) ) );;
gap> IsPqIsomorphicPGroup( G, H );
true
gap> IsPqIsomorphicPGroup( G, Image( IsomorphismPcGroup( DirectProduct(
>        SmallGroup( 64, 74 ), ElementaryAbelianGroup( 8 ) ) ) ) );
false

# A group from the issue, whose number of allowable subgroups does not fit
# in 64 bits either
gap> K := PcGroupCode( 55511293340168776936829128265381835987500000512000655361677721943598263308118596352, 1953125 );;
gap> StandardPresentation( K );
#I  Evaluation in compute_degree may cause integer overflow
Error, pq program terminated, with error condition:
  Evaluation in compute_degree may cause integer overflow

gap> if not IsEmpty( OptionsStack ) then ResetOptionsStack(); fi;
gap> PqQuitAll();
gap> STOP_TEST( "gh-00032.tst", 1 );
