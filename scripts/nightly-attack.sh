#!/bin/bash
LAB_DIR=~/siem-lab
REPORT="$LAB_DIR/docs/investigations/nightly-$(date +%Y%m%d).md"
mkdir -p "$LAB_DIR/docs/investigations"
if ! docker ps --format "{{.Names}}" | grep -q "kali-attack"; then
  echo "$(date): Lab not running. Skipping." >> ~/siem-lab/nightly.log
  exit 0
fi
echo "# Nightly Attack Report" > "$REPORT"
echo "## SSH Brute Force (T1110)" >> "$REPORT"
docker exec kali-attack bash -c 'printf "wrong1\nwrong2\nwrong3\nwrong4\nwrong5\nwrong6\nwrong7\n" > /tmp/np.txt && hydra -l root -P /tmp/np.txt ssh://172.20.0.3 -t 4' >> "$REPORT" 2>&1
echo "## Web Recon (T1595)" >> "$REPORT"
docker exec kali-attack nikto -h http://172.20.0.3 >> "$REPORT" 2>&1
echo "## AI Triage" >> "$REPORT"
RC=$(head -50 "$REPORT" | tr "\n" " ")
curl -s http://localhost:11434/api/generate -d "{\"model\":\"qwen3:8b\",\"prompt\":\"Summarize: $RC\",\"stream\":false}" | python3 -m json.tool >> "$REPORT" 2>&1
cd "$LAB_DIR"
git add -- docs/investigations/
git commit -m "Nightly: $(date +%Y-%m-%d)"
git push
