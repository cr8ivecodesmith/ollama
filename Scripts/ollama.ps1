# Ollama Script
# Reads configuration from ollama.conf in the root directory
# Passes arguments to ollama.exe

param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Args
)

$rootDir = Split-Path $PSScriptRoot -Parent
$configPath = Join-Path $rootDir "ollama.conf"

# Default values
$defaults = @{
    SRC_DIR = "Src\2.3.0b20250725"
    no_proxy = "localhost,127.0.0.1"
    OLLAMA_CONTEXT_LENGTH = "4096"
    OLLAMA_MODEL_SOURCE = "ollama"
    SYCL_PI_LEVEL_ZERO_USE_IMMEDIATE_COMMANDLISTS = "1"
    OLLAMA_NUM_PARALLEL = "1"
    OLLAMA_SET_OT = "exps=CPU"
}

# Read config file if it exists
if (Test-Path $configPath) {
    $configLines = Get-Content $configPath
    foreach ($line in $configLines) {
        if ($line -notmatch '^#') {
            if ($line -match '^(\w+)=(.*)$') {
                $key = $matches[1].Trim()
                $value = $matches[2].Trim()
                if ($defaults.ContainsKey($key)) {
                    $defaults[$key] = $value
                }
            }
        }
    }
}

# Set SRC_DIR
$SRC_DIR = Join-Path $rootDir $defaults["SRC_DIR"]

# Set environment variables
$env:no_proxy = $defaults["no_proxy"]
$env:OLLAMA_CONTEXT_LENGTH = $defaults["OLLAMA_CONTEXT_LENGTH"]
$env:OLLAMA_MODEL_SOURCE = $defaults["OLLAMA_MODEL_SOURCE"]
$env:SYCL_PI_LEVEL_ZERO_USE_IMMEDIATE_COMMANDLISTS = $defaults["SYCL_PI_LEVEL_ZERO_USE_IMMEDIATE_COMMANDLISTS"]
$env:OLLAMA_NUM_PARALLEL = $defaults["OLLAMA_NUM_PARALLEL"]
$env:OLLAMA_SET_OT = $defaults["OLLAMA_SET_OT"]

# Run the command with passed arguments
& "$SRC_DIR\ollama.exe" @Args
