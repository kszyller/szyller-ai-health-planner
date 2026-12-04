# Szyller AI Health Planner
### A private, AI-powered fitness and nutrition coach that runs entirely on your own computer

Answer 8 short questions and the app builds a complete, personalized **training and nutrition plan**, scheduled around your real week, with all the math shown. Then a **local AI coach** adapts it day by day to how you actually slept, ate and felt. It was designed for a Notre Dame student, so it even plans meals from the **dining hall menu**.

Built by **Kacper Szyller** (University of Notre Dame), designed and developed with AI coding tools (Claude, by Anthropic).

▶️ **Try it live (basic mode, no install):** _link coming_
▶️ **Demo video (full AI mode):** _link coming_

---

## ⚠️ About the live link: the AI coach isn't included online

The full app's AI coach runs on a **local AI model (Google's Gemma 3 4B via Ollama) installed on the user's own computer**, a deliberate privacy choice, so no personal health data ever reaches a cloud service. A website can't include that model, so the **live link runs in "basic mode"**: the full plan builder and all the calculations work, but the AI coaching tabs don't. **Watch the demo video** to see the complete AI experience.

---

## What it does

**1. Builds your plan (8 steps)**
- **Evidence-based math, shown transparently.** Calculates BMR (Mifflin–St Jeor), TDEE, calorie and protein targets, and a **muscle-gain projection (Aragon model)**, with a "The math: check it yourself" section and a **reality check** on unrealistic goals.
- **A training split** built around your experience, your must-do exercises and your available days, with **progressive overload** and RPE guidance.
- **Schedule-aware:** **import your class calendar (.ics)**, type it in, or set fixed times. Workouts, cardio and meal timing fit around your real week.
- **A sample daily meal plan** checked against your targets, from foods you can actually get.

**2. Coaches you every day (local AI)**
- **Tell me anything:** describe your goals in plain English (*"I only work out at 6am, barbell squats are non-negotiable, I eat at the dining hall"*), and the AI turns it into plan settings.
- **Daily check-in:** report sleep, stress and soreness, and get *today and tomorrow* adjusted (for example, exam week with four hours of sleep).
- **Dining hall:** paste the day's menu, and it picks a day of meals that hits your targets.
- **Photos:** a rough read of meal or progress photos, analysed on-device.
- **Copy to Claude:** every tab can hand its context to a regular Claude chat in one click.

---

## Privacy and security by design
This was engineered like a real product, not a demo:
- **The AI runs 100% locally.** The launcher starts Ollama locked to `127.0.0.1`, disables its cloud features and routes its internet access to a dead end, so it makes **zero outside connections**.
- **A custom PowerShell web server** serves only the app page, on the local machine only, with host-header checks and hardened security headers.
- **A strict Content-Security-Policy** means the browser itself blocks every outside connection.
- **No analytics, trackers or outside scripts.** Photos are never saved. Data stays in your own browser and can be erased with one button.
- **Measured, documented performance:** for example, a daily check-in takes about 15 seconds on a laptop GPU (see `HOW-TO-RUN.txt`).

---

## Running the full AI version (Windows)
1. Install [Ollama](https://ollama.com/) and run `ollama pull gemma3:4b` once (about 3.4 GB).
2. Double-click **`Start-Coach.bat`**. The app opens at `http://127.0.0.1:8123/planner.html`.
3. Double-click **`Stop-Coach.bat`** when finished, which frees the memory.

Without Ollama, the app still works in basic mode. Full instructions, privacy details and troubleshooting: [`HOW-TO-RUN.txt`](HOW-TO-RUN.txt).

*Personal project. Not medical advice.*
