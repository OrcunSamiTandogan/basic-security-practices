#!/bin/bash
# Input Validation Libraries Installation Script

STACK="${1:-}"

if [[ -z "$STACK" ]]; then
    echo "Usage: $0 <stack>"
    echo ""
    echo "Supported stacks:"
    echo "  fastapi          - FastAPI + Pydantic"
    echo "  express          - Express.js + express-validator"
    echo "  nextjs-fastapi   - Both Next.js and FastAPI"
    echo "  vue-fastapi      - Both Vue and FastAPI"
    echo ""
    read -p "Enter stack: " STACK
fi

echo "═══ Installing Input Validation Libraries ═══"
echo "Stack: $STACK"
echo ""

case $STACK in
    fastapi|nextjs-fastapi|vue-fastapi)
        echo "[Python] Installing Pydantic validators..."
        pip install pydantic[email] email-validator
        echo "✓ Pydantic installed"
        echo ""
        echo "Example usage in FastAPI:"
        echo ""
        cat << 'PYEOF'
from pydantic import BaseModel, EmailStr, Field, validator

class LoginRequest(BaseModel):
    email: EmailStr
    password: str = Field(..., min_length=8)
    
    @validator('password')
    def validate_password(cls, v):
        if not any(c.isupper() for c in v):
            raise ValueError('Must contain uppercase')
        return v
PYEOF
        echo ""
        ;;
esac

case $STACK in
    express|nextjs-fastapi)
        echo "[Node.js] Installing Express validators..."
        npm install express-validator helmet express-rate-limit express-mongo-sanitize
        echo "✓ Express validators installed"
        echo ""
        echo "Example usage in Express.js:"
        echo ""
        cat << 'JSEOF'
const { body, validationResult } = require('express-validator');
const helmet = require('helmet');

app.use(helmet());

app.post('/login', [
  body('email').isEmail().normalizeEmail(),
  body('password').isLength({ min: 8 })
], (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  // Process login
});
JSEOF
        echo ""
        ;;
esac

echo "✓ Validation libraries installed successfully!"
echo ""
echo "Next steps:"
echo "  1. Review code examples above"
echo "  2. Check templates in ../templates/$STACK/"
echo "  3. Apply validation to all user inputs"
echo ""
