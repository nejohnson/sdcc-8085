/* strlit-int-init.c
   A string literal cast to an integer type initialises a static object
   with the string's address.  bug-3973.c covers the pointer cases.
 */
#include <testfwk.h>

struct my_data_t
{
  const char *a;
  const void *b;
  unsigned long c;
};

const struct my_data_t my_data2 = { "AAA", "AAA", (unsigned long) "AAA" };

void
testStrlitIntInit (void)
{
  ASSERT ((const void *) my_data2.a == my_data2.b);
  ASSERT ((unsigned long) (unsigned) (void *) my_data2.a == my_data2.c);
  ASSERT (my_data2.a[0] == 'A');
}
