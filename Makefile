# Everything from scratch (clean first, so no stale output stays), then the link pages; render-* alone without cleaning
render: clean render-aufgaben render-folien render-veranstaltung render-skript write-teacher-link-pages

# Executed {python} cells run in the Python environment of the root folder (also the template for the students' project
# folders, see update-packages)
QUARTO = uv run --group render quarto

# Own project, loi-moi prepares c/ from bausteine/*/assignments as pre-render
render-aufgaben:
	$(QUARTO) render lernpfad/aufgaben

# Own project, loi-moi prepares c/ from bausteine/*/folien as pre-render
render-folien:
	$(QUARTO) render lernpfad/folien

# Own project, loi-moi prepares c/ from bausteine/veranstaltung/*/folien as pre-render
render-veranstaltung:
	$(QUARTO) render lernpfad/veranstaltung

# Book, loi-moi prepares c/ from bausteine/*/skript as pre-render
render-skript:
	$(QUARTO) render lernpfad/skript

# Preview of one file in bausteine/ with the format of its folder (formats in the root _quarto.yml), e.g.
# make preview FILE=bausteine/02-anfangswertprobleme/02-loesung-eine-unbekannte/folien/folien.qmd
# In VS Code the default build task (Cmd+Shift+B, .vscode/tasks.json) runs it for the open file
preview:
	@case "$(FILE)" in \
		*/folien/*) format=tinh-slides-typst ;; \
		*/skript/*) format=tinh-notes-html ;; \
		*/aufgaben/*) format=tinh-assignments-html ;; \
		*) echo "FILE must be in a folder folien/, skript/ or aufgaben/: $(FILE)"; exit 1 ;; \
	esac; \
	$(QUARTO) preview "$(FILE)" --to $$format

# Teacher link pages of loi-moi (links.html, links-site.html in lernpfad/), not published
write-teacher-link-pages:
	quarto run _extensions/matthiasbaitsch/loimoi/write-teacher-link-pages.ts lernpfad

# Check the published pages from the link page of loi-moi (written by write-teacher-link-pages) and the links on
# them, with lychee (brew install lychee), also run on GitHub after deploying. At most 16 requests at a time and at least
# 200 ms between requests to the same host, otherwise GitHub Pages answers single requests with 503
check-links:
	grep -o 'https://matthiasbaitsch\.github\.io/[^"<]*\.html' lernpfad/links-site.html | sort -u \
		| xargs lychee --no-progress --max-concurrency 16 --host-request-interval 200ms --max-retries 5 --retry-wait-time 10

# Check the links in the Moodle course (URL activities and texts) through the web service, only locally: token in
# ~/.config/moodle/token (not in the repo), sent by POST. jq unescapes the JSON, links to Moodle itself are skipped
MOODLE = https://moodle.hs-bochum.de/webservice/rest/server.php
MOODLE_COURSE = 11680
MOODLE_CONTENTS = curl -s "$(MOODLE)?moodlewsrestformat=json&wsfunction=core_course_get_contents&courseid=$(MOODLE_COURSE)" \
	--data-urlencode "wstoken=$$(tr -d '[:space:]' < ~/.config/moodle/token)"

# Each broken and each redirected link (lychee lists redirects only with -v) with section, activity and the link to
# edit the activity, then the summary
MOODLE_REPORT = def where($$url): $$contents[0][] | .name as $$section | .modules[] \
	| select(any(.. | strings; contains($$url))) \
	| "  \($$section) → \(.name)\n  https://moodle.hs-bochum.de/course/modedit.php?update=\(.id)\n"; \
	(.error_map[][] | "\(.status.code // .status.text) \(.url)", where(.url)), \
	(.redirect_map[][] | "\(.redirects[0].code) \(.origin) → \(.redirects[-1].url)", where(.origin)), \
	"\(.errors) broken and \(.redirects) redirected of \(.unique) links", \
	(select(.errors == 0 and .redirects == 0) | ["🎉","✨","🌈","🚀","🍀","🌟","🥳","💯","🦄","🌻"] as $$e \
	| now as $$t | (($$t - ($$t | floor)) * 1000 | floor) as $$r \
	| [range(3) | $$e[($$r + . * 7) % ($$e | length)]] | join(" "))

check-moodle-links:
	@contents=$$(mktemp); result=$$(mktemp); \
	$(MOODLE_CONTENTS) > $$contents; \
	jq -r '.. | strings' $$contents | lychee --no-progress -v --format json --exclude 'moodle\.hs-bochum\.de' - > $$result; \
	status=$$?; \
	jq -r --slurpfile contents $$contents '$(MOODLE_REPORT)' $$result; \
	rm $$contents $$result; \
	exit $$status

# Update extensions tinh and loi-moi (_extensions/) and brand of Hochschule Bochum (_brand/)
update-extension:
	quarto update matthiasbaitsch/quarto-tinh --no-prompt
	quarto update matthiasbaitsch/quarto-loi-moi --no-prompt
	quarto use brand matthiasbaitsch/hsbo-brand --force

# At the start of the semester: update package versions in the root folder and copy pyproject.toml and uv.lock into the
# project folders of the students' folder structure
STUDENT_FOLDERS = bausteine/veranstaltung/ordner-einrichten/folien/zip/numerische-mathematik
update-packages:
	uv lock --upgrade
	cp pyproject.toml uv.lock $(STUDENT_FOLDERS)/projekt-aufgaben
	cp pyproject.toml uv.lock $(STUDENT_FOLDERS)/projekt-folien

clean:
	rm -rf lernpfad/*/c
	rm -rf __output
	rm -rf _freeze
