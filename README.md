# Calculator

A calculator application written in Java with two interchangeable frontends:

- **Swing desktop app** — buttons for digits 0-9, `+`, `-`, `*`, `/`, square root (`√`), `=`, decimal separator, and `C` (clear).
- **Web app** — same calculator core served by the JDK's built-in HTTP server (`com.sun.net.httpserver`), no external dependencies. Works in any browser, includes keyboard support.

Both frontends share the same `calculator.core.Calculator` logic, which uses `BigDecimal` for exact arithmetic (division by zero and square roots of negative numbers show an `Error` state).

## Requirements

- Java 11 or newer (Java 21 recommended)

## Build

Linux/macOS:

```bash
./build.sh
```

Windows (cmd):

```bat
build.cmd
```

## Run

Swing desktop app (default):

Linux/macOS:

```bash
./run.sh
# or explicitly:
./run.sh swing
```

Windows (cmd):

```bat
run.cmd
:: or explicitly:
run.cmd swing
```

Web application (starts a server on `http://localhost:8080`):

Linux/macOS:

```bash
./run.sh web
# custom port:
./run.sh web --port=9090
```

Windows (cmd):

```bat
run.cmd web
:: custom port:
run.cmd web --port=9090
```

Then open [http://localhost:8080](http://localhost:8080) in a browser.

## Python / Robot Framework setup

Creates a virtual environment (`.venv`) and installs the packages from `requirements.txt`
(Robot Framework, `requests`, SeleniumLibrary).

Linux/macOS:

```bash
./setup.sh
source .venv/bin/activate
```

Windows (cmd):

```bat
setup.cmd
.venv\Scripts\activate.bat
```

## Testing

Robot Framework test suites live under `tests/`:

| Suite                | What it tests                                  | Tags                |
|----------------------|------------------------------------------------|---------------------|
| `tests/02_swing`     | Swing UI via RemoteSwingLibrary                | `swing`             |
| `tests/03_web`       | Web UI via SeleniumLibrary                     | `web`, `selenium`   |
| `tests/01_smoketest` | Environment sanity checks for both frontends   | `smoke`, `swing`, `web`, `selenium` |

Prerequisites: Java 11+, a display for the Swing app (or Xvfb in CI), and the Python
environment from the setup above. The Swing tests use
[RemoteSwingLibrary](https://github.com/robotframework/RemoteSwingLibrary)
(jar expected under `tests/02_swing/lib/`, excluded from git via `*.jar` —
obtain `remoteswinglibrary-2.3.3.jar` from the
[releases page](https://github.com/robotframework/RemoteSwingLibrary/releases);
the two `SyntaxWarning`-causing invalid escape sequences in
`RemoteSwingLibrary.py`/`swinglibrary.py` are fixed by doubling the backslash
if you want warning-free output), which runs the keywords inside the Swing
process — plain Python Robot Framework, no Jython needed.

Run all suites (builds the app first if needed):

Linux/macOS:

```bash
./run_tests.sh
# only the swing suite:
./run_tests.sh --include swing
```

Windows (cmd):

```bat
run_tests.cmd
:: only the swing suite:
run_tests.cmd --include swing
```

Results and logs are written to `tests/results/`; `run_tests.cmd` deletes everything
except the HTML reports afterwards (`cleanup.cmd`).

## Layout

```
src/main/java/calculator/
├── Main.java                 # entrypoint, selects swing or web mode
├── core/Calculator.java      # shared calculator logic (BigDecimal)
├── swing/SwingCalculator.java# Swing GUI
└── web/WebCalculator.java    # JDK HttpServer + API
src/main/resources/web/
└── index.html                # web frontend (HTML/JS)
tests/
├── swing/                    # Swing UI tests (RemoteSwingLibrary + jar)
├── web/                      # Web UI tests (SeleniumLibrary)
└── smoketest/                # environment sanity checks
```

## Web API

`POST /api` with a plain-text command body; the response is the new display value.

| Command     | Effect                  |
|-------------|-------------------------|
| `digit:0` … `digit:9` | press a digit |
| `decimal`   | decimal separator       |
| `op:+` / `op:-` / `op:*` / `op:/` | operator |
| `sqrt`      | square root             |
| `equals`    | evaluate                |
| `clear`     | reset                   |

The server keeps the calculator state in memory and is intended for a single user (e.g. local use).