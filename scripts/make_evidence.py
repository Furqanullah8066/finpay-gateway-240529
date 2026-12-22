"""Builds Evidence_240529.pdf from the images in screenshots/."""
from pathlib import Path
from reportlab.lib.pagesizes import A4
from reportlab.lib.utils import ImageReader
from reportlab.pdfgen import canvas

SHOTS = [
    ("p1_conflict", "Phase 1: merge conflict"), ("p1_resolved", "Phase 1: conflict resolved"),
    ("p1_reflog", "Phase 1: reset and reflog"), ("p1_recovered", "Phase 1: commits recovered"),
    ("p2_apply", "Phase 2: terraform init, plan, apply"), ("p2_collision", "Phase 2: port collision"),
    ("p2_state", "Phase 2: state diagnosis"), ("p2_fixed", "Phase 2: running on 8086"),
    ("p3_fail", "Phase 3: Jenkins fails at Quality Gate"), ("p3_sonar", "Phase 3: SonarQube violation"),
    ("p3_green", "Phase 3: green pipeline"), ("p3_8082", "Phase 3: service on 8082"),
    ("p4_steady", "Phase 4: steady state"), ("p4_dockerkill", "Phase 4: docker kill"),
    ("p4_recovered", "Phase 4: auto recovery and inspect"), ("github", "GitHub repository"),
]
W, H = A4
c = canvas.Canvas("Evidence_240529.pdf", pagesize=A4)
c.setFont("Helvetica-Bold", 16)
c.drawString(40, H - 60, "DevOps & DevSecOps (IT-454L) - Practical Evidence")
c.setFont("Helvetica", 12)
c.drawString(40, H - 90, "Name: Furqan Ullah    Roll No: 240529")
link = Path("docs/github.txt")
c.drawString(40, H - 110, "GitHub: " + (link.read_text().strip() if link.exists() else "(add docs/github.txt)"))
c.showPage()
missing = []
for key, title in SHOTS:
    files = sorted(p for p in Path("screenshots").glob(key + "*") if p.suffix.lower() in (".png", ".jpg", ".jpeg"))
    if not files:
        missing.append(key)
    for f in files:
        c.setFont("Helvetica-Bold", 13)
        c.drawString(40, H - 50, f"{title} (Roll 240529)")
        img = ImageReader(str(f))
        iw, ih = img.getSize()
        s = min((W - 80) / iw, (H - 110) / ih)
        c.drawImage(img, 40, H - 70 - ih * s, iw * s, ih * s)
        c.showPage()
c.save()
print("Created Evidence_240529.pdf")
print("MISSING screenshots:", ", ".join(missing) if missing else "none")
