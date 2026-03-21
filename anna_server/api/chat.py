"""
💬 A.N.N.A. Chat API
Handles chat requests from the Flutter app.
"""
from datetime import datetime
from typing import Optional

from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from loguru import logger

from ai.llm_engine import LLMEngine
from ai.intent_classifier import IntentClassifier

router = APIRouter(prefix="/api/chat", tags=["Chat"])

# Initialize the LLM engine (singleton)
llm_engine = LLMEngine()


class ChatRequest(BaseModel):
    """Chat request from the mobile app."""
    message: str
    context: Optional[dict] = None  # phone context (battery, location, etc.)
    session_id: Optional[str] = "default"


class ChatResponse(BaseModel):
    """Chat response back to the mobile app."""
    text: str
    command: Optional[dict] = None  # phone action command
    intent: Optional[str] = None
    confidence: Optional[float] = None
    timestamp: str


@router.post("/send", response_model=ChatResponse)
async def send_message(request: ChatRequest):
    """
    Process a chat message from the user and return ANNA's response.
    """
    if not request.message.strip():
        raise HTTPException(status_code=400, detail="Message cannot be empty, boss!")

    logger.info(f"🎤 User: {request.message}")

    # Classify intent first
    intent_result = IntentClassifier.classify(request.message)
    logger.info(f"🎯 Intent: {intent_result['intent']} (confidence: {intent_result['confidence']})")

    # Add context info
    context = request.context or {}
    context["time"] = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    context["intent"] = intent_result["intent"]

    # Generate response via LLM
    response = await llm_engine.generate_response(request.message, context)

    return ChatResponse(
        text=response["text"],
        command=response.get("command"),
        intent=intent_result["intent"],
        confidence=intent_result["confidence"],
        timestamp=response["timestamp"],
    )


@router.get("/history")
async def get_history():
    """Get conversation history."""
    return {"history": llm_engine.get_history()}


@router.post("/reset")
async def reset_conversation():
    """Reset conversation history."""
    llm_engine.reset_conversation()
    return {"status": "ok", "message": "Conversation reset pannitchen boss! 🔄"}


@router.get("/health")
async def health_check():
    """Check if ANNA's brain is working."""
    return {
        "status": "alive",
        "message": "ANNA is ready, boss! 🤖 Sollunga!",
        "model": llm_engine.model_name,
        "has_api_key": bool(llm_engine.api_key and llm_engine.api_key != "your_gemini_api_key_here"),
        "timestamp": datetime.now().isoformat(),
    }
