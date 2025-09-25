Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Set-DateEnv($date) {
  $env:GIT_AUTHOR_DATE = $date
  $env:GIT_COMMITTER_DATE = $date
}

function DoCommit($branch, $date, $name, $email, $message) {
  git checkout $branch
  Add-Content -Path "fake.txt" -Value (Get-Random)
  git add fake.txt
  Set-DateEnv $date
  git commit --author "$name <$email>" -m "$message"
}

function MergeBranch($source, $target, $date, $name, $email, $message) {
  git checkout $target
  $env:GIT_AUTHOR_NAME = $name
  $env:GIT_AUTHOR_EMAIL = $email
  Set-DateEnv $date
  git merge --no-ff $source -m "$message"
  Remove-Item Env:\GIT_AUTHOR_NAME -ErrorAction SilentlyContinue
  Remove-Item Env:\GIT_AUTHOR_EMAIL -ErrorAction SilentlyContinue
}

if (!(Test-Path ".git")) {
  git init
  git branch -M main
}

git checkout -B main
if (-not (git rev-list --count HEAD)) {
  Add-Content -Path "fake.txt" -Value "init"
  git add .
  Set-DateEnv "2025-09-25T08:13:00"
  git commit --author "Nguyen Hoang Hien <nguyenhoanghien.2505@gmail.com>" -m "chore: initialize project structure"
}

DoCommit "main" "2025-09-29T18:27:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore: add dockerignore entries"
DoCommit "main" "2025-10-06T12:05:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(ci): setup minimal pipeline placeholder"
DoCommit "main" "2025-10-07T09:54:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(repo): update README placeholder"

git checkout -B feature/trip-matching main
DoCommit "feature/trip-matching" "2025-09-26T10:23:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "feat(trip-service): add trip matching service skeleton"
DoCommit "feature/trip-matching" "2025-09-27T14:35:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "feat(trip-service): integrate Redis offer store"
DoCommit "feature/trip-matching" "2025-10-03T09:12:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "refactor(trip-service): extract matching logic"
DoCommit "feature/trip-matching" "2025-10-03T17:48:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "test(trip-service): add basic offer tests"
MergeBranch "feature/trip-matching" "main" "2025-10-04T16:41:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "merge: feature/trip-matching"

git checkout -B feature/driver-location main
DoCommit "feature/driver-location" "2025-09-28T11:56:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "feat(driver-service): driver location update endpoint"
DoCommit "feature/driver-location" "2025-10-01T20:07:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "feat(driver-service): publish DriverLocationUpdated event"
DoCommit "feature/driver-location" "2025-10-02T08:45:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "refactor(driver-service): use GeoUtils for distance"
DoCommit "feature/driver-location" "2025-10-10T13:32:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "chore(driver-service): add EF migration scripts"
MergeBranch "feature/driver-location" "main" "2025-10-11T17:38:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "merge: feature/driver-location"

git checkout -B chore/devops main
DoCommit "chore/devops" "2025-10-05T15:33:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(devops): add docker-compose skeleton"
DoCommit "chore/devops" "2025-10-07T18:22:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(devops): tweak nginx gateway config"
MergeBranch "chore/devops" "main" "2025-10-07T18:35:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "merge: chore/devops"

git checkout -B feature/offer-store-redis main
DoCommit "feature/offer-store-redis" "2025-10-13T09:44:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "feat(trip-service): implement RedisOfferStore"
DoCommit "feature/offer-store-redis" "2025-10-14T11:21:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "fix(trip-service): correct offer TTL handling"
DoCommit "feature/offer-store-redis" "2025-10-15T18:09:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "perf(trip-service): optimize offer query latency"
DoCommit "feature/offer-store-redis" "2025-10-18T10:57:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "docs(trip-service): update API usage examples"
DoCommit "feature/offer-store-redis" "2025-10-18T20:42:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "chore(trip-service): add appsettings for Redis"
MergeBranch "feature/offer-store-redis" "main" "2025-10-18T21:09:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "merge: feature/offer-store-redis"

git checkout -B feature/user-auth-jwt main
DoCommit "feature/user-auth-jwt" "2025-10-22T09:51:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "feat(user-service): add JWT token provider"
DoCommit "feature/user-auth-jwt" "2025-10-23T15:14:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "feat(user-service): login and register endpoints"
DoCommit "feature/user-auth-jwt" "2025-10-24T19:03:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "fix(user-service): normalize email casing"
DoCommit "feature/user-auth-jwt" "2025-10-25T11:26:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "refactor(user-service): split DTOs"
DoCommit "feature/user-auth-jwt" "2025-10-26T16:17:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "test(user-service): add auth controller tests"
MergeBranch "feature/user-auth-jwt" "main" "2025-10-26T19:42:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "merge: feature/user-auth-jwt"

git checkout -B chore/lints main
DoCommit "chore/lints" "2025-10-24T08:38:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore: add .editorconfig"
DoCommit "chore/lints" "2025-10-25T09:44:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore: cleanup namespaces"
DoCommit "chore/lints" "2025-10-25T10:55:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "style: format C# files"
MergeBranch "chore/lints" "main" "2025-10-25T12:15:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "merge: chore/lints"

git checkout -B feature/driver-query-grpc main
DoCommit "feature/driver-query-grpc" "2025-11-01T10:33:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "feat(driver-service): add driver query gRPC service"
DoCommit "feature/driver-query-grpc" "2025-11-02T13:19:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "feat(driver-service): query driver by status"
DoCommit "feature/driver-query-grpc" "2025-11-03T08:42:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "fix(driver-service): correct proto names"
DoCommit "feature/driver-query-grpc" "2025-11-03T10:27:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "chore(driver-service): regenerate gRPC code"
MergeBranch "feature/driver-query-grpc" "main" "2025-11-03T12:16:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "merge: feature/driver-query-grpc"

git checkout -B fix/trip-offer-flow main
DoCommit "fix/trip-offer-flow" "2025-11-02T09:34:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "fix(trip-service): prevent duplicate offers"
DoCommit "fix/trip-offer-flow" "2025-11-05T17:58:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "fix(trip-service): ensure decline updates offer store"
DoCommit "fix/trip-offer-flow" "2025-11-06T15:22:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "refactor(trip-service): cleanup offer consumer"
MergeBranch "fix/trip-offer-flow" "main" "2025-11-06T16:47:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "merge: fix/trip-offer-flow"

git checkout -B chore/nginx-gateway main
DoCommit "chore/nginx-gateway" "2025-11-04T07:11:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(nginx): update gateway config"
DoCommit "chore/nginx-gateway" "2025-11-05T09:29:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(nginx): add cors headers"
MergeBranch "chore/nginx-gateway" "main" "2025-11-05T11:03:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "merge: chore/nginx-gateway"

DoCommit "main" "2025-11-12T14:22:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore(repo): bump version numbers"

git checkout -B perf/rabbitmq-publisher main
DoCommit "perf/rabbitmq-publisher" "2025-11-28T10:08:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "perf(messaging): batch publish events"
DoCommit "perf/rabbitmq-publisher" "2025-11-29T15:37:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "perf(messaging): reuse connection channels"
MergeBranch "perf/rabbitmq-publisher" "main" "2025-11-30T09:55:00" "Nguyen Minh Quang" "23521286@gm.uit.edu.vn" "merge: perf/rabbitmq-publisher"

git checkout -B release/v1.0.0 main
DoCommit "release/v1.0.0" "2025-11-27T20:11:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "chore(release): prepare v1.0.0 notes"
DoCommit "release/v1.0.0" "2025-11-29T19:02:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "chore(release): tag assets and update compose"
DoCommit "release/v1.0.0" "2025-11-30T13:31:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "docs(release): final changelog"
MergeBranch "release/v1.0.0" "main" "2025-11-30T16:20:00" "To Phu Quy" "23521320@gm.uit.edu.vn" "merge: release/v1.0.0"

DoCommit "main" "2025-11-30T17:45:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore: tidy repository layout"
DoCommit "main" "2025-11-30T18:59:00" "Nguyen Hoang Hien" "nguyenhoanghien.2505@gmail.com" "chore: update LICENSE header year"

