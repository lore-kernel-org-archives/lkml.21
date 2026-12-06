Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584890;
	b=fV7a7LI1NdyRJti3n2sx+eDHok7ExtsmwejmHIqHcoO7fsMHsw0CoHANbb7Q2hwn/mHq
	 YFMW8Z9qbMc8C03J2FQDt4DZ10zWD5tMVZLdPH8gawHZiVebyqwg9a0eYRUUCjcrUF3yj
	 kECMrAndscTqFbHG+maX85E+3LfTJf0hY1JJQqaa9mGJ598LPGRvn448SsvaO804o/vIt
	 M7sq/K0BZdVLFuGkN0fM1v0P2tVq4LWsU+gWCsC9tfGrD+IdyGVFTn9QKXEXBMXCYsXo2
	 F6AqKjYlssGQhW7ZW4XhcwzId2QIEDMwrNNwJllUtJikPI/AeklBJat9FUs0IBPLJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=x8LDEdQX++dBvCsnxAGyc2XrYbjyJ0G6DAFkDV45k/8=;
	b=xAEKbOFcUinZO4ZggnmS/g4AQym1T91sO0oBUtgFDD77NIOIDy2CwVVQAWtlDxmvc+FH
	 k+zyKYSERvbwT/7R70HVF+xFFkPkUpgc02xDNiru1DXzBjD4dxu87fbjOQzhodusNXHo6
	 j4rY9lA0znOdgafvUiFmIa6QNEwQ8Fei92AT1cXhc1l2A429NnImzOlE29JPZvA2FAp2f
	 q/M7p2GhXZRDnbdRjYD6UBvvXFFwtCrlieGaCtbYuhauNcUrmpAaZ69MZ2d7TZryKcY+h
	 Nz43qKYj33zuQVQ6B+/DrzhZeUDpVVl9cFep//k2I4vckITeqnKhlm7gExlFQk9AIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nsNl+tRQ;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4044606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4044606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nsNl+tRQ
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so3498834eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584889; x=1797189689; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8LDEdQX++dBvCsnxAGyc2XrYbjyJ0G6DAFkDV45k/8=;
        b=nsNl+tRQi6z2E3UgWEUW6iUHKWvKLKxbWPTGRjAcFSh+gulqPOu8L4QD67tAv/dw4q
         D+WAL1WmCRnOLocp5ZTOkl4LL9UChV8Wu42UM+AuG3v8xNnHlxkolvQhgaZHPHpsLtCT
         d3Y0fdJ29krmTU4/AV6wazbye/vBrMCJcBViUiy4vumwIuRCQlI1t8r4/ew4axa5khkV
         ltJleEGdPFWtFOye1ilTKQf8voNhEf0WnK80stmbs0I8JFUOBvm3VEerOth9qN3jLnFo
         g29pVv/DwT3frVbnLH9Wa+hyhdp4S3s1hsfh136zyA1VBcNjd/UCKLjqLn9/LFAc4oUA
         IE7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584889; x=1797189689;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8LDEdQX++dBvCsnxAGyc2XrYbjyJ0G6DAFkDV45k/8=;
        b=PQ/VRkc0uR9FDsYCH4nNC+kfkKNP6DuPSbSJ/2p24M243smn6WOFUiSdh0TRQlTt0F
         aeDHbsVlUsqTnOBhFmXpmpmkT/sDLawen5O2XOE+1DtHNlwzb0iygrLhBMmC6MmF++m+
         hTak6jKEEtk6EOcVCt74V4oZldpkxrCvSIraLT3ccumoJE8DspZHxRgctI2y5RMOZwGy
         ebwmvd8XeBFvxBrOHQ1rb5mOs5JERhK4rLgVhqDJ6yg+Te24znuX44bsVLqU71q5We2u
         3Uy1VLTO+56Jv0Z7Y25o4pGpTBkl+u5JoAqRVIv2X26lyWG0D8ozHNA6rlJgwhvINjHu
         pUMg==
X-Forwarded-Encrypted: i=1; AL+hErET3DupHJSwTf4GlbCWQmQur7lOqDs6PU4Izuvtuemc+HQDFI/NexGoHEQNb7yBCmIB40SWofT2XyRZl1s=@vger.kernel.org
X-Gm-Message-State: AB4q+uErHc7fhhdN/oqkxhSiy8GAydtSoopTt2hodIWqy9kvRBo0ICqa
	d0h+lRMwYfgGk8GXa2TVwfbEKVVvN+dZZc0jD5iWjnWiN5vgVq680XbEeKn+1YjycL0hfwAXQZw
	dJ9DKaJr2ig==
X-Received: from dycmb8-n2.prod.google.com ([2002:a05:693c:20c8:20b0:387:717e:6b6f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8812:b0:385:5ea7:73f
 with SMTP id 5a478bee46e88-387520dc6demr9029371eec.7.1796584888379; Sun, 06
 Dec 2026 11:21:28 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:03 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-2-irogers@google.com>
Subject: [PATCH 01/13] perf test: Use inclusive terminology in perftool-testsuite
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Follow Documentation/process/coding-style.rst inclusive terminology
guidelines by replacing whitelist/blacklist naming with allowlist/denylist
in the perftool-testsuite helper and test files:
- Rename base_report/stderr-whitelist.txt to
  base_report/stderr-allowlist.txt.
- Rename common/check_errors_whitelisted.pl to
  common/check_errors_allowlisted.pl and update its variable and error
  messages.
- Update base_report/test_basic.sh to invoke the renamed helper and
  allowlist file.
- Rename base_probe/test_adding_blacklisted.sh to
  base_probe/test_adding_denylisted.sh and update its description,
  comments, variables, and log filenames, while preserving the kernel
  debugfs path (/sys/kernel/debug/kprobes/blacklist) and perf probe
  output regex that match existing kernel/tool interfaces.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 ...acklisted.sh => test_adding_denylisted.sh} | 41 ++++++++++---------
 ...err-whitelist.txt => stderr-allowlist.txt} |  0
 .../tests/shell/base_report/test_basic.sh     | 36 ++++++++--------
 ...elisted.pl => check_errors_allowlisted.pl} |  8 ++--
 4 files changed, 43 insertions(+), 42 deletions(-)
 rename tools/perf/tests/shell/base_probe/{test_adding_blacklisted.sh => test_adding_denylisted.sh} (65%)
 rename tools/perf/tests/shell/base_report/{stderr-whitelist.txt => stderr-allowlist.txt} (100%)
 rename tools/perf/tests/shell/common/{check_errors_whitelisted.pl => check_errors_allowlisted.pl} (72%)

diff --git a/tools/perf/tests/shell/base_probe/test_adding_blacklisted.sh b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
similarity index 65%
rename from tools/perf/tests/shell/base_probe/test_adding_blacklisted.sh
rename to tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
index f74aab5c5d7f..b73e8ace5f80 100755
--- a/tools/perf/tests/shell/base_probe/test_adding_blacklisted.sh
+++ b/tools/perf/tests/shell/base_probe/test_adding_denylisted.sh
@@ -1,15 +1,15 @@
 #!/bin/bash
-# perf_probe :: Reject blacklisted probes (exclusive)
 # SPDX-License-Identifier: GPL-2.0
+# perf_probe :: Reject denylisted probes (exclusive)
 
 #
-#	test_adding_blacklisted of perf_probe test
+#	test_adding_denylisted of perf_probe test
 #	Author: Masami Hiramatsu <masami.hiramatsu.pt@hitachi.com>
 #	Author: Michael Petlan <mpetlan@redhat.com>
 #
 #	Description:
 #
-#		Blacklisted functions should not be added successfully as probes,
+#		Denylisted functions should not be added successfully as probes,
 #	they must be skipped.
 #
 
@@ -20,8 +20,8 @@ TEST_RESULT=0
 . "$DIR_PATH/../common/init.sh"
 
 # skip if not supported
-BLACKFUNC_LIST=`head -n 5 /sys/kernel/debug/kprobes/blacklist 2> /dev/null | cut -f2`
-if [ -z "$BLACKFUNC_LIST" ]; then
+DENYFUNC_LIST=`head -n 5 /sys/kernel/debug/kprobes/blacklist 2> /dev/null | cut -f2`
+if [ -z "$DENYFUNC_LIST" ]; then
 	print_overall_skipped
 	exit 2
 fi
@@ -33,7 +33,7 @@ VMLINUX_FILE=$(perf probe -v random_probe |& grep "Using.*for symbols" | sed -r
 clear_all_probes
 
 
-### adding blacklisted function
+### adding denylisted function
 REGEX_SCOPE_FAIL="Failed to find scope of probe point"
 REGEX_SKIP_MESSAGE=" is blacklisted function, skip it\."
 REGEX_NOT_FOUND_MESSAGE="Probe point \'$RE_EVENT\' not found."
@@ -43,19 +43,20 @@ REGEX_SYMBOL_FAIL="Failed to find symbol at $RE_ADDRESS"
 REGEX_OUT_SECTION="$RE_EVENT is out of \.\w+, skip it"
 REGEX_MISSING_DECL_LINE="A function DIE doesn't have decl_line. Maybe broken DWARF?"
 
-BLACKFUNC=""
+DENYFUNC=""
 SKIP_DWARF=0
 
-for BLACKFUNC in $BLACKFUNC_LIST; do
-	echo "Probing $BLACKFUNC"
+for DENYFUNC in $DENYFUNC_LIST; do
+	echo "Probing $DENYFUNC"
 
-	# functions from blacklist should be skipped by perf probe
-	! $CMD_PERF probe $BLACKFUNC > $LOGS_DIR/adding_blacklisted.log 2> $LOGS_DIR/adding_blacklisted.err
+	# functions from kprobes denylist should be skipped by perf probe
+	! $CMD_PERF probe $DENYFUNC > $LOGS_DIR/adding_denylisted.log \
+		2> $LOGS_DIR/adding_denylisted.err
 	PERF_EXIT_CODE=$?
 
 	# check for bad DWARF polluting the result
 	"$DIR_PATH/../common/check_all_patterns_found.pl" \
-		"$REGEX_MISSING_DECL_LINE" >/dev/null < $LOGS_DIR/adding_blacklisted.err
+		"$REGEX_MISSING_DECL_LINE" >/dev/null < $LOGS_DIR/adding_denylisted.err
 
 	if [ $? -eq 0 ]; then
 		SKIP_DWARF=1
@@ -64,7 +65,7 @@ for BLACKFUNC in $BLACKFUNC_LIST; do
 		# confirm that the broken DWARF comes from assembler
 		if [ -n "$VMLINUX_FILE" ]; then
 			readelf -wi "$VMLINUX_FILE" |
-			awk -v probe="$BLACKFUNC" '/DW_AT_language/ { comp_lang = $0 }
+			awk -v probe="$DENYFUNC" '/DW_AT_language/ { comp_lang = $0 }
 						   $0 ~ probe { if (comp_lang) { print comp_lang }; exit }' |
 			grep -q "MIPS assembler"
 
@@ -79,7 +80,7 @@ for BLACKFUNC in $BLACKFUNC_LIST; do
 			"$REGEX_SKIP_MESSAGE" "$REGEX_NOT_FOUND_MESSAGE" \
 			"$REGEX_ERROR_MESSAGE" "$REGEX_SCOPE_FAIL" \
 			"$REGEX_INVALID_ARGUMENT" "$REGEX_SYMBOL_FAIL" \
-			"$REGEX_OUT_SECTION" < $LOGS_DIR/adding_blacklisted.err
+			"$REGEX_OUT_SECTION" < $LOGS_DIR/adding_denylisted.err
 		CHECK_EXIT_CODE=$?
 
 		SKIP_DWARF=0
@@ -88,24 +89,24 @@ for BLACKFUNC in $BLACKFUNC_LIST; do
 done
 
 if [ $SKIP_DWARF -eq 1 ]; then
-	print_testcase_skipped "adding blacklisted function $BLACKFUNC"
+	print_testcase_skipped "adding denylisted function $DENYFUNC"
 else
-	print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "adding blacklisted function $BLACKFUNC"
+	print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "adding denylisted function $DENYFUNC"
 	(( TEST_RESULT += $? ))
 fi
 
 ### listing not-added probe
 
-# blacklisted probes should NOT appear in perf-list output
-$CMD_PERF list probe:\* > $LOGS_DIR/adding_blacklisted_list.log
+# denylisted probes should NOT appear in perf-list output
+$CMD_PERF list probe:\* > $LOGS_DIR/adding_denylisted_list.log
 PERF_EXIT_CODE=$?
 
 "$DIR_PATH/../common/check_all_lines_matched.pl" \
 	"$RE_LINE_EMPTY" "List of pre-defined events" "Metric Groups:" \
-	< $LOGS_DIR/adding_blacklisted_list.log
+	< $LOGS_DIR/adding_denylisted_list.log
 CHECK_EXIT_CODE=$?
 
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "listing blacklisted probe (should NOT be listed)"
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "listing denylisted probe (should NOT be listed)"
 (( TEST_RESULT += $? ))
 
 
diff --git a/tools/perf/tests/shell/base_report/stderr-whitelist.txt b/tools/perf/tests/shell/base_report/stderr-allowlist.txt
similarity index 100%
rename from tools/perf/tests/shell/base_report/stderr-whitelist.txt
rename to tools/perf/tests/shell/base_report/stderr-allowlist.txt
diff --git a/tools/perf/tests/shell/base_report/test_basic.sh b/tools/perf/tests/shell/base_report/test_basic.sh
index 0dfe7e5fd1ca..b7f9330c5a14 100755
--- a/tools/perf/tests/shell/base_report/test_basic.sh
+++ b/tools/perf/tests/shell/base_report/test_basic.sh
@@ -80,8 +80,8 @@ REGEX_LINES="\s*$RE_NUMBER%\s+$RE_NUMBER%\s+\S+\s+\[kernel\.(?:vmlinux)|(?:kalls
 	"$REGEX_LOST_SAMPLES_INFO" "$REGEX_SAMPLES_INFO" \
 	"$REGEX_LINES_HEADER" "$REGEX_LINES" < $LOGS_DIR/basic_basic.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"$DIR_PATH/stderr-whitelist.txt" < $LOGS_DIR/basic_basic.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_basic.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "basic execution"
@@ -99,8 +99,8 @@ REGEX_LINES="\s*$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER\s+\S+\s+\[kernel\.(?:vmli
 "$DIR_PATH/../common/check_all_patterns_found.pl" \
 	"$REGEX_LINES_HEADER" "$REGEX_LINES" < $LOGS_DIR/basic_nrsamples.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"$DIR_PATH/stderr-whitelist.txt" < $LOGS_DIR/basic_nrsamples.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_nrsamples.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "number of samples"
@@ -159,8 +159,8 @@ REGEX_LINES="\s*$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER%\s+\S+\s+\[
 "$DIR_PATH/../common/check_all_patterns_found.pl" \
 	"$REGEX_LINES_HEADER" "$REGEX_LINES" < $LOGS_DIR/basic_cpuut.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"$DIR_PATH/stderr-whitelist.txt" < $LOGS_DIR/basic_cpuut.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_cpuut.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "show CPU utilization"
@@ -176,8 +176,8 @@ PERF_EXIT_CODE=$?
 grep -P -v '^#' $LOGS_DIR/basic_pid.log | grep -P '\s+[\d\.]+%' | \
 	"$DIR_PATH/../common/check_all_lines_matched.pl" "systemd|init"
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"$DIR_PATH/stderr-whitelist.txt" < $LOGS_DIR/basic_pid.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_pid.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "pid"
@@ -193,8 +193,8 @@ PERF_EXIT_CODE=$?
 "$DIR_PATH/../common/check_all_lines_matched.pl" \
 	"$RE_LINE_EMPTY" "$RE_LINE_COMMENT" < $LOGS_DIR/basic_symbols.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"$DIR_PATH/stderr-whitelist.txt" < $LOGS_DIR/basic_symbols.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_symbols.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "non-existing symbol"
@@ -210,8 +210,8 @@ PERF_EXIT_CODE=$?
 grep -P -v '^#' $LOGS_DIR/basic_symbolfilter.log | grep -P '\s+[\d\.]+%' | \
 	"$DIR_PATH/../common/check_all_lines_matched.pl" "\[[k\.]\]\s+.*map"
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"$DIR_PATH/stderr-whitelist.txt" < $LOGS_DIR/basic_symbolfilter.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_symbolfilter.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "symbol filter"
@@ -239,8 +239,8 @@ PERF_EXIT_CODE=$?
 "$DIR_PATH/../common/check_all_patterns_found.pl" \
 	"# Overhead   Latency  Command" < $LOGS_DIR/latency_default.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"stderr-whitelist.txt" < $LOGS_DIR/latency_default.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"stderr-allowlist.txt" < $LOGS_DIR/latency_default.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "default report for latency profile"
@@ -254,8 +254,8 @@ PERF_EXIT_CODE=$?
 "$DIR_PATH/../common/check_all_patterns_found.pl" \
 	"#  Latency  Overhead  Command" < $LOGS_DIR/latency_latency.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"stderr-whitelist.txt" < $LOGS_DIR/latency_latency.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"stderr-allowlist.txt" < $LOGS_DIR/latency_latency.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency report for latency profile"
@@ -270,8 +270,8 @@ PERF_EXIT_CODE=$?
 	"#           Latency  Parallelism / Command / Symbol" \
 	< $LOGS_DIR/parallelism_hierarchy.log
 CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_whitelisted.pl" \
-	"stderr-whitelist.txt" < $LOGS_DIR/parallelism_hierarchy.err
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"stderr-allowlist.txt" < $LOGS_DIR/parallelism_hierarchy.err
 (( CHECK_EXIT_CODE += $? ))
 
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "parallelism histogram"
diff --git a/tools/perf/tests/shell/common/check_errors_whitelisted.pl b/tools/perf/tests/shell/common/check_errors_allowlisted.pl
similarity index 72%
rename from tools/perf/tests/shell/common/check_errors_whitelisted.pl
rename to tools/perf/tests/shell/common/check_errors_allowlisted.pl
index c57d355dd76e..0f87158d9333 100755
--- a/tools/perf/tests/shell/common/check_errors_whitelisted.pl
+++ b/tools/perf/tests/shell/common/check_errors_allowlisted.pl
@@ -1,13 +1,13 @@
 #!/usr/bin/perl
 # SPDX-License-Identifier: GPL-2.0
 
-$whitelist_file = shift;
+$allowlist_file = shift;
 
-if (defined $whitelist_file)
+if (defined $allowlist_file)
 {
-	open (INFILE, $whitelist_file) or die "Checker error: Unable to open the whitelist file: $whitelist_file\n";
+	open (INFILE, $allowlist_file) or die "Checker error: Unable to open the allowlist file: $allowlist_file\n";
 	@regexps = <INFILE>;
-	close INFILE or die "Checker error: Unable to close the whitelist file: $whitelist_file\n";
+	close INFILE or die "Checker error: Unable to close the allowlist file: $allowlist_file\n";
 }
 else
 {
-- 
2.56.1.915.g69d5ec7298-goog

