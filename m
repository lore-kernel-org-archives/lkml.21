Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583100;
	b=jnW84KRnC0zRbSCnK2A+sw8XxyZrGXuLjy3Xcf2qejoNN5BK8m/ow7WHZMvIBjwIjTsT
	 zK7p0QThYsrfN2GclNxbF0l6bNMrOe+GNpQocbK1nxM7mlDhR2bQ/k+ZFKYSQ3AumYcKK
	 t7m5AYiccCp5p6XoNhLJ8LaTz0plisgAn0W97eKIkpFZpkOlOCep1gC65mzKy1+JmeJYH
	 YiF29iyhn9w6ClbVkbgMI9IWO2vk4sHgaC29y73jU553DT9TzITJzDUTVr7ciVyl+HEFj
	 vMD8QJV272s3CmBvCvs6bXB/hjxPc+5y4pv6fEECS5q8qqnxLvAfPg+YlO4RujELjmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SQJLmaymMKtbnTqFyCVLLLqIdgRcwwUpju2QAZmwr+8=;
	b=46GnivSA4n3ME6ua+EdOV+NU+Jq0hL3EGilTNyyKzxatDqmvGrGHwM53txWzN8le7Vc5
	 LhdMkI/TKslQ9B9WmFxC2o4UbG3/Tu4HOnA9r8TLPm29stqSZRyB9O6dxG94/CDr+DNQc
	 udX8liSvdAnB+//C1S3JQ0WXXELbR6HCA9cWjzuKwVMz3M01YveN0Z1GWr3C/S6plol7T
	 glMk4Tr9sLsyvF87u1+sSvnhdAZOMIM7u7+I6Lq1V9hxkWzBMeIiROLYv/3+mpPuwc2pA
	 vCz+2m5CNI3EENcIG/yi8kVcF2EQ79xSEVJEzqqLFOm/y7az+ait7w5OnKbxkv3dtnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bzsqVFZc;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE15606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE15606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bzsqVFZc
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5fad69bso2910026c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583099; x=1797187899; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQJLmaymMKtbnTqFyCVLLLqIdgRcwwUpju2QAZmwr+8=;
        b=bzsqVFZc0KK9/b0QwTR18wnRdSsW/xa1820HILchx8/ai+FJ0ggtXgIDri8u08jcD2
         4TNvrtqi37O/H+WM3rLa5n7cowEyfNzltanwwKpl+rqDNpyzNYV1r+ABdcPd2l/1aLgn
         cUZh5XwHmdSa+de49wRjkUHiqpbdj65I6GLbpHpbkFOJga+/wDdJrJzcHMhl8jEN/4sB
         2dscZV25zeXiqDWiCWxzHiBaWZkp397NlIOcCEgvz+UWjNVTtzEMcXqJGYULVKPLTsr7
         J/dcfKueQldOPhRVgVbCaOMML0ouuMj9c/C11JV0QjDAeX4bVSSNvTLFYbFjgBVGSN6Y
         NSSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583099; x=1797187899;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQJLmaymMKtbnTqFyCVLLLqIdgRcwwUpju2QAZmwr+8=;
        b=idqOLI/HahfTTKuoc7rsFwDw7lpPAl+iHpNThA7oFrdDOKYrGM2U6QuLys7Ouj8n05
         VGWlVJWOMSFIq3yUCL0OoCaUiQZPQYLgmMuJdBYvZGGESynNKZmBzo7iTt0qYiTWv3O4
         BnKHUpITxC9Ossp/9oSvgNA3pWvBxxKUlhRorX9jMD31zkrJIpqTKxMddg5Yrggu6gzK
         kOvq/by8TWPhN+nta50At+y2BRNPeZ0O7d/0hXQp+CcKNbiRctoPVGkvXqZcR4UT3ScE
         9sTAGX9JvEd33iWdvl3dAKN/83QdMbQWB+EWrOSN/pGdx70fBTuRxu2c0FeOYNwUqHBC
         8asw==
X-Forwarded-Encrypted: i=1; AL+hErHGq87fXwDjh+U0htFsCdyGOlJH1LFg+pPYlT6Mf1dGOLLgHrbuFAh2UcW3yhkphqjh9zzQipNy9YCOSCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/x1KhDmE0E9R6u+udQVDtHQjrRqL+KEiz+Lwh9KcZgO+Ipa/9V
	RNZ0mj+NYy6JsZNEeprKLIBP5nofh+nH10cShM3I4wbLhdNdreETGseKevwHY6cGsVvV4QEV14Z
	Ebd3vP2UvGA==
X-Received: from dlgp28-n1.prod.google.com ([2002:a05:7022:b15c:10b0:1b5:d4a9:9c68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f315:b0:1b5:b713:73c6
 with SMTP id a92af1059eb24-1b5d70d7649mr6965357c88.17.1796583098741; Sun, 06
 Dec 2026 10:51:38 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:16 -0800
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206185123.4143797-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206185123.4143797-3-irogers@google.com>
Subject: [PATCH v2 2/9] perf pmu-events: Ignore backup and non-event JSON
 files in metric.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

LoadEvents() in metric.py scans model directories and their parent
architecture tree for any filename ending in ".json". Editor lockfiles
and backup files ending in ".json", such as Emacs dangling symlinks
(".#cache.json"), hidden files (".cache.json"), multi-dot backups
("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
can crash LoadEvents() with FileNotFoundError or pollute the loaded
event set. Likewise, metricgroups.json files contain JSON objects
rather than event arrays, and leftover generated files
(extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
define raw PMU events.

Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
with _iter_event_dicts() to filter filenames, check os.path.isfile()
before opening, verify parsed JSON is a list of dicts before reading
event keys, and prune dotted/hidden subdirectories during os.walk().

Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
 1 file changed, 74 insertions(+), 31 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index f5d81eccd5c3..2d8d1b9dbf41 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -6,13 +6,70 @@ import json
 import os
 import re
 from enum import Enum
-from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
+from typing import Any, Dict, Iterator, List, Optional, Sequence, Set, Tuple, Union
 
 all_pmus: Set[str] = set()
 all_events: Set[str] = set()
 experimental_events: Set[str] = set()
 all_events_all_models: Set[str] = set()
 
+# Generated JSON filenames written into the output tree rather than checked in.
+GENERATED_JSON_NAMES = frozenset({
+    'legacy-cache.json',
+    'extra-metrics.json',
+    'extra-metricgroups.json',
+})
+
+# Backup files created by git mergetool end in .json and would otherwise look
+# like valid topic tables.
+_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
+
+
+def IsValidDirName(name: str) -> bool:
+  """Return True if a directory under arch/ should be traversed."""
+  return '.' not in name
+
+
+def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
+  """Return True if filename looks like a PMU event/metric JSON table.
+
+  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
+  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
+  and optionally generated filenames when scanning checked-in sources.
+  """
+  if name.startswith('.') or not name.endswith('.json'):
+    return False
+  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
+    return False
+  if skip_generated and name in GENERATED_JSON_NAMES:
+    return False
+  return True
+
+
+def _is_valid_event_json(filename: str) -> bool:
+  """Return True if filename is a checked-in PMU event JSON table."""
+  return (IsValidJsonFilename(filename, skip_generated=True) and
+          not filename.endswith('metricgroups.json'))
+
+
+def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[str, Any]]:
+  """Yield event dicts from a valid checked-in event JSON file."""
+  path = os.path.join(directory, filename)
+  if not (_is_valid_event_json(filename) and os.path.isfile(path)):
+    return
+  try:
+    with open(path, encoding="utf-8") as f:
+      data = json.load(f)
+  except json.decoder.JSONDecodeError:
+    # Ignore partially written JSON files if present.
+    return
+  if not isinstance(data, list):
+    return
+  for x in data:
+    if isinstance(x, dict):
+      yield x
+
+
 def LoadEvents(directory: str) -> None:
   """Populate a global set of all known events for the purpose of validating Event names"""
   global all_events
@@ -25,38 +82,24 @@ def LoadEvents(directory: str) -> None:
       "instructions",
   }
   for file in os.listdir(os.fsencode(directory)):
-    filename = os.fsdecode(file)
-    if filename.endswith(".json"):
-      try:
-        with open(f"{directory}/{filename}", encoding="utf-8") as f:
-          for x in json.load(f):
-            if "Unit" in x:
-              all_pmus.add(x["Unit"])
-            if "EventName" in x:
-              all_events.add(x["EventName"])
-              if "Experimental" in x and x["Experimental"] == "1":
-                experimental_events.add(x["EventName"])
-            elif "ArchStdEvent" in x:
-              all_events.add(x["ArchStdEvent"])
-      except json.decoder.JSONDecodeError:
-        # The generated directory may be the same as the input, which
-        # causes partial json files. Ignore errors.
-        pass
+    for x in _iter_event_dicts(directory, os.fsdecode(file)):
+      if "Unit" in x:
+        all_pmus.add(x["Unit"])
+      if "EventName" in x:
+        all_events.add(x["EventName"])
+        if "Experimental" in x and x["Experimental"] == "1":
+          experimental_events.add(x["EventName"])
+      elif "ArchStdEvent" in x:
+        all_events.add(x["ArchStdEvent"])
   all_events_all_models = all_events.copy()
-  for root, _, files in os.walk(directory + ".."):
+  for root, dirs, files in os.walk(directory + ".."):
+    dirs[:] = [d for d in dirs if IsValidDirName(d)]
     for filename in files:
-      if filename.endswith(".json"):
-        try:
-          with open(f"{root}/{filename}", encoding="utf-8") as f:
-            for x in json.load(f):
-              if "EventName" in x:
-                all_events_all_models.add(x["EventName"])
-              elif "ArchStdEvent" in x:
-                all_events_all_models.add(x["ArchStdEvent"])
-        except json.decoder.JSONDecodeError:
-          # The generated directory may be the same as the input, which
-          # causes partial json files. Ignore errors.
-          pass
+      for x in _iter_event_dicts(root, filename):
+        if "EventName" in x:
+          all_events_all_models.add(x["EventName"])
+        elif "ArchStdEvent" in x:
+          all_events_all_models.add(x["ArchStdEvent"])
 
 
 def CheckPmu(name: str) -> bool:
-- 
2.56.1.915.g69d5ec7298-goog

