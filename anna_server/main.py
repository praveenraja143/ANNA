"""
🚀 A.N.N.A. Server — Main Entry Point
FastAPI server that powers the ANNA mobile assistant.
"""
import os
import sys
from datetime import datetime

import uvicorn
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from loguru import logger

from config import Config
from api.chat import router as chat_router

# ─── Configure Logging ─────────────────────────────────────
logger.remove()  # Remove default handler
logger.add(
    sys.stdout,
    format="<green>{time:HH:mm:ss}</green> | <level>{level: <8}</level> | <cyan>{message}</cyan>",
    level="INFO",
    colorize=True,
)
logger.add(
    "data/logs/anna_{time:YYYY-MM-DD}.log",
    rotation="1 day",
    retention="7 days",
    level="DEBUG",
)

# ─── Create FastAPI App ─────────────────────────────────────
app = FastAPI(
    title="🤖 A.N.N.A. — Advanced Neural Network Assistant",
    description="The AI brain behind your personal mobile assistant. Like J.A.R.V.I.S. but cooler! 😎",
    version="1.0.0",
    docs_url="/docs",
    redoc_url="/redoc",
)

# ─── CORS Middleware (allow mobile app to connect) ──────────
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # In production, restrict this
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# ─── Register Routers ──────────────────────────────────────
app.include_router(chat_router)


# ─── Root Endpoint ──────────────────────────────────────────
@app.get("/")
async def root():
    """Welcome endpoint — ANNA greets you!"""
    return {
        "name": Config.ANNA_NAME,
        "full_name": Config.ANNA_FULL_NAME,
        "status": "🟢 Online",
        "message": "Vanakkam boss! 🤖 A.N.N.A. ready ah iruken! Sollunga enna pannanum?",
        "version": "1.0.0",
        "docs": "/docs",
        "timestamp": datetime.now().isoformat(),
    }


# ─── Startup Event ─────────────────────────────────────────
@app.on_event("startup")
async def startup_event():
    """Initialize ANNA on server startup."""
    # Create data directories
    os.makedirs("data/logs", exist_ok=True)
    os.makedirs("data/memory_db", exist_ok=True)

    logger.info("=" * 60)
    logger.info("🤖 A.N.N.A. — Advanced Neural Network Assistant")
    logger.info("=" * 60)
    logger.info(f"📡 Server starting on http://{Config.HOST}:{Config.PORT}")
    logger.info(f"🧠 LLM Model: {Config.LLM_MODEL}")
    logger.info(f"📖 API Docs: http://localhost:{Config.PORT}/docs")
    logger.info("=" * 60)
    logger.success("✅ ANNA is ALIVE! Sollunga boss! 😎")


# ─── Run Server ─────────────────────────────────────────────
if __name__ == "__main__":
    uvicorn.run(
        "main:app",
        host=Config.HOST,
        port=Config.PORT,
        reload=Config.DEBUG,
        log_level="info",
    )
