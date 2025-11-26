# Paper Plugin Boilerplate (Windows)

A starter template for developing Minecraft Paper plugins on Windows. This project is configured to use dynamic environment variables for easy setup across different machines.

> [!IMPORTANT]
> This template is designed for **Windows** environments using PowerShell/CMD.

## Requirements

- **Java 21** (or the version specified in `pom.xml`)
- **Maven** (installed and added to PATH, or pointed to via `.env`)
- **Paper Server** (for testing)

## Setup

### 1. Clone the Repository

Clone this repository to your local machine.

### 2. Configure Environment Variables

1.  Copy `.env.example` to a new file named `.env`.
2.  Open `.env` and configure the paths:
    - `MAVEN_PATH`: Path to your `mvn.cmd` (or just `mvn` if it's in your PATH).
    - `SERVER_PLUGINS_DIR`: Absolute path to your server's `plugins` folder.

```properties
MAVEN_PATH=mvn
SERVER_PLUGINS_DIR=C:\Minecraft\Server\plugins
```

### 3. Customize Project Details

You **MUST** update the following files to match your new plugin's identity:

#### `pom.xml`

Update the project coordinates and name:

```xml
<groupId>your.group.id</groupId>
<artifactId>plugin-name</artifactId>
<name>PluginName</name>
```

#### `src/main/resources/plugin.yml`

Update the plugin name and main class path:

```yaml
name: PluginName
main: your.group.id.pluginname.TemplatePlugin
```

#### Java Package

Refactor the Java package `io.paulkolle.testproject` to match your `groupId` and `artifactId`.

## Usage

### Build the Plugin

Run `build.bat` to compile the project.

```cmd
build.bat
```

### Deploy to Server

Run `copy_plugin.bat` to copy the latest built JAR to your configured server plugins directory.

```cmd
copy_plugin.bat
```

## Workflow

1.  Write code.
2.  Run `build.bat`.
3.  Run `copy_plugin.bat`.
4.  Reload/Restart your server to test.
