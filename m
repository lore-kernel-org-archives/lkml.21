Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020255;
	b=b4p6mxswmkp8VPWOIFIvT1Taa45RgyKC5wsljprLpzpA2gm9WRR2vnLz4tSjXVrX3mhp
	 IWrF6OpVUSY+drA6tKrbPmy89MhRHTp0bkQpHyou5LQD2Dt4YpUdXbET/cJLx8mXZ2SXB
	 dWk7KAHe9gLbDYO9yTZrvtOdavvEeNiLXt0JF6pxOayo4jJxj0B1zlF2/aswHtNSzZPS7
	 9iCv1Ir84upf2swuTomYsdtGgrLnZJdijVy2Pbl38wAB6Ojj1vM0GnnA/MAPWIu8aBaOZ
	 VvDkx37GuZtUmONqxFZ53r5JcFc7YN6Ut1P55ZmBnUx505AabLRHOgcSUiFP1nV2n8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UOe5ockXLTvjDECLfa5gytvt6WaEeHsnasJrobpJavs=;
	b=OdpiEYnoblzrQnaPdoXlHWii7uyutmF6ph1xpgUChLx0zfAFxiEzzyq3HRdDbp8OIJ51
	 EWdeUKyVvDYvA4YghhDsatPh9r3GKDgmSnIblh0GDMr5j0B86t0VjDkvuUxYRBSjymIdY
	 fQtvj/WpE2spHUF+uja2e7t15Lrsz2V2E/sPA2gApuddkCEW4zxtDVETjDsc7JCoVaGA6
	 L/w/AfsLHm/nTQ61KP48X+ygcgl9ch8JcKLUG5LPZ9htsSsGLzBtyWnab3zsXlrXsMbvV
	 ffqg/NEUeBAvw6smlDOnuEwcLefAgqCr2+lU1y4fjG8NBi/n6UTJ4iy/5/rAh6SLEXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PuU/PdEu";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11669606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11669606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PuU/PdEu
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71ad1fd4f2eso1243287eaf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020254; x=1797625054; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOe5ockXLTvjDECLfa5gytvt6WaEeHsnasJrobpJavs=;
        b=PuU/PdEuIA3sv/P8obMGD5lke1Ib7aQB375jkkd8ZIqYOO7/eHp98ldyjZGHjVHRs1
         hRrT+VERoWFGv9vP4upY69XG0UeHZELF/isKCRT0clMbqyLrmPk0/pbhEn5jHopa/XY+
         fOyi3WuAPGzI7EM4cQHL43oRLdTIQmmr7i0gvcklCx1Uy7igB66O6SEHRny9w1My1oYH
         ieE5rdGtQaLdfGzxViql4Rqaz7A6RP+u/RLNFpUXGawpaO/ZBnnsKPgSsyueF4rSO5kr
         StoHN9Cc+8cPdnogWMOlhSOgLeQY+VGqPbSqh3xDqbEkzQurvzakG+PvRZGg3ppawqZF
         FpJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020254; x=1797625054;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOe5ockXLTvjDECLfa5gytvt6WaEeHsnasJrobpJavs=;
        b=IeTXnB7cqHuDdXgfIj9M84clDU7vj5ySD44lRtlXpf1GBSlYi2i/jLXP4McuOBLxdX
         09GLUrVP2SATSxqhRg2WF49s7ZMWyR7hUGcS7AfeYSow2KpSAQWzcGB6brPNetFvRzAA
         IPMs0kQ0HQTmVOyIVBYw6Ewuu732RT8gu+G3y5fKP8n7P8jr+oqWvD1qOULR43L5ukXl
         rcQ8gD9J1nq7E9xXAmsTdVGP7lRI2LRj2m64u864Rqaa6QSGZWnn7kWQ1Kn3j5X5J54z
         Z15HmL7S3czVsZ+6nT1NN/cZ3xgD0lU0qQlp84TiF0psf+qYB4PkYlVX/36Sblwk+qxl
         bL3g==
X-Forwarded-Encrypted: i=1; AL+hErF3hlupGxw+avlibufC48p+KyplyGpttSvEM8l2EeC/Ut+gtcfR4Rz4vkqbDeCmon05htVQpUcktZjKwRA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VOvZLeBT8SjyBSy8y9KBxlXTNUkkQdvsk/pIvZHpo8W1lPZTb
	ACdECQmycoP3v9dngUWI764DcImPAUKo8Wq/bR+82DJPmVaM7O45ZpUWGBNkT2lD91eUn6n/9X1
	GWm0mJqDYjA==
X-Received: from ooga23-n1.prod.google.com ([2002:a05:6820:5717:10b0:70a:f7ba:6055])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1518:b0:71a:e4a8:bebf
 with SMTP id 006d021491bc7-71c4cfcc4c5mr2719990eaf.90.1797020253743; Fri, 11
 Dec 2026 12:17:33 -0800 (PST)
Date: Fri, 11 Dec 2026 12:17:27 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211201727.3622792-1-irogers@google.com>
Subject: [PATCH] perf pmu-events: Replace backup filename filters with git warning
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	James Clark <james.clark@linaro.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 16660006a740 ("perf pmu-events: Ignore backup and non-event JSON
files in metric.py"), commit 2937df2a860c ("perf jevents: Replace ftw()
with in-memory tree map and ignore backups"), and commit 112d990b7c28
("perf build: Avoid copying pmu-events JSON files into OUTPUT") added
hardcoded filename heuristics to skip multi-dot backup copies, dotted
directory names, and git mergetool backup files
("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json").

As James Clark pointed out during review, hardcoded backup-filename
patterns are fragile and incomplete compared to letting git report
untracked files in a dirty worktree. Simplify the filtering and replace
those heuristics with a git worktree warning:
- Drop _MERGETOOL_BACKUP_RE and the multi-dot filename check from
  metric.IsValidJsonFilename(), and simplify metric.IsValidDirName() to
  reject empty or dot-prefixed directory names, while keeping the
  minimal structural and bisect guards (hidden dotfiles,
  os.path.isfile(), isinstance(data, list), metricgroups.json, and
  GENERATED_JSON_NAMES for leftover in-tree generated files).
- Drop the matching backup-filename -not clauses from FIND_SRC_EXPR in
  tools/perf/pmu-events/Build.
- Add _warn_untracked_files() in tools/perf/pmu-events/jevents.py to
  run "git ls-files --others --exclude-standard" on the scanned
  architectures when starting_dir is inside a git worktree (skipped for
  arch="none" to avoid duplicate warnings, and silently doing nothing
  outside git such as tarball builds or standalone tests) and print a
  concise stderr warning if untracked JSON or CSV files are present.

For example, if an untracked backup file is left in the tree, jevents.py
emits on stderr (truncating with "(and N more)" past five files):

  Warning: untracked files in pmu-events/arch included in pmu-events.c:
    x86/skylake/cache.bak.json
    Remove stray/backup files or 'git add' new ones.

Suggested-by: James Clark <james.clark@linaro.org>
Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e903770b198@linaro.org/
Signed-off-by: Ian Rogers <irogers@google.com>
---
Notes:
- Per Documentation/process/coding-assistants.rst and
  Documentation/process/generated-content.rst, this follow-on patch was
  drafted with AI assistance from Jetski under the author's direction
  and verified locally (libpmu-events.a, mypy-pmu-events,
  pylint-pmu-events, metric_test.py, jevents_bad_key.sh, checkpatch.pl,
  and untracked-file warning tests covering clean git repos, untracked
  JSON/CSV backups with >5-file truncation, leftover generated JSONs /
  dotfiles / dangling symlinks, arch="none", non-git directories, and
  missing git binary).

 tools/perf/pmu-events/Build      |  3 ---
 tools/perf/pmu-events/jevents.py | 43 ++++++++++++++++++++++++++++++++
 tools/perf/pmu-events/metric.py  | 15 +++--------
 3 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 8bcf7223ed73..7fc4dea4c183 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -72,9 +72,6 @@ JEVENTS_FLAGS_STR := $(NO_JEVENTS):$(JEVENTS_ARCH):$(JEVENTS_MODEL):$(JEVENTS_CO
 SRC_DIR		:= pmu-events/arch
 GEN_DIR		:= $(OUTPUT)pmu-events/gen
 FIND_SRC_EXPR	:= \( -type f -o -type l \) -not -name '.*' -not -path '*/.*' \
-		   -not -path '$(SRC_DIR)/*.*/*' -not -name '*.*.json' \
-		   -not -name '*_BACKUP_*.json' -not -name '*_BASE_*.json' \
-		   -not -name '*_LOCAL_*.json' -not -name '*_REMOTE_*.json' \
 		   -not -name 'legacy-cache.json' -not -name 'extra-metrics.json' \
 		   -not -name 'extra-metricgroups.json' \
 		   \( -name '*.json' -o -name '*.csv' \)
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index cd3286779799..5298223c776f 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -8,6 +8,7 @@ import importlib
 import json
 import metric
 import os
+import subprocess
 import sys
 from typing import (Callable, Dict, NamedTuple, Optional, Sequence, Set, TextIO,
                     Tuple)
@@ -92,6 +93,46 @@ _valid_keys: Set[str] = {
 }
 
 
+def _warn_untracked_files(starting_dir: str, archs: Sequence[str]) -> None:
+  """Warn on stderr if starting_dir is in a git worktree with untracked JSON/CSV files."""
+  if not archs:
+    return
+  try:
+    result = subprocess.run(
+        ['git', '-C', os.path.abspath(starting_dir), 'ls-files',
+         '--others', '--exclude-standard', '-z', '--', *archs],
+        stdout=subprocess.PIPE,
+        stderr=subprocess.DEVNULL,
+        check=False,
+    )
+  except OSError:
+    return
+  if result.returncode != 0 or not result.stdout:
+    return
+  untracked = []
+  for raw in result.stdout.split(b'\0'):
+    if not raw:
+      continue
+    rel = raw.decode('utf-8', errors='replace')
+    parts = rel.split('/')
+    if any(not metric.IsValidDirName(p) for p in parts[:-1]):
+      continue
+    filename = parts[-1]
+    if (metric.IsValidJsonFilename(filename, skip_generated=True) or
+        (not filename.startswith('.') and filename.endswith('.csv'))):
+      untracked.append(rel)
+  if untracked:
+    shown = ', '.join(untracked[:5])
+    extra = f' (and {len(untracked) - 5} more)' if len(untracked) > 5 else ''
+    print(
+        f'Warning: untracked files in {starting_dir} included in '
+        f'pmu-events.c:\n'
+        f'  {shown}{extra}\n'
+        f"  Remove stray/backup files or 'git add' new ones.",
+        file=sys.stderr,
+    )
+
+
 def _parents_match_model(parents: Sequence[str], model_arg: str) -> bool:
   """Return True if directory components match the --model filter."""
   if model_arg == 'all':
@@ -2280,6 +2321,8 @@ struct pmu_table_entry {
     raise IOError(f'Missing architecture directory \'{_args.arch}\'')
 
   archs.sort()
+  if _args.arch != 'none':
+    _warn_untracked_files(_args.starting_dir, archs)
   arch_std_files: Dict[str, Dict[str, str]] = {arch: {} for arch in archs}
   arch_model_files: Dict[str, Dict[Tuple[str, ...], Dict[str, str]]] = {
       arch: collections.defaultdict(dict) for arch in archs
diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 3328675a1fb0..7d6bd437a220 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -21,27 +21,20 @@ GENERATED_JSON_NAMES = frozenset({
     'extra-metricgroups.json',
 })
 
-# Backup files created by git mergetool end in .json and would otherwise look
-# like valid topic tables.
-_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
-
 
 def IsValidDirName(name: str) -> bool:
   """Return True if a directory under arch/ should be traversed."""
-  return bool(name) and '.' not in name
+  return bool(name) and not name.startswith('.')
 
 
 def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
-  """Return True if filename looks like a PMU event/metric JSON table.
+  """Return True if filename is a non-hidden PMU event/metric JSON table.
 
-  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
-  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
-  and optionally generated filenames when scanning checked-in sources.
+  Skips hidden dotfiles (including Emacs '.#*' lockfiles) and optionally
+  generated filenames when scanning checked-in sources.
   """
   if name.startswith('.') or not name.endswith('.json'):
     return False
-  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
-    return False
   if skip_generated and name in GENERATED_JSON_NAMES:
     return False
   return True

base-commit: f3ea12f38600e1dd98ccfe764a67241637bed213
-- 
2.56.1.987.g2ec0ab4260-goog

