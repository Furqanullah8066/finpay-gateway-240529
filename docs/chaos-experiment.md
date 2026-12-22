# Chaos Experiment - finpay-service-240529 (Furqan Ullah, 240529)

1. **Steady State:** the service returns HTTP 200 OK on port 8082.
2. **Hypothesis:** after a crash the container recovers within 10 seconds with no human action.
3. **Method of Injection:** `docker kill` (as specified), then SIGKILL of the container's main process from the host PID namespace.
4. **Empirical Metrics:** recovery time in seconds and `RestartCount`.
5. **System Improvement:** restart policy `unless-stopped`.

**Note on `docker kill`:** Docker ignores the restart policy after a manual stop, and `docker kill` counts as one.
The hypothesis is therefore tested with a SIGKILL that Docker sees as a real crash.

## Results (fill in after the run)
- After `docker kill`: Status = ______ , RestartCount = ______
- After process SIGKILL: Status = ______ , RestartCount = ______ , recovery time = ______ s
- Hypothesis confirmed / rejected: ______
