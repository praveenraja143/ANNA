"""
🎯 A.N.N.A. Intent Classifier
Classifies user intents to route to the right skill/action.
"""
from typing import Optional


class IntentClassifier:
    """Classifies user messages into actionable intents."""

    # Intent categories with keyword patterns
    INTENT_PATTERNS = {
        # Phone actions
        "make_call": {
            "keywords": ["call", "phone", "dial", "ring", "paesu", "pesu", "call pannu"],
            "requires": ["contact_name"],
        },
        "send_sms": {
            "keywords": ["sms", "message", "text", "msg", "anuppu", "message anuppu"],
            "requires": ["contact_name", "message_body"],
        },
        "open_app": {
            "keywords": ["open", "launch", "start", "run", "open pannu", "thiraa"],
            "requires": ["app_name"],
        },
        "close_app": {
            "keywords": ["close", "kill", "stop", "exit", "close pannu", "moodhu"],
            "requires": ["app_name"],
        },

        # Device control
        "set_volume": {
            "keywords": ["volume", "sound", "loud", "silent", "mute", "quiet"],
            "requires": ["level"],
        },
        "toggle_flashlight": {
            "keywords": ["torch", "flashlight", "light", "vilakku"],
            "requires": ["state"],
        },
        "set_brightness": {
            "keywords": ["brightness", "bright", "dim", "screen"],
            "requires": ["level"],
        },

        # Camera
        "take_photo": {
            "keywords": ["photo", "picture", "snap", "capture", "selfie", "image", "padham"],
            "requires": [],
        },

        # Location
        "get_location": {
            "keywords": ["location", "where", "enga", "gps", "position", "idam"],
            "requires": [],
        },
        "navigate": {
            "keywords": ["navigate", "directions", "route", "map", "vazhi"],
            "requires": ["destination"],
        },

        # Productivity
        "set_reminder": {
            "keywords": ["remind", "reminder", "alarm", "alert", "ninaivu", "nyabagam"],
            "requires": ["time", "message"],
        },
        "set_timer": {
            "keywords": ["timer", "countdown", "wait"],
            "requires": ["duration"],
        },

        # Info
        "get_battery": {
            "keywords": ["battery", "charge", "power", "current"],
            "requires": [],
        },
        "get_weather": {
            "keywords": ["weather", "temperature", "rain", "vaanam", "mazhai", "veppam"],
            "requires": [],
        },
        "get_time": {
            "keywords": ["time", "neram", "mani"],
            "requires": [],
        },

        # Web
        "web_search": {
            "keywords": ["search", "google", "find", "lookup", "thedi"],
            "requires": ["query"],
        },
        "open_url": {
            "keywords": ["website", "url", "link", "browse", ".com", ".org", "http"],
            "requires": ["url"],
        },

        # General conversation
        "chat": {
            "keywords": [],  # Default fallback
            "requires": [],
        },
    }

    @classmethod
    def classify(cls, message: str) -> dict:
        """
        Classify user message into an intent.

        Returns:
            dict with 'intent' and 'confidence'
        """
        message_lower = message.lower().strip()

        best_intent = "chat"
        best_score = 0

        for intent, config in cls.INTENT_PATTERNS.items():
            if intent == "chat":
                continue

            score = 0
            for keyword in config["keywords"]:
                if keyword in message_lower:
                    # Longer keyword matches get higher scores
                    score += len(keyword.split())

            if score > best_score:
                best_score = score
                best_intent = intent

        confidence = min(best_score / 3.0, 1.0) if best_score > 0 else 0.1

        return {
            "intent": best_intent,
            "confidence": round(confidence, 2),
            "requires_llm": best_intent == "chat" or confidence < 0.5,
        }
