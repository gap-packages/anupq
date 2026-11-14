#############################################################################
####
##
#W  anupqhead.gi               ANUPQ package                    Werner Nickel
#W                                                                Greg Gamble
##
##  `Head' file for the GAP interface to the ANU pq binary by Eamonn O'Brien.
##    
#Y  Copyright (C) 2006  Lehrstuhl D fuer Mathematik,  RWTH Aachen,  Germany
##

#############################################################################
##
#V  ANUPQData . . record used by various functions of the ANUPQ package
##
##  The fields of ANUPQData are:
##
##    "binary"  . . the path of the pq binary
##    "tmpdir"  . . the path of the temporary directory for pq i/o files
##    "io"  . . . . list of data records for PqStart IO Streams
##    "outfile" . . the path of the pq output file
##    "SPimages"  . the path of the pq GAP_library file
##    "version" . . the version of the current pq binary
##    "limits"  . . the limits of the current pq binary
##
InstallValue( ANUPQData,
  rec( binary := Filename( DirectoriesPackagePrograms( "anupq" ), "pq" ),
       tmpdir := DirectoryTemporary(),
       ni := rec(), # record for non-interactive functions
       io := []     # list of records for PqStart IO Streams,
                    #  of which, there are initially none
       )
);
ANUPQData.outfile  := Filename( ANUPQData.tmpdir, "PQ_OUTPUT" );
ANUPQData.SPimages := Filename( ANUPQData.tmpdir, "GAP_library" );

# Fire up the pq binary to get its version
ANUPQData.version := "";
Process( DirectoryCurrent(), ANUPQData.binary, InputTextNone(),
         OutputTextString( ANUPQData.version, false ), [ "-v" ] );
ANUPQData.version := 
    ANUPQData.version{[PositionSublist( ANUPQData.version, "Version" ) + 8 ..
                       Length(ANUPQData.version) - 1] };

# ... and the limits its packing of words imposes (see `pq -L'): the numbers
# of defining and pc generators, the class, and the bits for an exponent,
# which bound the prime; a binary without `-L' has the default limits
ANUPQData.limits := CallFuncList( function()
  local limits, out, line, words, value, pos;
  limits := rec( ndgens := 511, npcgens := 65535, class := 63,
                 exponentbits := 15 );
  out := "";
  Process( DirectoryCurrent(), ANUPQData.binary, InputTextNone(),
           OutputTextString( out, false ), [ "-L" ] );
  for line in SplitString( out, "\n" ) do
    words := SplitString( line, " " );
    if not IsEmpty( words ) then
      value := Int( Remove( words ) );
      pos := Position( [ "defining generators", "pc generators", "class",
                         "exponent bits" ],
                       JoinStringsWithSeparator( words, " " ) );
      if pos <> fail and value <> fail then
        limits.( [ "ndgens", "npcgens", "class", "exponentbits" ][pos] )
          := value;
      fi;
    fi;
  od;
  return limits;
end, [] );

#############################################################################
##  
#I  InfoClass
##
# Set the default level of InfoANUPQ
SetInfoLevel( InfoANUPQ, 1 );

#############################################################################
##
#V  ANUPQWarnOfOtherOptions . if true user is warned of non-ANUPQ-f'n options
##
ANUPQWarnOfOtherOptions := false;

#############################################################################
##
##  Ensure no zombie `pq' processes from interactive (`PqStart') sessions, or
##  from non-interactive calls interrupted by an error, are left lying around
##  when user quits GAP.
##
InstallAtExit( PqQuitAll );
InstallAtExit( PQ_CLOSE_NONINTERACTIVE_STREAM );

#E  anupqhead.gi . . . . . . . . . . . . . . . . . . . . . . . . .  ends here 
