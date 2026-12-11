Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028379;
	b=VbMf3v4kcrDa4RgW3AE2/7/q3YAZe5E/WUKUjHbB8ukPrOorCvCZpabaDVmCnI1Ws/PU
	 J5P9A8uKZ26Ij+6lvQrfIoJzeFb89maVGc0IKMm9I/mr24kesUEoSjTMnsghKAIyVsMuw
	 f38y/WkCMlctcIHIGpG5072htcVuGckM6X9MvKNwufAxnuLeep5Y43cIyOARKEyqhe23X
	 4Kl9kjU3Fy81pp+lMuiqhSqV1CejIyn8DTPN/cHAIwqB/3zJcjrOFPQw67u99/uUg1NDD
	 2GwP53NdBlQQksYRbQ+UDGyXO3PTR+x2CD5d3tZ3vUr3VKHJaHJ1xDVIuWODSvuXnOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=teB8PHRKgSXyJnCLfcQzJuhu85y+vLLc5F9ETQ/LSrk=;
	b=GsaqWm6L8m0oLxbnnUqFevIIx2RBy7Yzr8xgLwBQmFLE9p6eQxvbMgUV81SDbFgyJQnd
	 XsqlnLPQM+KHcJznI8ziG8Kq3050U1Ih2DrYVHoYSAHq0nNotQJq8QNMB+t9zjXT6c/6r
	 /EA21QTugeu+1g27AsLN4jpQU0c3aP5iTtHuEmecjyuNPOpYDpmhOhuQK5ptGlX6pT8H1
	 drQMVCvp+c1eox8HH5N/ZyD49/sw+t4ThkJ7FRoVRsD5GiITpO4osBE0javyPjE88TiBK
	 8ExkE9IZF4h8oACqui978SKDxaihMhV8b5utKB34T3vRKLGaF6fX+MRGVw0gZiyRCRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="FON/NrAx";
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF31606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FON/NrAx
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71b793871dcso1680923eaf.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797028377; x=1797633177; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=teB8PHRKgSXyJnCLfcQzJuhu85y+vLLc5F9ETQ/LSrk=;
        b=FON/NrAxcsWg/B//prkj/2FEcIG4702lr8v6A7hJncDg3nnyQ/KgaOulWsM2CC0HbG
         q6rdKGX1v6FY9DD2UtGjWGOowHj7LQ98vGf6c47bh9gAYSdmW/4SnRGJjXw5hhdxJ6nC
         x2JUd/rrioOdmrqqo32siHJ7jtTCHskEB18FOO22wzndHm2TL2ZRCmh0C2roIdCwmLe/
         avfRjFWrTmfC10RV4TgQkgs/MsTj4JzCS6/a63QA2ZvjOlsnyAHSp0oWyIs6y6eV0Ziz
         +xNhN5ljA0d+X4+LCrNVi0S+EgO4OJUEMJtQ4G2ge1MRi6PYeJAkoiEHRxNyu2ZK3Ish
         fT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028377; x=1797633177;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=teB8PHRKgSXyJnCLfcQzJuhu85y+vLLc5F9ETQ/LSrk=;
        b=Rqb9BvxBzG5rBhh/mitUOmha0wpT7hgZ/lrefeiLQMa6Jr3oc9mhHdtDrmq1kmUAj0
         X1NuTVA8fRlItKwFV55ZtI6hdDGv3hS8waeBT16dwNVjdzTrRE0pGJsTDpypk1rdTqTv
         A9i6otq8y1qYLSgzLHbeFZGd8RMeyDtNISlaBewqqDFVhm9F6yEJXlRAJxUH39OblQH1
         j5AhjLSx/oGqu97M0fosKE6OPu0cNgjKDEvJWKuH00OGQzfr2icloPC9eX0p7ezBgJz1
         wpBYgyGGPjVPoPeEzhnpY1jcMKuu3vW6vME7SrELbaKL3IVoSzJJDwUbQc4ysrQPq+Hi
         j5tg==
X-Forwarded-Encrypted: i=1; AL+hErHjs8hBrHCjKIHe6Sl1FMUPdKd23BF9w1oD21WOK6XVefbWmPH6LIbJTjliZwABCeE05RJb3PjpRXaSlYY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f2AujljlnPTHLVDOSackrcrSQcKbmjDlwkiMWhV5dCNvZLm5O
	4ikx4egcm5qutMhLVChJGVGUnSoFTtQAzoAVrPySEe9XYKhczfczLx/ASpySX13b+ua2g0CheT0
	ixCTgOZkFJw==
X-Received: from oacdr30.prod.google.com ([2002:a05:6871:2b1e:b0:4f3:8144:a13d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1351:b0:71a:eeee:a49c
 with SMTP id 006d021491bc7-71c4cfcf748mr3421151eaf.88.1797028377141; Fri, 11
 Dec 2026 14:32:57 -0800 (PST)
Date: Fri, 11 Dec 2026 14:32:54 -0800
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
Message-ID: <20261211223254.4134887-1-irogers@google.com>
Subject: [PATCH v2] perf pmu-events: Replace backup filename filters with git warning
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
  run "git ls-files --others --exclude-standard" on the scanned
  architectures when starting_dir is inside a git worktree (skipped for
  arch="none" to avoid duplicate warnings, and silently doing nothing
  outside git such as tarball builds or standalone tests), intersecting
  the result with the exact set of source JSON files collected by
  scan_arch_tree() (plus mapfile.csv) so depth, --model, isfile(), and
  --gen-dir filtering match what is actually included in pmu-events.c.

For example, if an untracked backup file is left in the tree, jevents.py
emits on stderr (truncating with "(and N more)" past five files):

  Warning: untracked files in pmu-events/arch included in pmu-events.c:
    x86/skylake/cache.bak.json
    Remove stray/backup files or 'git add' new ones.

Suggested-by: James Clark <james.clark@linaro.org>
Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e903770b198@linaro.org/
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v2 (addressing Sashiko AI review):
https://lore.kernel.org/linux-perf-users/20261211201727.3622792-1-irogers@google.com/
- Collect the exact relative paths selected by scan_arch_tree() (plus
  {arch}/mapfile.csv) and intersect git ls-files --others with that set
  so _warn_untracked_files() stays consistent with depth, --model,
  os.path.isfile(), and --gen-dir filtering.
- Keep metric.IsValidDirName()'s '.' check (and FIND_SRC_EXPR's
  -not -path '$(SRC_DIR)/*.*/*') so dotted directory names cannot
  produce invalid C identifiers in file_name_to_table_name().

Notes:
- Per Documentation/process/coding-assistants.rst and
  Documentation/process/generated-content.rst, this patch was drafted
  with AI assistance from Jetski under the author's direction and
  verified locally (libpmu-events.a, mypy-pmu-events,
  pylint-pmu-events, metric_test.py, jevents_bad_key.sh, checkpatch.pl,
  and untracked-file warning tests covering --model filtering, >4-level
  depth, non-hidden dangling symlinks, dotted directories, --gen-dir
  vs. standalone extra-metrics.json, >5-file truncation, arch="none",
  non-git directories, and missing git binary).

 tools/perf/pmu-events/Build      |  4 +--
 tools/perf/pmu-events/jevents.py | 50 ++++++++++++++++++++++++++++++++
 tools/perf/pmu-events/metric.py  | 13 ++-------
 3 files changed, 54 insertions(+), 13 deletions(-)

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
index cd3286779799..4ae4f53e01ee 100755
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
@@ -92,6 +93,42 @@ _valid_keys: Set[str] = {
 }
 
 
+def _warn_untracked_files(starting_dir: str, archs: Sequence[str],
+                          included_files: Set[str]) -> None:
+  """Warn on stderr if any included files under starting_dir are untracked in git."""
+  if not archs or not included_files:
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
+    if rel in included_files:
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
@@ -2308,6 +2345,19 @@ struct pmu_table_entry {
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
+      if arch not in ('common', 'test'):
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

base-commit: f3ea12f38600e1dd98ccfe764a67241637bed213
-- 
2.56.1.987.g2ec0ab4260-goog

