Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919996;
	b=EmFCLm6VbhMi0OIt//imdwfBwBh1bEvvZ8jaBdFyh5XuSTQfrwAvME1iiO+vcN0I3QH8
	 M/fI9PYOJJWrj+rP6h7ByOajuskfq2tV7DbCcpmXehig3VBSfNzjJUYq1re0tWWk/e1fB
	 Ogm7ai5Uu6SQx+77DqX9mC3jTlNNnNlbGFQMeoiYdiAZ9vYRZBVoldKkO11vwmlGOwdyH
	 +yD0Lcn+X7FcqInAKJiO8IV9y7vX9dtc4t+m0HlcZbfhzr8WPVzoGnjYO9268IBYZKUAh
	 yFpB6lzS1CkG9LguedDdneyb9S1q7yc2VUjQnverHQ1YH73PmhdmzzyqrI0tgmFWV4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/t6sAyhXV+Vqw5vC1GWv+bWZLMMBHZOuQkI2oHK1Vto=;
	b=zp1DvQBav32lhg53B9/9heFvs9hrP7LxGEmOXe2Xu/hbt/3oMIWsf8u/Ym9lUUgufo9S
	 UbmwCj3RsmE1yRSCuz2P0hc5RoRbXYsF3YnpyJDB/M0P2yrpsk73G56wk1Jk/DPN2Srxk
	 7vyzz5ZwRo5/5omDIYeLr96u2Betzb+ycEpEcrwh6Ty8xedVF85gofBJjEVRYvzyMi82m
	 R6PYaVDzuxE9GiKgUU3SKbXo9x27vjGJHTFw/AhqRzwve2saUFm5JfiS723GeJDrFeNWM
	 3wk0dfgu9tSTvI+Zj8hJAEHNobeak/Fzj/Zst/P0ry4sEWGVhnigjBw15Qgti8oSW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LO+xwlk3;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70720606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70720606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LO+xwlk3
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491846221ffso2187958f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919994; x=1797524794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/t6sAyhXV+Vqw5vC1GWv+bWZLMMBHZOuQkI2oHK1Vto=;
        b=LO+xwlk3ppsziSkYn3aTTMnnGRUpW/vnGGE7ICMyJ5CbDXd0YSKztFQdTBUzogvrta
         P5bwgCvRX6ojD7eHFh3dab2ZyiBdDiIz/I+/VHTwnNBcgoMUVRa2gMEv8ld4z4uPzBzI
         XdG6vEXxjHO+57g82SEp5gWl+3Xq5THaiokjzzkUQsnKDtxiiyQekkleJwNRwMEUF52/
         IqJFCAuwLM2e0qXeXxY87DPu7b3azd+pq223ovoVpnXmbI7ylRv4kNv9TfyHSj/VjAQO
         y8oayqSKoJtUjYQuF1G1z9352KckDTIe4dSSxqU4yxRJLzGlaZXhcaCLcUEcMynB9HKS
         XNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919994; x=1797524794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/t6sAyhXV+Vqw5vC1GWv+bWZLMMBHZOuQkI2oHK1Vto=;
        b=Sby2VvItyW70ZRM3WZo/JVsMnPNgukOZX7kgwQmc8lqHctBtVzFDs5CcAsuPtsIXLt
         vPbFwbZjEtjSanWkvRUerWn5fzB1rCZEoF8xbnvk8skLJRnPDp67mmD46DW2EfTtL2vS
         wgUPX600r4d4phOOk014DaM75EmBz2JzHHbLNeCYU+qdlZwkbsxknMPUuJOjskPFB09j
         wlYV32JRnisx0XWrLkkXDJqL3GI3OW/xGJY/P6QyjhC3dLsxq6mIfikzoVzdSk8e3rdq
         PYrEG3fbJujw2zTfHxJgrymQuxMx0vL05gY3ncnfd0o6X3Y7rrRHenMmDleDLGbgTB6j
         TY9g==
X-Forwarded-Encrypted: i=1; AL+hErH0UeIQSCzdYAuwU8T/JwvdIgB4xZ87CjAaTvo1r62WBV0epO05wI3c4NnrCTbT5qi3wjkvmfkRcVWoqK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl+pwa5uvMPzvW57cjRzfdVIr4NDIoZLivhf7kjTZfnbvneC7u
	Hg/HxxPZ/Srg9DRvyxaUsamrQTdzu70+agjs7knIr+Q407VWe76iO3+pjfLDJ89mhD0=
X-Gm-Gg: AZFdTZcubLaLA1G8qFb9bFvzRBUoou4clrB/vFPJMC+UxMb8UsZ38g/qUybpkQWTDM2
	Ys3KLRHk9tJr6KH/Kk2e0O05Z7hwL6RKgaH3rAMOrR0J2cz9PJq0huod74XNauThFSCVY18y58a
	BGxmysKuZcpPEED1/23PNZTVYzble2nb0Y8N9Rvt+VS+rpJMTqglvJb41d9E68gSbfrzdeS5I1A
	cAKTBnjzXPk8EM1fe1ixcfOeZhBCaXs/UeUCu/1SJwIIK/7gQQojsCVtkK/GiCdcE63YNikxR7K
	XOaHEF2O39Q+0ieC1izQ5DTxkwcIp2JsuGjbf5pWmU9Kw7mOYmMLkMXbs7MW7gdpNwrt4hddaQ4
	alUb4BEnK1nEjgqJ/JXHnwEV3VZ+wlE+OUKn3BT3emKgkimZm4z/bWH39e92hWPC4p/ETFvefcF
	bY6UMuLiUzM6imU5dNR8+xmGZ7wEVPhM4fPWIUc1A7A8mzoNnAkLTSObj7STRUlWZwTbpwIgFH+
	auUYUFhDKWCkm9ZJv2DV893QxLrMLtBqTia4baQ69kNwlrCtmB9OTFxuIJ4f0OdYMWgkLPBc8m9
	5RjcssFib2Qer4R22+ZG4Fqr9ZAa7N0+FwBi/Ml52DCwTATl1WqTVQ==
X-Received: by 2002:a05:6000:200f:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4e04b781dcfmr11042413f8f.23.1796919990107;
        Thu, 10 Dec 2026 08:26:30 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:29 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:51 +0000
Subject: [PATCH v2 31/35] perf test cs-etm: Add a Java JIT source-line test
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-james-coresight-jit-v2-31-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Record a deterministic Java workload using the JVMTI agent and check
that the decoded source lines match the expected sequence.

Alternate fresh class loaders and request garbage collection to
encourage address re-use so that we can test if trace timestamps match
up to jitdump events.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/Makefile.perf                          |  4 +-
 tools/perf/tests/shell/coresight/java-jit.sh      | 65 ++++++++++++++++++
 tools/perf/tests/shell/coresight/lib/PerfJit.java | 82 +++++++++++++++++++++++
 3 files changed, 150 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 74228d1d81ca..344a7574d405 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1015,7 +1015,9 @@ install-tests: all install-gtk
 		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
-		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
+		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'; \
+		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'; \
+		$(INSTALL) tests/shell/coresight/lib/*.java -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'
 
 install-bin: install-tools install-tests
 
diff --git a/tools/perf/tests/shell/coresight/java-jit.sh b/tools/perf/tests/shell/coresight/java-jit.sh
new file mode 100755
index 000000000000..4c47a5e9eca7
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/java-jit.sh
@@ -0,0 +1,65 @@
+#!/bin/bash
+# CoreSight Java JIT source lines and code address reuse
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+set -o pipefail
+
+script_dir=$(dirname "$0")
+
+# perf inject needs libdw to add source lines to the JIT ELF files.
+perf check feature -q dwarf || exit 2
+perf list pmu | grep cs_etm > /dev/null || exit 2
+
+# Require TRBE so that the trace always has virtual timestamps.
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+command -v java > /dev/null || exit 2
+command -v javac > /dev/null || exit 2
+command -v timeout > /dev/null || exit 2
+for lib in "${LIBJVMTI:-}" \
+	"$(dirname "$(readlink -f "$(type -P perf)")")/libperf-jvmti.so" \
+	"${PREFIX:-/usr}/lib64/libperf-jvmti.so" "${PREFIX:-/usr}/lib/libperf-jvmti.so"; do
+	if [ -f "$lib" ]; then
+		LIBJVMTI=$(readlink -f "$lib")
+		break
+	fi
+done
+[ -f "${LIBJVMTI:-}" ] || { echo "SKIP: missing libperf-jvmti.so"; exit 2; }
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_java_jit.XXXXX)
+trap '[ "$?" -eq 0 ] && rm -rf "$tmpdir" || echo "Java JIT test files retained in $tmpdir"' EXIT
+trap 'exit 1' TERM INT
+
+javac -g --release 11 -d "$tmpdir" "$script_dir/lib/PerfJit.java"
+mkfifo "$tmpdir/ctl" "$tmpdir/ack"
+export JITDUMPDIR="$tmpdir" JITDUMP_USE_ARCH_TIMESTAMP=1
+
+# A small code cache and class unloading encourage address reuse.
+perf record -o "$tmpdir/data" -e cs_etm//u -D -1 \
+	--control "fifo:$tmpdir/ctl,$tmpdir/ack" -- \
+	java -Xbatch -XX:-TieredCompilation -XX:CompileThreshold=100 \
+	-XX:+UnlockDiagnosticVMOptions -XX:+DebugNonSafepoints \
+	'-XX:CompileCommand=compileonly,PerfJit$*::run' \
+	-XX:ReservedCodeCacheSize=4m -XX:+UseSerialGC \
+	-agentpath:"$LIBJVMTI" -cp "$tmpdir" PerfJit "$tmpdir/ctl" "$tmpdir/ack"
+
+perf inject --jit -b \
+	-i "$tmpdir/data" -o "$tmpdir/injected.data"
+
+perf script \
+	-i "$tmpdir/injected.data" --itrace=i1i -F ip,srcline \
+	--symbols 'PerfJit$First.run(),PerfJit$Second.run()' > "$tmpdir/script"
+
+# The workload runs eight pairs of First.run() and Second.run().
+awk '/\/\/ TRACE$/ { lines = lines "PerfJit.java:" NR "\n" }
+     END { for (i = 0; i < 8; i++) printf "%s", lines }' \
+	"$script_dir/lib/PerfJit.java" > "$tmpdir/expected"
+
+# Ignore entry/return lines and retain the order of the marked Java lines.
+sed -n 's/^.*PerfJit\.java:/PerfJit.java:/p' "$tmpdir/script" | uniq > "$tmpdir/lines"
+grep -Fxf "$tmpdir/expected" "$tmpdir/lines" > "$tmpdir/actual" || true
+diff -u "$tmpdir/expected" "$tmpdir/actual"
+echo "Java JIT source lines match the expected sequence"
diff --git a/tools/perf/tests/shell/coresight/lib/PerfJit.java b/tools/perf/tests/shell/coresight/lib/PerfJit.java
new file mode 100644
index 000000000000..30b22e952bd4
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/lib/PerfJit.java
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0
+import java.io.FileInputStream;
+import java.io.FileWriter;
+import java.io.InputStream;
+import java.util.Arrays;
+
+public class PerfJit {
+    public static class First implements Runnable {
+        public static volatile int value;
+        public void run() {
+            value += 1; // TRACE
+            value += 2; // TRACE
+            value += 3; // TRACE
+            value += 0; // Give the last checked line a DWARF end address.
+        }
+    }
+
+    public static class Second implements Runnable {
+        public static volatile int value;
+        public void run() {
+            value += 4; // TRACE
+            value += 5; // TRACE
+            value += 6; // TRACE
+            value += 0; // Give the last checked line a DWARF end address.
+        }
+    }
+
+    static FileWriter control;
+    static FileInputStream ack;
+
+    static void command(String command) throws Exception {
+        if (control != null) {
+            control.write(command + "\n");
+            control.flush();
+            // perf writes sizeof("ack\n"), including the trailing NUL.
+            byte[] reply = new byte[5];
+            if (ack.readNBytes(reply, 0, reply.length) != reply.length ||
+                !Arrays.equals(reply, new byte[] {'a', 'c', 'k', '\n', 0}))
+                throw new Exception("Missing perf control ack");
+        }
+    }
+
+    static void phase(String name, int repeats) throws Exception {
+        byte[] code;
+        try (InputStream in = PerfJit.class.getResourceAsStream("PerfJit$" + name + ".class")) {
+            code = in.readAllBytes();
+        }
+        // A fresh loader allows this class and its compiled code to be reclaimed.
+        Class<?> block = new ClassLoader(null) {
+            Class<?> load() { return defineClass(null, code, 0, code.length); }
+        }.load();
+        Runnable work = (Runnable) block.getConstructor().newInstance();
+        for (int i = 0; i < 20000; i++)
+            work.run();
+        command("enable");
+        for (int i = 0; i < repeats; i++)
+            work.run();
+        command("disable");
+    }
+
+    public static void main(String[] args) throws Exception {
+        if (args.length >= 2) {
+            control = new FileWriter(args[0]);
+            ack = new FileInputStream(args[1]);
+        }
+        int rounds = args.length >= 3 ? Integer.parseInt(args[2]) : 8;
+        int repeats = args.length >= 4 ? Integer.parseInt(args[3]) : 1;
+        // Warm up the FIFO path before enabling trace for the first method.
+        command("disable");
+        for (int i = 0; i < rounds * 2; i++) {
+            phase(i % 2 == 0 ? "First" : "Second", repeats);
+            for (int gc = 0; gc < 3; gc++) {
+                System.gc();
+                Thread.sleep(20);
+            }
+        }
+        if (control != null) {
+            control.close();
+            ack.close();
+        }
+    }
+}

-- 
2.43.0

