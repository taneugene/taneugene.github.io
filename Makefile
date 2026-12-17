# Rebuild the CV and job market paper from their source repos and copy
# the PDFs into static/pdf/ for the site.
#
#   make        rebuild + copy both
#   make cv     CV only
#   make jmp    JMP only
#
# Override paths on the command line, e.g. `make cv CV_PDF=2610_cv.pdf`.

CV_DIR  := $(HOME)/job_market_search/cv_resume
CV_PDF  := 2610_cv_public.pdf
JMP_DIR := $(HOME)/connection_policy_design/writing/paper
JMP_PDF := tan_provision_of_utility_infrastructure.pdf

OUT := static/pdf

all: cv jmp

cv:
	$(MAKE) -C $(CV_DIR) $(CV_PDF)
	cp $(CV_DIR)/$(CV_PDF) $(OUT)/taneugene_cv.pdf

jmp:
	$(MAKE) -C $(JMP_DIR) report
	cp $(JMP_DIR)/$(JMP_PDF) $(OUT)/tan_connection_charges.pdf

.PHONY: all cv jmp
