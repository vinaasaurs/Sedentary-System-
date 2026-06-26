#include <WiFi.h>
#include <HTTPClient.h>
#include <ArduinoJson.h>
#include <Wire.h>
#include <MPU6050_tockn.h>


// KONFIGURASI WIFI & API


const char* ssid = "FAMILY KOST";
const char* password = "zakyza15";

const char* commandUrl =
"http://192.168.100.36:8000/api/command";

const char* commandDoneUrl =
"http://192.168.100.36:8000/api/command/done";

const char* serverUrl = "http://192.168.100.36:8000/api/ingest";

const char* apiKey = "6767";
const char* userEmail = "shdy@gmail.com";


// PIN & SENSOR


const int buzzerPin = 5;

MPU6050 mpu6050(Wire);


// TIMER PENGIRIMAN DATA


unsigned long lastTime = 0;
const unsigned long timerDelay = 5000;  // Send API setiap 5 detik


// TRACKING DURASI DUDUK 


unsigned long activityStartTime = 0;

int currentActivityDuration = 0;

String previousActivity = "";

// SETUP


void setup() {

  Serial.begin(115200);

  pinMode(buzzerPin, OUTPUT);
  digitalWrite(buzzerPin, LOW);


  // Inisialisasi I2C MPU6050


  Wire.begin(21, 22);
  Wire.setClock(100000);

  Serial.println("Menghubungkan MPU6050...");

  mpu6050.begin();

  Serial.println("Kalibrasi sensor...");
  delay(1000);

  mpu6050.calcGyroOffsets(true);

  Serial.println("MPU6050 Ready!");


  // Koneksi WiFi


  WiFi.begin(ssid, password);

  Serial.print("Connecting to WiFi");

  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println("\nWiFi Terhubung!");
}


// LOOP


void loop() {

  checkCommand();

  // Update data sensor
  mpu6050.update();


  // Ambil data accelerometer


  float ax_raw = mpu6050.getAccX();
  float ay_raw = mpu6050.getAccY();
  float az_raw = mpu6050.getAccZ();


  // Mapping Aktivitas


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


  // UPDATE DURASI DUDUK 


  updateActivityDuration(activity);


  // Serial Monitor Debug


  Serial.print("X:");
  Serial.print(ax_raw, 2);

  Serial.print(" Y:");
  Serial.print(ay_raw, 2);

  Serial.print(" Z:");
  Serial.print(az_raw, 2);

  Serial.print(" | Status: ");
  Serial.print(activity);

  Serial.print(" | Duration: ");
  Serial.print(currentActivityDuration);
  Serial.println("s");


  // Pengiriman API tiap 5 detik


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


// FUNCTION: UPDATE DURASI DUDUK 


void updateActivityDuration(String activity)
{
    unsigned long now = millis();

    if (activity != previousActivity)
    {
        activityStartTime = now;
        currentActivityDuration = 0;

        Serial.println("Activity Changed");
    }
    else
    {
        currentActivityDuration =
            (now - activityStartTime) / 1000;
    }

    previousActivity = activity;
}


// FUNCTION SEND API


void sendData(String act) {

  HTTPClient http;

  http.begin(serverUrl);

  http.addHeader("Content-Type", "application/json");
  http.addHeader("X-API-KEY", apiKey);


  // JSON Request (FIXED!)


  StaticJsonDocument<200> doc;

  doc["email"] = userEmail;
  doc["activity"] = act;
  doc["sitting_duration"] = 
  (currentActivityDuration / 60);

  String jsonStr;

  serializeJson(doc, jsonStr);

  Serial.print("JSON Sent: ");
  Serial.println(jsonStr);


  // POST Request


  int httpResponseCode = http.POST(jsonStr);

  if (httpResponseCode > 0) {

    String response = http.getString();

    Serial.print("HTTP Response code: ");
    Serial.println(httpResponseCode);

    Serial.println("Response body: " + response);


    // Parsing Response JSON


    StaticJsonDocument<200> resDoc;

    DeserializationError error =
      deserializeJson(resDoc, response);


    // Trigger Buzzer dari API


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

void checkCommand()
{
    if (WiFi.status() != WL_CONNECTED)
        return;

    HTTPClient http;

    http.begin(commandUrl);

    http.addHeader("X-API-KEY", apiKey);

    int code = http.GET();

    if (code == 200)
    {
        String body = http.getString();

        StaticJsonDocument<256> doc;

        deserializeJson(doc, body);

        String command =
            doc["command"] | "";

        int commandId =
            doc["command_id"] | 0;

        if (command == "BUZZ_START")
        {
            tone(buzzerPin, 2000);
        }

        if (command == "BUZZ_STOP")
        {
            noTone(buzzerPin);
        }

        if (commandId > 0)
        {
            markCommandDone(commandId);
        }
    }

    http.end();
}

void markCommandDone(int commandId)
{
    HTTPClient http;

    http.begin(commandDoneUrl);

    http.addHeader(
        "Content-Type",
        "application/json"
    );

    StaticJsonDocument<128> doc;

    doc["command_id"] = commandId;

    String payload;

    serializeJson(doc, payload);

    http.POST(payload);

    http.end();
}