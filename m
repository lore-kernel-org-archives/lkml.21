Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956194;
	b=TaZfb54QyQVD+suC+3X5nZsWrqQiDO/hVwRlldGXOlo5uXuQHDGzGS3CNBn15QGuJPZs
	 r6DFn4FYlhDh0WU5ChXe0aovj0VggTqfcRBN0OsCftTc2PttFVDBXw15wNKMYLEVjzDpy
	 Sg/CGMjMleT9voyEXg3Lm1Tq8ka36MbsEpLipCd1gVmf42BGzm2yV1R7VIROMDm9M/yX5
	 1hPRdi1TYkTJcTOEcey14ZUhq5hRKB53vdhbRyRi/V0ChbCEVS9Es5KcG24mKsBLp2SAx
	 UPCVVqf1uuCziiUtpQFsg2pFILEv8t2K5IsHi+1AS9kMOioPYbksKve1GtUsELBqqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4Ya1yKF5DfwodR0OqZ1LLQgnAAiSUunbEUFoEb64zYw=;
	b=eN8ugZF/TMASam5qs+KrGu029sS4r9TBIVt44irD6gOWxP1ks8L+NlwMb9aYVfu+1LJ+
	 vsXg2QacRr1snu5W4hJppROq7st3azHMhfUYBGep6M8U/tNNhPklevEFDI4+8tfg5NqUT
	 ZC5+a3fGlTi+Kny2SaFvSS3YXEw4+hz5q4n2aEQApa050YOs5oSsDDRgEDRpmmfGwVYz2
	 ofuQTuSJAlQF3Vx2YRue+pD65+uGiCrsQfeMJEnhL6PsnfZdhPjtaNVk6ZEA2EQ0MHU+S
	 Gys17OogLxo9NjBDn1uIwyG7k7+yqZarR5UPTPGd0fQGNv6OJiBiMQ1MmYOIOkexRcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ADhNPiSd;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4520A606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4520A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ADhNPiSd
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso473859eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956192; x=1797560992; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ya1yKF5DfwodR0OqZ1LLQgnAAiSUunbEUFoEb64zYw=;
        b=ADhNPiSdagsLOjO5IOFtPSmdvc9dCJOLgMAJKdfpH20RUcz8o68GeIZ/nGi0hl6m7U
         2jdzRBWCmOHvKpjNDo01VuL7IFB4cAAX/qJlHUeorAh1W8GNfFDp0X9btgtliz6FJ5WO
         KC2z3+3VQenXkBGeCfsxFtiR4qMnowSAExEP6WKr6cT/NyNq4CS+AhAVqefUJd5A5X97
         utwC3CbYn3e03RVFt1u0FxAD3IWrUEFD6g6rUn6JX4yzk4vJe5sRu4J6DuPw8sKFDcwi
         I0YRUL2zUymL+fM4C/WvA7YIPVM595M9wURK9E58YyNIj0SKp+P5/Td818vnTig2lSQO
         bIfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956192; x=1797560992;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ya1yKF5DfwodR0OqZ1LLQgnAAiSUunbEUFoEb64zYw=;
        b=pYCPhh34/rwPHorzz/aMD3j5ntNFLVTw6C7zr28qCxgnJJ5SVIfr/Tvt/gu0xZA9Nk
         cFJWRaVdObYmDgT7VtSdnU4+qnozP1gbjG28ZEnL1mO5kScUXIP8RXcUVtmwC/SeNTCT
         CtPNSpF7e+StXoMZZhzJg7Xb0JEGT5SUplsOq3nOUVESpZDqiQY7r9lBp9OHtHjf8UQd
         /wZwtyw4KH5VOIWYRV3vbBLPGEpVGQ8MIxUjYhumIaPp70CYv+Zci9N8kt32FvA+is8V
         G4uz9QavEDoI1BKANvnKWKMKkFuMA4bn/aZuEz1kFTfAjlI9FvFkFUmOr1S/zjOfDOpb
         EhAA==
X-Forwarded-Encrypted: i=1; AL+hErEgpZOVbQNZ9nknQnTZrJM2d0PMZlicBCWFdOrpnKdhtglbTQu08fHs26fBKbZf29J0iFPcjm1hE6GDTC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmb9egl1MFSCy9eI1unFy80UUfzswg3kHGJtMGXVM10LH1n3Bf
	AncMZ7iW7dVyeRGiYAfMDyByuYhGF3TN0kjH8V8av80dmHfXAJB1BVwBa42//oR55UlOvwA/UQ8
	mBNGD7RX20g==
X-Received: from dyw26.prod.google.com ([2002:a05:7300:881a:b0:387:3061:2f14])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:e8a5:b0:386:d481:8174
 with SMTP id 5a478bee46e88-389e368d967mr1070008eec.36.1796956192023; Thu, 10
 Dec 2026 18:29:52 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:35 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-4-irogers@google.com>
Subject: [PATCH v4 03/11] perf jevents: Replace ftw() with in-memory tree map
 and ignore backups
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Refactor the repeated os.scandir()/ftw() passes and the stateful
is_leaf_dir_ignoring_sys() helper in tools/perf/pmu-events/jevents.py
into a single in-memory map of (arch, parents) -> {filename: path}
populated by scan_arch_tree() and emitted by process_model_files().
Grouping directly by parent directory also avoids misfiling JSON files
that sort alphabetically after a sibling "sys" subdirectory.

Harden directory and file discovery against backup and stray JSON files
that previously broke builds by reusing metric.IsValidDirName() and
metric.IsValidJsonFilename():
- Skip hidden entries (including Emacs ".#*.json" lockfiles) and
  directories containing dots (e.g. "skylake.bak/").
- Skip multi-dot backup JSONs (e.g. "cache.bak.json", "cache.orig.json")
  and git mergetool backups ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json");
  no checked-in file under pmu-events/arch/ matches these patterns.
- Record JsonEvent.source_path so duplicate-event assertions report
  both conflicting file paths.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 184 +++++++++++++++----------------
 1 file changed, 88 insertions(+), 96 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 7ce2487dfc7e..3981c712e536 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -91,6 +91,19 @@ _valid_keys: Set[str] = {
     'ThreadMask', 'UMask', 'Unit',
 }
 
+
+def _parents_match_model(parents: Sequence[str], model_arg: str) -> bool:
+  """Return True if directory components match the --model filter."""
+  if model_arg == 'all':
+    return True
+  models = model_arg.split(',')
+  check_depth = models[0].count('/')
+  if len(parents) <= check_depth:
+    return True
+  prefix = '/'.join(parents[:check_depth + 1])
+  return 'test' in prefix or 'common' in prefix or prefix in models
+
+
 def file_name_to_table_name(prefix: str, parents: Sequence[str],
                             dirname: str) -> str:
   """Generate a C table name from directory names."""
@@ -979,6 +992,7 @@ class JsonEvent:
     legacy_cache_config = int(jd['LegacyCacheCode'], 0) if 'LegacyCacheCode' in jd else None
     self.name = jd['EventName'].lower() if 'EventName' in jd else None
     self.topic = ''
+    self.source_path = ''
     self.compat = jd.get('Compat')
     self.desc = fixdesc(jd.get('BriefDescription'))
     self.long_desc = fixdesc(jd.get('PublicDescription'))
@@ -1119,6 +1133,7 @@ def _read_json_events_impl(path: str, topic: str) -> Sequence[JsonEvent]:
   metrics: list[Tuple[str, str, metric.Expression]] = []
   for event in events:
     event.topic = topic
+    event.source_path = path
     if event.metric_name and '-' not in event.metric_name:
       metrics.append((event.pmu, event.metric_name, event.metric_expr))
   updates = metric.RewriteMetricsInTermsOfOthers(metrics)
@@ -1135,24 +1150,22 @@ def read_json_events(path: str, topic: str) -> Sequence[JsonEvent]:
     _json_cache[key] = _read_json_events_impl(path, topic)
   return _json_cache[key]
 
-def preprocess_arch_std_files(archpath: str) -> None:
+def preprocess_arch_std_files(arch_std_files: Dict[str, str], arch: str) -> None:
   """Read in all architecture standard events."""
-  for item in os.scandir(archpath):
-    if not item.is_file() or not item.name.endswith('.json'):
-      continue
+  for filename, full_path in sorted(arch_std_files.items()):
     try:
-      for event in read_json_events(item.path, topic=''):
+      for event in read_json_events(full_path, topic=''):
         if event.name:
           _arch_std_events[event.name.lower()] = event
         if event.metric_name:
           _arch_std_events[event.metric_name.lower()] = event
     except Exception as e:
-        raise RuntimeError(f'Failure processing \'{item.name}\' in \'{archpath}\'') from e
+      raise RuntimeError(f"Failure processing '{filename}' in arch '{arch}'") from e
 
 
-def add_events_table_entries(item: os.DirEntry, topic: str) -> None:
+def add_events_table_entries(path: str, topic: str) -> None:
   """Add contents of file to _pending_events table."""
-  for e in read_json_events(item.path, topic):
+  for e in read_json_events(path, topic):
     if e.name:
       _pending_events.append(e)
     if e.metric_name and not any(e.metric_name == x.metric_name and
@@ -1185,11 +1198,15 @@ def print_pending_events() -> None:
   first = True
   last_pmu = None
   last_name = None
+  last_path = None
   pmus: Set[Tuple[str, str]] = set()
   assert _args is not None
   for event in sorted(_pending_events, key=event_cmp_key):
     if last_pmu and last_pmu == event.pmu:
-      assert event.name != last_name, f"Duplicate event: {last_pmu}/{last_name}/ in {_pending_events_tblname}"
+      assert event.name != last_name, (
+          f"Duplicate event: {last_pmu}/{last_name}/ in {_pending_events_tblname} "
+          f"(from '{last_path}' and '{event.source_path}')"
+      )
     if event.pmu != last_pmu:
       if not first:
         _args.output_file.write('};\n')
@@ -1202,6 +1219,7 @@ def print_pending_events() -> None:
 
     _args.output_file.write(event.to_c_string(is_metric=False))
     last_name = event.name
+    last_path = event.source_path
   _pending_events = []
 
   _args.output_file.write(f"""
@@ -1280,24 +1298,12 @@ def get_topic(topic: str) -> str:
     return 'metrics'
   return topic.removesuffix('.json').replace('-', ' ')
 
-def preprocess_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
-  if item.is_dir():
-    return
-
-  # base dir or too deep
-  level = len(parents)
-  if level == 0 or level > 4:
-    return
-
-  # Ignore other directories. If the file name does not have a .json
-  # extension, ignore it. It could be a readme.txt for instance.
-  if not item.is_file() or not item.name.endswith('.json'):
-    return
-
+def preprocess_one_file(parents: Sequence[str], filename: str, path: str) -> None:
+  """Add strings and metricgroup descriptions from a JSON file to BigCString."""
   assert _bcs is not None
-  if item.name.endswith('metricgroups.json'):
+  if filename.endswith('metricgroups.json'):
     metric_tblname = file_name_to_table_name('pmu_metrics_', parents[:-1], parents[-1])
-    with open(item.path, encoding='utf-8') as f:
+    with open(path, encoding='utf-8') as f:
       metricgroup_descriptions = json.load(f)
     for mgroup in metricgroup_descriptions:
       assert len(mgroup) > 1, parents
@@ -1308,49 +1314,30 @@ def preprocess_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
       _metricgroups[metric_tblname][mgroup_bytes] = description
     return
 
-  topic = get_topic(item.name)
-  for event in read_json_events(item.path, topic):
+  topic = get_topic(filename)
+  for event in read_json_events(path, topic):
     if event.name:
       _bcs.add(event.build_bytes(is_metric=False), is_metric=False)
     if event.metric_name:
       _bcs.add(event.build_bytes(is_metric=True), is_metric=True)
 
-def process_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
-  """Process a JSON file during the main walk."""
-  def is_leaf_dir_ignoring_sys(path: str) -> bool:
-    for item in os.scandir(path):
-      if item.is_dir() and item.name != 'sys':
-        return False
-    return True
-
-  # Model directories are leaves (ignoring possible sys
-  # directories). The FTW will walk into the directory next. Flush
-  # pending events and metrics and update the table names for the new
-  # model directory.
-  if item.is_dir() and is_leaf_dir_ignoring_sys(item.path):
-    print_pending_events()
-    print_pending_metrics()
-
-    global _pending_events_tblname
-    _pending_events_tblname = file_name_to_table_name('pmu_events_', parents, item.name)
-    global _pending_metrics_tblname
-    _pending_metrics_tblname = file_name_to_table_name('pmu_metrics_', parents, item.name)
-
-    if item.name == 'sys':
-      _sys_event_table_to_metric_table_mapping[_pending_events_tblname] = _pending_metrics_tblname
-    return
 
-  # base dir or too deep
-  level = len(parents)
-  if level == 0 or level > 4:
-    return
+def process_model_files(parents: Sequence[str], files: Dict[str, str]) -> None:
+  """Emit event and metric tables for one model (or sys) directory."""
+  global _pending_events_tblname
+  global _pending_metrics_tblname
+  _pending_events_tblname = file_name_to_table_name('pmu_events_', parents[:-1], parents[-1])
+  _pending_metrics_tblname = file_name_to_table_name('pmu_metrics_', parents[:-1], parents[-1])
+  if parents[-1] == 'sys':
+    _sys_event_table_to_metric_table_mapping[_pending_events_tblname] = _pending_metrics_tblname
 
-  # Ignore other directories. If the file name does not have a .json
-  # extension, ignore it. It could be a readme.txt for instance.
-  if not item.is_file() or not item.name.endswith('.json') or item.name.endswith('metricgroups.json'):
-    return
+  for filename, path in sorted(files.items()):
+    if filename.endswith('metricgroups.json'):
+      continue
+    add_events_table_entries(path, get_topic(filename))
 
-  add_events_table_entries(item, get_topic(item.name))
+  print_pending_events()
+  print_pending_metrics()
 
 
 def _metricgroup_table_fields(metric_tblname: str) -> Tuple[str, str]:
@@ -2189,25 +2176,6 @@ def main() -> None:
       return path
     raise argparse.ArgumentTypeError(f'\'{path}\' is not a valid directory')
 
-  def ftw(path: str, parents: Sequence[str],
-          action: Callable[[Sequence[str], os.DirEntry], None]) -> None:
-    """Replicate the directory/file walking behavior of C's file tree walk."""
-    assert _args is not None
-    for item in sorted(os.scandir(path), key=lambda e: e.name):
-      if _args.model != 'all' and item.is_dir():
-        # Check if the model matches one in _args.model.
-        if len(parents) == _args.model.split(',')[0].count('/'):
-          # We're testing the correct directory.
-          item_path = '/'.join(parents) + ('/' if len(parents) > 0 else '') + item.name
-          if 'test' not in item_path and 'common' not in item_path and item_path not in _args.model.split(','):
-            continue
-      try:
-        action(parents, item)
-      except Exception as e:
-        raise RuntimeError(f'Action failure for \'{item.name}\' in {parents}') from e
-      if item.is_dir():
-        ftw(item.path, list(parents) + [item.name], action)
-
   ap = argparse.ArgumentParser()
   ap.add_argument(
       '--compress',
@@ -2233,6 +2201,7 @@ such as "arm/cortex-a34".''',
   ap.add_argument('output_file', nargs='?', default=None)
   ap.add_argument('output_string_file', nargs='?', default=None)
   _args = ap.parse_args()
+
   if _args.output_file:
     _args.output_file = open(_args.output_file, 'w', encoding='utf-8')
   else:
@@ -2272,7 +2241,7 @@ struct pmu_table_entry {
 """)
   archs = []
   for item in os.scandir(_args.starting_dir):
-    if not item.is_dir():
+    if not item.is_dir() or not metric.IsValidDirName(item.name):
       continue
     if item.name == _args.arch or _args.arch == 'all' or item.name == 'test' or item.name == 'common':
       archs.append(item.name)
@@ -2281,18 +2250,39 @@ struct pmu_table_entry {
     raise IOError(f'Missing architecture directory \'{_args.arch}\'')
 
   archs.sort()
-  import concurrent.futures
-  tasks = []
-  def collect_json(parents: Sequence[str], item: os.DirEntry) -> None:
-    if len(parents) == 0:
-      return
-    if item.is_file() and item.name.endswith('.json') and not item.name.endswith('metricgroups.json'):
-      tasks.append((item.path, get_topic(item.name)))
+  arch_std_files: Dict[str, Dict[str, str]] = {arch: {} for arch in archs}
+  arch_model_files: Dict[str, Dict[Tuple[str, ...], Dict[str, str]]] = {
+      arch: collections.defaultdict(dict) for arch in archs
+  }
+
+  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...]) -> None:
+    """Populate arch_std_files and arch_model_files from a directory tree."""
+    assert _args is not None
+    for item in sorted(os.scandir(path), key=lambda e: e.name):
+      if item.is_dir():
+        if not metric.IsValidDirName(item.name):
+          continue
+        next_parents = parents + (item.name,)
+        if len(next_parents) > 4 or not _parents_match_model(next_parents, _args.model):
+          continue
+        scan_arch_tree(arch, item.path, next_parents)
+      elif item.is_file() and metric.IsValidJsonFilename(item.name):
+        if len(parents) == 0:
+          arch_std_files[arch][item.name] = item.path
+        elif len(parents) <= 4:
+          arch_model_files[arch][parents][item.name] = item.path
 
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    preprocess_arch_std_files(arch_path)
-    ftw(arch_path, [], collect_json)
+    scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', ())
+
+  import concurrent.futures
+  tasks: list[Tuple[str, str]] = []
+  for arch in archs:
+    preprocess_arch_std_files(arch_std_files[arch], arch)
+    for parents in sorted(arch_model_files[arch]):
+      for filename, full_path in sorted(arch_model_files[arch][parents].items()):
+        if not filename.endswith('metricgroups.json'):
+          tasks.append((full_path, get_topic(filename)))
 
   with concurrent.futures.ProcessPoolExecutor(max_workers=_parallel_worker_count(len(tasks)),
                                               initializer=_init_worker,
@@ -2301,8 +2291,12 @@ struct pmu_table_entry {
       _json_cache[(path, topic)] = events
 
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    ftw(arch_path, [], preprocess_one_file)
+    for parents in sorted(arch_model_files[arch]):
+      for filename, full_path in sorted(arch_model_files[arch][parents].items()):
+        try:
+          preprocess_one_file(parents, filename, full_path)
+        except Exception as e:
+          raise RuntimeError(f"Action failure for '{filename}' in {list(parents)}") from e
 
   assert _bcs is not None
   use_blocks = bool(_args.output_string_file) and _args.compress[0] != 'none'
@@ -2353,10 +2347,8 @@ struct pmu_table_entry {
 """)
     _args.output_file.write('const char *pmu_events__get_string(uint32_t offset);\n\n')
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    ftw(arch_path, [], process_one_file)
-    print_pending_events()
-    print_pending_metrics()
+    for parents in sorted(arch_model_files[arch]):
+      process_model_files(parents, arch_model_files[arch][parents])
 
   print_metricgroup_tables()
   print_mapping_table(archs)
-- 
2.56.1.987.g2ec0ab4260-goog

