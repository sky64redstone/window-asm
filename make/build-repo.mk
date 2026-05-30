# $(1): target repo name
# $(2): repo url or ssh
# $(3): branch / tag
define build_repo

$(1)_SRC_DIR := build/$(1)
$(1)_BUILD_SUBDIR := $$($(1)_SRC_DIR)/build

$$($(1)_SRC_DIR):
	mkdir -p $$($(1)_SRC_DIR)
	git clone --depth 1 --branch $(3) $(2) $$@

$$($(1)_BUILD_SUBDIR): $$($(1)_SRC_DIR)
	mkdir -p $$@
	cd $$@ && cmake ../

$(1): $$($(1)_BUILD_SUBDIR)
	$$(MAKE) -C $$($(1)_BUILD_SUBDIR)

endef
