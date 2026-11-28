# The workstation build uses local Git objects. Distribution adapters can
# still build and stage the product independently with an explicit prefix.
.DEFAULT_GOAL := source
REPOS ?= ..
SOURCE_BUILD ?= scratch/source-install
SOURCE_INSTALL := src/desktop/source-install/main.py
ifeq ($(origin PREFIX)$(origin DESTDIR),undefinedundefined)
.PHONY: source preflight source-delivery install verify
source:
	/usr/bin/python3 -I $(SOURCE_INSTALL) build --repos "$(REPOS)" --work "$(SOURCE_BUILD)"

preflight:
	/usr/bin/python3 -I -B $(SOURCE_INSTALL) preflight --repos "$(REPOS)" --work "$(SOURCE_BUILD)" $(if $(SOURCE_ROOT),--root "$(SOURCE_ROOT)")

verify:
	/usr/bin/python3 -I -B $(SOURCE_INSTALL) verify --repos "$(REPOS)" --work "$(SOURCE_BUILD)" $(if $(SOURCE_ROOT),--root "$(SOURCE_ROOT)")

source-delivery:
	@/usr/bin/python3 -I -B $(SOURCE_INSTALL) delivery --repos "$(REPOS)" --work "$(SOURCE_BUILD)" $(if $(DELIVERY_OUT),> "$(DELIVERY_OUT)")

install:
ifneq ($(strip $(SOURCE_PLAN)),)
	/usr/bin/python3 -I -B src/desktop/source-install/transaction.py install --plan "$(SOURCE_PLAN)"
else
	/usr/bin/python3 -I $(SOURCE_INSTALL) install --repos "$(REPOS)" --work "$(SOURCE_BUILD)" $(if $(SOURCE_ROOT),--root "$(SOURCE_ROOT)")
endif
else
.DEFAULT_GOAL := all
.PHONY: install
install: install-product
endif

PREFIX ?= /usr/local
PYTHON ?= python3
NATIVE_COMMANDS := start tam-boot tam-hardware tam-launch-journal tam-meter tam-monitor tam-open

.PHONY: all test clean install-product install-commands install-data check-install $(NATIVE_COMMANDS)
all: $(NATIVE_COMMANDS)

$(NATIVE_COMMANDS):
	$(MAKE) -C src/commands/$@ all PREFIX=$(PREFIX)

clean:
	@set -e; for cmd in $(NATIVE_COMMANDS); do \
		$(MAKE) -C src/commands/$$cmd clean; \
	done

install-commands: all
	@set -e; for dir in src/commands/*; do \
		test -f "$$dir/Makefile" || continue; \
		$(MAKE) -C "$$dir" install PREFIX="$(PREFIX)" DESTDIR="$(DESTDIR)"; \
	done

install-data:
	$(PYTHON) -I src/desktop/install-product.py --prefix "$(PREFIX)" --destdir "$(DESTDIR)"

install-product: install-commands install-data

check-install:
	$(PYTHON) -B -m unittest discover -s tests -p test_product_install.py -v

test: check-install
	$(PYTHON) -B -m unittest discover -s src/desktop/source-install -p 'test_*.py' -v
	./tests/check-all
