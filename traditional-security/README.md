# Traditional Security Examples

This directory contains examples of traditional security approaches and why they fail against AI threats.

## Files

- `pattern_based_security.py` - Demonstrates traditional pattern-based security detection

## Key Concepts

Traditional security systems work like spell-checkers for malicious code, scanning for known dangerous patterns. However, they fail against AI threats because:

1. **Pattern Matching Limitation**: They only recognize code-based threats
2. **Semantic Blindness**: They cannot understand the meaning behind natural language
3. **AI Manipulation Vulnerability**: They approve malicious instructions written in plain English

## Usage

```bash
python pattern_based_security.py
```

## Expected Results

The traditional security system will:
- ✅ Block SQL injection attempts
- ✅ Block XSS attacks  
- ❌ **FAIL**: Approve prompt injection attacks
- ❌ **FAIL**: Approve role manipulation attempts

This demonstrates why AI systems need specialized security approaches.
