.PHONY: bundle

# Zet een listener aan die automatisch bij aanpassingen de pagina update
watch: bundle
	@typst watch \
		--format bundle \
		--features bundle,html \
		bundle.typ \
		./html

build: bundle
	@typst compile \
		--format bundle \
		--features bundle,html \
		bundle.typ \
		./html

# Maakt de `bundle.typ`, dit is een bestand met daarin alle `.typ` bestanden en
# ook de assets. Hiervoor wordt het volgende gehanteerd:
#
# - Assets importeren als `#asset(path, read(path))`
# - Typst bestanden importeren als `#include(path)`
# 	- Dit betekend wel dat de typst bestanden zelf netjes alles rondom document
# 	  moeten zetten
bundle:
	@echo "[bundle] Cleaning up"
	rm -f "./bundle.typ"
	@echo '// Auto generated' > bundle.typ
	@cat "./conf.typ" >> bundle.typ

	@echo "[bundle] Adding static assets"
	@for f in $$(find ./static -type f); do \
		echo "#asset(\"$$f\", read(\"$$f\", encoding: none))" >> bundle.typ; \
	done

	@echo "[bundle] Adding typst files"
	@for f in $$(find ./typst -type f | grep -e '\.typ$$'); do \
		echo "#include \"$$f\"" >> bundle.typ; \
	done
