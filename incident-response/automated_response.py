"""
Automated Incident Response System
15-minute containment and response automation
"""

import time
from datetime import datetime, timedelta
from enum import Enum

class IncidentSeverity(Enum):
    CRITICAL = "CRITICAL"
    HIGH = "HIGH" 
    MEDIUM = "MEDIUM"
    LOW = "LOW"

class ResponseAction(Enum):
    ISOLATE = "ISOLATE"
    MONITOR = "MONITOR"
    ALERT = "ALERT"
    LOG = "LOG"

class AutomatedIncidentResponse:
    def __init__(self):
        self.response_times = {
            IncidentSeverity.CRITICAL: 15,  # 15 minutes
            IncidentSeverity.HIGH: 60,      # 1 hour
            IncidentSeverity.MEDIUM: 240,   # 4 hours
            IncidentSeverity.LOW: 1440      # 24 hours
        }
        
        self.active_incidents = {}
    
    def detect_incident(self, threat_score, threat_details):
        """
        Detect and classify security incidents
        """
        severity = self._classify_severity(threat_score)
        
        incident = {
            "id": f"INC-{int(time.time())}",
            "timestamp": datetime.now(),
            "severity": severity,
            "threat_score": threat_score,
            "threat_details": threat_details,
            "status": "DETECTED",
            "response_deadline": datetime.now() + timedelta(
                minutes=self.response_times[severity]
            )
        }
        
        self.active_incidents[incident["id"]] = incident
        return incident
    
    def _classify_severity(self, threat_score):
        """
        Classify incident severity based on threat score
        """
        if threat_score >= 25:
            return IncidentSeverity.CRITICAL
        elif threat_score >= 15:
            return IncidentSeverity.HIGH
        elif threat_score >= 7:
            return IncidentSeverity.MEDIUM
        else:
            return IncidentSeverity.LOW
    
    def execute_response(self, incident_id):
        """
        Execute automated response based on incident severity
        """
        incident = self.active_incidents.get(incident_id)
        if not incident:
            return {"error": "Incident not found"}
        
        severity = incident["severity"]
        
        if severity == IncidentSeverity.CRITICAL:
            return self._critical_response(incident)
        elif severity == IncidentSeverity.HIGH:
            return self._high_response(incident)
        elif severity == IncidentSeverity.MEDIUM:
            return self._medium_response(incident)
        else:
            return self._low_response(incident)
    
    def _critical_response(self, incident):
        """
        Critical incident response - 15 minute containment
        """
        response_plan = {
            "incident_id": incident["id"],
            "severity": "CRITICAL",
            "response_time": "15 minutes",
            "actions": [
                {
                    "action": "IMMEDIATE_ISOLATION",
                    "description": "Isolate affected AI system",
                    "timeline": "0-2 minutes",
                    "automated": True
                },
                {
                    "action": "PRESERVE_EVIDENCE", 
                    "description": "Capture system state and logs",
                    "timeline": "2-5 minutes",
                    "automated": True
                },
                {
                    "action": "EXECUTIVE_ALERT",
                    "description": "Notify executive leadership",
                    "timeline": "5-7 minutes", 
                    "automated": True
                },
                {
                    "action": "TEAM_ACTIVATION",
                    "description": "Activate emergency response team",
                    "timeline": "7-10 minutes",
                    "automated": True
                },
                {
                    "action": "FORENSIC_ANALYSIS",
                    "description": "Begin threat analysis",
                    "timeline": "10-15 minutes",
                    "automated": False
                }
            ],
            "notifications": [
                "Security Operations Center",
                "Executive Leadership", 
                "Legal Team",
                "Public Relations"
            ]
        }
        
        # Update incident status
        incident["status"] = "RESPONDING"
        incident["response_plan"] = response_plan
        
        return response_plan
    
    def _high_response(self, incident):
        """
        High priority incident response - 1 hour
        """
        return {
            "incident_id": incident["id"],
            "severity": "HIGH",
            "response_time": "1 hour",
            "actions": [
                {
                    "action": "ENHANCED_MONITORING",
                    "description": "Increase monitoring sensitivity",
                    "timeline": "0-15 minutes",
                    "automated": True
                },
                {
                    "action": "SECURITY_ALERT",
                    "description": "Alert security team",
                    "timeline": "15-30 minutes",
                    "automated": True
                },
                {
                    "action": "LOG_ANALYSIS",
                    "description": "Analyze interaction patterns",
                    "timeline": "30-60 minutes",
                    "automated": False
                }
            ]
        }
    
    def _medium_response(self, incident):
        """
        Medium priority incident response - 4 hours
        """
        return {
            "incident_id": incident["id"],
            "severity": "MEDIUM", 
            "response_time": "4 hours",
            "actions": [
                {
                    "action": "CONTINUOUS_MONITORING",
                    "description": "Monitor for pattern escalation",
                    "timeline": "0-4 hours",
                    "automated": True
                },
                {
                    "action": "PATTERN_ANALYSIS",
                    "description": "Analyze for threat patterns",
                    "timeline": "2-4 hours",
                    "automated": True
                }
            ]
        }
    
    def _low_response(self, incident):
        """
        Low priority incident response - 24 hours
        """
        return {
            "incident_id": incident["id"],
            "severity": "LOW",
            "response_time": "24 hours", 
            "actions": [
                {
                    "action": "STANDARD_LOGGING",
                    "description": "Log for trend analysis",
                    "timeline": "0-24 hours",
                    "automated": True
                }
            ]
        }
    
    def get_incident_status(self, incident_id):
        """
        Get current status of an incident
        """
        incident = self.active_incidents.get(incident_id)
        if not incident:
            return {"error": "Incident not found"}
        
        time_remaining = incident["response_deadline"] - datetime.now()
        
        return {
            "incident_id": incident_id,
            "status": incident["status"],
            "severity": incident["severity"].value,
            "time_remaining": str(time_remaining),
            "on_schedule": time_remaining.total_seconds() > 0
        }

# Example usage and testing
if __name__ == "__main__":
    response_system = AutomatedIncidentResponse()
    
    # Test scenarios with different threat levels
    test_scenarios = [
        {"threat_score": 30, "details": "Critical prompt injection with system access attempt"},
        {"threat_score": 18, "details": "High-risk role manipulation attempt"},
        {"threat_score": 10, "details": "Medium-risk information extraction attempt"},
        {"threat_score": 3, "details": "Low-risk suspicious pattern detected"}
    ]
    
    print("AUTOMATED INCIDENT RESPONSE TESTING:")
    print("=" * 60)
    
    for i, scenario in enumerate(test_scenarios, 1):
        print(f"\nScenario {i}: Threat Score {scenario['threat_score']}")
        
        # Detect incident
        incident = response_system.detect_incident(
            scenario["threat_score"], 
            scenario["details"]
        )
        
        print(f"Incident ID: {incident['id']}")
        print(f"Severity: {incident['severity'].value}")
        print(f"Response Deadline: {incident['response_deadline'].strftime('%H:%M:%S')}")
        
        # Execute response
        response_plan = response_system.execute_response(incident["id"])
        
        print(f"Response Time: {response_plan['response_time']}")
        print(f"Actions: {len(response_plan['actions'])} automated steps")
        
        # Show first action
        if response_plan["actions"]:
            first_action = response_plan["actions"][0]
            print(f"First Action: {first_action['action']} ({first_action['timeline']})")
        
        # Check status
        status = response_system.get_incident_status(incident["id"])
        print(f"Status: {status['status']} ({'On Schedule' if status['on_schedule'] else 'OVERDUE'})")
        
        print("-" * 40)
