WORKSPACE := $(CURDIR)
BUILD_DIR := $(WORKSPACE)/.sandbox-build
BASELINE ?= $(WORKSPACE)/.state/baseline_odom.json

.PHONY: help build install run-gazebo run-headless run-mock run-bag record-baseline compare-ab

help:
	@printf '%s\n' 'make build / install  Build the sandbox in .sandbox-build' 'make run-gazebo / run-headless / run-mock / run-bag [BAG=/path/to/file.bag]' 'make record-baseline / compare-ab'

build install:
	@bash -ec 'source ./setup.bash; \
	  command -v cmake >/dev/null || { echo "Install cmake (see dependencies/ubuntu20.04.txt)" >&2; exit 1; }; \
	  command -v catkin_make >/dev/null || { echo "Catkin runtime is unavailable" >&2; exit 1; }; \
	  catkin_make --build "$$1/build" -DCATKIN_DEVEL_PREFIX="$$1/devel" \
	    -DCMAKE_INSTALL_PREFIX="$$1/install" -DPYTHON_EXECUTABLE=/usr/bin/python3 \
	    $(if $(filter install,$@),install)' bash "$(BUILD_DIR)"

run-gazebo:
	bash "$(WORKSPACE)/bringup.sh"

run-headless:
	bash "$(WORKSPACE)/bringup.sh" --headless

run-mock:
	bash "$(WORKSPACE)/bringup.sh" --mock

run-bag:
	bash "$(WORKSPACE)/bringup.sh" --bag $(if $(BAG),"$(BAG)")

record-baseline:
	bash -ec 'source ./setup.bash; mkdir -p -- "$$(dirname -- "$$1")"; python3 src/sandbox_sim/tests/ab_test_comparator.py record --duration 20 --out "$$1"' bash "$(BASELINE)"

compare-ab:
	bash -ec 'source ./setup.bash; python3 src/sandbox_sim/tests/ab_test_comparator.py compare --baseline "$$1" --duration 20' bash "$(BASELINE)"
