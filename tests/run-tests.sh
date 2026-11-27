
#!/bin/bash

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

MODULES=(
    network
    security
    load-balancer
    compute
    database
    storage
    iam
)

ENVIRONMENTS=(
    dev
    test
    prod
)

TEST_MODULES=(
    network
    security
)

echo "=========================================="
echo "       CLOUD5 - AUTOMATED TESTS"
echo "=========================================="

cd "$PROJECT_ROOT"

# TEST 1 : Verification des modules
echo ""
echo "[TEST 1] Checking Terraform modules..."

for module in "${MODULES[@]}"; do
    MODULE_DIR="$PROJECT_ROOT/modules/$module"

    if [ -f "$MODULE_DIR/main.tf" ]; then
        echo "[OK] Module $module"
    else
        echo "[ERROR] Module $module is missing"
        exit 1
    fi
done

# TEST 2 : Verification des environnements
echo ""
echo "[TEST 2] Checking environments..."

for env in "${ENVIRONMENTS[@]}"; do
    ENV_DIR="$PROJECT_ROOT/environments/$env"

    for file in main.tf variables.tf outputs.tf provider.tf versions.tf backend.tf terraform.tfvars.example; do
        if [ ! -f "$ENV_DIR/$file" ]; then
            echo "[ERROR] Missing $file in $env"
            exit 1
        fi
    done

    echo "[OK] Environment $env"
done

# TEST 3 : Formatage Terraform
echo ""
echo "[TEST 3] Checking Terraform formatting..."

terraform fmt -check -recursive

echo "[OK] Terraform formatting"

# TEST 4 : Validation des environnements sans backend S3
echo ""
echo "[TEST 4] Validating environments..."

for env in "${ENVIRONMENTS[@]}"; do
    ENV_DIR="$PROJECT_ROOT/environments/$env"

    echo ""
    echo "Validating $env..."

    # Creer un repertoire Terraform temporaire et isole
    ENV_TF_DATA_DIR="$(mktemp -d)"

    # Nettoyer le repertoire temporaire meme en cas d'erreur
    cleanup_env() {
        rm -rf "$ENV_TF_DATA_DIR"
    }
    trap cleanup_env EXIT

    # Initialisation sans backend distant
    TF_DATA_DIR="$ENV_TF_DATA_DIR" terraform -chdir="$ENV_DIR" init \
        -backend=false \
        -input=false \
        -no-color

    # Validation Terraform
    TF_DATA_DIR="$ENV_TF_DATA_DIR" terraform -chdir="$ENV_DIR" validate \
        -no-color

    # Nettoyage
    cleanup_env
    trap - EXIT

    echo "[OK] $env validation successful"
done

# TEST 5 : Tests natifs des modules Terraform
echo ""
echo "[TEST 5] Running native Terraform module tests..."

for module in "${TEST_MODULES[@]}"; do
    MODULE_DIR="$PROJECT_ROOT/modules/$module"

    echo ""
    echo "Testing module $module..."

    MODULE_TF_DATA_DIR="$(mktemp -d)"

    cleanup_module() {
        rm -rf "$MODULE_TF_DATA_DIR"
    }
    trap cleanup_module EXIT

    # Initialisation sans backend
    TF_DATA_DIR="$MODULE_TF_DATA_DIR" terraform -chdir="$MODULE_DIR" init \
        -backend=false \
        -input=false \
        -no-color

    # Execution des tests natifs
    TF_DATA_DIR="$MODULE_TF_DATA_DIR" terraform -chdir="$MODULE_DIR" test \
        -no-color

    cleanup_module
    trap - EXIT

    echo "[OK] $module tests successful"
done

echo ""
echo "=========================================="
echo "       ALL TESTS PASSED"
echo "=========================================="
