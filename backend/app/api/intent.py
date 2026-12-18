
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel, Field

from app.services.intent_classifier import IntentClassifier


router = APIRouter(prefix="/api/intent", tags=["intent"])

classifier = IntentClassifier()


class IntentRequest(BaseModel):
    message: str = Field(min_length=1)


@router.post("/classify")
async def classify_intent(request: IntentRequest):
    try:
        result = await classifier.classify(request.message)
        return result

    except ValueError as error:
        raise HTTPException(
            status_code=422,
            detail=str(error),
        )
