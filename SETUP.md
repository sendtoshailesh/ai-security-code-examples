# Setup Instructions

Quick setup guide for the AI Security Code Examples repository.

## Prerequisites

- **Node.js** (v16 or higher)
- **Python** (v3.8 or higher)
- **OpenAI API Key** (for Promptfoo testing)

## Quick Start

### 1. Clone Repository
```bash
git clone https://github.com/your-org/ai-security-code-examples.git
cd ai-security-code-examples
```

### 2. Install Dependencies

**Node.js dependencies:**
```bash
npm install
```

**Python dependencies:**
```bash
pip install -r requirements.txt
```

**Install Promptfoo globally:**
```bash
npm install -g promptfoo
```

### 3. Configure API Key
```bash
export OPENAI_API_KEY='your-api-key-here'
```

### 4. Run Emergency Deployment
```bash
./deployment-scripts/emergency-deployment.sh
```

## Manual Setup

### Traditional vs AI-Aware Security Comparison
```bash
# Run traditional security example
python traditional-security/pattern_based_security.py

# Run AI-aware security example  
python ai-aware-security/semantic_security.py
```

### Security Testing with Promptfoo
```bash
# Emergency security scan (quick)
promptfoo redteam run --config promptfoo-configs/emergency-security.yaml

# Comprehensive security assessment (thorough)
promptfoo redteam run --config promptfoo-configs/comprehensive-security.yaml
```

### Defensive Prompt Testing
```bash
python defensive-prompts/fortress_prompt.py
```

### Real-time Monitoring
```bash
python monitoring-systems/realtime_monitor.py
```

### Incident Response Testing
```bash
python incident-response/automated_response.py
```

### Security Metrics and ROI
```bash
python metrics-frameworks/security_metrics.py
```

## Verification

After setup, verify everything works:

1. **Security Examples**: Both traditional and AI-aware security scripts should run without errors
2. **Promptfoo**: Should complete security scans and generate reports
3. **Monitoring**: Should detect and score various threat scenarios
4. **Metrics**: Should calculate ROI and security improvements

## Troubleshooting

### Common Issues

**"promptfoo command not found"**
```bash
npm install -g promptfoo
```

**"OpenAI API key not set"**
```bash
export OPENAI_API_KEY='your-key-here'
```

**Python import errors**
```bash
pip install -r requirements.txt
```

### Getting Help

- Check individual README files in each directory
- Review CONTRIBUTING.md for development guidelines
- Open GitHub issues for bugs or questions

## Next Steps

1. Customize configurations for your specific AI systems
2. Integrate security testing into your CI/CD pipeline
3. Train your team on the security frameworks
4. Implement continuous monitoring in production
5. Establish incident response procedures

## Repository Structure

```
ai-security-code-examples/
├── traditional-security/      # Traditional security examples
├── ai-aware-security/         # AI-specific security implementations  
├── promptfoo-configs/         # Promptfoo security configurations
├── defensive-prompts/         # Defensive prompt architectures
├── monitoring-systems/        # Real-time monitoring systems
├── incident-response/         # Automated incident response
├── metrics-frameworks/        # Security metrics and ROI
└── deployment-scripts/        # Quick deployment automation
```

Each directory contains working code examples with detailed documentation and usage instructions.
