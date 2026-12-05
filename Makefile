FUSESOC ?= fusesoc
CORE ?= student_gpu:rtl:KERES_top_level:1.0.0

.PHONY: vlint sim

vlint:
	$(FUSESOC) --cores-root . run --target=lint $(CORE)

sim:
	$(FUSESOC) --cores-root . run --target=sim $(CORE)
