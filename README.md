
## Getting Started


rename setAppName --targets ios,android --value "El Medico Academy"

rename setAppName --targets ios --value ""
rename setAppName --targets android --value ""


rename setBundleId --targets android,ios --value "com.elmedico.academy.app"

rename setBundleId --targets ios --value ""
rename setBundleId --targets android --value ""

dart run flutter_launcher_icons:main

