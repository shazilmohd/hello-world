# Hello-World Java with GitHub Actions → Local Deploy

This repository contains a minimal Java (Maven) "hello-world" project and a GitHub Actions workflow to build and deploy to a local machine using a self-hosted runner.

What I added:
- `pom.xml` — Maven project (Java 21)
- `src/main/java/com/example/HelloWorld.java` — simple main class
- `.github/workflows/ci-cd.yml` — workflow that builds and runs `deploy/run.sh` on a self-hosted runner labeled `local`
- `deploy/run.sh` — simple script to stop a previous run and start the new jar in background
- `deploy/hello-world.service` — example `systemd` unit (edit before enabling)

Quick setup (self-hosted runner) — recommended for local deploy
1. On GitHub (your repo) go to Settings → Actions → Runners → Add runner. Follow instructions to register a self-hosted runner on your Linux machine.
   - When registering, give it the label `local` (or keep default labels and adjust the workflow).
2. Place this repository on the same machine (clone it), or the runner will check out your repo automatically when a workflow runs.
3. Ensure Java 21 and Maven are installed on the machine (or change the workflow to the Java version you have).
4. Start the runner service (the GitHub instructions tell you how to run it as a service or interactive).
5. Push to `main` branch to trigger the workflow. The workflow will run on your self-hosted runner and execute `deploy/run.sh`, which will start the jar.

Alternative: SSH deploy from GitHub-hosted runners
- If you prefer not to run a self-hosted runner, you can modify the workflow to run on `ubuntu-latest` and `scp` the produced jar to your machine and `ssh` there to restart the service. Store `SSH_PRIVATE_KEY`, `DEPLOY_USER`, and `DEPLOY_HOST` as repository secrets. This approach requires your machine to be network-accessible and SSH configured.

Security notes
- Self-hosted runners execute arbitrary workflow steps on your machine — only enable them for trusted repositories.
- Protect secret keys and restrict access to the repo where the runner is registered.

How to run locally for testing
```bash
# ensure maven and java are installed
mvn -B package
java -jar target/hello-world-1.0-SNAPSHOT.jar
```
