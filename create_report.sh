#!/bin/bash

cat > phishing_analysis_report.html << 'HTML'
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Phishing Email Analysis Report</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; line-height: 1.6; }
        .header { background: #2c3e50; color: white; padding: 20px; border-radius: 5px; }
        .section { margin: 20px 0; padding: 15px; border-left: 4px solid #3498db; background: #f8f9fa; }
        .finding { background: #fff3cd; border: 1px solid #ffeaa7; padding: 10px; margin: 10px 0; border-radius: 3px; }
        code { background: #2c3e50; color: white; padding: 2px 6px; border-radius: 3px; }
    </style>
</head>
<body>
    <div class="header">
        <h1>🔍 Phishing Email Analysis Report</h1>
        <p>Generated on: $(date)</p>
    </div>

    <div class="section">
        <h2>Executive Summary</h2>
        <p>This email is a <strong>confirmed phishing attempt</strong> targeting Amazon customers.</p>
    </div>

    <div class="section">
        <h2>Key Findings</h2>
        
        <div class="finding">
            <h3>Sender Address Spoofing</h3>
            <p><strong>From:</strong> <code>From: "Amazon Security" &lt;security@amazon.com&gt;</code></p>
            <p><strong>Return-Path:</strong> <code>Return-Path: &lt;bounce-amazon-security@fake-sender-club.net&gt;</code></p>
        </div>

        <div class="finding">
            <h3>Suspicious Headers</h3>
            <p><strong>Received:</strong> <code>Received: from mail.fake-sender-club.net</code></p>
        </div>

        <div class="finding">
            <h3>Malicious Link</h3>
            <p><strong>URL:</strong> <code>http://fake-sender-club.net/amazon/verify.php?user=somu@huskey</code></p>
        </div>

        <div class="finding">
            <h3>Urgent Language</h3>
            <p><strong>Subject:</strong> "URGENT: Account Suspension Notice - Action Required Within 24 Hours"</p>
        </div>

        <div class="finding">
            <h3>Grammar Errors</h3>
            <p>"Our system detect", "Please to click", "you account"</p>
        </div>
    </div>

    <div class="section">
        <h2>Conclusion</h2>
        <p><strong>Status:</strong> CONFIRMED PHISHING - CRITICAL RISK</p>
    </div>
</body>
</html>
HTML

echo "✅ HTML report created: phishing_analysis_report.html"
