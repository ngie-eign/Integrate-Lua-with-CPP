# From Mk/bsd.port.mk
LOCALBASE?=	/usr/local

# From Mk/Uses/lua.mk
LUA_VER_STR?=	55
LUA_VER=	${LUA_VER_STR:S/^5/5./}

CSTARFLAGS_SPAM=	\
	-I${LOCALBASE}/include \
	-I${LOCALBASE}/include/lua${LUA_VER_STR} \
	-L${LOCALBASE}/lib \

LDADD+=			-llua-${LUA_VER}

.for v in CFLAGS CPPFLAGS CXXFLAGS
${v}+=	${CSTARFLAGS_SPAM}
.endfor

# Boost::Process fails to compile with these warnings enabled.
CXXFLAGS.boost_process+=	-Wno-error=shadow
CXXFLAGS.boost_process+=	-Wno-mismatched-tags

CXXSTD?=		gnu++20

LDADD_BOOST_PROCESS=	-lboost_process
LDADD_GTEST=		-lgtest
LDADD_GTEST_MAIN=	-lgtest_main

MAN=

WARNS?=		6

# vim: syntax=make
