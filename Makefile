MODE ?= smoke
REPS ?= 3

.PHONY: dataset snapshot-sync snapshot-async baseline-smoke-sync baseline-smoke-async organic-sync organic-async viral-peak-sync viral-peak-async suite tests

dataset:
	bash scripts/viral.sh dataset

snapshot-sync:
	bash scripts/viral.sh snapshot sync

snapshot-async:
	bash scripts/viral.sh snapshot async

baseline-smoke-sync:
	bash scripts/viral.sh restore sync && MODE=smoke bash scripts/viral.sh baseline sync

baseline-smoke-async:
	bash scripts/viral.sh restore async && MODE=smoke bash scripts/viral.sh baseline async

organic-sync:
	bash scripts/viral.sh restore sync && MODE=$(MODE) SCENARIO=organic bash scripts/viral.sh load sync

organic-async:
	bash scripts/viral.sh restore async && MODE=$(MODE) SCENARIO=organic bash scripts/viral.sh load async

viral-peak-sync:
	bash scripts/viral.sh restore sync && MODE=$(MODE) SCENARIO=viral_peak bash scripts/viral.sh load sync

viral-peak-async:
	bash scripts/viral.sh restore async && MODE=$(MODE) SCENARIO=viral_peak bash scripts/viral.sh load async

suite:
	MODE=$(MODE) REPS=$(REPS) bash scripts/run_tcc_suite.sh

tests:
	python3 -m unittest discover -s code/k6/tests -v
