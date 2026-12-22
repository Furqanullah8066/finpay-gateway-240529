# finpay-gateway-240529
Furqan Ullah - Roll No 240529 - IT-454L Practical

Zaroorat: Docker Desktop (ya Linux Docker), Git (Windows par **Git Bash** use karein), Terraform, curl.
Har screenshot `screenshots/` mein diye gaye naam se save karein (e.g. `p2_apply.png`).

## Step 0 (sab se pehle, kyun ke time lagta hai)
    docker compose -f jenkins/docker-compose.yml up -d --build

## Phase 1
    bash scripts/phase1.sh

## Phase 2
    cd terraform
    terraform init && terraform plan && terraform apply     # screenshot p2_apply
    cd ..
    bash scripts/collision.sh

## Phase 3
1. http://localhost:9000 : login admin/admin, password badlein.
   My Account > Security > **User token** banayein.
2. `SONAR_TOKEN=<token> bash scripts/setup_sonar.sh`
3. http://localhost:8080 : password lein:
   `docker exec jenkins-240529 cat /var/jenkins_home/secrets/initialAdminPassword`
   Plugins pehle se installed hain ("Select plugins" > None chalega).
4. Manage Jenkins > Credentials > Global > Add: Secret text, ID `sonar-token`, value = token.
5. New Item `finpay-gateway-240529` > Pipeline > Pipeline script from SCM > Git,
   URL `file:///repo`, branch `*/main`, script path `Jenkinsfile`.
6. `bash scripts/plant.sh` > Build Now > Stage 4 FAIL (screenshots p3_fail, p3_sonar).
7. `bash scripts/fix.sh` > Build Now > green (p3_green), http://localhost:8082 (p3_8082).

Stage 5 Terraform wale `finpay-service-240529` ko replace karta hai (exam dono jagah
same naam maangta hai), is liye Phase 2 ke screenshots pehle lein.

## Phase 4
    bash scripts/chaos.sh
Phir `docs/chaos-experiment.md` mein asli results likhein.

## Submit
1. GitHub par khali repo banayein, phir:
       git remote add origin https://github.com/<user>/finpay-gateway-240529.git
       git push -u origin main feature/auth-patch
2. Link `docs/github.txt` mein likhein; `github.png` screenshot lein.
3. Evidence PDF:
       MSYS_NO_PATHCONV=1 docker run --rm -v "$(pwd):/w" -w /w python:3-slim sh -c "pip install -q reportlab && python scripts/make_evidence.py"
4. `git add docs && git commit -m "240529: results" && git push`
5. ZIP: `git archive -o ../finpay-gateway-240529.zip HEAD`
