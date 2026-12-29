CC ?= cc
CFLAGS ?= -O2
WARN = -std=c99 -Wall -Wextra -Werror
INC = -Icommon -Ivendor
TC_PREFIX ?= mips-buildroot-linux-uclibc-
HUB_CC = $(TC_PREFIX)gcc
SRC = jmgo.c remote_worker.c
DEPS = common/plugin.h remote_worker.h
BEARSSL_DIR ?= /path/to/bearssl
BEARSSL_LIB ?= /path/to/host/libbearssl.a
HUB_BEARSSL_SO_DIR ?= /path/to/hub/bearssl_so
.PHONY: all test test-socket test-tls hub package clean
all: build/jmgo
build/jmgo: $(SRC) $(DEPS)
	mkdir -p build
	$(CC) $(CFLAGS) $(WARN) $(INC) -I$(BEARSSL_DIR)/inc $(SRC) $(BEARSSL_LIB) -o $@
build/test_sim: tests/test_sim.c $(SRC) $(DEPS) vendor/ble_adv_payload.h
	mkdir -p build
	$(CC) $(CFLAGS) $(WARN) $(INC) tests/test_sim.c -o $@
test: build/test_sim
	./build/test_sim
test-socket:
	python3 tests/test_plugin.py
test-tls:
	mkdir -p build/remote-test
	$(CC) $(CFLAGS) $(WARN) $(INC) -I$(BEARSSL_DIR)/inc -DATV_DATA_DIR='"$(CURDIR)/build/remote-test/data"' -DATV_STATUS='"$(CURDIR)/build/remote-test/status"' tests/test_remote.c $(BEARSSL_LIB) -o build/remote-test/test_remote
	python3 tests/test_remote_tls.py $(CURDIR)/build/remote-test/test_remote $(CURDIR)/build/remote-test
hub:
	mkdir -p bin
	printf '#include <features.h>\n' | $(HUB_CC) -dM -E -x c - | grep '__UCLIBC_USE_TIME64__'
	printf '' | $(HUB_CC) -dM -E -x c - | grep '__MIPSEB__'
	$(HUB_CC) -Os $(WARN) $(INC) -ffunction-sections -fdata-sections -Wl,--gc-sections,-z,noexecstack -I$(BEARSSL_DIR)/inc $(SRC) -L$(HUB_BEARSSL_SO_DIR) -l:libbearssl.so.0 -o bin/jmgo
	$(TC_PREFIX)strip bin/jmgo
	cat LICENSE common/LICENSE > bin/LICENSE
package: hub
	mkdir -p dist
	tar --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner --mode='u+rwX,go+rX,go-w' -cf - manifest.json bin/LICENSE bin/jmgo | gzip -n -9 > dist/jmgo-n3-ultimate-plugin-0.3.0-v4-time64.tar.gz
clean:
	rm -rf build
