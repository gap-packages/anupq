/****************************************************************************
**
*A  storage_fixed.h             ANUPQ source                   Eamonn O'Brien
**
*Y  Copyright 1995-2001,  Lehrstuhl D fuer Mathematik,  RWTH Aachen,  Germany
*Y  Copyright 1995-2001,  School of Mathematical Sciences, ANU,     Australia
**
*/

/* a structure word packs, from the top, the class (CLASS_BITS), a pc
   generator number (SC2 bits) and a defining generator number (SC1 bits);
   an exponent-generator pair packs the exponent above an SC2-bit
   generator number; configure --with-pc-generator-bits sets SC2 */

#ifndef PC_GENERATOR_BITS
#define PC_GENERATOR_BITS 16
#endif

#define CLASS_BITS 6

/* largest number of defining generators = 2^SC1 - 1 */
#define SC1 (WORD_LENGTH - CLASS_BITS - SC2)
#define MAXGENS ((1 << SC1) - 1)

/* largest number of pc generators = 2^SC2 - 1 */
#define SC2 PC_GENERATOR_BITS
#define MAXPC ((1 << SC2) - 1)

/* p - 1 must fit in the exponent field */
#define EXPONENT_BITS (WORD_LENGTH - SC2)

#define SC3 (SC1 + SC2)

/* largest class = 2^(WORD_LENGTH - (SC1 + SC2)) - 1 */
#define MAXCLASS ((1 << (WORD_LENGTH - SC3)) - 1)

#define MASK1 ((1U << SC1) - 1)
#define MASK2 ((1U << SC2) - 1)

#define INSWT(i) ((i) << SC3)
#define WT(i) ((i) >> SC3)

#define PACK2(i, j) (((i)<<SC2) + (j))
#define FIELD1(i) ((i) >> SC2)
#define FIELD2(i) ((i) & MASK2)

#define PACK3(i, j, k) (((((i) << SC2) + (j)) << SC1) + (k))
#define PART2(i) (((i) >> SC1) & MASK2)
#define PART3(i) ((i) & MASK1)

