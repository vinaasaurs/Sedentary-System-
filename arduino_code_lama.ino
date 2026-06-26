#include <WiFi.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>
#include <Wire.h>
#include <MPU6050_tockn.h>

// ==============================
// KONFIGURASI WIFI & API
// ==============================

const char* ssid = "INPINIX";
const char* password = "admin123";
                        
const char* serverUrl = "http://10.244.188.189:8000/api/ingest";

const char* apiKey = "espkadal123";
const char* userEmail = "kadal@mail.com";

// ==============================
// PIN & SENSOR
// ==============================

const int buzzerPin = 5;

MPU6050 mpu6050(Wire);

// ==============================
// TIMER PENGIRIMAN DATA
// ==============================

unsigned long lastTime = 0;
const unsigned long timerDelay = 5000;

// ==============================
// SETUP
// ==============================

void setup() {

  Serial.begin(115200);

  pinMode(buzzerPin, OUTPUT);
  digitalWrite(buzzerPin, LOW);

  // ==========================
  // Inisialisasi I2C MPU6050
  // ==========================

  Wire.begin(21, 22);
  Wire.setClock(100000);

  Serial.println("Menghubungkan MPU6050...");

  mpu6050.begin();

  Serial.println("Kalibrasi sensor...");
  delay(1000);

  mpu6050.calcGyroOffsets(true);

  Serial.println("MPU6050 Ready!");

  // ==========================
  // Koneksi WiFi
  // ==========================

  WiFi.begin(ssid, password);

  Serial.print("Connecting to WiFi");

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println("\nWiFi Terhubung!");
}

// ==============================
// LOOP
// ==============================

void loop() {

  // Update data sensor
  mpu6050.update();

  // ==========================
  // Ambil data accelerometer
  // ==========================

  float ax_raw = mpu6050.getAccX();
  float ay_raw = mpu6050.getAccY();
  float az_raw = mpu6050.getAccZ();

  // ==========================
  // Mapping Aktivitas
  // ==========================

  String activity = "berjalan";

  if (
    abs(az_raw) > abs(ay_raw) &&
    abs(az_raw) > abs(ax_raw) &&
    abs(az_raw) > 0.60
  ) {
    activity = "duduk";
  }

  else if (
    abs(ax_raw) > abs(ay_raw) &&
    abs(ax_raw) > abs(az_raw) &&
    abs(ax_raw) > 0.60
  ) {
    activity = "berbaring";
  }

  // ==========================
  // Serial Monitor Debug
  // ==========================

  Serial.print("X:");
  Serial.print(ax_raw, 2);

  Serial.print(" Y:");
  Serial.print(ay_raw, 2);

  Serial.print(" Z:");
  Serial.print(az_raw, 2);

  Serial.print(" | Status: ");
  Serial.println(activity);

  // ==========================
  // Pengiriman API tiap 5 detik
  // ==========================

  if ((millis() - lastTime) > timerDelay) {

    if (WiFi.status() == WL_CONNECTED) {

      Serial.println(">>> Mengirim data ke API...");

      sendData(activity);

    } else {

      Serial.println("WiFi Disconnected!");
    }

    lastTime = millis();
  }

  delay(200);
}

// ==============================
// FUNCTION SEND API
// ==============================

void sendData(String act) {

  HTTPClient http;

  http.begin(serverUrl);

  http.addHeader("Content-Type", "application/json");
  http.addHeader("X-API-KEY", apiKey);

  // ==========================
  // JSON Request
  // ==========================

  StaticJsonDocument<200> doc;

  doc["email"] = userEmail;
  doc["activity"] = act;
  doc["sitting_duration"] = 0;

  String jsonStr;

  serializeJson(doc, jsonStr);

  // ==========================
  // POST Request
  // ==========================

  int httpResponseCode = http.POST(jsonStr);

  if (httpResponseCode > 0) {

    String response = http.getString();

    Serial.print("HTTP Response code: ");
    Serial.println(httpResponseCode);

    Serial.println("Response body: " + response);

    // ==========================
    // Parsing Response JSON
    // ==========================

    StaticJsonDocument<200> resDoc;

    DeserializationError error =
      deserializeJson(resDoc, response);

    // ==========================
    // Trigger Buzzer dari API
    // ==========================

    if (!error && resDoc["buzzer"] == true) {

      Serial.println("!!! PERINTAH API: BUZZER NYALA !!!");

      digitalWrite(buzzerPin, HIGH);

      delay(1000);

      digitalWrite(buzzerPin, LOW);
    }

  } else {

    Serial.print("Error code: ");
    Serial.println(httpResponseCode);
  }

  http.end();
}