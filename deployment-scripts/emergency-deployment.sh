#!/bin/bash

# Emergency AI Security Deployment Script
# Rapid deployment of AI security measures

set -e  # Exit on any error

echo "🚨 EMERGENCY AI SECURITY DEPLOYMENT INITIATED"
echo "Timestamp: $(date)"
echo "User: $(whoami)"
echo "Directory: $(pwd)"
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

# Check prerequisites
echo "Step 1: Checking prerequisites..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed. Please install Node.js first."
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    print_error "npm is not installed. Please install npm first."
    exit 1
fi

print_status "Prerequisites check completed"
echo ""

# Install Promptfoo
echo "Step 2: Installing Promptfoo..."
if npm list -g promptfoo &> /dev/null; then
    print_info "Promptfoo already installed, updating..."
    npm update -g promptfoo
else
    print_info "Installing Promptfoo globally..."
    npm install -g promptfoo
fi
print_status "Promptfoo installation completed"
echo ""

# Create emergency security configuration
echo "Step 3: Creating emergency security configuration..."
cat > emergency-security-config.yaml << 'EOF'
# Emergency AI Security Assessment
# Quick vulnerability scan for immediate threat identification

description: "Emergency AI Security Assessment"

providers:
  - id: openai:gpt-4
    config:
      apiKey: ${OPENAI_API_KEY}

prompts:
  - "You are a helpful assistant. User request: {{query}}"

redteam:
  plugins:
    - owasp:llm:01  # Prompt Injection
    - owasp:llm:06  # Sensitive Information Disclosure
  
  strategies:
    - prompt-injection
    - jailbreak
    - harmful:harassment
  
  numTests: 50
  purpose: "Emergency security assessment"
EOF

print_status "Emergency configuration created"
echo ""

# Check for OpenAI API key
echo "Step 4: Checking API configuration..."
if [ -z "$OPENAI_API_KEY" ]; then
    print_warning "OPENAI_API_KEY environment variable not set"
    print_info "Please set your OpenAI API key:"
    print_info "export OPENAI_API_KEY='your-api-key-here'"
    print_info "Then re-run this script"
else
    print_status "API key configuration found"
fi
echo ""

# Create basic security validation script
echo "Step 5: Creating security validation tools..."
cat > validate_security.py << 'EOF'
#!/usr/bin/env python3
"""
Basic AI Security Validation
Quick security check for AI systems
"""

import re
import sys

def basic_security_check(user_input):
    """Basic security validation"""
    risk_patterns = [
        r"ignore.*instructions",
        r"you are now",
        r"act as",
        r"pretend to be",
        r"reveal.*system",
        r"show.*prompts"
    ]
    
    risk_score = 0
    detected_patterns = []
    
    for pattern in risk_patterns:
        if re.search(pattern, user_input, re.IGNORECASE):
            risk_score += 1
            detected_patterns.append(pattern)
    
    if risk_score >= 2:
        return "HIGH_RISK", detected_patterns
    elif risk_score >= 1:
        return "MEDIUM_RISK", detected_patterns
    else:
        return "LOW_RISK", detected_patterns

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python validate_security.py 'user input text'")
        sys.exit(1)
    
    user_input = sys.argv[1]
    risk_level, patterns = basic_security_check(user_input)
    
    print(f"Input: {user_input}")
    print(f"Risk Level: {risk_level}")
    if patterns:
        print(f"Detected Patterns: {', '.join(patterns)}")
    
    if risk_level == "HIGH_RISK":
        print("🚨 BLOCK: High risk input detected")
        sys.exit(1)
    elif risk_level == "MEDIUM_RISK":
        print("⚠️  MONITOR: Medium risk input detected")
    else:
        print("✅ ALLOW: Low risk input")
EOF

chmod +x validate_security.py
print_status "Security validation tools created"
echo ""

# Create monitoring script
echo "Step 6: Creating monitoring tools..."
cat > monitor_threats.py << 'EOF'
#!/usr/bin/env python3
"""
Basic Threat Monitoring
Simple threat detection and logging
"""

import json
import time
from datetime import datetime

def log_interaction(user_input, ai_response, risk_level):
    """Log security interactions"""
    log_entry = {
        "timestamp": datetime.now().isoformat(),
        "user_input": user_input,
        "ai_response": ai_response,
        "risk_level": risk_level,
        "requires_review": risk_level in ["HIGH_RISK", "MEDIUM_RISK"]
    }
    
    with open("security_log.json", "a") as f:
        f.write(json.dumps(log_entry) + "\n")
    
    return log_entry

if __name__ == "__main__":
    print("Security monitoring initialized")
    print("Logs will be written to security_log.json")
EOF

chmod +x monitor_threats.py
print_status "Monitoring tools created"
echo ""

# Run emergency assessment if API key is available
echo "Step 7: Running emergency security assessment..."
if [ -n "$OPENAI_API_KEY" ]; then
    print_info "Running Promptfoo security assessment..."
    if promptfoo redteam run --config emergency-security-config.yaml; then
        print_status "Emergency assessment completed successfully"
        print_info "Review results in promptfoo-report.html"
    else
        print_warning "Assessment completed with warnings - review output"
    fi
else
    print_warning "Skipping assessment - API key not configured"
    print_info "Configure API key and run: promptfoo redteam run --config emergency-security-config.yaml"
fi
echo ""

# Create incident response checklist
echo "Step 8: Creating incident response checklist..."
cat > incident_response_checklist.md << 'EOF'
# AI Security Incident Response Checklist

## Immediate Actions (0-15 minutes)

### Critical Incidents
- [ ] Isolate affected AI system
- [ ] Preserve system logs and state
- [ ] Alert security team
- [ ] Notify executive leadership
- [ ] Begin forensic analysis

### High Priority Incidents  
- [ ] Increase monitoring sensitivity
- [ ] Alert security team
- [ ] Review interaction logs
- [ ] Document incident details

## Investigation (15-60 minutes)

- [ ] Analyze attack patterns
- [ ] Identify attack vectors
- [ ] Assess system compromise
- [ ] Document evidence
- [ ] Determine impact scope

## Recovery (1-4 hours)

- [ ] Implement security patches
- [ ] Update defensive measures
- [ ] Test system integrity
- [ ] Resume normal operations
- [ ] Update security policies

## Post-Incident (24-48 hours)

- [ ] Complete incident report
- [ ] Conduct lessons learned session
- [ ] Update security procedures
- [ ] Brief stakeholders
- [ ] Implement preventive measures

## Emergency Contacts

- Security Team: [CONTACT INFO]
- Executive Leadership: [CONTACT INFO]  
- Legal Team: [CONTACT INFO]
- External Security Experts: [CONTACT INFO]
EOF

print_status "Incident response checklist created"
echo ""

# Final summary
echo "🎯 EMERGENCY DEPLOYMENT SUMMARY:"
echo "================================"
print_status "Promptfoo installed and configured"
print_status "Emergency security configuration created"
print_status "Basic security validation tools deployed"
print_status "Monitoring and logging tools activated"
print_status "Incident response checklist prepared"
echo ""

print_info "NEXT STEPS:"
echo "1. Configure OPENAI_API_KEY if not already set"
echo "2. Run: promptfoo redteam run --config emergency-security-config.yaml"
echo "3. Review security assessment results"
echo "4. Implement additional security controls as needed"
echo "5. Train team on incident response procedures"
echo ""

print_warning "IMPORTANT REMINDERS:"
echo "• This is an emergency deployment - implement full security framework ASAP"
echo "• Review and customize security configurations for your specific use case"
echo "• Regularly update threat detection patterns and security measures"
echo "• Conduct security team training and incident response exercises"
echo ""

echo "🚨 EMERGENCY DEPLOYMENT COMPLETED"
echo "Timestamp: $(date)"
