# Prompt for Google AI Studio or Stitch

Paste everything below the line into the tool.

---

Build a production-style web app called **Hospital Easy Guide AI**, a multilingual hospital kiosk and caregiver tool.

**Languages:** English, Tamil, Hindi, Telugu, Malayalam. All UI text, department names and spoken replies come from a translation table, so a new language needs only new rows.

**Pages**
1. **Guide (public, no login):** a voice or typed question ("Where is the pharmacy?") maps to a department using intent matching in the selected language. The app shows a floor directory with the matching floor highlighted, speaks the answer, and shows a permanent emergency panel. Department buttons work without voice.
2. **Medicine reminders (staff login):** add a medicine name, dose copied exactly from the prescription, and times (e.g. 08:00, 20:00). At each time the app plays a tone, speaks the reminder in the selected language, and shows a banner with "Given" and "Dismiss". Log who gave it and when.
3. **Bed-care checkups (staff login):** add a bed or ward code (never a patient name). Set an interval of 1 to 12 hours. When a checkup is due, show a highlighted card with a checklist: change position, check temperature/pulse/breathing, offer fluids, check skin and bed sheets, call nurse if worried. Save each completed checkup with timestamp and staff name.
4. **Auth:** sign up, log in, log out, and password reset using Supabase Auth. New accounts default to "visitor". Staff roles (nurse, caregiver, admin) are assigned by an admin. Use the provided schema and row-level security.

**Voice and pronunciation**
- Use Web Speech API: `SpeechSynthesis` for output and `SpeechRecognition` for input.
- Map each language to a BCP-47 code (en-IN, ta-IN, hi-IN, te-IN, ml-IN). Pick the best installed voice for that language. If none exists, show a clear message telling the user how to install one.
- Before speaking, normalize text: expand abbreviations (Dr. → Doctor, OPD → O P D, ICU → I C U, mg → milligram) and write room numbers as words in the language.
- Allow a slower speech rate setting and a "hear again" button.

**Design: professional, not generic**
- Dark theme, near-black background (#06050d) with subtle depth. Use neon blue (#3b82f6), cyan (#22d3ee) and purple (#a855f7) as accents only: thin borders, focus rings and small glows. Do not glow large areas or every element.
- Font: Manrope for Latin text, with Noto Sans Tamil and Noto Sans Devanagari for Indic scripts. Use a clear type scale and generous spacing.
- Clean card layout, 8px spacing grid, WCAG AA contrast, large touch targets (minimum 48px), keyboard navigation, and visible focus states.
- Calm, healthcare-appropriate tone. Avoid cartoon icons and decorative gradients beyond the accent glows.
- Responsive: usable on a kiosk screen, a tablet at a bedside, and a phone.

**Data and safety**
- Store data in Supabase Postgres with row-level security. Department data is public read; medicine and bed-care data is staff only. Use the provided schema.
- Never store patient names, phone numbers or medical records. Use bed or ward codes.
- Show this notice on every screen: "Reminders are not medical advice. Follow the prescription label. In an emergency contact staff immediately."
- The guide gives navigation information only. It must never give diagnosis, dosage advice or treatment advice.
- Keep a visible "Demo data" label until a hospital supplies verified room data.

**Deliverables:** a React + Tailwind project (or single HTML if Stitch is used), a Supabase SQL file, an `.env.example` file, a README with setup steps, and a short test checklist covering voice in each language, reminder timing, and login roles.
