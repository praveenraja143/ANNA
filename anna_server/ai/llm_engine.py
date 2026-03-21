"""
🧠 A.N.N.A. LLM Engine
The brain of the assistant - handles all AI interactions using Google Gemini.
"""
import json
import re
from datetime import datetime
from typing import Optional

import google.generativeai as genai
from loguru import logger

from config import Config


class LLMEngine:
    """Core LLM engine that powers ANNA's intelligence."""

    def __init__(self):
        """Initialize the Gemini AI model."""
        self.api_key = Config.GEMINI_API_KEY
        self.model_name = Config.LLM_MODEL
        self.conversation_history: list[dict] = []
        self.model = None
        self.chat = None
        self._initialize()

    def _initialize(self):
        """Set up the Gemini model with ANNA's personality."""
        if not self.api_key or self.api_key == "your_gemini_api_key_here":
            logger.warning("⚠️ Gemini API key not set! ANNA will use offline mode.")
            self.model = None
            return

        try:
            genai.configure(api_key=self.api_key)
            self.model = genai.GenerativeModel(
                model_name=self.model_name,
                generation_config=genai.GenerationConfig(
                    temperature=Config.TEMPERATURE,
                    max_output_tokens=Config.MAX_TOKENS,
                    top_p=0.95,
                    top_k=40,
                ),
                system_instruction=Config.SYSTEM_PROMPT,
            )
            self.chat = self.model.start_chat(history=[])
            logger.success(f"🧠 ANNA Brain initialized with {self.model_name}")
        except Exception as e:
            logger.error(f"❌ Failed to initialize Gemini: {e}")
            self.model = None

    async def generate_response(
        self, user_message: str, context: Optional[dict] = None
    ) -> dict:
        """
        Generate ANNA's response to a user message.

        Args:
            user_message: The user's input text
            context: Optional context (location, time, battery, etc.)

        Returns:
            dict with 'text' (response), 'command' (phone action if any)
        """
        # Build context-aware prompt
        enriched_prompt = self._build_prompt(user_message, context)

        # Store in conversation history
        self.conversation_history.append(
            {
                "role": "user",
                "content": user_message,
                "timestamp": datetime.now().isoformat(),
            }
        )

        # Trim history if too long
        if len(self.conversation_history) > Config.MAX_CONVERSATION_HISTORY * 2:
            self.conversation_history = self.conversation_history[
                -Config.MAX_CONVERSATION_HISTORY * 2 :
            ]

        try:
            if self.model is None or self.chat is None:
                return self._offline_response(user_message)

            # Generate response from Gemini
            response = self.chat.send_message(enriched_prompt)
            response_text = response.text

            # Parse any command from the response
            command = self._extract_command(response_text)

            # Clean the response text (remove command blocks)
            clean_text = self._clean_response(response_text)

            # Store assistant response
            self.conversation_history.append(
                {
                    "role": "assistant",
                    "content": clean_text,
                    "timestamp": datetime.now().isoformat(),
                }
            )

            logger.info(f"🤖 ANNA responded: {clean_text[:80]}...")

            return {
                "text": clean_text,
                "command": command,
                "timestamp": datetime.now().isoformat(),
            }

        except Exception as e:
            logger.error(f"❌ LLM Error: {e}")
            return {
                "text": f"Boss, oru technical issue vanthurukku 😅 — {str(e)[:100]}. Try again pannunga!",
                "command": None,
                "timestamp": datetime.now().isoformat(),
            }

    def _build_prompt(self, message: str, context: Optional[dict] = None) -> str:
        """Build a context-enriched prompt."""
        prompt_parts = []

        if context:
            ctx_info = []
            if "time" in context:
                ctx_info.append(f"Current time: {context['time']}")
            if "battery" in context:
                ctx_info.append(f"Phone battery: {context['battery']}%")
            if "location" in context:
                ctx_info.append(f"User location: {context['location']}")
            if "network" in context:
                ctx_info.append(f"Network: {context['network']}")

            if ctx_info:
                prompt_parts.append(
                    "[Context: " + ", ".join(ctx_info) + "]"
                )

        prompt_parts.append(message)
        return "\n".join(prompt_parts)

    def _extract_command(self, response_text: str) -> Optional[dict]:
        """Extract phone command from ANNA's response if present."""
        # Look for command blocks in the response
        command_pattern = r"```command\s*\n?(.*?)\n?```"
        match = re.search(command_pattern, response_text, re.DOTALL)

        if match:
            try:
                command_json = match.group(1).strip()
                return json.loads(command_json)
            except json.JSONDecodeError:
                logger.warning(f"⚠️ Failed to parse command: {match.group(1)}")
                return None

        return None

    def _clean_response(self, response_text: str) -> str:
        """Remove command blocks from the response text."""
        # Remove ```command ... ``` blocks
        cleaned = re.sub(r"```command\s*\n?.*?\n?```", "", response_text, flags=re.DOTALL)
        # Clean up extra whitespace
        cleaned = re.sub(r"\n{3,}", "\n\n", cleaned)
        return cleaned.strip()

    def _offline_response(self, message: str) -> dict:
        """Generate a basic response when the API is not available."""
        message_lower = message.lower()

        # Basic offline responses
        responses = {
            "hello": "Hello boss! 😎 Sollunga, enna help venum?",
            "hi": "Hey boss! 👋 Eppadi irukkeenga? Enna pannanum?",
            "time": f"Boss, ippo {datetime.now().strftime('%I:%M %p')} aagirukku! ⏰",
            "date": f"Boss, innikku {datetime.now().strftime('%B %d, %Y - %A')} 📅",
            "thanks": "Welcome boss! 😊 Eppovum ready ah iruken!",
            "bye": "Poi varunga boss! 👋 Take care! Need anything, just call ANNA! 🤖",
        }

        for keyword, response in responses.items():
            if keyword in message_lower:
                return {
                    "text": response,
                    "command": None,
                    "timestamp": datetime.now().isoformat(),
                }

        return {
            "text": "Boss, API key setup aagala 😅 `.env` file la un Gemini API key add pannu. "
                    "https://aistudio.google.com/apikey la free ah key vaangalam!",
            "command": None,
            "timestamp": datetime.now().isoformat(),
        }

    def reset_conversation(self):
        """Reset the conversation history."""
        self.conversation_history.clear()
        if self.model:
            self.chat = self.model.start_chat(history=[])
        logger.info("🔄 Conversation reset")

    def get_history(self) -> list[dict]:
        """Get conversation history."""
        return self.conversation_history.copy()
