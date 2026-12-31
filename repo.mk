# blood_music: headless OSchema binary RPC backend + CLI (`hmusic`, server/) and native GPU PoraUI window (`hmusic_ui`, ui/).
NAME     = hmusic
CONTRACT = blood_music
DIR      = server
PKG      = music_server
UI_HOME ?= $(if $(wildcard $(HOME)/.local/blood-ui-0.0.28),$(HOME)/.local/blood-ui-0.0.28,$(HOME)/.local/blood-ui)
OWN_LIBS := $(addprefix lib/,$(shell cat lib.own))

##@ Desktop Window (ui/)
.PHONY: ui app install-ui ui-run run-ui test-libs test-server test-app snap docs-check docs-build
ui: libs ## Build the native GPU desktop window in target/hmusic_ui
	@[ -e package.lock ] || $(BLOOD) pkg lock
	@mkdir -p target
	@$(BLOOD_LIB)/scripts/build_window.py hmusic_ui.main target/hmusic_ui.new && mv -f target/hmusic_ui.new target/hmusic_ui

# The build farm runs `release` and then `app`, collecting target/hmusic and target/hmusic_ui.
app: ui

install-ui: ui ## Build and install hmusic_ui into ~/hero/bin
	@mkdir -p $(BIN) && cp target/hmusic_ui $(BIN)/hmusic_ui.new && mv -f $(BIN)/hmusic_ui.new $(BIN)/hmusic_ui

# `make install` builds and installs both hmusic (backend) and hmusic_ui (frontend).
install: install-ui

ui-run: ui ## Launch the desktop Blood Music window
	@exec $(wildcard $(UI_HOME)/bin/ui-run) target/hmusic_ui

# `make run` builds and installs both front and back, restarts the backend, and opens the UI window.
run: run-ui
run-ui: install ## Build front & back, restart hmusic, and open hmusic_ui
	@$(BIN)/$(NAME) --restart || true
	@exec $(wildcard $(UI_HOME)/bin/ui-run) $(BIN)/hmusic_ui

##@ Verification & Docs
test-libs: libs ## Run unit tests for all lib/music_* libraries
	@$(BLOOD) test --guard $(OWN_LIBS)

test-server: gen ## Run unit tests for the headless OSchema RPC server
	@$(BLOOD) test --guard server

test-app: ui ## Run hostless PoraUI harness tests for hmusic_ui
	@if [ "$$(uname -s)" = Darwin ]; then $(BLOOD) test --guard ui; \
	else cd "target/window-$$(sed -n 's/.*toolchain: *"\([^"]*\)".*/\1/p' workspace.blood)" && $(BLOOD) test --guard ui; fi

snap: ui ## Capture headless PNG screenshots of key studio scenes
	@mkdir -p target/snaps
	@for s in create library studio spin visuals editor prompts settings generate_modal; do \
	  $(wildcard $(UI_HOME)/bin/ui-run) target/hmusic_ui --scene $$s --theme dark --size 1280x820 --snap target/snaps/$${s}_dark.png || exit 1; \
	done
	@$(wildcard $(UI_HOME)/bin/ui-run) target/hmusic_ui --scene create --theme light --size 1280x820 --snap target/snaps/create_light.png
	@python3 -c 'import pathlib, struct; files = ["target/snaps/create_dark.png","target/snaps/library_dark.png","target/snaps/studio_dark.png","target/snaps/spin_dark.png","target/snaps/visuals_dark.png","target/snaps/editor_dark.png","target/snaps/prompts_dark.png","target/snaps/settings_dark.png","target/snaps/generate_modal_dark.png","target/snaps/create_light.png"]; bad = [f for f in files if not pathlib.Path(f).read_bytes().startswith(b"\x89PNG\r\n\x1a\n") or len(pathlib.Path(f).read_bytes()) <= 2048 or struct.unpack(">II", pathlib.Path(f).read_bytes()[16:24])[0] < 1280]; assert not bad, f"invalid pngs: {bad}"; print(f"OK: verified {len(files)} GPU-textured PNG captures in target/snaps/")'

docs-check: ## Validate manual processing order with hdocs
	@hdocs check docs/blood_music_manual

docs-build: ## Strictly build Blood Music manual (PDF + ebook)
	@hdocs build docs/blood_music_manual --strict

##@ Local ACE Music V1 Flash MLX Engine (Apple Silicon)
.PHONY: models mlx-start mlx-stop mlx-status
models: ## Install acemusic Apple MLX engine + download ~13 GB Flash weights into ~/hero/var/blood_music/models
	@mkdir -p "$(HOME)/hero/bin" "$(HOME)/hero/var/blood_music/models"
	@if [ ! -x "$(HOME)/hero/bin/acemusic" ]; then \
	  curl -fsSL https://github.com/ACE-Music/ACE-Music-V1-Flash/releases/latest/download/install.sh | ACEMUSIC_INSTALL_DIR="$(HOME)/hero/bin" sh; \
	fi
	@$(HOME)/hero/bin/acemusic setup
	@$(HOME)/hero/bin/acemusic download --models "$(HOME)/hero/var/blood_music/models"

mlx-start: ## Start the resident ACE Music V1 Flash MLX engine on http://127.0.0.1:23765
	@$(HOME)/hero/bin/acemusic service start --models "$(HOME)/hero/var/blood_music/models"

mlx-stop: ## Stop the resident ACE Music V1 Flash MLX engine
	@$(HOME)/hero/bin/acemusic service stop

mlx-status: ## Check readiness of the local MLX engine
	@curl -sS http://127.0.0.1:23765/api/info || echo '{"readiness":"offline"}'
