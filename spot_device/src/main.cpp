#include <Arduino.h>
#include <PicoMQTT.h>

const int RELAY_PIN = D6;

PicoMQTT::Client mqtt("192.168.1.45");

void setup() {
    // Usual setup
    Serial.begin(115200);
    

    pinMode(RELAY_PIN, OUTPUT);


    WiFi.mode(WIFI_STA);
    WiFi.begin("Lanzaderasfamily", "L@nzaderas01234");

    // Subscribe to a topic pattern and attach a callback
    mqtt.subscribe("house/ssr/relay1", [](const char * topic, const char * payload) {
        Serial.printf("Received message in topic '%s': %s\n", topic, payload);

        // Using strcmp to check the payload
        if (strcmp(payload, "ON") == 0) {
            digitalWrite(RELAY_PIN, LOW);  
            Serial.println("[ACTION] RELAY is ON");
        } 
        else if (strcmp(payload, "OFF") == 0) {
            digitalWrite(RELAY_PIN, HIGH); 
            Serial.println("[ACTION] RELAY is OFF");
        }
    });
    Serial.println("Connected");

    // Start the client
    mqtt.begin();
}

void loop() {
    // This will automatically reconnect the client if needed.  Re-subscribing to topics is never required.
    mqtt.loop();
}