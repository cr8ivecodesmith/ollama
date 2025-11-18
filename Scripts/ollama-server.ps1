# Ollama Server Script
# Reads configuration from ollama-server.conf in the root directory

$rootDir = Split-Path $PSScriptRoot -Parent
$configPath = Join-Path $rootDir "ollama-server.conf"

# Default values
$defaults = @{
    SRC_DIR = "Src\2.3.0b20250725"
    no_proxy = "localhost,127.0.0.1"
    OLLAMA_NUM_GPU = "999"
    OLLAMA_CONTEXT_LENGTH = "4096"
    OLLAMA_MODEL_SOURCE = "ollama"
    OLLAMA_NUM_PARALLEL = "2"
    OLLAMA_SET_OT = "exps=CPU"
    OLLAMA_KEEP_ALIVE = "10m"
    OLLAMA_HOST = "127.0.0.1:11434"
    SYCL_PI_LEVEL_ZERO_USE_IMMEDIATE_COMMANDLISTS = "0"
    ZES_ENABLE_SYSMAN = "1"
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
$env:OLLAMA_NUM_GPU = $defaults["OLLAMA_NUM_GPU"]
$env:OLLAMA_CONTEXT_LENGTH = $defaults["OLLAMA_CONTEXT_LENGTH"]
$env:OLLAMA_MODEL_SOURCE = $defaults["OLLAMA_MODEL_SOURCE"]
$env:SYCL_PI_LEVEL_ZERO_USE_IMMEDIATE_COMMANDLISTS = $defaults["SYCL_PI_LEVEL_ZERO_USE_IMMEDIATE_COMMANDLISTS"]
$env:OLLAMA_NUM_PARALLEL = $defaults["OLLAMA_NUM_PARALLEL"]
$env:OLLAMA_SET_OT = $defaults["OLLAMA_SET_OT"]
$env:OLLAMA_KEEP_ALIVE = $defaults["OLLAMA_KEEP_ALIVE"]
$env:OLLAMA_HOST = $defaults["OLLAMA_HOST"]
$env:no_proxy = $defaults["no_proxy"]
$env:ZES_ENABLE_SYSMAN = $defaults["ZES_ENABLE_SYSMAN"]


# Run the main command
& "$SRC_DIR\ollama.exe" serve