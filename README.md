**Sonar docker image**
 docker run -d --name sonar -p 9000:9000 sonarqube:2025.1-developer

# github-action-repo

Scan	What it checks
Trivy FS	Source code and application dependencies
Trivy Image	Docker image OS packages and application dependencies
Trivy Config	Dockerfile, Kubernetes YAML and Terraform configurations
Trivy Secret	Exposed credentials and secrets


1 Open your GitHub repository.
2 Navigate to Actions.
3 Open the latest workflow execution.
4 Scroll down to Artifacts.
5 Download trivy-security-report.


After building the Docker image, add:

- name: Build Docker Image
  run: |
    docker build -t java-app:${{ github.sha }} .

- name: Trivy Image Scan
  uses: aquasecurity/trivy-action@v0.36.0
  with:
    scan-type: 'image'
    image-ref: 'java-app:${{ github.sha }}'
    scanners: 'vuln'
    format: 'json'
    output: 'trivy-image-report.json'
    severity: 'CRITICAL,HIGH,MEDIUM,LOW'
    exit-code: '0'




  Configure Trivy Config scan
Objective: Identify security misconfigurations in your infrastructure files.

For example, Trivy can identify:
- Kubernetes containers running as root.
- Privileged containers.
- Containers without resource limits.
- Missing security contexts.
- Terraform security misconfigurations.
- Insecure Dockerfile configurations.

- name: Trivy Config Scan
  uses: aquasecurity/trivy-action@v0.36.0
  with:
    scan-type: 'config'
    scan-ref: '.'
    format: 'json'
    output: 'trivy-config-report.json'
    severity: 'CRITICAL,HIGH,MEDIUM,LOW'
    exit-code: '0'



  Configure Trivy Secret scan
Objective: Identify accidentally committed credentials.


- name: Trivy Secret Scan
  uses: aquasecurity/trivy-action@v0.36.0
  with:
    scan-type: 'fs'
    scan-ref: '.'
    scanners: 'secret'
    format: 'json'
    output: 'trivy-secret-report.json'
    exit-code: '0'



  Upload all four reports
Once all scans are completed, add this step:



- name: Upload Trivy Security Reports
  uses: actions/upload-artifact@v4
  if: always()
  with:
    name: trivy-security-reports
    path: |
      trivy-fs-report.json
      trivy-image-report.json
      trivy-config-report.json
      trivy-secret-report.json
    retention-days: 30
    if-no-files-found: warn
