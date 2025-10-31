# DailyMoo

## Dev Environment setup

### Android

| Name | Version | Links
|----------|----------|----------|
| Operating System | Windows 10/11 ||
| Java SDK | 21 | [Download](https://download.oracle.com/java/21/latest/jdk-21_windows-x64_bin.zip)|
| Kotlin | 2.1.0 | |
| Gradle | 8.9    | |
| AGP(Android Gradle Plugin) |8.9||
| compileSdk / targetSdk |34||
| NDK |27.0.12077973||
| Android Studio |||

### Setting Jdk

- [Download](https://download.oracle.com/java/21/latest/jdk-21_windows-x64_bin.zip)
- Unizip and keep it in a directory.
- In system environment variale add/modify JAVA_HOME
- In path add %JAVA_HOME%\bin
- Open CMD, check java version by `java --version`. It should be `21.0.9`.

### Setting NDK

- Open android studio
- Go to sdk tools.
- Make sure NDK(side-by-side) is installed.
- Make sure ANDROID STUDIO COMMAND LINE TOOLS (latest) is installed.
- Then open cmd
- `cd C:\Users\dines\AppData\Local\Android\Sdk\cmdline-tools\latest\bin`
- `.\sdkmanager.bat "ndk;27.0.12077973"`
- ` .\sdkmanager.bat --licenses`

### Setting Codebase

- `git pull`
- `git checkout v4.9.8`
- `git checkout -b v4.9.8-supriya`
- `git push`

### Clearing Cache

- `flutter clean`
- `rd /s /q .dart_tool`
- `rd /s /q build`
- `rd /s /q android\.gradle`
- `rd /s /q android\build`
- `rd /s /q "%LOCALAPPDATA%\Android\Sdk\.gradle"`
- `flutter pub cache clean`
- `flutter pub cache repair`
- `cd android`
- `.\gradlew clean`
- `cd ..`
- `flutter pub get`

### Android Studio configure JDK


### Gradlew command:

#### Get version

`.\gradlew --version`

#### Stopping deamons

`.\gradlew --stop`

#### Cleaning build cache

`.\gradlew cleanBuildCache`

#### Updating 

<!-- flutter pub run build_runner build --delete-conflicting-outputs  -->