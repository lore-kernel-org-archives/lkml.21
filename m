Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660174;
	b=WSQdMbcgOEfRnBjqwuKt5BJt8Aha6WdZdzRC5a/qUlSLO1D2CF9PeeShhuCHKI7JjSXl
	 uU26OZiG3niJVSXR3u6ITlUXNhtiGB9ZoK16EJnwNKFfq4DOhr3NQ+g4oCrCQLKTy62xp
	 4w3aVJFEhqP1MnGdeyP0Lp/AuR3JJuLZa+ZvTAfEWmlCHgXF8VM3V82Zr08uHGjUPU6St
	 7NP8XGb/8/4cDcyxQGD8maQlo2XiM1foDdXcz4JtT3CjCuLr5EBh3zx1hUpxCn+cnIcmd
	 NloPgwCCvRtMZNjO5Gklt0aYOAi0aAr3dVUBVVMUQFmL6mIEFqz3Uha12AcchpCQLvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q6DdRA0GB1vAgzbzvDWiFtx3ja72HrscWXI9DCtkOWU=;
	b=Q9HB8E0OcjZIj0fCXZqlBWPrtAEVQ8UYa/yT4AbMHlI4Qzvsh12gto+wywZVVt/gTLWr
	 NgIzMcshP0PE3FgjqXjkd3rlHum6sAcAufNKChG8UVPgkpG0kcKXdDdc9Et4G/CsbSEJI
	 nT28ioMc8c/ycCfTzipvPI31ocFC4wTGrcI2DnfIeF1uypyeOMnppDXuUzQFwa3c65QR4
	 ves4BDkR1Jb+/9JeSkhJ2vPVRXe8nxsI0E12kQxik8S276fIvE3Dg8LL8mErVDdpE1PeI
	 MclpF2GjMHCTKLRWfAUAhcwA7uD83qf5iVlppbp1NmuyZX99z51+CmzbnmcRkb0rFQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMfsZbxN;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4D3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMfsZbxN
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso3581933d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660173; x=1797264973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6DdRA0GB1vAgzbzvDWiFtx3ja72HrscWXI9DCtkOWU=;
        b=jMfsZbxNIWL6OVlhhrkDMV/iSUUt8zsAvYfu73O347TwHoru5KWe0u8an/osM/HwcC
         Gry+uk0PwmqpQJsUoeccSAI0RxjxnG5bmCSiF8+HdTchMUHTo19vd70UBp86s40k1Q1D
         pim160nA/48FF1IVRvGGs7NOeuSbQ2CMW0lIqlx7xT+8qnrIzMYINaCh3CKYI17wnF+e
         MOYJl25db567jcRfLmlLoMZFKpFi1c9Dpc9+ZPIaWfRJNnjUM4LSILDTf2c5hcPnjjVM
         FMgUjV/scfia9Khi8DFSimgakr+spN0NufvpEXjXJCx0WXjZ4rK26Qh9IyTjNryawgUq
         mmrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660173; x=1797264973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q6DdRA0GB1vAgzbzvDWiFtx3ja72HrscWXI9DCtkOWU=;
        b=SRo/d3gO6xm4Oxq9G9EWKzMwLajLPDrsGHeJCQs4uB0Igga84zvgbRbWiA1kKTWmj3
         +MNKl0Wo5+QnIDaTQBFvrWFuB4i5y/guMCfNWfv9WoWDp7aq4qG/pLKfbzjy/Us/b/Jj
         LJTlFor97+cHpIzedHopfEbOZX9Vtvam+n2n9vAUCDJK9H+fVoegudFiDpu/bamJn3Jn
         69nPu9VfxDcC4Ecf6+PEiMotDwupmH7AIH227Q76ZpWyrFc1950AbTIlMqOyy0TTApWv
         1GScgLb5RGutpxTBdYC2mhW7IEGvAWPVXBwes/4icwR3MpoOGItfdzBHqZ14SkHn3kpq
         +zkA==
X-Forwarded-Encrypted: i=1; AL+hErH8OJIBBI6ofi/b22JJikuaehruKVZhXWq5QdGlRa4vBnC8+qOBaOPVPdglgUaTigxN8tlqI16983S6tBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9NNvfvkagQoEJllv2bHoohccHEF9TkVe5iKhaoW5183YXGd97
	CYMwV+F0r+eOYQQ3S0b/t3wT7b2hdamJB5wlPPuyxMHqIA2d4dZlFrSP
X-Gm-Gg: AZFdTZfTKaoD3WwD94AsNEXTlVnqfO5zkfruGfghC4wmMwEEy2gExJ8vbN+09SS6Bqb
	ew0M0BX8XTolzkaBxMvk5GNqjpapg+TIyChw+5W2TMewKpRq7Vo5ROOdwVa6XPWUAIB0qLk/W7o
	5UeD8HIp+nWEcVM7oiknQYnEFhBOeS2GZRM2q2Ebv79LU5ELWFCihld2aHB3nOK3S+UnxE1VCom
	EaHQFTsbbQHkb/CQG6pDp4mXmZREOyzRLd1tEsrNOjkCfTGawDRHWvpKNLyNlqaCJbyOlvb0Pb1
	Va70A3+7etKatWhZsFvFP/q4+CN/4z0sZxdVQFPfbyyfHv+wgXbHXp+iP5RqWo1v0vnoURs+cIT
	kDgg1pK3805s1JJqj7W5jm9cb4ZhNAexYOFQCq7uE+Sm9+MzmXz/wBxzX5IdKYbHzrUkKjaQ1uX
	1WT6P0T8eniFY8Lk4eCEszJMNZe4OJZSR+J6fvgAShcc83azQIYbK9nbvV19YNn5NxuK1R8ufHY
	LCI+jSBttmIfROFWgl1rlzwJrG9BPiJBL0z93uw++2D6RJRdZKtlQCt/k93NoDA7ZoITTFXe6J9
	/W/ac7korWPjYOOjtsL7voyZjafhNRfqGcuqxoS8SJxDAJEx9hGxpI3O+NEf9vLGLfFz+4HRfNC
	TJHfAQTKgxFgytD9EZdDK3HF0UA3/yyMgjK3zqS1eptQ=
X-Received: by 2002:a05:690c:61ca:b0:8b4:cff9:9547 with SMTP id 00721157ae682-8b660dffaa9mr37946667b3.103.1796660173123;
        Mon, 07 Dec 2026 08:16:13 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:12 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 4/4] perf python: Compress the traces of the perfetto script
Date: Mon,  7 Dec 2026 16:16:01 +0000
Message-ID: <20261207161601.1483420-5-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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
supports.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perfetto.py             | 64 ++++++++++++++++++++---
 tools/perf/tests/shell/script_perfetto.sh | 58 ++++++++++++++------
 2 files changed, 99 insertions(+), 23 deletions(-)

diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
index 1fae760ed281..e231e755fabc 100755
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
 import sys
 import time
@@ -24,10 +30,26 @@ import webbrowser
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
@@ -389,7 +411,7 @@ class Sequence:
 class PerfettoWriter:
     """Writes perf samples to a Perfetto trace file."""
 
-    def __init__(self, out: BinaryIO) -> None:
+    def __init__(self, out: io.BufferedIOBase) -> None:
         self.out = out
         self.session: Optional[perf.session] = None
         self.sequences: Dict[str, Sequence] = {}
@@ -524,9 +546,22 @@ class PerfettoWriter:
                            varint_field(TracePacketField.TIMESTAMP_CLOCK_ID, clock))
 
 
-def convert(input_path: str, output_path: str) -> PerfettoWriter:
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
+def convert(input_path: str, output_path: str, compression: str) -> PerfettoWriter:
     """Converts a perf.data file to a Perfetto trace file."""
-    with open(output_path, 'wb') as out:
+    with open(output_path, 'wb') as raw, open_output(raw, compression) as out:
         writer = PerfettoWriter(out)
         session = perf.session(perf.data(input_path), sample=writer.process_sample)
         writer.session = session
@@ -594,16 +629,31 @@ def main() -> int:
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
     try:
-        writer = convert(args.input, args.output)
+        writer = convert(args.input, args.output, compression)
     except (OSError, TypeError, ValueError) as err:
         # The perf module reports events it cannot handle as TypeError or
         # ValueError. Do not leave a truncated trace behind.
diff --git a/tools/perf/tests/shell/script_perfetto.sh b/tools/perf/tests/shell/script_perfetto.sh
index 87797b377922..503563d77982 100755
--- a/tools/perf/tests/shell/script_perfetto.sh
+++ b/tools/perf/tests/shell/script_perfetto.sh
@@ -47,25 +47,51 @@ if ! perf record -o "${perfdata}" -e cpu-clock -g -- perf test -w noploop > /dev
 fi
 nr_samples=$(perf script -i "${perfdata}" -F tid | wc -l)
 
-echo "Converting ${nr_samples} samples"
-if ! output=$("${PYTHON}" "${script}" --no-open -i "${perfdata}" -o "${trace}"); then
-  echo "perf script perfetto test [Failed: conversion]"
-  exit 1
-fi
-echo "${output}"
+# Writes a trace of any compression the script supports, decompressed, to stdout.
+decompress() {
+  "${PYTHON}" - "$1" <<'PYEOF'
+import gzip, importlib, sys
+data = open(sys.argv[1], 'rb').read()
+if data[:2] == b'\x1f\x8b':
+    data = gzip.decompress(data)
+elif data[:4] == b'\x28\xb5\x2f\xfd':
+    data = importlib.import_module('compression.zstd').decompress(data)
+sys.stdout.buffer.write(data)
+PYEOF
+}
 
-if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
-  echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
-  exit 1
-fi
+test_compression() {
+  local compression=$1
 
-# Interned strings are stored as is in the trace, so the source of the samples,
-# the event and the symbol of the workload must all be in there.
-for expected in linux.perf cpu-clock noploop; do
-  if ! grep -q "${expected}" "${trace}"; then
-    echo "perf script perfetto test [Failed: no ${expected} in trace]"
-    exit 1
+  echo "Converting ${nr_samples} samples with ${compression} compression"
+  if ! output=$("${PYTHON}" "${script}" --no-open --compression "${compression}" \
+                -i "${perfdata}" -o "${trace}"); then
+    echo "perf script perfetto test [Failed: ${compression} conversion]"
+    return 1
   fi
+  echo "${output}"
+
+  if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
+    echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
+    return 1
+  fi
+
+  # Interned strings are stored as is in the trace, so the source of the
+  # samples, the event and the symbol of the workload must all be in there.
+  for expected in linux.perf cpu-clock noploop; do
+    if ! decompress "${trace}" | grep -qa "${expected}"; then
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

