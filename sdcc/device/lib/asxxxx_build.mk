# Rules for the ports whose library is assembled and linked by ASxxxx:
# i8080, i8085, i8085-undoc, stm8-medium and stm8-large.  A port's
# Makefile.in includes this after library_build.mk, and sets
#
#   LIB_TYPE = ASXXXX
#
# so that its library is aslink's form:  a text file naming the objects,
# which are copied beside it.
#
# The ASxxxx assemblers take only source files as arguments; the object
# file is named with -o+.  Both pattern rules are restated here so that
# the .s rule comes first, and a port's hand-written .s still takes the
# place of the portable .c of the same name.

%.rel: %.s
	$(AS) $(ASFLAGS) -o+$@ $<

%.rel: %.c
	$(CC) $(CFLAGS) ${CPPFLAGS} ${EXTRA_CFLAGS} -c $< -o $@
