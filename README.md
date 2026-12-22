# Kaalai: Run on your own website

This folder is the whole game, ready to upload. It contains:

| File | What it is |
|---|---|
| `index.html` | The game. Players open this. |
| `admin.html` | The admin dashboard. Only Google accounts you add as admins can open it. |
| `music.mp3` | The Pongal background music. |
| `lib/` | Firebase code (version 10.14.1), stored here so nothing loads from elsewhere. |
| `config.example.js` | Template for your Firebase settings. You copy it to `config.js`. |
| `firestore.rules` | The security rules: who may read and write what. |
| `firebase.json` | Hosting and rules settings for the Firebase command-line tool. |

The game saves scores, usage stats and voucher claims in **Firebase** (Google's free app backend). Players are signed in anonymously in the background, so they don't need an account. Admins sign in with Google.

## One-time setup (about 20 minutes)

You need a Google account and a computer with Node.js installed.

1. **Create a Firebase project.** Go to https://console.firebase.google.com, click *Add project* and name it, for example `kaalai-game`. Google Analytics is optional.
2. **Turn on sign-in.** In the project, go to *Build > Authentication > Get started*. Under *Sign-in method*, enable **Anonymous** and **Google**.
3. **Create the database.** Go to *Build > Firestore Database > Create database*. Pick a location close to your players (e.g. `asia-south1`, Mumbai) and start in **production mode**.
4. **Register the web app.** Go to *Project settings* (gear icon) *> Your apps > Web (</>)*. Name it and click *Register*. Copy the `firebaseConfig` values.
5. **Add your settings.** In this folder, copy `config.example.js` to a new file called `config.js` and paste the values in. These keys are meant to be public; the security rules protect the data.
6. **Add yourself as an admin.** In *Firestore Database > Data*, click *Start collection*, name it `admins`. For the document ID, type your Google email **in lower case** (e.g. `owner@chimertech.shop`) and add any field, for example `role` = `admin`. Repeat for each admin.
7. **Upload the game and the rules.** On your computer, in this folder, run:
   ```
   npm install -g firebase-tools
   firebase login
   firebase use --add        (pick your project)
   firebase deploy
   ```
   This publishes the security rules and puts the game online at `https://<your-project>.web.app`. The dashboard is at `https://<your-project>.web.app/admin.html`.
8. **Use your own address (optional).** In *Hosting > Add custom domain*, add for example `game.chimertech.shop` and follow the DNS steps. Then add a link or banner to the game on chimertech.shop. In *Authentication > Settings > Authorized domains*, make sure that domain is listed, so Google sign-in works on the dashboard.

To host somewhere else instead of Firebase Hosting, upload `index.html`, `admin.html`, `config.js`, `music.mp3` and `lib/` together to any web server, and still deploy the rules with `firebase deploy --only firestore:rules`.

## Using the dashboard

- **Overview:** players, games started, runs finished, wins, play time, average distance, own bulls added, runs per day, breeds played and phone/desktop split.
- **Leaderboard:** every bull's best run with its prize place. *Remove* takes a suspicious entry off the board. *Copy* puts the leaderboard and claims on the clipboard to paste into Excel or Google Sheets.
- **Voucher claims:** players in a prize place can leave a name and phone or email. Set each claim to Pending, Contacted, Voucher sent or Not eligible, and note the voucher code.
- **Prize settings:** change the prize name, amounts (1st place first, any number of places), currency and closing date, plus the rules text players see. Changes show in the game straight away.

## Things to know before running a prize contest

- **Check winners before paying.** Scores are worked out in the player's browser, so a determined person could send a fake score. The rules stop players from touching anyone else's entries, but not from inflating their own. Look at the top runs (1000 m is the full course, and even at full charge the bull needs at least about 43 seconds to cover it, so a faster escape is fake) and remove anything that looks wrong. If cheating becomes a problem, Firebase App Check (*Build > App Check*) makes fake requests harder.
- **Contest rules and law.** Cash-value prizes can carry legal and tax obligations in India (and elsewhere). Have someone confirm the contest terms, who can enter, and how winners are picked before you announce it. The rules text in *Prize settings* is where players read them.
- **Contact details.** Only admins can read claims. Delete them once vouchers are sent (Firestore console, `claims` collection).
- **Free limits.** Firebase's free Spark plan covers about 50,000 reads and 20,000 writes a day, which is plenty for thousands of players. Each finished run costs about four writes.

## Data stored

| Collection | One document per | Contents | Who can read |
|---|---|---|---|
| `board` | player | best run of each of their bulls: bull, owner, village, breed, points, distance, tamers, win | everyone |
| `stats` | player | counts only: games started, runs, wins, metres, seconds, breeds, days played, device type | that player and admins |
| `claims` | player | name, phone or email, town, bull, rank | that player and admins |
| `config/prizes` | – | prize settings | everyone |
| `admin/status` | – | voucher status and notes | admins |
| `admins` | admin | marks a Google account as admin | admins (edit only in the console) |

Bull photos never leave the player's device.


## Announcer voice files

`intro.mp3` (opening announcement on the start screen) and the `vo/` folder (one clip per in-game moment, listed in `vo/list.json`) must be uploaded next to index.html. To replace a line, upload a new mp3 with the same name. Without them the game falls back to the device's Tamil voice.

The in-game lines use the Piper "Tamil Rasa Male" voice (CC BY 4.0, AI4Bharat Rasa dataset): https://huggingface.co/tinisoft/piper-ta_IN-rasa_male-medium
