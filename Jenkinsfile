pipeline {
  agent any
  environment {
    ROLL        = '240529'
    SONAR_URL   = 'http://localhost:9000'
    SONAR_TOKEN = credentials('sonar-token')
    IMAGE       = "finpay-gateway-240529:${BUILD_NUMBER}"
    CONTAINER   = 'finpay-service-240529'
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build Validation') {
      steps {
        sh 'test -f config/gateway.json'
        sh 'jq empty config/gateway.json && echo "gateway.json is valid JSON"'
      }
    }
    stage('SonarQube Security Scan') {
      steps {
        sh 'sonar-scanner -Dsonar.host.url=$SONAR_URL'
      }
    }
    stage('Quality Gate Enforcement') {
      steps {
        sh '''
          set -e
          TASK_URL=$(grep '^ceTaskUrl=' .scannerwork/report-task.txt | cut -d= -f2-)
          STATUS=PENDING
          for i in $(seq 1 60); do
            TASK=$(curl -sf -u "$SONAR_TOKEN:" "$TASK_URL")
            STATUS=$(echo "$TASK" | jq -r .task.status)
            [ "$STATUS" = SUCCESS ] && break
            [ "$STATUS" = FAILED ] && exit 1
            sleep 3
          done
          [ "$STATUS" = SUCCESS ] || { echo "Analysis timed out"; exit 1; }
          ID=$(echo "$TASK" | jq -r .task.analysisId)
          GATE=$(curl -sf -u "$SONAR_TOKEN:" "$SONAR_URL/api/qualitygates/project_status?analysisId=$ID" | jq -r .projectStatus.status)
          echo "Quality Gate for FinPay_240529: $GATE"
          [ "$GATE" = OK ] || { echo "QUALITY GATE FAILED - aborting pipeline"; exit 1; }
        '''
      }
    }
    stage('Docker Build & Deploy') {
      steps {
        sh '''
          docker build -t $IMAGE .
          docker rm -f $CONTAINER 2>/dev/null || true
          docker run -d --name $CONTAINER --restart unless-stopped \
            -p 8082:80 -v finpay-vol-240529:/data $IMAGE
          sleep 3
          docker exec $CONTAINER wget -qO- http://127.0.0.1/
          docker ps --filter name=$CONTAINER
        '''
      }
    }
  }
}
