.PHONY: all clean

all: final_report.md 

# Analysis outputs

results/genre_table.md \
results/model_diagnostics.txt \
figures/Primary_genre_gambling_specific.png \
figures/Primary_genre_category.png \
figures/genre_rating_p.png \
figures/cat_rating_p.png \
figures/gam_spec_rating_p.png \
figures/coefficient_plot.png &: Analysis_code.R quit-gambling-apps.csv
	mkdir -p results
	mkdir -p figures
	Rscript Analysis_code.R
	
# Final report 

final_report.md: report_temp.md \
results/genre_table.md \
results/model_diagnostics.txt \
figures/Primary_genre_gambling_specific.png \
figures/Primary_genre_category.png \
figures/genre_rating_p.png \
figures/cat_rating_p.png \
figures/gam_spec_rating_p.png \
figures/coefficient_plot.png
	sed -e '/{{genre_table}}/r results/genre_table.md' \
	-e '/{{genre_table}}/d' \
	-e '/{{model_diagnostics}}/r results/model_diagnostics.txt' \
	-e '/{{model_diagnostics}}/d' \
	report_temp.md > final_report.md
	
# Clean

clean: 
	rm -f results/genre_table.md
	rm -f results/model_diagnostics.txt
	rm -f figures/*.png
	rm -f final_report.md
	
	