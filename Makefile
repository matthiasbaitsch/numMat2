render: render-aufgaben render-folien render-veranstaltung render-skript write-teacher-link-pages

# Executed {python} cells run in the Python environment of the root folder (copy of the template, see copy-templates)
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

# Teacher link pages of loi-moi (links.html, links-site.html in lernpfad/), not published
write-teacher-link-pages:
	quarto run _extensions/matthiasbaitsch/loimoi/write-teacher-link-pages.ts lernpfad

# Check the published pages from the link page of loi-moi (written by write-teacher-link-pages) and the links on
# them, with lychee (brew install lychee), also run on GitHub after deploying
check-links:
	grep -o 'https://matthiasbaitsch\.github\.io/[^"<]*\.html' lernpfad/links-site.html | sort -u \
		| xargs lychee --no-progress --max-retries 5 --retry-wait-time 10

# Check the links in the Moodle course (URL activities and texts) through the web service, only locally: token in
# ~/.config/moodle/token (not in the repo), sent by POST. jq unescapes the JSON, links to Moodle itself are skipped
MOODLE = https://moodle.hs-bochum.de/webservice/rest/server.php
MOODLE_COURSE = 11680

check-moodle-links:
	curl -s "$(MOODLE)?moodlewsrestformat=json&wsfunction=core_course_get_contents&courseid=$(MOODLE_COURSE)" \
		--data-urlencode "wstoken=$$(tr -d '[:space:]' < ~/.config/moodle/token)" \
		| jq -r '.. | strings' \
		| lychee --no-progress --exclude 'moodle\.hs-bochum\.de' -

# Update extensions tinh and loi-moi (_extensions/) and brand of Hochschule Bochum (_brand/)
update-extension:
	quarto update matthiasbaitsch/quarto-tinh --no-prompt
	quarto update matthiasbaitsch/quarto-loi-moi --no-prompt
	quarto use brand matthiasbaitsch/hsbo-brand --force

# Copy pyproject.toml, uv.lock and workspace file from bausteine/_templates to all project folders, including the
# folder structure for the students (bausteine/veranstaltung/*/folien/zip/*/projekt-*), and pyproject.toml and uv.lock to
# the root folder. Workspace name in bausteine from folder and block without number (aufgaben-grundlagen), in the
# folder structure like the folder.
copy-templates:
	julia skripte/copy-templates.jl

# At the start of the semester: update package versions in the template lock file and distribute
update-packages:
	cd bausteine/_templates && uv lock --upgrade
	julia skripte/copy-templates.jl

clean:
	rm -rf lernpfad/*/c
	rm -rf __output
	rm -rf _freeze
