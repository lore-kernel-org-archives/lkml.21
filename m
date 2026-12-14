Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273374;
	b=dtFAwnYUoYBbMGkwUDzrBO0J/pH88yKKvrcy/elTtbv1tHL5pQAlPArB6irxP/hcukGF
	 Ck6GAm6zHWpbnJXyHBbMdHIO6ly6RLMSEQY/zj9oO1ovStgyVZJ9X3NpEppaXuHd7rJRP
	 klGpGFlHd2S1JHuUsSIGFM9FxcAbkwOLUBzJ1KAchqk63N9er0MJAeB9xw58NowEfAkje
	 WxYeTA8kN8h1jaPaWaxNHhYdAql4NyKcGyWRUMiQXgk/YMSoqAJ2LPD6i7TFPvt+Bc2ab
	 DqJ1MAOkksKdkYp/4U05hVUTfQVXaHwiR4wkDkTDdcAuvS524wbQpeGm7DbY6e/XApg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BQGHTrJNnwo0OvViShAsufFhLE/Zx8Jh/bq7QLsz6YE=;
	b=EPw6UROJBhWDkMe/Nn2puIZvM9Pvo4zpuxclw4OAbjEBjAmibm/fh2wze5d+Uk9oBT4T
	 n/U9NvU74VyVJoszus4GKWbCa8JZi6hDHDFjXSE79dx40hXTU3VDUwTeHAyjv7pa6qm1m
	 V43soC/K509I2Cic1mPlZdZsPcO/4LLn48HvU8dPo6u01fLlhZ/fU48c7GEH6qb/HAbwd
	 jdahUloQD6kef9/WqA0iVoTiQmv5PGfm0OWmcRu5EzCVvM758SY5yiSYvse1CF6648uU7
	 hwXq7GKPERZTEv+1lB+xM+ri5xgeHynevWUs5+UpY2ejpLJsMqbTiL5HGofE0QFwXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETqQor7U;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6ED606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ETqQor7U
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57fc242db57so2285798b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273373; x=1797878173; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQGHTrJNnwo0OvViShAsufFhLE/Zx8Jh/bq7QLsz6YE=;
        b=ETqQor7UnoCkKyaKP4at5GAFTpOnRDyWG35lRFgDDiy31bOka02ohRUcyF+qzd20Va
         tV5qXP2YkqnpYyglAVs/9hZp1bRVCigY5XRnEOJwJYbFIqkTlPoiX95dyaA5TLslIpl6
         YfE4YP6w26nos9KkOZuxuE3FC46RfMCNgGM9DkLwfMg5liBZhKP3pJ2trXm5g3ENDFyn
         Ng1ROMaY1TXc2bJExab0DArJL6gbK/dztpFy8pCNpKGvym9mMGGUsr2IgeOBKab4rF5u
         bh2R54Ps3JEBpdYFtRZtiA9Fg7GxyUQnvm9kNrj/LJxC60N/GwyzfFFXVf6FlTgYrXCC
         Dpxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273373; x=1797878173;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQGHTrJNnwo0OvViShAsufFhLE/Zx8Jh/bq7QLsz6YE=;
        b=suO77ptrc2FOtCrQcitZZVP8Ljp5JM1wtQsBK5Y4KEu/uFxOG5ku84ATKDMnVwnXzy
         fiFzMq3/f+r5TNXoRlXpZHQNFY3L7CEFPaxJBkpY8V0hyChXTWUZHsXo58OvG/Uu+PQb
         knp6A9M+B/nJtTgI8UNxRdVvNSCq3HipC0OWj263OxQ0ZFV/dCh/9aRwDZGIVhKtV5g5
         mHFduoXC8G8J5Ll8J5S+EJ+0UJ0n4LjVDyJcqyE0WF2ssKL1NjB7/6Edo8Mol8k0zsWz
         hjyf5rXsl+Ekb3waXKd+2JUXoeRdiHo1yTeNWXvHJtvNYLB/3ukFV1oaK9tU+GqWdi5F
         7oGw==
X-Forwarded-Encrypted: i=1; AL+hErFg+3XqqImztaYtvxns6Eo0qj+gt5tjKgj5w1iDfWQUTO7juQ0ryiuv71UaehGL0qrWH/tQ6UdZql6ZOSY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+ox8CehDM64JjbZxHCIX62q7RU8+CIeBGu0+QiHHLLIvDan01
	JliREj8xMjlKJVC2mvMrjfmlGmyQ3XNRtz2CJKH7PQaKuV/ti8iu8T7YzH0U16KqNYV2RNg2fNT
	AvRmzUjr0kw==
X-Received: from oibkm12-n2.prod.google.com ([2002:a05:6808:668c:20b0:502:5cd6:b03a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1807:b0:4b9:a88b:888e
 with SMTP id 5614622812f47-57fe9e33a43mr7484911b6e.36.1797273372820; Mon, 14
 Dec 2026 10:36:12 -0800 (PST)
Date: Mon, 14 Dec 2026 10:36:00 -0800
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
Message-ID: <20261214183601.638975-1-irogers@google.com>
Subject: [PATCH v3] perf pmu-events: Replace backup filename filters with git warning
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 16660006a740 ("perf pmu-events: Ignore backup and non-event JSON
files in metric.py"), commit 2937df2a860c ("perf jevents: Replace ftw()
with in-memory tree map and ignore backups"), and commit 112d990b7c28
("perf build: Avoid copying pmu-events JSON files into OUTPUT") added
hardcoded filename heuristics to skip multi-dot backup copies and git
mergetool backup files ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json").

As James Clark pointed out during review, hardcoded backup-filename
patterns are fragile and incomplete compared to letting git report
untracked files in a dirty worktree. Simplify the filtering and replace
those heuristics with a git worktree warning:
- Drop _MERGETOOL_BACKUP_RE and the multi-dot filename check from
  metric.IsValidJsonFilename(), keeping only the minimal structural and
  bisect guards (hidden dotfiles, os.path.isfile(), isinstance(data,
  list), metricgroups.json, GENERATED_JSON_NAMES for leftover in-tree
  generated files, and IsValidDirName()'s dot check so directory names
  stay valid C identifiers in file_name_to_table_name()).
- Drop the matching backup-filename -not -name clauses from
  FIND_SRC_EXPR in tools/perf/pmu-events/Build.
- Add _warn_untracked_files() in tools/perf/pmu-events/jevents.py to
  query tracked files from the git index via "git ls-files -z -- <archs>"
  when starting_dir is inside a git worktree (skipped for arch="none"
  to avoid duplicate warnings, and silently doing nothing outside git
  or when no files are tracked), and diff the exact set of source JSON
  files collected by scan_arch_tree() (plus existing mapfile.csv files)
  against that index set. Diffing against tracked paths avoids a second
  working-tree walk, catches gitignored files and untracked directory
  symlinks that scan_arch_tree() still compiles in, and matches
  os.scandir()'s os.fsdecode() encoding.

For example, if an untracked backup file is left in the tree, jevents.py
emits on stderr (truncating with "(and N more)" past five files):

  Warning: untracked files in pmu-events/arch included in pmu-events.c:
    x86/skylake/cache.bak.json
    Remove stray/backup files or 'git add' new ones.

Suggested-by: James Clark <james.clark@linaro.org>
Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e903770b198@linaro.org/
---
Changes in v3 (addressing Sashiko AI review on v2):
https://lore.kernel.org/linux-perf-users/20261211223254.4134887-1-irogers@google.com/
- Query tracked paths from the git index via "git ls-files -z -- *archs"
  (returning early if empty) and diff included_files against tracked
  rather than running "git ls-files --others --exclude-standard". This
  avoids re-walking the working tree, catches gitignored files (e.g.
  *.spdx.json, compile_commands.json, or global *.bak.json excludes) and
  files reached through untracked directory symlinks, and uses
  os.fsdecode() for exact matching with os.scandir() (converting via
  errors='replace' only when formatting stderr).
- Check os.path.isfile() before adding {arch}/mapfile.csv to
  included_src_files.

Changes in v2 (addressing Sashiko AI review on v1):
https://lore.kernel.org/linux-perf-users/20261211201727.3622792-1-irogers@google.com/
- Collect the exact relative paths selected by scan_arch_tree() (plus
  {arch}/mapfile.csv) so _warn_untracked_files() stays consistent with
  depth, --model, os.path.isfile(), and --gen-dir filtering.
- Keep metric.IsValidDirName()'s '.' check (and FIND_SRC_EXPR's
  -not -path '$(SRC_DIR)/*.*/*') so dotted directory names cannot
  produce invalid C identifiers in file_name_to_table_name().

Notes:
- Per Documentation/process/coding-assistants.rst and
  Documentation/process/generated-content.rst, this patch was drafted
  with AI assistance from Jetski under the author's direction and
  verified locally (libpmu-events.a, mypy-pmu-events,
  pylint-pmu-events, metric_test.py, jevents_bad_key.sh, checkpatch.pl,
  and untracked-file warning tests covering gitignored files, untracked
  directory symlinks, non-UTF-8 filenames, --model filtering, >4-level
  depth, non-hidden dangling symlinks, dotted directories, --gen-dir
  vs. standalone extra-metrics.json, untracked copy inside a git repo,
  >5-file truncation, arch="none", non-git directories, and missing git
  binary).

 tools/perf/pmu-events/Build      |  4 +--
 tools/perf/pmu-events/jevents.py | 48 ++++++++++++++++++++++++++++++++
 tools/perf/pmu-events/metric.py  | 13 ++-------
 3 files changed, 52 insertions(+), 13 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 8bcf7223ed73..1d5668d527b7 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -72,9 +72,7 @@ JEVENTS_FLAGS_STR := $(NO_JEVENTS):$(JEVENTS_ARCH):$(JEVENTS_MODEL):$(JEVENTS_CO
 SRC_DIR		:= pmu-events/arch
 GEN_DIR		:= $(OUTPUT)pmu-events/gen
 FIND_SRC_EXPR	:= \( -type f -o -type l \) -not -name '.*' -not -path '*/.*' \
-		   -not -path '$(SRC_DIR)/*.*/*' -not -name '*.*.json' \
-		   -not -name '*_BACKUP_*.json' -not -name '*_BASE_*.json' \
-		   -not -name '*_LOCAL_*.json' -not -name '*_REMOTE_*.json' \
+		   -not -path '$(SRC_DIR)/*.*/*' \
 		   -not -name 'legacy-cache.json' -not -name 'extra-metrics.json' \
 		   -not -name 'extra-metricgroups.json' \
 		   \( -name '*.json' -o -name '*.csv' \)
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index cd3286779799..83b6b6cef4aa 100755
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
@@ -92,6 +93,39 @@ _valid_keys: Set[str] = {
 }
 
 
+def _warn_untracked_files(starting_dir: str, archs: Sequence[str],
+                          included_files: Set[str]) -> None:
+  """Warn on stderr if any included files under starting_dir are untracked in git."""
+  if not archs or not included_files:
+    return
+  try:
+    result = subprocess.run(
+        ['git', '-C', os.path.abspath(starting_dir), 'ls-files', '-z',
+         '--', *archs],
+        stdout=subprocess.PIPE,
+        stderr=subprocess.DEVNULL,
+        check=False,
+    )
+  except OSError:
+    return
+  if result.returncode != 0 or not result.stdout:
+    return
+  tracked = {os.fsdecode(raw) for raw in result.stdout.split(b'\0') if raw}
+  untracked = sorted(included_files - tracked)
+  if untracked:
+    shown = ', '.join(
+        os.fsencode(p).decode('utf-8', errors='replace') for p in untracked[:5]
+    )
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
@@ -2308,6 +2342,20 @@ struct pmu_table_entry {
   for arch in archs:
     scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', (), skip_src_generated)
 
+  if _args.arch != 'none':
+    included_src_files: Set[str] = set()
+    for arch in archs:
+      for filename in arch_std_files[arch]:
+        included_src_files.add(f'{arch}/{filename}')
+      for parents, files in arch_model_files[arch].items():
+        prefix = '/'.join((arch,) + parents)
+        for filename in files:
+          included_src_files.add(f'{prefix}/{filename}')
+      if (arch not in ('common', 'test') and
+          os.path.isfile(f'{_args.starting_dir}/{arch}/mapfile.csv')):
+        included_src_files.add(f'{arch}/mapfile.csv')
+    _warn_untracked_files(_args.starting_dir, archs, included_src_files)
+
   if _args.gen_dir:
     if _args.gen_manifest or _args.gen_file:
       gen_rel_paths: list[str] = []
diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 3328675a1fb0..e6e5bf506e9b 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -21,10 +21,6 @@ GENERATED_JSON_NAMES = frozenset({
     'extra-metricgroups.json',
 })
 
-# Backup files created by git mergetool end in .json and would otherwise look
-# like valid topic tables.
-_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
-
 
 def IsValidDirName(name: str) -> bool:
   """Return True if a directory under arch/ should be traversed."""
@@ -32,16 +28,13 @@ def IsValidDirName(name: str) -> bool:
 
 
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

base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog

