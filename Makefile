.DEFAULT_GOAL := help
.PHONY: bom parts test step pdf pos pnp feeders feeder-map models clean

GIT_HASH = $(shell git rev-parse --short HEAD)
PROJECT_NAME = pedalboard-hw

test: ## Run ERC and DRC checks
	mkdir -p out
	kicad-cli sch erc \
		--define-var GIT_HASH=$(GIT_HASH) \
		--output out/erc.rpt \
		--severity-warning \
		--severity-error \
		--exit-code-violations \
		$(PROJECT_NAME).kicad_sch
	kicad-cli pcb drc \
		--schematic-parity \
		--define-var GIT_HASH=$(GIT_HASH) \
		--output out/drc.rpt \
		--severity-error \
		--severity-warning \
		--exit-code-violations \
		$(PROJECT_NAME).kicad_pcb


step: ## export 3D model
	mkdir -p out
	kicad-cli pcb export step \
		--define-var GIT_HASH=$(GIT_HASH) \
		--output out/$(PROJECT_NAME).step \
		--subst-models \
		--force \
		$(PROJECT_NAME).kicad_pcb

models: ## convert our own 3D models from OpenSCAD to STEP (needs OpenSCAD and FreeCAD)
	MODEL_SRC=$(CURDIR)/3d-models/src freecadcmd 3d-models/src/to-step.py

pdf: ## export PDF (schematic and PCB)
	mkdir -p out
	kicad-cli pcb export pdf \
		--define-var GIT_HASH=$(GIT_HASH) \
		--output out/$(PROJECT_NAME)-pcb-front.pdf \
		--layers F.Cu \
		$(PROJECT_NAME).kicad_pcb
	kicad-cli pcb export pdf \
		--define-var GIT_HASH=$(GIT_HASH) \
		--output out/$(PROJECT_NAME)-pcb-back.pdf \
		--layers B.Cu \
		$(PROJECT_NAME).kicad_pcb
	kicad-cli sch export pdf \
		--define-var GIT_HASH=$(GIT_HASH) \
		--output out/$(PROJECT_NAME)-schematic.pdf \
		$(PROJECT_NAME).kicad_sch

bom: ## export BOM for the import into InvenTree
	mkdir -p out
	kicad-cli sch export bom \
		--fields 'Reference,Value,IPN,$${QUANTITY}' \
		--labels 'References,Value,IPN,Qty' \
		--group-by 'IPN,Value' \
		--ref-range-delimiter '' \
		--exclude-dnp \
		--output out/$(PROJECT_NAME)-bom.csv \
		$(PROJECT_NAME).kicad_sch

parts: bom ## update parts.csv from InvenTree (needs access to InvenTree)
	../dotgithub/scripts/inventree-parts out/$(PROJECT_NAME)-bom.csv parts.csv

pos: ## export Position file
	mkdir -p out
	kicad-cli pcb export pos \
		--output out/$(PROJECT_NAME).pos \
		--format ascii \
		--side front \
		--units mm \
		--smd-only \
		$(PROJECT_NAME).kicad_pcb

pnp: ## Generate OpenPnP board XML + ensure parts
	kicad-cli pcb export pos --format csv --side both --units mm \
		--smd-only --exclude-dnp $(PROJECT_NAME).kicad_pcb
	mise exec -- openpnp-tools generate -o pnp -n $(PROJECT_NAME) $(PROJECT_NAME).csv
	mise exec -- openpnp-tools ensure-parts pnp/$(PROJECT_NAME).board.xml

feeders: ## Assign parts to feeder slots
	mise exec -- openpnp-tools assign pnp/feeders.csv

feeder-map: ## Generate interactive feeder map
	mise exec -- openpnp-tools map -o pnp/feeder-map.html pnp/$(PROJECT_NAME).job.xml

clean:
	rm -rf out

help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
