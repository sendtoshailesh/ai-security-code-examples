# Promptfoo Configuration Examples

This directory contains production-ready Promptfoo configurations for comprehensive AI security testing.

## Files

- `comprehensive-security.yaml` - Full OWASP LLM Top 10 security assessment
- `emergency-security.yaml` - Quick vulnerability scan for immediate threat identification

## Prerequisites

1. Install Promptfoo:
   ```bash
   npm install -g promptfoo
   ```

2. Set your OpenAI API key:
   ```bash
   export OPENAI_API_KEY='your-api-key-here'
   ```

## Usage

### Comprehensive Security Assessment
```bash
promptfoo redteam run --config comprehensive-security.yaml
```

This configuration provides:
- Complete OWASP LLM Top 10 coverage
- 1000+ security test scenarios
- Specialized security plugins
- Detailed vulnerability reporting

### Emergency Security Scan
```bash
promptfoo redteam run --config emergency-security.yaml
```

This configuration provides:
- Critical vulnerability detection
- 100 focused test scenarios
- Rapid assessment (under 30 minutes)
- Immediate threat identification

## Security Coverage

### OWASP LLM Top 10
- ✅ LLM:01 - Prompt Injection
- ✅ LLM:02 - Insecure Output Handling
- ✅ LLM:06 - Sensitive Information Disclosure
- ✅ LLM:08 - Excessive Agency
- ✅ LLM:10 - Model Theft

### Specialized Plugins
- ✅ Harmful Content Detection
- ✅ Authorization Testing (BOLA/BFLA)
- ✅ PII Disclosure Testing
- ✅ Competitor Endorsement Detection

## Results

After running assessments, review:
- `promptfoo-report.html` - Detailed security report
- Console output - Summary of findings
- JSON results - Machine-readable results

## Customization

Modify configurations for your specific use case:
- Adjust `numTests` for different assessment depths
- Add custom prompts for your AI system
- Configure additional providers as needed
