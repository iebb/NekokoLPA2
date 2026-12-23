# The Go engine finds these classes and methods by name over JNI.
-keep class go.** { *; }
-keep class mobilecore.** { *; }
-keep class * implements mobilecore.Host { *; }
