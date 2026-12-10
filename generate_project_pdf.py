from reportlab.lib.pagesizes import A4
from reportlab.lib.units import inch, cm
from reportlab.lib import colors
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.enums import TA_LEFT, TA_CENTER, TA_JUSTIFY
from reportlab.platypus import (
    SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle,
    PageBreak, ListFlowable, ListItem, HRFlowable
)

# Create document
doc = SimpleDocTemplate(
    "/sessions/practical-jolly-bardeen/mnt/restornet pos android and ios/RestoManager_Project_Blueprint.pdf",
    pagesize=A4,
    leftMargin=1*cm,
    rightMargin=1*cm,
    topMargin=1*cm,
    bottomMargin=1*cm,
    title="Restaurant Management System - Complete Project Blueprint",
    author="RestoManager Development Team"
)

styles = getSampleStyleSheet()

# Custom styles
title_style = ParagraphStyle(
    'CustomTitle', parent=styles['Title'], fontSize=24, textColor=colors.HexColor('#1a5f7a'), alignment=TA_CENTER, spaceAfter=20
)
subtitle_style = ParagraphStyle(
    'CustomSubtitle', parent=styles['Normal'], fontSize=14, textColor=colors.HexColor('#2c3e50'), alignment=TA_CENTER, spaceAfter=10
)
h1_style = ParagraphStyle(
    'H1', parent=styles['Heading1'], fontSize=16, textColor=colors.HexColor('#1a5f7a'), spaceBefore=20, spaceAfter=10
)
h2_style = ParagraphStyle(
    'H2', parent=styles['Heading2'], fontSize=13, textColor=colors.HexColor('#2c3e50'), spaceBefore=15, spaceAfter=8
)
body_style = ParagraphStyle(
    'Body', parent=styles['Normal'], fontSize=10, textColor=colors.HexColor('#333333'), alignment=TA_JUSTIFY, spaceAfter=8
)
bullet_style = ParagraphStyle(
    'Bullet', parent=styles['Normal'], fontSize=10, leftIndent=20, textColor=colors.HexColor('#333333'), spaceAfter=5
)
code_style = ParagraphStyle(
    'Code', parent=styles['Normal'], fontSize=8, textColor=colors.HexColor('#1e3a8a'), fontName='Courier', backgroundColor=colors.HexColor('#f8f9fa'), borderPadding=5
)
highlight_style = ParagraphStyle(
    'Highlight', parent=styles['Normal'], fontSize=11, textColor=colors.white, backgroundColor=colors.HexColor('#28a745'), borderPadding=8, alignment=TA_CENTER
)

story = []

# ===== COVER PAGE =====
story.append(Spacer(1, 50))
story.append(Paragraph("RESTAURANT MANAGEMENT SYSTEM", title_style))
story.append(Spacer(1, 10))
story.append(Paragraph("Complete Project Blueprint & Implementation Guide", subtitle_style))
story.append(Spacer(1, 20))
story.append(HRFlowable(width="100%", thickness=2, color=colors.HexColor('#1a5f7a')))
story.append(Spacer(1, 20))

cover_info = [
    ["Project Name", "RestoManager"],
    ["Restaurant Size", "30 Tables (Small Restaurant)"],
    ["Platforms", "Android, iOS, Windows, macOS, Web"],
    ["Framework", "Flutter 3.x (Dart)"],
    ["Backend", "Google Firebase (Spark Plan - Free)"],
    ["Payment Gateway", "PhonePe Business (Free UPI)"],
    ["Authentication", "Firebase Auth / Clerk (Free)"],
    ["Total Cost", "₹0.00 Forever (100% Free Tier)"],
    ["Maintenance", "Zero Maintenance Required"],
    ["Date", "December 2026"],
]

table = Table(cover_info, colWidths=[4*cm, 12*cm])
table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,-1), colors.HexColor('#f8f9fa')),
    ('TEXTCOLOR', (0,0), (-1,-1), colors.HexColor('#333333')),
    ('FONTNAME', (0,0), (0,-1), 'Helvetica-Bold'),
    ('FONTNAME', (1,0), (1,-1), 'Helvetica'),
    ('FONTSIZE', (0,0), (-1,-1), 10),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('VALIGN', (0,0), (-1,-1), 'MIDDLE'),
    ('BACKGROUND', (0,0), (0,-1), colors.HexColor('#e3f2fd')),
]))
story.append(table)

story.append(PageBreak())

# ===== TABLE OF CONTENTS =====
story.append(Paragraph("Table of Contents", h1_style))
toc = [
    "1. Executive Summary",
    "2. Feature Requirements",
    "3. Project Architecture",
    "4. File Structure Blueprint",
    "5. Required Accounts (100% Free)",
    "6. Step-by-Step Implementation Plan",
    "7. iOS Installation Guide (Free)",
    "8. Admin vs Staff Workflow",
    "9. Payment Processing Logic",
    "10. Thermal Printer Integration",
    "11. Free Tier Compliance Analysis",
    "12. Cost Analysis ($0 Forever)",
]
for item in toc:
    story.append(Paragraph(item, body_style))

story.append(PageBreak())

# ===== SECTION 1: EXECUTIVE SUMMARY =====
story.append(Paragraph("1. Executive Summary", h1_style))
story.append(Paragraph(
    "The Restaurant Management System is a complete, cross-platform solution designed for a small restaurant "
    "with 30 tables. The system operates entirely within free-tier limits of all cloud services, ensuring "
    "zero monthly costs forever. The application runs on Android mobile devices for staff, iOS mobile devices "
    "for staff, and Windows/macOS desktops for administrators, all connected through a local Jio AirFiber router "
    "with a network thermal printer.", body_style
))

story.append(Paragraph("Core Objectives:", h2_style))
for obj in [
    "100% free operation - no subscription ever",
    "Admin handles all payments (shows QR, collects cash)",
    "Staff handles only order taking and serving",
    "Instant thermal printing to kitchen",
    "PhonePe UPI payment verification via webhooks",
    "Works offline with sync when online",
    "Real-time table status across all devices",
]:
    story.append(Paragraph(obj, bullet_style))

story.append(PageBreak())

# ===== SECTION 2: FEATURE REQUIREMENTS =====
story.append(Paragraph("2. Feature Requirements", h1_style))

story.append(Paragraph("2.1 Staff Features (Mobile - Android/iOS)", h2_style))
staff_features = [
    "Table selection from visual map (1-30 tables)",
    "Menu browsing with search and categories",
    "Order creation with item quantities and notes",
    "Voice ordering via microphone",
    "Send orders to kitchen printer",
    "Mark items as served",
    "View order status",
    "Offline ordering with sync",
]
story.append(ListFlowable([ListItem(Paragraph(f, bullet_style)) for f in staff_features], bulletType='bullet'))

story.append(Paragraph("2.2 Admin Features (Desktop - Windows/Mac)", h2_style))
admin_features = [
    "View all table statuses in real-time",
    "Generate bills for served orders",
    "Show UPI QR code to customers",
    "Process cash payments and calculate change",
    "Handle split payments (cash + UPI)",
    "View PhonePe transaction IDs",
    "Print receipts via thermal printer",
    "Daily/weekly/monthly sales reports",
    "Staff management and role assignment",
    "Menu CRUD (create, read, update, delete items)",
    "Printer configuration and test",
]
story.append(ListFlowable([ListItem(Paragraph(f, bullet_style)) for f in admin_features], bulletType='bullet'))

story.append(Paragraph("2.3 Payment Methods", h2_style))
payment_table = Table([
    ["Payment Method", "Who Handles", "Verification"],
    ["Cash", "Admin", "Manual entry + change calculation"],
    ["UPI (PhonePe)", "Admin shows QR", "PhonePe webhook auto-confirms"],
    ["Split Payment", "Admin", "Cash portion + UPI portion"],
], colWidths=[3*cm, 3*cm, 10*cm])
payment_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 9),
]))
story.append(payment_table)

story.append(PageBreak())

# ===== SECTION 3: PROJECT ARCHITECTURE =====
story.append(Paragraph("3. Project Architecture", h1_style))
story.append(Paragraph(
    "The system uses a 3-layer architecture with Flutter frontend, Firebase backend, and local network printer "
    "integration. All devices connect via the same Jio AirFiber router for real-time updates.", body_style
))

architecture_text = (
    "[Staff Mobile App] <--> [Firebase Firestore] <--> [Admin Desktop Dashboard]\n"
    "                    |                    |\n"
    "                    |                    v\n"
    "                    |             [Thermal Printer via TCP]\n"
    "                    |\n"
    "                    v\n"
    "             [PhonePe UPI QR] <--> [Customer PhonePe App]\n"
    "                    |                    |\n"
    "                    v                    v\n"
    "             [Firebase Cloud Functions] <--> [PhonePe Webhook]"
)
story.append(Paragraph(architecture_text, code_style))

story.append(Paragraph("3.1 Tech Stack (All Free)", h2_style))
tech_stack = [
    ["Component", "Technology", "Free Tier Limit"],
    ["Frontend", "Flutter 3.x", "Open Source"],
    ["Backend", "Google Firebase Spark Plan", "50k reads/20k writes/day"],
    ["Database", "Firestore", "1 GB Storage"],
    ["Auth", "Firebase Auth", "10k MAU"],
    ["Functions", "Cloud Functions", "100k invocations/day"],
    ["Payments", "PhonePe Business", "Unlimited UPI transactions"],
    ["Email", "Resend", "3,000 emails/month"],
    ["Analytics", "PostHog", "1M events/month"],
    ["Error Tracking", "Sentry", "5,000 errors/month"],
    ["DNS", "Cloudflare", "Free Plan"],
    ["Caching", "Upstash Redis", "10k requests/day"],
]
tech_table = Table(tech_stack, colWidths=[3*cm, 5*cm, 8*cm])
tech_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 8),
    ('ROWBACKGROUNDS', (0,1), (-1,-1), [colors.white, colors.HexColor('#f8f9fa')]),
]))
story.append(tech_table)

story.append(PageBreak())

# ===== SECTION 4: FILE STRUCTURE =====
story.append(Paragraph("4. File Structure Blueprint", h1_style))
story.append(Paragraph(
    "The complete project structure organized by feature modules:", body_style
))

file_structure = [
    "resto_manager/",
    "├── pubspec.yaml                  # Dependencies",
    "├── main.dart                     # App entry point",
    "├── lib/",
    "│   ├── core/",
    "│   │   ├── constants/",
    "│   │   ├── theme/",
    "│   │   ├── utils/",
    "│   │   └── services/",
    "│   ├── features/",
    "│   │   ├── auth/                 # Authentication",
    "│   │   ├── tables/               # Table management (30 tables)",
    "│   │   ├── menu/                 # Menu CRUD",
    "│   │   ├── orders/               # Order taking & KOT",
    "│   │   ├── payments/             # Cash, UPI, Split (Admin only)",
    "│   │   ├── printing/             # Thermal printer integration",
    "│   │   ├── dashboard/            # Admin analytics & reports",
    "│   │   └── ai/                   # Voice ordering & recommendations",
    "│   └── shared/                   # Reusable widgets",
    "├── assets/",
    "│   ├── images/",
    "│   ├── sounds/",
    "│   └── fonts/",
    "├── functions/                    # Firebase Cloud Functions",
    "│   ├── phonepe_webhook.js",
    "│   └── daily_report.js",
    "└── docs/",
    "    └── architecture_plan.md",
]
for line in file_structure:
    story.append(Paragraph(line, code_style))

story.append(PageBreak())

# ===== SECTION 5: REQUIRED ACCOUNTS =====
story.append(Paragraph("5. Required Accounts (100% Free)", h1_style))
story.append(Paragraph(
    "Create these accounts before development. All are free forever:", body_style
))

accounts = [
    ["#", "Service", "Purpose", "Cost"],
    ["1", "Firebase Console", "Database, Auth, Functions, Hosting", "Free (Spark Plan)"],
    ["2", "PhonePe Business", "UPI Payments, Webhooks, Soundbox", "Free"],
    ["3", "Cloudflare", "DNS, SSL, DDoS Protection", "Free"],
    ["4", "Resend", "Email reports & notifications", "Free (3k/month)"],
    ["5", "PostHog", "Analytics & user tracking", "Free (1M events)"],
    ["6", "Sentry", "Error tracking & crash reports", "Free (5k errors)"],
    ["7", "Upstash Redis", "Caching & session management", "Free (10k requests)"],
    ["8", "GitHub", "Version control & CI/CD builds", "Free"],
    ["9", "AltServer + AltStore", "iOS native app installation", "Free"],
    ["10", "Clerk Auth (Optional)", "Alternative authentication", "Free (10k MAU)"],
]
acc_table = Table(accounts, colWidths=[1*cm, 4*cm, 7*cm, 4*cm])
acc_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 8),
    ('ROWBACKGROUNDS', (0,1), (-1,-1), [colors.white, colors.HexColor('#f8f9fa')]),
]))
story.append(acc_table)

story.append(PageBreak())

# ===== SECTION 6: IMPLEMENTATION PLAN =====
story.append(Paragraph("6. Step-by-Step Implementation Plan", h1_style))

phases = [
    ("Phase 1", "Days 1-2", "Project Setup & Firebase", "Initialize Flutter project, configure Firebase, setup authentication"),
    ("Phase 2", "Days 3-4", "Table & Menu Management", "30 tables grid, menu CRUD, category management"),
    ("Phase 3", "Days 5-7", "Staff Ordering System", "Order taking, cart, voice ordering, kitchen KOT printing"),
    ("Phase 4", "Days 8-10", "Payment System (Admin)", "Cash, UPI QR, Split payments, PhonePe webhook integration"),
    ("Phase 5", "Days 11-12", "Thermal Printer Integration", "Network printer discovery, ESC/P printing, print queue"),
    ("Phase 6", "Days 13-14", "Admin Dashboard & Reports", "Sales analytics, staff management, daily reports via email"),
    ("Phase 7", "Days 15-16", "AI Features", "Voice commands, smart recommendations, demand forecasting"),
    ("Phase 8", "Days 17-20", "Testing & Deployment", "Test on Android/iOS/Windows, fix bugs, deploy to production"),
]

phase_table = Table([["Phase", "Duration", "Module", "Description"]] + phases,
                   colWidths=[2*cm, 2*cm, 5*cm, 9*cm])
phase_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 8),
    ('ROWBACKGROUNDS', (0,1), (-1,-1), [colors.white, colors.HexColor('#f8f9fa')]),
]))
story.append(phase_table)

story.append(PageBreak())

# ===== SECTION 7: IOS INSTALLATION =====
story.append(Paragraph("7. iOS Installation Guide (100% Free)", h1_style))
story.append(Paragraph(
    "Install native iOS app on iPhone without paying Apple Developer fee:", body_style
))

ios_steps = [
    "Step 1: Install AltServer on your Windows PC or Mac",
    "Step 2: Connect iPhone via USB, click AltServer → Install AltStore → Enter Apple ID",
    "Step 3: On iPhone: Settings → General → VPN & Device Management → Trust your Apple ID",
    "Step 4: Build IPA file via GitHub Actions (free cloud build)",
    "Step 5: AirDrop IPA to iPhone, open AltStore → Tap + → Select IPA → Install",
    "Step 6: Enable AltStore Background Refresh (auto-renews every 7 days)",
    "Step 7: Keep iPhone on same Wi-Fi as PC running AltServer",
]
for step in ios_steps:
    story.append(Paragraph(step, bullet_style))

story.append(Paragraph("⚠️ Important: No 90-day expiry, no TestFlight, no Mac required!", highlight_style))

story.append(PageBreak())

# ===== SECTION 8: ADMIN VS STAFF =====
story.append(Paragraph("8. Admin vs Staff Workflow", h1_style))

workflow_table = Table([
    ["Feature", "Staff (Mobile)", "Admin (Desktop)"],
    ["Take Orders", "✅ Yes", "❌ No"],
    ["Send to Kitchen", "✅ Yes", "❌ No"],
    ["View Tables", "✅ Yes", "✅ Yes"],
    ["Process Payments", "❌ No", "✅ Yes"],
    ["Show UPI QR", "❌ No", "✅ Yes"],
    ["Collect Cash", "❌ No", "✅ Yes"],
    ["Print Receipts", "❌ No", "✅ Yes"],
    ["Generate Bills", "❌ No", "✅ Yes"],
    "Menu Management", "❌ No", "✅ Yes",
], colWidths=[4*cm, 4*cm, 4*cm])
workflow_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 8),
    ('ROWBACKGROUNDS', (0,1), (-1,-1), [colors.white, colors.HexColor('#f8f9fa')]),
]))
story.append(workflow_table)

story.append(PageBreak())

# ===== SECTION 9: PAYMENT LOGIC =====
story.append(Paragraph("9. Payment Processing Logic", h1_style))

payment_flow = [
    ["Step", "Action", "Responsible", "System"],
    ["1", "Order placed by staff", "Staff", "Firestore → Kitchen Printer"],
    ["2", "Order served by staff", "Staff", "Status: Served"],
    ["3", "Admin opens payment screen", "Admin", "View order details"],
    ["4", "Admin shows UPI QR", "Admin", "QR generated with order ID"],
    ["5", "Customer pays via PhonePe", "Customer", "PhonePe app → Soundbox"],
    ["6", "Webhook confirms payment", "System", "Firebase Cloud Function"],
    ["7", "Admin marks order paid", "Admin", "Status: Completed"],
    ["8", "Print receipt", "Admin", "Thermal Printer"],
]
payment_flow_table = Table(payment_flow, colWidths=[1*cm, 4*cm, 3*cm, 8*cm])
payment_flow_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 8),
    ('ROWBACKGROUNDS', (0,1), (-1,-1), [colors.white, colors.HexColor('#f8f9fa')]),
]))
story.append(payment_flow_table)

story.append(PageBreak())

# ===== SECTION 10: PRINTER =====
story.append(Paragraph("10. Thermal Printer Integration", h1_style))
story.append(Paragraph(
    "The system uses a network thermal printer connected to Jio AirFiber router via TCP socket port 9100.", body_style
))
story.append(Paragraph("Print Server Solution:", h2_style))
story.append(Paragraph(
    "For iOS PWA compatibility, a free Node.js local print server runs on the Admin Desktop. "
    "The iOS app sends HTTP requests to this server, which forwards print jobs to the thermal printer.", body_style
))

printer_code = """const http = require('http');
const net = require('net');
const PRINTER_IP = '192.168.1.100';
const PRINTER_PORT = 9100;
const server = http.createServer((req, res) => {
  if (req.url === '/print' && req.method === 'POST') {
    const printer = new net.Socket();
    printer.connect(PRINTER_PORT, PRINTER_IP, () => {
      printer.write(orderData);
      printer.end();
    });
    res.end(JSON.stringify({success: true}));
  }
});
server.listen(3000);"""
story.append(Paragraph(printer_code, code_style))

story.append(PageBreak())

# ===== SECTION 11: FREE TIER COMPLIANCE =====
story.append(Paragraph("11. Free Tier Compliance Analysis", h1_style))
story.append(Paragraph(
    "All services operate well within free tier limits for a 30-table restaurant:", body_style
))

compliance = [
    ["Service", "Free Limit", "Projected Usage", "Compliance"],
    ["Firestore", "50k reads/20k writes/day", "~800 reads/400 writes/day", "✅ 1.6%"],
    ["Cloud Functions", "100k invocations/day", "~400 invocations/day", "✅ 0.4%"],
    ["Firebase Auth", "10k MAU", "~10 MAU", "✅ 0.1%"],
    ["PhonePe Business", "Unlimited UPI", "~150 transactions/day", "✅ Free"],
    ["Resend Email", "3,000 emails/month", "~100 emails/month", "✅ 3.3%"],
    ["PostHog Analytics", "1M events/month", "~10k events/month", "✅ 1%"],
    ["Sentry", "5,000 errors/month", "~100 errors/month", "✅ 2%"],
    ["Upstash Redis", "10k requests/day", "~5k requests/day", "✅ 50%"],
    ["Cloudflare DNS", "Unlimited", "1 domain", "✅ Free"],
]
comp_table = Table(compliance, colWidths=[3*cm, 3*cm, 4*cm, 3*cm])
comp_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 8),
    ('ROWBACKGROUNDS', (0,1), (-1,-1), [colors.white, colors.HexColor('#f8f9fa')]),
]))
story.append(comp_table)

story.append(PageBreak())

# ===== SECTION 12: COST ANALYSIS =====
story.append(Paragraph("12. Cost Analysis ($0 Forever)", h1_style))

cost_table = Table([
    ["Item", "Cost"],
    ["Firebase Spark Plan", "₹0"],
    ["PhonePe Business", "₹0"],
    ["Firebase Auth", "₹0"],
    ["Resend Email", "₹0"],
    ["PostHog Analytics", "₹0"],
    ["Sentry Error Tracking", "₹0"],
    ["Upstash Redis", "₹0"],
    ["Cloudflare DNS", "₹0"],
    ["GitHub Version Control", "₹0"],
    ["AltStore iOS Installation", "₹0"],
    ["Flutter Framework", "₹0"],
    ["Thermal Printer (one-time hardware)", "₹3,000-5,000"],
    ["Jio AirFiber Router (existing)", "₹0"],
    ["TOTAL MONTHLY COST", "₹0 Forever"],
], colWidths=[12*cm, 4*cm])
cost_table.setStyle(TableStyle([
    ('BACKGROUND', (0,0), (-1,0), colors.HexColor('#1a5f7a')),
    ('TEXTCOLOR', (0,0), (-1,0), colors.white),
    ('FONTNAME', (0,0), (-1,0), 'Helvetica-Bold'),
    ('GRID', (0,0), (-1,-1), 0.5, colors.HexColor('#cccccc')),
    ('FONTSIZE', (0,0), (-1,-1), 9),
    ('BACKGROUND', (-1,-1), (-1,-1), colors.HexColor('#d4edda')),
    ('TEXTCOLOR', (-1,-1), (-1,-1), colors.HexColor('#155724')),
]))
story.append(cost_table)

story.append(Spacer(1, 20))
story.append(Paragraph(
    "CONCLUSION: Your restaurant management system will operate at ZERO monthly cost forever. "
    "All services use permanent free tiers. No subscription, no maintenance fees, no hidden charges.",
    highlight_style
))

story.append(Spacer(1, 30))
story.append(HRFlowable(width="100%", thickness=2, color=colors.HexColor('#1a5f7a')))
story.append(Spacer(1, 10))
story.append(Paragraph(
    "RestoManager - Complete Project Blueprint<br/>Generated December 2026 | 100% Free Forever",
    subtitle_style
))

# Build PDF
doc.build(story)
print("PDF generated successfully!")