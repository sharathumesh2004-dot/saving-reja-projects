# PropertyBook

Save 7 key details of each real-estate project and recall them any time.

Open `index.html` in a browser to try it. Until Supabase is connected it runs in **demo mode** (data stays in that browser only, and does not move to Supabase later).

## Project types

- **Flats for Sale:** 7 steps, prices in Lakh or Cr.
- **Plots:** 6 steps (no towers), land area with a unit, plot sizes.
- **Rental:** monthly rent in thousands, plus optional deposit and maintenance.

The last step has a notes box with its own mic.

## Voice filling

Tap **Speak**, talk, then tap **Stop**. Say the label before each detail:

> Project name Green Valley, location Whitefield, 5 acres, total 400 units, 120 available,
> tower A 14 floors, 1 BHK 89 lakh, 2 BHK 1.2 crore, swimming pool, gym,
> salesperson Ravi, contact number 98765 43210

- Say "next" or "back" on its own to move between steps.
- Free. Works best in Chrome; also Edge and Safari. Needs internet and microphone permission.
- Your browser may send the audio to its maker's servers (Chrome uses Google) to convert it to text.
- Always check the filled values before saving, especially prices and phone numbers.

## 1. Supabase (database, files, login)

1. Create a free account and a new project at https://supabase.com
2. Open **SQL Editor**, paste everything from `supabase-setup.sql`, and click **Run**.
3. Open **Authentication > Users > Add user**. Enter your email and a password (tick auto-confirm).
4. In the Authentication sign-in settings, turn **off** "Allow new users to sign up".
5. Copy your **Project URL** and **Publishable key** (Project Settings > API Keys, or the **Connect** button).
6. Paste both into the two lines near the top of the script in `index.html`.

The publishable key is meant to be visible in a website. **Never** paste the secret or `service_role` key.

## 2. GitHub Pages (hosting)

1. Create a new repository on https://github.com (Public, on a free account).
2. **Add file > Upload files**: upload `index.html`, `README.md` and `supabase-setup.sql`.
3. **Settings > Pages > Source: Deploy from a branch > main / (root) > Save**.
4. After a few minutes your link appears: `https://YOUR-USERNAME.github.io/REPOSITORY-NAME/`

## Good to know

- Free Supabase projects can pause after about a week without use. Restore it from the dashboard.
- Each login sees only its own projects.
- Confirm prices and availability are current before quoting them to a customer.
