# Ollama Wrapper for ipex-llm

This repository contains a custom wrapper to use the [ipex-llm](https://github.com/intel/ipex-llm) on an Intel ARC laptop (e.g., Lunar Lake).

## Features
- Reads configuration from `ollama-server.conf`.
- Sets environment variables dynamically based on the configuration file.
- Provides scripts to run `ollama.exe` with ease.

## Setup Instructions

### 1. Add `Scripts` Folder to Windows PATH
To simplify usage, add the `Scripts` folder to your Windows PATH environment variable:
1. Open the Start Menu and search for "Environment Variables."
2. Click on "Edit the system environment variables."
3. In the System Properties window, click on "Environment Variables."
4. Under "System variables," find the `Path` variable and click "Edit."
5. Click "New" and add the full path to the `Scripts` folder (e.g., `C:\Users\matt\Apps\ollama\Scripts`).
6. Click "OK" to save and close all dialogs.

### 2. Set PowerShell Execution Policy to Unrestricted
To allow the execution of the provided PowerShell scripts, set the execution policy to unrestricted:
1. Open PowerShell as Administrator.
2. Run the following command:
   ```powershell
   Set-ExecutionPolicy Unrestricted -Scope CurrentUser
   ```
3. Confirm the change by typing `Y` and pressing Enter.

### 3. Configure `ollama-server.conf`
Edit the `ollama-server.conf` file in the root directory to customize the behavior of the scripts. Uncomment and modify the variables as needed. Commented variables will use their default values.

### 4. Usage
- **ollama-server.ps1**: Starts the Ollama server.
- **ollama.ps1**: Passes arguments directly to `ollama.exe`. For example:
  ```powershell
  .\ollama.ps1 pull some-model
  .\ollama.ps1 run ...
  ```

## Notes
- This wrapper is optimized for Intel ARC laptops (Lunar Lake).
- Ensure you have the required dependencies and drivers installed for ipex-llm.
- This includes the bundled executables for the nightly build `2.30.0b20250725` for convenience.

For more details, visit the [ipex-llm GitHub repository](https://github.com/intel/ipex-llm).