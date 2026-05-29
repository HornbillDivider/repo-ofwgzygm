#!/usr/bin/env bash
#
# generate_readme.sh - Generate a standardized README.md for a project repository.
#
# Usage:
#   ./generate_readme.sh [OPTIONS]
#
# Options:
#   -n, --name NAME          Project name (default: current directory name)
#   -d, --description DESC   Short project description
#   -o, --output FILE        Output file path (default: README.md in current dir)
#   -h, --help               Show this help message
#
# The generated README includes the following sections:
#   - Project Description
#   - Installation
#   - Usage
#   - Contributing

set -euo pipefail

# ──────────────────────────────────────────────
# Defaults
# ──────────────────────────────────────────────
PROJECT_NAME="$(basename "$(pwd)")"
DESCRIPTION=""
OUTPUT_FILE="README.md"

# ──────────────────────────────────────────────
# Helpers
# ──────────────────────────────────────────────
usage() {
    sed -n '2,/^$/s/^# \?//p' "$0"
    exit 0
}

die() { echo "Error: $*" >&2; exit 1; }

# ──────────────────────────────────────────────
# Parse arguments
# ──────────────────────────────────────────────
while [[ $# -gt 0 ]]; do
    case "$1" in
        -n|--name)        PROJECT_NAME="$2"; shift 2 ;;
        -d|--description) DESCRIPTION="$2";  shift 2 ;;
        -o|--output)      OUTPUT_FILE="$2";  shift 2 ;;
        -h|--help)        usage ;;
        *)                die "Unknown option: $1" ;;
    esac
done

# If no description was provided, use a sensible placeholder
if [[ -z "$DESCRIPTION" ]]; then
    DESCRIPTION="A brief description of what ${PROJECT_NAME} does and the problem it solves."
fi

# ──────────────────────────────────────────────
# Generate the README
# ──────────────────────────────────────────────
cat > "$OUTPUT_FILE" <<EOF
# ${PROJECT_NAME}

## Description

${DESCRIPTION}

## Installation

### Prerequisites

- List any software, tools, or libraries that must be installed beforehand.

### Steps

1. Clone the repository:

   \`\`\`bash
   git clone https://github.com/<owner>/${PROJECT_NAME}.git
   cd ${PROJECT_NAME}
   \`\`\`

2. Install dependencies:

   \`\`\`bash
   # Add the install command for your project, for example:
   # npm install
   # pip install -r requirements.txt
   # bundle install
   \`\`\`

3. Configure the project (if applicable):

   \`\`\`bash
   cp .env.example .env
   # Edit .env with your settings
   \`\`\`

## Usage

Provide instructions and examples for how to use the project:

\`\`\`bash
# Example command or code snippet
# ./run.sh
\`\`\`

For more detailed examples, please refer to the [documentation](#).

## Contributing

Contributions are welcome! Please follow the steps below to get started:

1. **Fork** the repository.
2. **Create a feature branch:**

   \`\`\`bash
   git checkout -b feature/your-feature-name
   \`\`\`

3. **Commit your changes** with clear, descriptive messages:

   \`\`\`bash
   git commit -m "Add a brief description of your change"
   \`\`\`

4. **Push** to your fork:

   \`\`\`bash
   git push origin feature/your-feature-name
   \`\`\`

5. **Open a Pull Request** against the \`main\` branch of this repository.

### Guidelines

- Follow the existing code style and conventions.
- Write clear commit messages.
- Add or update tests for any new functionality.
- Update documentation as needed.

## License

This project is licensed under the terms of the [MIT License](LICENSE).
EOF

echo "Generated ${OUTPUT_FILE} for project '${PROJECT_NAME}'."
