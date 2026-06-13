# Preserve all PayU related classes
-keep class com.payu.** { *; }
-dontwarn com.payu.**

# Preserve OlaMoney SDK
-keep class com.payu.olamoney.** { *; }
-dontwarn com.payu.olamoney.**

# Preserve PayU Card Scanner
-keep class com.payu.cardscanner.** { *; }
-dontwarn com.payu.cardscanner.**

# Preserve PayU QR Scanner
-keep class com.payu.ppiscanner.** { *; }
-dontwarn com.payu.ppiscanner.**

# Preserve any XML stream related classes
-keep class javax.xml.stream.** { *; }
-dontwarn javax.xml.stream.**

# Preserve BouncyCastle SSL classes
-keep class org.bouncycastle.** { *; }
-dontwarn org.bouncycastle.**

# Preserve Conscrypt
-keep class org.conscrypt.** { *; }
-dontwarn org.conscrypt.**

# Firebase (optional but safe)
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**
