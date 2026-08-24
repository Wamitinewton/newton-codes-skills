---
name: ship-check
description: "Run the pre-'done' gauntlet on a Spring Boot change and print a red/green board: build, tests, and a fast static sweep for house-rule violations (entity leaks, field @Autowired, RestTemplate, leftover TODOs, missing @Transactional, swallowed exceptions). Points to deeper review. Never fixes anything. Use before calling a feature done or recording a video, or when asked to 'ship-check', 'is this ready to ship', 'run the checks', 'pre-flight this'."
---

# Ship-Check Skill

The gauntlet you run before you call anything done. One command → a red/green board across
build, tests, and a fast static sweep for the house-rule violations that most often slip through.
It **reports only** — it never edits code. Fixing is your call after you see the board.

`ship-check` is the cheap-but-broad gate. For depth, it points you to the `spring-boot-reviewer`
agent (conventions), the `red-team` skill (adversarial correctness), and `/security-review`.

---

## Step 0 — Detect the project

```bash
ls pom.xml build.gradle build.gradle.kts 2>/dev/null
```

- `pom.xml` → Maven (`./mvnw` if the wrapper exists, else `mvn`)
- `build.gradle*` → Gradle (`./gradlew` if present, else `gradle`)

If none, this isn't a JVM project — say so and stop. Scope the static sweep to changed files when
there's a diff (`git diff --name-only main...HEAD`), otherwise sweep `src/main/java`.

---

## Step 1 — Build + test gate

Run the build (tests included). Maven:

```bash
./mvnw -q clean verify
```

Gradle:

```bash
./gradlew build
```

Capture pass/fail and, on failure, the first failing test or compile error (not the whole log).
A failing build is an automatic ❌ overall verdict regardless of the static sweep.

---

## Step 2 — Fast static sweep

Grep the in-scope Java files for the highest-signal house-rule violations. These are cheap
deterministic checks, not a full review:

```bash
# field injection (@Autowired should never appear — constructor injection is implicit)
grep -rn --include=*.java '@Autowired' src/main/java || true
# RestTemplate instead of RestClient/@HttpExchange
grep -rn --include=*.java 'RestTemplate' src/main/java || true
# entity type referenced in a controller
grep -rln --include=*.java 'class .*Controller' src/main/java
# leftover TODO / FIXME
grep -rn --include=*.java -e 'TODO' -e 'FIXME' src/main/java || true
# swallowed exceptions (empty catch block)
grep -rnoP 'catch\s*\([^)]*\)\s*\{\s*\}' --include=*.java src/main/java || true
```

Then, reading the changed files, check the judgment items grep can't catch reliably:
- an `@Entity` type returned from or accepted by a controller / referenced in a response DTO
- a service method doing multiple writes with no `@Transactional`
- a request DTO with no validation annotations on fields that clearly need them
- a controller returning a raw body instead of `ResponseEntity<T>`

Each item is ✅ (clean), ⚠ (worth a look), or ❌ (clear violation).

---

## Step 3 — Print the board

```
━━━ SHIP-CHECK ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Build ................. ✅ passed
Tests ................. ❌ 1 failing  (JobServiceTest.should_reject_past_deadline)
Field injection ....... ✅ none
RestTemplate .......... ✅ none
Entity leak ........... ⚠  JobController returns Job entity (src/.../JobController.java:38)
@Transactional ........ ✅ ok
Swallowed exceptions .. ✅ none
Leftover TODO ......... ❌ 1  (src/.../JobService.java:71)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
VERDICT: ❌ Not ready — failing test + 1 blocking issue.

Go deeper:
  • spring-boot-reviewer agent  — full house-convention pass
  • red-team skill              — adversarial correctness (nulls, N+1, races)
  • /security-review            — security-focused review
```

Verdict rule: any ❌ → `❌ Not ready`. Only ⚠ → `⚠ Ready with caveats`. All ✅ → `✅ Ready to ship`.
Do not fix anything — the user decides what to act on.
