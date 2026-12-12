# LAB COMPANION

Static website (HTML/CSS/JS) + Supabase (free Postgres database and login). Hosts free on Vercel or Netlify.

## Status of the program data
| No. | Title | Source code |
|-----|-------|-------------|
| 01 | Library Book Management System | Included, exact copy (`programs/program-01.c`) |
| 02 | Stack Operations and Palindrome Demo | Included, exact copy (`programs/program-02.c`) |
| 03 | Queue Operations (Print Job Management) | Included, exact copy (`programs/program-03.c`) |
| 04 | Student Database Using Singly Linked List | Included, exact copy (`programs/program-04.c`) |
| 05 | Binary Tree Creation and Traversals | Included, exact copy (`programs/program-05.c`) |
| 06 | Graph Traversal Using BFS and DFS | Included, exact copy (`programs/program-06.c`) |

All six programs (01-06) are included. The title for Program 05 was not given, so I chose "Binary Tree Creation and Traversals" from the code; rename it in admin if you want.
Descriptions were written from the code; edit them in admin if you want different wording.

## Folder structure
```
lab-companion/
  index.html        public site
  admin.html        admin dashboard (sign-in required)
  css/style.css
  js/config.js      your Supabase URL + anon key (public values only)
  js/common.js      shared helpers (copy, toast, highlight)
  js/app.js         public page logic
  js/admin.js       admin logic
  js/demo-data.js   built-in preview data (used only until config.js is filled in)
  supabase/schema.sql   run once: tables, security rules, seed programs
  programs/program-06.c original source file
  generate.py       rebuilds schema.sql and demo-data.js from programs/*.c
```

## 1. Set up the database and login (free, about 10 minutes)
1. Create a free account at supabase.com, then **New project**. Save the database password somewhere private. It is not used by the site.
2. Open **SQL Editor**, paste all of `supabase/schema.sql`, press **Run**.
3. Open **Authentication > Users > Add user > Create new user**. Enter your email and a strong password. Tick "Auto Confirm User".
4. Open **Authentication > Sign In / Providers** (or Settings) and turn **off** "Allow new users to sign up".
5. Back in the **SQL Editor**, make yourself admin (use your email):
   ```sql
   insert into admins (user_id) select id from auth.users where email = 'you@example.com';
   ```
6. Open **Project Settings > API**. Copy the **Project URL** and the **anon public** key into `js/config.js`.
   Do **not** use the `service_role` key anywhere in this project.

Security: the anon key is meant to be public. The database rules (Row Level Security) allow visitors to read only published programs. Only the account listed in `admins` can add, edit, replace, delete, or publish. No password is stored in the site code.

## 2. Run locally
```
cd lab-companion
python -m http.server 8000
```
Open http://localhost:8000 (admin at /admin.html). Before step 1 is done, the site shows built-in preview data with a notice.

## 3. Publish free through GitHub + Vercel
1. Create an account at github.com. Click **New repository**, name it `lab-companion`, create it.
2. Click **uploading an existing file**, drag in everything inside the `lab-companion` folder (keep the folders), click **Commit changes**.
3. Go to vercel.com, sign in with GitHub, click **Add New > Project**, import `lab-companion`.
4. Leave all settings as they are (no build command, no framework). Click **Deploy**.
5. Vercel gives you a URL like `https://lab-companion-xyz.vercel.app`. Open it in any browser. It stays online when your laptop is off.

Netlify alternative: app.netlify.com > **Add new site > Import an existing project > GitHub**, choose the repo, leave build settings empty, **Deploy**.

To update later: edit in admin (changes are live at once), or change files on GitHub (the site redeploys automatically).

## 4. Change a program or add a new one later
1. Open `/admin.html` and sign in.
2. Press **Edit** on a program to rename it, replace its code, or publish/unpublish it. Use **Reserved** to keep a number as an empty placeholder.
3. To add a new program, fill the form with a free number (for example 07) and save.

Numbers are changed only by you typing a new number; the database rejects duplicates and nothing is ever renumbered automatically.
