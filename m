Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396406;
	b=2LTYqvYr0vTks17Rli83ExEr90LTZk7FT2ZTdQtbepcs9d+0s3t3cswCmcKr3snfsKFK
	 uH3KHbza71iKDjUxjpLnbCah+mCKXvQ6OLnjht8qwLYSxwm4H+UyxXoz9LFCrMcAOECsD
	 vnLdRcGeZyk1QSZTM9Q3CESk9qoid+6+vSfv9mpIsbMjO3m+OSOMX0cZgrUq1o4U3SSbF
	 BMJNpLuF8CRzl5ytfXbJlgHSQqrR2P2YfsWtYOTAw2sv4Lrn5nVtCRtfAI87ha5sYy0EH
	 5oe7dJ40W4bAKfeQDvA1FFnPGDe6a3I8qFfNjCQR92zv7MkiH/7SlPhf6XY9H3qLQ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H4pf2EQKBMoD1HrfIm7rSEQ4cmeIHYaJ0CqBjo1Z6Kk=;
	b=DnCR+cADiEV483u2aA0ABqroVGCAsVYyLBno9DP6k7f0/GGEpfY0O61MCpKHXr5qEhsM
	 81+EezqtHhFvxEmtKY/mTmnvnNrLts2AvQmiooWptYcX6bkr1g1uOt95hs99H14ml2ZmD
	 vO9le108xp1NqUolonX3WXKi4Vr5aNZMDXL4283FFHpS6A1mM2CYkdNJFnlMDxVYI6DvE
	 0NTl7y+ko6tXvQeesZNXSAeg81K0p4Q8jq+VA3HKgADW8CavpWinL2exn6HKsiHgWsnjf
	 Pf8QW6lkIhEV8gjs8o5b6dQH2z5hEztFXfmdX52oIiVLCpclR0834OkDEtlnskACwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZD7EzLe;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF261606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF261606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZD7EzLe
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b502b9b702so15713077b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396405; x=1798001205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4pf2EQKBMoD1HrfIm7rSEQ4cmeIHYaJ0CqBjo1Z6Kk=;
        b=CZD7EzLeUnAw5jg4yHwIqocCjqK5rHWw5vhIQ9duvzeoDUFt4qA0vLt1OYBZg4w8M0
         kBQM7waE3SEOMolewhdoThdzckAHo7mS68Jgb/d/A6G69rPoqU5E02oyf7z6h/ndVNYP
         yaebIxtbBn/gtSAevhZTvp2JoJhlTrKtosVP+kTyNa0iNqdPV2W51/4TnN4ZJxIYQ4gz
         6yjuKmwFXe02MY9o93gckB6sPbjvwNqR8nKl+UzLbz0SpHOwY+QsvMsCmjuSLd1g1/0V
         y2sTxva6ZLWJuB2TaBoEUwccIN7Rg5Ub0D0vsmJznPU2YY7pi/yK3KpxRbgF8Z+UVUAI
         SLhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396405; x=1798001205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4pf2EQKBMoD1HrfIm7rSEQ4cmeIHYaJ0CqBjo1Z6Kk=;
        b=nSbRXNAu3/5CZrM99nz9/sX2D9o9iaY9H9umtW0zPxb0dXozz+End2c/qhLnyfSyPe
         01MQUxoqvNisy3Mb5wd0rYrMZR3zTLRArkWRnIqoAPdfB3K/RagOlEhtSy9wE+JmIsQ6
         cdrxLtvgiijBiC8CKYXAI3Y7NVGpfK/6LY4xq7mY7vqXzjHanRPh5sIzN30B/rKDmA2i
         HWzWeIP0Fhh2Reze1vjJz04Da0JfOj48L8MGVDcAzIz2fZiEVgeaJaetoL6w/IHQv018
         9xZhk3G0FkYwXqC9qeO53xUIBLpzdlHdCDcFhguC4tRExixbjlX+fKcnkuXpo6Ho/GZw
         o3hA==
X-Forwarded-Encrypted: i=1; AL+hErGxWnoXJqax3pxpvGDBbGWD/eKOdHb6PbNk9ygLF0qZb+4kFSUN0twIvoIliT7bSDpgpHh7zDARQv9fJJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uERnm03ZdqwYuwVSuMovzYtW0O9HmUktDX9ImV4lgoX2SyMLZHg
	9t/vIdRR3cIfRe+8uG/GQmcemQfEMPNCmTao/1joKEmWPcwUIDxjWCuK
X-Gm-Gg: AZFdTZeSd4OvAfl8rq6I1JSrUyNQqWUePYv/kxwZ8qYz4UYRfCXgbKlv2/qu1rNs8uk
	aTQ8snOLmDyoEOLz2fx4Hfh1pyhQ3Yno0YTs0ijx8TiT2pwTy5VNosDJutgxm7X18asRktCDm6F
	RqXJkkor02oFJqnlA9l8Jf0Hc23g95D7hfzKq3kOC5qFZbKTOE6VHBc1ES6GQQ+rJxSYesJ4zzG
	YZU2NUbzYbcCuAkFTolOAkFKPZEY0M5xziQEoUCAQVISxqjbu9rVIdJudfZ5BuCwqegClBly0CK
	x/pqVc9trmrig2kkMUCpA4X/eTQf0VFBBLXqjFEUWeO92VWfF0eh2On1kbO0tzZBRMv1PkxuFKj
	KgvwmUjIxWnyuX1MP5bNqRM+dULQRLfnhsbrUQk3ADvBJ6sq0FBGdulT/N3+RaFVh92Cj960osc
	J54XhlzGXxAnJefA1GEoLyTEH2drbWd/z5GE/UglxCFRfVlm54jdPRpaSG6WweUd+jaHA7lk+hj
	z1iK6OC7xoYinVAqgFXphuknVdWrMB6JvDE2q2e35OJW3hVm8v+rwxdPjg5lHbp27mlhod3KOOz
	z2reSG8bK0rbQeMklcQgN8/H7adyJFZ76mdjJvVhevl9aV1Hh9cJM4u3fvC8QaYd3qTyjwRIesP
	rQgDcM+3ihekwsykws+9Kc/TvEh2rGqOGznL0XKCFxH5U4jepVtVOq80GQ5FvLt7yeKu0KGHIOy
	NZ0NP0Tuskyg==
X-Received: by 2002:a05:690e:1c1a:b0:67c:1ebe:385e with SMTP id 956f58d0204a3-680a3df1424mr423855d50.7.1797396404297;
        Tue, 15 Dec 2026 20:46:44 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:43 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v3 4/4] perf python: Compress the traces of the perfetto script
Date: Wed, 16 Dec 2026 04:46:32 +0000
Message-ID: <20261216044632.519985-5-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Perfetto reads zstd and gzip traces directly, so compress the output by
default. Add a -c/--compression option:
 - auto (default): zstd if Python has compression.zstd (3.14+), else
   gzip, so only the standard library is needed
 - zstd: level 9
 - gzip: level 6, with no time or file name in the header so the output
   is reproducible
 - none

Without -o, the output file gets a matching extension: perf.pftrace.zst,
perf.pftrace.gz or perf.pftrace.

For 4496 samples of a two-thread workload, the trace is 127KB
uncompressed, 37KB with gzip and 30KB with zstd. Compressing takes a few
milliseconds.

The shell test now checks every compression the Python running it
supports, and that the trace has the compression asked for.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perfetto.py             | 68 ++++++++++++++++++--
 tools/perf/tests/shell/script_perfetto.sh | 78 ++++++++++++++++++-----
 2 files changed, 122 insertions(+), 24 deletions(-)

diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
index a955213b6f16..12ef67db8e12 100755
--- a/tools/perf/python/perfetto.py
+++ b/tools/perf/python/perfetto.py
@@ -10,12 +10,18 @@ The protobuf wire format is simple enough that the few messages needed are
 encoded by hand below, which avoids a dependency on the protobuf package and
 generated bindings. The field numbers in this file are taken from the .proto
 files under protos/perfetto/trace/ in the Perfetto repository and are stable.
+
+Perfetto reads zstd and gzip compressed traces natively, so the trace is
+compressed with whichever the Python standard library has (zstd since 3.14).
 """
 from __future__ import annotations
 
 import argparse
+import gzip
 import http
 import http.server
+import importlib
+import io
 import os
 import shutil
 import sys
@@ -27,10 +33,26 @@ import webbrowser
 from collections.abc import Hashable
 from dataclasses import dataclass, field
 from enum import IntEnum
-from typing import BinaryIO, Dict, Optional, Tuple
+from types import ModuleType
+from typing import Dict, Optional, Tuple
 
 import perf
 
+# zstd in the standard library, available since Python 3.14. Imported by name so
+# that the script also type checks with older versions.
+try:
+    ZSTD: Optional[ModuleType] = importlib.import_module('compression.zstd')
+except ImportError:
+    ZSTD = None
+
+# Levels that compress traces close to the maximum at a fraction of its cost.
+ZSTD_LEVEL = 9
+GZIP_LEVEL = 6
+
+# The default trace file name, extended with the compression's file extension.
+DEFAULT_OUTPUT = 'perf.pftrace'
+COMPRESSION_EXTENSIONS = {'zstd': '.zst', 'gzip': '.gz', 'none': ''}
+
 # The only port that the Content Security Policy of ui.perfetto.dev allows
 # fetching traces from.
 UI_FETCH_PORT = 9001
@@ -392,7 +414,7 @@ class Sequence:
 class PerfettoWriter:
     """Writes perf samples to a Perfetto trace file."""
 
-    def __init__(self, out: BinaryIO) -> None:
+    def __init__(self, out: io.BufferedIOBase) -> None:
         self.out = out
         self.session: Optional[perf.session] = None
         self.sequences: Dict[str, Sequence] = {}
@@ -527,10 +549,24 @@ class PerfettoWriter:
                            varint_field(TracePacketField.TIMESTAMP_CLOCK_ID, clock))
 
 
-def convert(input_path: str, out: BinaryIO) -> Tuple[int, int]:
-    """Converts a perf.data file to a Perfetto trace written to out.
+def open_output(raw: io.BufferedIOBase, compression: str) -> io.BufferedIOBase:
+    """Returns a file that compresses what is written to it into raw."""
+    if compression == 'zstd':
+        assert ZSTD is not None
+        out: io.BufferedIOBase = ZSTD.ZstdFile(raw, mode='wb', level=ZSTD_LEVEL)
+        return out
+    if compression == 'gzip':
+        # No file name or time in the header, so the output is reproducible.
+        return gzip.GzipFile(filename='', mode='wb', fileobj=raw,
+                             compresslevel=GZIP_LEVEL, mtime=0)
+    return raw
+
+
+def convert(input_path: str, raw: io.BufferedIOBase, compression: str) -> Tuple[int, int]:
+    """Converts a perf.data file to a Perfetto trace written to raw.
 
     Returns the number of samples written and the number skipped."""
+    out = open_output(raw, compression)
     writer = PerfettoWriter(out)
     session = perf.session(perf.data(input_path), sample=writer.process_sample)
     writer.session = session
@@ -540,6 +576,9 @@ def convert(input_path: str, out: BinaryIO) -> Tuple[int, int]:
     finally:
         # Break the reference cycle through the bound method callback.
         writer.session = None
+        if out is not raw:
+            # Flushes the compressor, without closing raw.
+            out.close()
     return writer.nr_samples, writer.nr_skipped
 
 
@@ -599,19 +638,34 @@ def main() -> int:
         description='Convert perf.data to a Perfetto trace and open it in the Perfetto UI')
     parser.add_argument('-i', '--input', default='perf.data',
                         help='perf.data file to read (default: perf.data)')
-    parser.add_argument('-o', '--output', default='perf.pftrace',
-                        help='Perfetto trace file to write (default: perf.pftrace)')
+    parser.add_argument('-o', '--output',
+                        help=f'Perfetto trace file to write (default: {DEFAULT_OUTPUT} '
+                        'with the extension of the compression)')
+    parser.add_argument('-c', '--compression', default='auto',
+                        choices=['auto', *COMPRESSION_EXTENSIONS],
+                        help='compression of the trace; auto is zstd if Python has it '
+                        '(3.14 or later), else gzip (default: auto)')
     parser.add_argument('-n', '--no-open', action='store_true',
                         help='only write the trace, do not open it in the Perfetto UI')
     parser.add_argument('--origin', default='https://ui.perfetto.dev',
                         help='Perfetto UI to open the trace in (default: https://ui.perfetto.dev)')
     args = parser.parse_args()
 
+    compression = args.compression
+    if compression == 'auto':
+        compression = 'zstd' if ZSTD is not None else 'gzip'
+    elif compression == 'zstd' and ZSTD is None:
+        print('zstd compression needs Python 3.14 or later, use --compression gzip',
+              file=sys.stderr)
+        return 1
+    if args.output is None:
+        args.output = DEFAULT_OUTPUT + COMPRESSION_EXTENSIONS[compression]
+
     # Convert to a temporary file, so that the output is only written once the
     # conversion has succeeded.
     with tempfile.TemporaryFile() as tmp:
         try:
-            nr_samples, nr_skipped = convert(args.input, tmp)
+            nr_samples, nr_skipped = convert(args.input, tmp, compression)
         except (OSError, TypeError, ValueError) as err:
             # The perf module reports events it cannot handle as TypeError or ValueError.
             print(f'Failed to convert {args.input}: {err}', file=sys.stderr)
diff --git a/tools/perf/tests/shell/script_perfetto.sh b/tools/perf/tests/shell/script_perfetto.sh
index 87797b377922..6589bf539035 100755
--- a/tools/perf/tests/shell/script_perfetto.sh
+++ b/tools/perf/tests/shell/script_perfetto.sh
@@ -22,9 +22,10 @@ fi
 
 perfdata=$(mktemp /tmp/__perf_test_script_perfetto.perf.data.XXXXX)
 trace=$(mktemp /tmp/__perf_test_script_perfetto.pftrace.XXXXX)
+decompressed=$(mktemp /tmp/__perf_test_script_perfetto.decompressed.XXXXX)
 
 cleanup() {
-  rm -f "${perfdata}" "${trace}"
+  rm -f "${perfdata}" "${trace}" "${decompressed}"
   trap - EXIT TERM INT
 }
 
@@ -47,25 +48,68 @@ if ! perf record -o "${perfdata}" -e cpu-clock -g -- perf test -w noploop > /dev
 fi
 nr_samples=$(perf script -i "${perfdata}" -F tid | wc -l)
 
-echo "Converting ${nr_samples} samples"
-if ! output=$("${PYTHON}" "${script}" --no-open -i "${perfdata}" -o "${trace}"); then
-  echo "perf script perfetto test [Failed: conversion]"
-  exit 1
-fi
-echo "${output}"
+# Checks that trace $1 has compression $2 and writes it decompressed to $3.
+decompress() {
+  "${PYTHON}" - "$@" <<'PYEOF'
+import gzip, importlib, sys
+path, compression, out = sys.argv[1:]
+try:
+    zstd = importlib.import_module('compression.zstd')
+except ImportError:
+    zstd = None
+if compression == 'auto':
+    compression = 'zstd' if zstd else 'gzip'
+gzip_magic, zstd_magic = b'\x1f\x8b', b'\x28\xb5\x2f\xfd'
+with open(path, 'rb') as f:
+    data = f.read()
+if compression == 'gzip' and data.startswith(gzip_magic):
+    data = gzip.decompress(data)
+elif compression == 'zstd' and zstd and data.startswith(zstd_magic):
+    data = zstd.decompress(data)
+elif compression != 'none' or data.startswith((gzip_magic, zstd_magic)):
+    sys.exit(f'{path} does not have {compression} compression')
+with open(out, 'wb') as f:
+    f.write(data)
+PYEOF
+}
 
-if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
-  echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
-  exit 1
-fi
+test_compression() {
+  local compression=$1
+
+  echo "Converting ${nr_samples} samples with ${compression} compression"
+  if ! output=$("${PYTHON}" "${script}" --no-open --compression "${compression}" \
+                -i "${perfdata}" -o "${trace}"); then
+    echo "perf script perfetto test [Failed: ${compression} conversion]"
+    return 1
+  fi
+  echo "${output}"
 
-# Interned strings are stored as is in the trace, so the source of the samples,
-# the event and the symbol of the workload must all be in there.
-for expected in linux.perf cpu-clock noploop; do
-  if ! grep -q "${expected}" "${trace}"; then
-    echo "perf script perfetto test [Failed: no ${expected} in trace]"
-    exit 1
+  if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
+    echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
+    return 1
   fi
+
+  if ! decompress "${trace}" "${compression}" "${decompressed}"; then
+    echo "perf script perfetto test [Failed: ${compression} trace]"
+    return 1
+  fi
+
+  # Interned strings are stored as is in the trace, so the source of the
+  # samples, the event and the symbol of the workload must all be in there.
+  for expected in linux.perf cpu-clock noploop; do
+    if ! grep -qa "${expected}" "${decompressed}"; then
+      echo "perf script perfetto test [Failed: no ${expected} in ${compression} trace]"
+      return 1
+    fi
+  done
+}
+
+compressions="none gzip auto"
+if "${PYTHON}" -c "import compression.zstd" 2> /dev/null; then
+  compressions="${compressions} zstd"
+fi
+for compression in ${compressions}; do
+  test_compression "${compression}" || exit 1
 done
 
 echo "perf script perfetto test [Success]"
-- 
2.56.1

