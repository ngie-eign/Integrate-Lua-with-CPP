PROGS_CXX=		executable
SRCS.executable=	main.cpp

NO_OBJ=

GTESTS+=		test_main
SRCS.test_main=		test_main.cpp

CXXFLAGS.test_main+=	${CXXFLAGS.boost_process}

LDADD.test_main+=	${LDADD_BOOST_PROCESS}
LDADD.test_main+=	${LDADD_GTEST}
LDADD.test_main+=	${LDADD_GTEST_MAIN}
LDADD.test_main+=	-lpthread

.include "../../Makefile.inc"
.include <bsd.test.mk>
