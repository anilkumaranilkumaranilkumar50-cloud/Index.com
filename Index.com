<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Learning with Anil — 30 Day Bug Bounty Course (Single File)</title>
  <meta name="description" content="Learning with Anil — 30-day practical bug bounty & cybersecurity course. Daily lessons, labs, and homework in one page.">
  <style>
    :root{
      --bg:#071017; --panel:#0b1320; --accent:#00e6a8; --muted:#9fb3c8; --glass:rgba(255,255,255,0.03);
      --card:#0d1b26; --success:#00d47a;
      font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
    }
    *{box-sizing:border-box}
    html,body{height:100%;margin:0;background:linear-gradient(180deg,#041017,#071824);color:#d6eef3}
    a{color:var(--accent);text-decoration:none}
    .wrap{display:flex;min-height:100vh}
    .sidebar{
      width:300px;padding:24px;background:linear-gradient(180deg,rgba(255,255,255,0.02),transparent);
      border-right:1px solid rgba(255,255,255,0.03);position:sticky;top:0;height:100vh;overflow:auto;
    }
    .logo{width:56px;height:56px;border-radius:10px;background:linear-gradient(135deg,var(--accent),#33d9ff);display:flex;align-items:center;justify-content:center;color:#012626;font-weight:800;margin-bottom:12px}
    h1{margin:0;font-size:18px}
    .muted{color:var(--muted);font-size:13px}
    .nav{margin-top:18px;display:flex;flex-direction:column;gap:6px}
    .nav a{padding:10px;border-radius:8px;color:#bfeff0;background:transparent;display:block}
    .nav a.active{background:linear-gradient(90deg, rgba(0,230,168,0.06), rgba(51,217,255,0.02))}
    .main{flex:1;padding:28px 36px;overflow:auto}
    .header{display:flex;justify-content:space-between;align-items:center}
    .card{background:var(--panel);padding:18px;border-radius:12px;border:1px solid rgba(255,255,255,0.03);margin-bottom:18px}
    .lesson{background:var(--card);padding:16px;border-radius:10px;margin-bottom:14px}
    .section-title{color:var(--accent);font-weight:700;margin-bottom:8px}
    pre{background:#02121a;padding:12px;border-radius:8px;color:#9fffdc;overflow:auto}
    .btn{display:inline-block;padding:8px 12px;border-radius:8px;background:linear-gradient(90deg,var(--accent),#33d9ff);color:#012626;font-weight:700}
    footer{color:var(--muted);margin-top:24px}
    .top-actions{display:flex;gap:8px}
    .days-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:6px;margin-top:12px}
    .day-link{padding:8px;border-radius:6px;background:rgba(255,255,255,0.01);font-size:13px}
    .search{width:100%;padding:8px;border-radius:8px;border:1px solid rgba(255,255,255,0.04);background:transparent;color:inherit}
    @media(max-width:920px){.sidebar{display:none}.wrap{flex-direction:column}.main{padding:18px}}
  </style>
</head>
<body>
  <div class="wrap">
    <aside class="sidebar">
      <div class="logo">An</div>
      <h1>Learning with Anil</h1>
      <div class="muted">30-day Bug Bounty Course — single-file</div>

      <div style="margin-top:16px">
        <input id="searchInput" class="search" placeholder="Search day or topic (type e.g. XSS, IDOR)" />
      </div>

      <nav class="nav" id="navList" style="margin-top:12px">
        <!-- links inserted by JS -->
      </nav>

      <div style="margin-top:16px" class="card">
        <div class="section-title">Quick actions</div>
        <div style="display:flex;gap:8px;flex-wrap:wrap">
          <button class="btn" id="downloadAll">Download Notes</button>
          <button class="btn" id="copyAll">Copy Visible</button>
        </div>
      </div>

      <div class="card">
        <div class="section-title">Progress</div>
        <div class="muted">Complete each Day then mark done in your notes.</div>
        <div style="height:10px;background:rgba(255,255,255,0.03);border-radius:10px;margin-top:10px;overflow:hidden">
          <div id="progressFill" style="width:2%;height:100%;background:linear-gradient(90deg,var(--accent),#33d9ff)"></div>
        </div>
      </div>

      <footer style="margin-top:14px" class="muted small">© Learning with Anil — Practice only in authorized labs. Never test live systems without written permission.</footer>
    </aside>

    <main class="main" id="mainContent">
      <div class="header">
        <div>
          <h2 style="margin:0">Full 30-Day Bug Bounty Course</h2>
          <div class="muted">Daily lessons, labs, homework, and reporting tips — all in one page.</div>
        </div>
        <div class="top-actions">
          <a class="btn" href="#day1">Start Day 1</a>
        </div>
      </div>

      <!-- COURSE CONTENT: Day 1 detailed, Days 2-30 summarized -->
      <section id="day1" class="card">
        <h3>Day 1 — Web Fundamentals (Full 2-Hour Class)</h3>
        <p class="muted">Goal: Understand HTTP, requests/responses, headers, cookies, parameters, DevTools & your first vulnerability (XSS).</p>

        <div class="lesson">
          <h4 class="section-title">Part 1 — What is a Website?</h4>
          <p>Frontend: UI (buttons, forms, pages). Backend: server, database, APIs. Browser (client) requests resources; server responds with HTML/JSON/etc. Learn the flow: client → request → server → response → render.</p>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 2 — HTTP Basics</h4>
          <p>HTTP = HyperText Transfer Protocol. It’s the protocol used for web requests and responses. Example:</p>
          <pre>GET /login HTTP/1.1
Host: example.com
Cookie: session=abc123

HTTP/1.1 200 OK
Content-Type: text/html</pre>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 3 — Request Anatomy</h4>
          <ul>
            <li><b>Method:</b> GET / POST / PUT / DELETE</li>
            <li><b>URL:</b> endpoint + path + query params</li>
            <li><b>Headers:</b> cookies, user-agent, content-type, authorization</li>
            <li><b>Body:</b> form or JSON for POST/PUT</li>
          </ul>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 4 — Response Anatomy & Status Codes</h4>
          <p>Check status codes: 200 OK, 301 Redirect, 401 Unauthorized, 403 Forbidden, 404 Not Found, 500 Server Error. Response bodies are HTML or JSON and contain the data / messages you need to analyze.</p>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 5 — Parameters & IDOR</h4>
          <p>Parameters: values sent in querystrings or JSON. Example: <code>?id=10</code>. Changing the id value manually may reveal other user's data — if so, that’s an IDOR (Insecure Direct Object Reference) / Broken Access Control vulnerability. High payouts often come from these issues.</p>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 6 — Cookies & Sessions</h4>
          <p>Cookies hold session tokens (e.g. <code>session=eyJ...</code>). These identify a logged-in user. Inspect cookies via DevTools → Application tab. If cookies are leaked or predictable, accounts can be hijacked.</p>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 7 — DevTools Practical</h4>
          <ol>
            <li>Open Chrome: Right-click → Inspect or press <code>Ctrl+Shift+I</code>.</li>
            <li>Go to Network tab → check "Preserve log" if you want to keep requests across reloads.</li>
            <li>Reload the page; click a request → view Headers and Response. Copy as cURL for automation.</li>
          </ol>
          <p class="muted">Exercise: inspect 5 requests; note URL, method, status, and any parameters.</p>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 8 — XSS (First Vulnerability)</h4>
          <p>XSS (Cross Site Scripting) allows execution of JavaScript in users' browsers. Example payload (REFLECTED XSS test):</p>
          <pre>">&lt;script&gt;alert(1)&lt;/script&gt;</pre>
          <p>Practice safely on labs: <a href="https://xss-game.appspot.com" target="_blank">Google XSS Game</a> or PortSwigger Web Academy.</p>
        </div>

        <div class="lesson">
          <h4 class="section-title">Part 9 — Day 1 Lab Tasks (Step-by-step)</h4>
          <ol>
            <li>Open DevTools → Network → reload and capture requests.</li>
            <li>Find a URL with a parameter: e.g. <code>?id=10</code> — try changing value to see behavior.</li>
            <li>Play XSS Game level 1 with the payload above.</li>
            <li>Take screenshots of successful test results (for your notes only).</li>
          </ol>
        </div>

        <div class="lesson">
          <h4 class="section-title">Homework & Self-Check</h4>
          <ul>
            <li>Inspected 5 requests — ✅</li>
            <li>Completed XSS Game Level 1 — ✅</li>
            <li>Saved one short GitHub writeup (100–200 words) — ✅</li>
          </ul>
          <p class="muted">When done, mark progress in your notes. Type "Day 1 done" in your course log.</p>
        </div>
      </section>

      <!-- Generate day2..day30 sections with summary content -->
      <!-- Each section has: short lesson + practical + homework -->
      <!-- Day 2 -->
      <section id="day2" class="card">
        <h3>Day 2 — Burp Suite & Proxy (2-hour)</h3>
        <p class="muted">Goal: Install Burp Suite Community, configure browser proxy (FoxyProxy), export & import Burp CA certificate, intercept HTTPS traffic, use Repeater safely.</p>
        <div class="lesson">
          <h4 class="section-title">Key Steps</h4>
          <ol>
            <li>Install Burp Suite Community edition from PortSwigger.</li>
            <li>Open Burp → Proxy → Options → ensure listener at 127.0.0.1:8080.</li>
            <li>Install FoxyProxy in browser and set proxy to 127.0.0.1:8080.</li>
            <li>Export Burp CA (Proxy → Options → Import/Export CA Cert) and import into browser's trusted store.</li>
            <li>Turn Intercept ON, visit a site (lab), capture a request; send to Repeater to play with params.</li>
          </ol>
          <p class="muted">Homework: Install Burp + FoxyProxy, import CA, intercept one request and send to Repeater. Take screenshot.</p>
        </div>
      </section>

      <!-- Day 3 -->
      <section id="day3" class="card">
        <h3>Day 3 — Recon & Subdomain Discovery</h3>
        <p class="muted">Goal: Learn automated recon tools and manual OSINT to find assets.</p>
        <div class="lesson">
          <ul>
            <li>Tools: subfinder, assetfinder, amass, crt.sh, waybackurls.</li>
            <li>Find subdomains, archived endpoints, JavaScript files containing API endpoints.</li>
          </ul>
          <p class="muted">Homework: Run subfinder & waybackurls on a practice domain and collect endpoints.</p>
        </div>
      </section>

      <!-- Day 4 -->
      <section id="day4" class="card">
        <h3>Day 4 — Directory Bruteforce & Hidden Files</h3>
        <div class="lesson">
          <p>Tools: dirsearch, gobuster, ffuf. Use wordlists (SecLists) to find admin panels, backups, hidden paths.</p>
          <p class="muted">Homework: Run dirsearch against a lab site, capture at least 3 interesting endpoints.</p>
        </div>
      </section>

      <!-- Day 5 -->
      <section id="day5" class="card">
        <h3>Day 5 — Basic SQL Injection</h3>
        <div class="lesson">
          <p>Learn simple SQLi payloads, test with single quotes, use sqlmap for automation. Practice on DVWA or Juiceshop.</p>
          <p class="muted">Homework: Find a simple SQLi in a lab and document steps.</p>
        </div>
      </section>

      <!-- Day 6 -->
      <section id="day6" class="card">
        <h3>Day 6 — Authentication Flaws & Session Fixation</h3>
        <div class="lesson">
          <p>Test login flows, password reset functionality, OTP logic, session fixation & token reuse.</p>
          <p class="muted">Homework: Attempt token tampering on a lab app; document results.</p>
        </div>
      </section>

      <!-- Day 7 -->
      <section id="day7" class="card">
        <h3>Day 7 — IDOR / Broken Access Control</h3>
        <div class="lesson">
          <p>How to identify parameter-based access control issues. Automate IDOR checks with scripts and Burp macros.</p>
        </div>
      </section>

      <!-- Day 8 -->
      <section id="day8" class="card">
        <h3>Day 8 — XSS Deep Dive</h3>
        <div class="lesson">
          <p>Reflected, Stored, and DOM XSS. Context-aware payloads, bypass filters, and using CSP bypass techniques (labs only).</p>
        </div>
      </section>

      <!-- Day 9 -->
      <section id="day9" class="card">
        <h3>Day 9 — CSRF & SameSite Cookies</h3>
        <div class="lesson">
          <p>Understand CSRF tokens, SameSite cookie attribute, and testing CSRF via crafted forms and CSRF PoC.</p>
        </div>
      </section>

      <!-- Day 10 -->
      <section id="day10" class="card">
        <h3>Day 10 — API Testing & JSON-based Bugs</h3>
        <div class="lesson">
          <p>API recon, testing REST endpoints, misconfigured auth, JWT tampering and abusing insecure CORS headers.</p>
        </div>
      </section>

      <!-- Day 11 -->
      <section id="day11" class="card">
        <h3>Day 11 — File Upload Vulnerabilities</h3>
        <div class="lesson">
          <p>Test file upload filtering, content sniffing, magic bytes, and remote code execution via uploads (labs).</p>
        </div>
      </section>

      <!-- Day 12 -->
      <section id="day12" class="card">
        <h3>Day 12 — SSRF (Server-Side Request Forgery)</h3>
        <div class="lesson">
          <p>Server fetching attacker-controlled URLs → internal metadata endpoints (e.g. AWS). Use collaborator servers for testing.</p>
        </div>
      </section>

      <!-- Day 13 -->
      <section id="day13" class="card">
        <h3>Day 13 — Web Business Logic Flaws</h3>
        <div class="lesson">
          <p>Find logic bugs allowing refunds, free credits, pricing tampering, or sequence abuse. Very high payouts.</p>
        </div>
      </section>

      <!-- Day 14 -->
      <section id="day14" class="card">
        <h3>Day 14 — XML, SOAP, & Deserialization</h3>
        <div class="lesson">
          <p>Test XML parsers, XXE, insecure deserialization patterns that lead to RCE.</p>
        </div>
      </section>

      <!-- Day 15 -->
      <section id="day15" class="card">
        <h3>Day 15 — Chaining Bugs & Attack Paths</h3>
        <div class="lesson">
          <p>Combine small bugs to escalate impact (e.g., info leak → SSRF → cloud metadata → RCE).</p>
        </div>
      </section>

      <!-- Day 16 -->
      <section id="day16" class="card">
        <h3>Day 16 — Windows / Active Directory Basics</h3>
        <div class="lesson">
          <p>Understand Kerberos, NTLM, AD structure; basics needed for enterprise pentesting.</p>
        </div>
      </section>

      <!-- Day 17 -->
      <section id="day17" class="card">
        <h3>Day 17 — Linux Privilege Escalation Basics</h3>
        <div class="lesson">
          <p>Enumerate sudo, SUID binaries, cron jobs, weak file permissions; practice on VulnBoxes.</p>
        </div>
      </section>

      <!-- Day 18 -->
      <section id="day18" class="card">
        <h3>Day 18 — Binary Reversing Intro</h3>
        <div class="lesson">
          <p>Tools: Ghidra, Binary Ninja (trial), radare2; basics to inspect simple binaries and identify logic flaws.</p>
        </div>
      </section>

      <!-- Day 19 -->
      <section id="day19" class="card">
        <h3>Day 19 — Exploit Development Basics</h3>
        <div class="lesson">
          <p>Buffer overflow theory, basic PoC creation in controlled lab VMs.</p>
        </div>
      </section>

      <!-- Day 20 -->
      <section id="day20" class="card">
        <h3>Day 20 — Cloud Basics: AWS IAM Mistakes</h3>
        <div class="lesson">
          <p>Scan for exposed S3 buckets, misconfigured IAM roles, and public metadata endpoints via SSRF.</p>
        </div>
      </section>

      <!-- Day 21 -->
      <section id="day21" class="card">
        <h3>Day 21 — Cloud Attack Paths</h3>
        <div class="lesson">
          <p>Chain SSRF → metadata service → token theft → escalate to cloud resources (labs only).</p>
        </div>
      </section>

      <!-- Day 22 -->
      <section id="day22" class="card">
        <h3>Day 22 — Red Team Basics</h3>
        <div class="lesson">
          <p>Overview of command & control (C2), opsec basics, and simulated red-team techniques (ethical practice in labs).</p>
        </div>
      </section>

      <!-- Day 23 -->
      <section id="day23" class="card">
        <h3>Day 23 — Blue Team Basics</h3>
        <div class="lesson">
          <p>Logging, detection, security monitoring basics; write test cases to evade alerts (lab simulation).</p>
        </div>
      </section>

      <!-- Day 24 -->
      <section id="day24" class="card">
        <h3>Day 24 — Digital Forensics Intro</h3>
        <div class="lesson">
          <p>Capture and analyze memory, timeline analysis, volatility basics, and evidence preservation.</p>
        </div>
      </section>

      <!-- Day 25 -->
      <section id="day25" class="card">
        <h3>Day 25 — Automation & Recon Scripts</h3>
        <div class="lesson">
          <p>Write Python/Bash scripts to automate recon: httpx, gf patterns, waybackurls integration, and parsing results.</p>
        </div>
      </section>

      <!-- Day 26 -->
      <section id="day26" class="card">
        <h3>Day 26 — Burp Advanced: Extensions & Macros</h3>
        <div class="lesson">
          <p>Use Burp extensions (Autorize, Collaborator Everywhere), create macros, and use session handling rules.</p>
        </div>
      </section>

      <!-- Day 27 -->
      <section id="day27" class="card">
        <h3>Day 27 — Reporting & Responsible Disclosure</h3>
        <div class="lesson">
          <p>How to write a clear, reproducible report: title, impact, step-by-step PoC, remediation recommendation. Good reports = higher bounties.</p>
        </div>
      </section>

      <!-- Day 28 -->
      <section id="day28" class="card">
        <h3>Day 28 — CTF Practice & Writeups</h3>
        <div class="lesson">
          <p>Practice with CTF challenges focused on web/vuln exploitation and write public writeups to build reputation.</p>
        </div>
      </section>

      <!-- Day 29 -->
      <section id="day29" class="card">
        <h3>Day 29 — Portfolio Building & Interviews</h3>
        <div class="lesson">
          <p>Organize GitHub writeups, pentest reports, and video walkthroughs. Prepare a resume and practice interview questions for junior security roles.</p>
        </div>
      </section>

      <!-- Day 30 -->
      <section id="day30" class="card">
        <h3>Day 30 — Roadmap to ₹1 Lakh / Month & Next Steps</h3>
        <div class="lesson">
          <p>Plan: specialize in IDOR/Auth/Business Logic, automate recon, target private programs, and maintain portfolio. Goal: consistent hunting and reporting to reach ₹1L/month.</p>
          <p class="muted">Next steps: continue advanced modules, get certifications (eCPPT/OSCP), and apply for real bug bounty programs.</p>
        </div>
      </section>

      <footer>
        <div class="card">
          <div style="display:flex;justify-content:space-between;align-items:center">
            <div>
              <strong>Learning with Anil</strong><br><span class="muted">Practice only in labs. Respect legal boundaries.</span>
            </div>
            <div class="muted" style="text-align:right">Made for rapid learning • Use daily plan • Build portfolio</div>
          </div>
        </div>
      </footer>
    </main>
  </div>

  <script>
    // Build nav links automatically for days 1..30
    (function(){
      const nav = document.getElementById('navList');
     
