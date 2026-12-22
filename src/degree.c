/****************************************************************************
**
*A  degree.c                    ANUPQ source                   Eamonn O'Brien
**
*Y  Copyright 1995-2001,  Lehrstuhl D fuer Mathematik,  RWTH Aachen,  Germany
*Y  Copyright 1995-2001,  School of Mathematical Sciences, ANU,     Australia
**
*/

#include "pq_defs.h"
#include "pga_vars.h"
#include "pq_functions.h"
#include "constants.h"

/* Return base^exponent if it does not exceed limit, otherwise return -1. */
static Label bounded_power(int base, int exponent, Label limit)
{
   Label value = 1;
   int i;

   for (i = 0; i < exponent; ++i) {
      /* We want to check if value * base > limit but that itself risks
         a signed overflow, so we work with a division check instead. */
      if (value > limit / base)
         return -1;
      value *= base;
   }

   return value;
}

/* compute the number of allowable subgroups;
   also, set up powers, offset, and inverses arrays;
   if there are more than INT_MAX, pga->Degree is INT_MAX, which only
   callers acting on a single orbit can handle: the others pass FALSE for
   large_degree, and then pq reports the overflow and exits */

void compute_degree(Logical large_degree, struct pga_vars *pga)
{
   register int i;
   register int maximum = 0;
   Label degree = 0;

   /* compute degree; store offset for each definition set */
   for (i = 0; i < pga->nmr_def_sets; ++i) {
      Label tmp;

      pga->offset[i] = degree;

      /* this is a test to try to prevent integer overflow */

      tmp = bounded_power(pga->p, pga->available[i], LABEL_MAX - degree);
      if (tmp < 0 || (degree + tmp > INT_MAX && !large_degree)) {
         /* the callers cannot continue without the degree, so exit
            also when input is interactive (as under GAP's -G) */
         text(19, 0, 0, 0, 0);
         exit(FAILURE);
      }
      degree += tmp;
      if (maximum < pga->available[i])
         maximum = pga->available[i];
   }
   pga->Degree = degree > INT_MAX ? INT_MAX : (int)degree;

   /* store powers of prime */
   pga->powers = allocate_labels(maximum + 1);
   pga->powers[0] = 1;
   for (i = 1; i <= maximum; ++i)
      pga->powers[i] = pga->powers[i - 1] * pga->p;

   /* store inverses of 1 .. p - 1 */
   pga->inverse_modp = allocate_vector(pga->p, 0, 0);
   for (i = 1; i < pga->p; ++i)
      pga->inverse_modp[i] = invert_modp(i, pga->p);

   if (pga->print_degree)
      printf("Degree of permutation group is %" PRId64 "\n", degree);
}

/* the number of allowable subgroups, which may exceed pga->Degree */

Label nmr_allowable_subgroups(struct pga_vars *pga)
{
   int last = pga->nmr_def_sets - 1;

   return pga->offset[last] + pga->powers[pga->available[last]];
}
