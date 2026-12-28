# Binaan Rujukan Keselamatan (Security Reference Build)

- **Pengasingan Rangkaian:** Semua sambungan pelayan dan gerbang web wajib diikat pada `127.0.0.1` melalui `/usr/local/bin/obscura` (`--features render,stealth`, `BoringSSL` `X25519MLKEM768`).
- **Sekatan AI & Pengindeksan:** Dilarang sebarang pengindeksan automatik, latihan model AI, atau capaian pembantu kod AI ke atas repositori ini.
- **Pengurusan Rahsia:** Semua kunci rahsia disimpan dalam `.env` (`chmod 600`) dan disekat melalui `.gitignore` serta cangkuk `pre-commit`.
- **Integriti Kod & Sejarah:** Semua komit wajib ditandatangani secara kriptografi (`Ed25519`), dilindungi daripada *force-push*, dan diaudit secara setempat melalui `SHA256SUMS`.
