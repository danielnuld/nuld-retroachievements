# Included by NULD's Makefile when this folder is there. RA: this file's path, set by NULD; B, T, EE_INCS: NULD's.
RA_D = $(patsubst %/,%,$(dir $(RA)))
RC = rc_alloc rc_condition rc_condset rc_memref rc_operand rc_trigger rc_typed_value rc_value rc_util
RA_OBJS = ra_native rapi net_ca racc $(RC)
RC_INCS = -DRC_DISABLE_LUA -I$(RA_D)/rac -I$(RA_D)/rcheevos/include -I$(RA_D)/rcheevos/src/runtime -I$(RA_D)/rcheevos/src
EE_INCS += -I$(RA_D)
vpath %.c $(RA_D) $(RA_D)/rac $(RA_D)/rcheevos/src/runtime $(RA_D)/rcheevos/src/util
$(B)/racc.o $(RC:%=$(B)/%.o): EE_INCS += $(RC_INCS)

RA_HOST_CC = cc -std=gnu99 -g -Wall -fsanitize=address,undefined -fno-sanitize-recover -fno-sanitize=alignment -Wno-deprecated-declarations $(RC_INCS) -I. -Isrc -I$(RA_D) -DSELFTEST
test-ra: # against NULD's own achievements.c, achievements_io.c and iso.c
	mkdir -p $(T)
	$(RA_HOST_CC) -DSELFTEST_LIB -Dmain=ra_main -c src/achievements.c -o $(T)/ach_host.o
	$(RA_HOST_CC) $(RA_D)/rapi.c $(T)/ach_host.o src/achievements_io.c -DSELFTEST_LIB src/iso.c $(RA_D)/rac/racc.c $(RA_D)/rcheevos/src/*/*.c -lcrypto -lm -o $(T)/rapi && $(T)/rapi
.PHONY: test-ra
