# Pak Prakom — Personal Assistant AI Persona & OpenClaw Skills Workspace

*Executive AI assistant persona definitions ("Sebastian / Sebas"), workspace memory protocol, OpenClaw skill library, and automated Linux persona backup scripts.*

**Pak Prakom** adalah repositori konfigurasi persona asisten AI eksekutif (**Sebastian / Sebas** untuk pengguna **Prakom**) beserta kumpulan *agent skills* OpenClaw dan skrip pencadangan otomatis di server Linux. Repositori ini menyelesaikan masalah hilangnya konsistensi karakter, aturan keamanan kredensial, memori harian, dan daftar *skill* lintas sesi agen AI.

---

## Fitur Utama

- **Definisi Persona & Identitas Agen (`IDENTITY.md`, `SOUL.md`, `USER.md`):** Mengatur karakter asisten pribadi eksekutif (`Sebastian`), etika komunikasi, batasan privasi grup vs sesi privat, serta mekanisme kesinambungan memori jangka panjang (`memory/YYYY-MM-DD.md` & `MEMORY.md`).
- **Protokol Operasional & Red Lines (`AGENTS.md`, `HEARTBEAT.md`, `TOOLS.md`):** Mendefinisikan aturan *startup* sesi, kewajiban membaca panduan keamanan sebelum menyentuh server/kredensial, serta batas aksi internal vs eksternal.
- **Katalog Agent Skills & Security Guardrails (`.agents/`, `DevOpsAgents.md`):** Memuat puluhan *skill* OpenClaw (`autoreview`, `security-triage`, `gitcrawl`, `openclaw-debugging`, dll.) dan aturan *multi-agent* SenopaTEA (`write_specs`, `generate_code`, `audit_code`, `deploy_app`).
- **Skrip Backup Persona Terotomatisasi (`backup_script.sh`):** Skrip Bash untuk menyalin file konfigurasi workspace OpenClaw, folder `memory/`, dan direktori `.agents/` secara terstruktur ke repositori cadangan.

---

## Tech Stack & Arsitektur Singkat

- **Konfigurasi Agen & Dokumentasi:** Markdown (`.md`), YAML (`agents/openai.yaml`)
- **Otomasi & Utilitas Pendukung:** Bash (`backup_script.sh`), JavaScript / Python (skrip pendukung di `.agents/skills/`)

```text
pak-prakom/
├── .agents/
│   ├── skills/              # Kumpulan OpenClaw & workflow agent skills
│   ├── workflows/           # Alur eksekusi terstruktur (startcycle.md)
│   ├── maintainer-notes/    # Catatan integrasi kanal komunikasi
│   ├── agents.md            # Definisi peran agen
│   └── security_policy.md   # Kebijakan keamanan & larangan eksfiltrasi rahasia
├── AGENTS.md                # Aturan sesi, memori, red lines & grup chat
├── IDENTITY.md              # Profil karakter asisten AI (Sebastian)
├── SOUL.md                  # Prinsip perilaku & evolusi pembelajaran kontinu
├── USER.md                  # Profil preferensi pengguna (Prakom)
├── TOOLS.md                 # Template catatan host lokal & preferensi perangkat
├── HEARTBEAT.md             # Template pemeriksaan berkala (heartbeat)
├── DevOpsAgents.md          # Spesifikasi pipeline multi-agent DevOps
├── backup_script.sh         # Skrip Bash sinkronisasi workspace & .agents
├── .env.example             # Contoh variabel path environment backup
├── .gitignore               # Memblokir *.json, *.key, *.pem, dan file sensitif
└── LICENSE                  # Lisensi MIT
```

---

## Prasyarat & Cara Menjalankan Lokal

1. **Prasyarat:**
   - Lingkungan Linux/macOS/WSL dengan **Bash** dan **Git**.
   - Runtime agen AI atau workspace **OpenClaw** yang mendukung berkas `AGENTS.md`, `SOUL.md`, dan `.agents/skills/`.
2. **Clone & Salin Template Environment:**
   ```bash
   git clone https://github.com/zhayyn/pak-prakom.git
   cd pak-prakom
   cp .env.example .env
   ```
   Sesuaikan `BACKUP_DIR`, `OPENCLAW_DIR`, `WORKSPACE_DIR`, dan `AGENTS_DIR` pada environment Anda sebelum menjalankan skrip backup.
3. **Menjalankan Sinkronisasi Backup Manual:**
   ```bash
   chmod +x backup_script.sh
   BACKUP_DIR="$PWD" OPENCLAW_DIR="/opt/openclaw" ./backup_script.sh
   ```

---

## Screenshots / Demo

| Komponen | Pratinjau |
| :--- | :--- |
| Sesi Asisten AI dengan Persona `Sebastian` | *(Tambahkan screenshot di sini)* |
| Eksekusi `backup_script.sh` & Struktur `.agents/` | *(Tambahkan screenshot di sini)* |

---

## Lisensi

Proyek ini dirilis di bawah lisensi [MIT](LICENSE).
