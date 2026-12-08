# Cron CTF: "The Root of the Issue"

**ATT&CK Technique:** [T1053.003 - Scheduled Task/Job: Cron](https://attack.mitre.org/techniques/T1053/003/)
**Tactic:** Privilege Escalation (TA0004) · **Flag format:** `CYBER266{...}`
**Estimated time:** 10–20 minutes · **Difficulty:** Beginner

---

## The Challenge

You've landed a foothold on a company's Linux server as **`analyst`**, a low-privilege user. Can you escalate privileges to find the flag?

---

## Setup

You only need **Docker Desktop** installed and running. Everything happens
inside a disposable container, so nothing you do can affect your real computer,
and you can reset at any time.

**1. Open a terminal in this `Challenge` folder.** (In File Explorer, open the
folder, copy its path from the address bar, then in PowerShell type `cd`, a
space, and that path in quotes.)

```bash
cd "C:\path\to\Scheduled-Task-Cron\Challenge"
```

**2. Build and start the challenge:**

```bash
docker compose up -d --build
```

The first build takes a minute or two. The flag is assembled at build time and
lives only inside the running container, not in plaintext in these files.

**3. Get a shell on the box as `analyst`:**

```bash
docker compose exec -u analyst ctf bash
```

Confirm who you are. It should say `analyst`:

```bash
whoami
```

> **Every command in this challenge runs _inside_ that container shell**, not
> in your normal PowerShell window. If a command gives a "command not found"
> or a Windows-looking error, you're outside the container, so re-run the
> `docker compose exec` command above.

**Reset at any time** (throws the box away and rebuilds it fresh):

```bash
docker compose down
```

```bash
docker compose up -d --build
```

**The lab watches itself.** If it ever gets into a broken state, it notices on
its own: every shell you open will print a **"THE LAB LOOKS BROKEN"** banner
with these same two reset commands. When in doubt, reset: it's quick, safe, and
loses nothing but your own experiments.

### Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| A scheduled job never seems to run | Cron only checks once a minute | Wait a full 60 seconds, then look again |
| `whoami` says `root` | You left off `-u analyst` | `exit`, then re-run the exec command with `-u analyst` |
| `cat`/`nano` gives a Windows-style error | You're in PowerShell, not the container | Run `docker compose exec -u analyst ctf bash` first |
| A **"THE LAB LOOKS BROKEN"** banner appears | Something essential stopped or was damaged | Reset with the two commands above |
| Everything is a mess | Normal while experimenting | `docker compose down`, then `docker compose up -d --build` |

---

## Rules & Tips

- **Assumed background.** This challenge assumes you're comfortable with a few
  basic Linux commands (`cd`, `ls`, `cat`) and with editing a file in a simple
  editor (`nano` is installed). Everything specific to the attack is explained
  in the hints.
- **Explore first.** Get comfortable moving around the box and reading files
  before you try anything.
- **No cracking required.** You should not brute-force, guess, or crack any
  password; the intended path does not rely on that kind of secret.
- **Cron runs on a timer.** After you make a change, you may need to **wait up
  to 60 seconds** for the scheduler to act, then check again.

---

## Learn More

- **[MITRE ATT&CK T1053.003: Cron](https://attack.mitre.org/techniques/T1053/003/)**: the technique this challenge demonstrates.
- **[crontab.guru](https://crontab.guru/)**: decode any cron schedule into plain English.
- **[crontab(5) man page](https://man7.org/linux/man-pages/man5/crontab.5.html)**: the official crontab file-format reference.
