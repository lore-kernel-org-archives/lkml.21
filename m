Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612320;
	b=Il4FUKGkt77vvMz1gq8LGeIxQoi+jYUHlY7iB4x8Q017h/HzAXYofxKnqRlRrfRDa6pC
	 pxz+GShdTmVoDffXYtgBXVQ24I8JOITrmuVFZSaey1oKokkDJRg+J2qKOEYvbW18XkNL+
	 gu21PG/9sr8GNdiRM2aT6C07TBpKKu7ORAwC11BpvrR/uouVqaz1vbckgd8kz2FPASWxr
	 lc5SxSpN+fnFMgTASLfDqkqUCiUQaGrsonMYDF4ayhVbozmNC+XLaZi29PkIAfy5rvpQD
	 /yRuTqkniT4jlxwdMl3jtT2GQPwjX9WC+ioKKQjBxhOKD7I77aboauIBgDQUTnYT97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=x8LDEdQX++dBvCsnxAGyc2XrYbjyJ0G6DAFkDV45k/8=;
	b=2AiPB7YbiIcEhXs5ZYYv+HBvODJN96RtONZ8L3npdOQs/I3/1/2SZIqJhZ6G30Ds4JaG
	 8p9lcTEJo35Cs/GxhWzNiDa+2yXEbKVTS9TW6P0DpZZ6InF6awwGiktxS/Q05wmubiOXG
	 DkgWb3RmkPtVmPi3QmP2dziSf4hAvk+VGKqlipNbFWvKYby4hANEUSljut5j2JRYm4XV5
	 3OeLs0JvJiSj6+3iFl9ifGJ5QNOpnPPunv9iU8cuA5xWS4CxwGt4p480otD7qYLY8N8ff
	 f90vjKMzY2sBCUitUdF1di4TN4mK1nmSGrdzyZewZ3KUK+MuH9rApx5ucV0QihtyHGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkV61moQ;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261C0606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261C0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkV61moQ
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f48795so10592185c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612319; x=1797217119; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8LDEdQX++dBvCsnxAGyc2XrYbjyJ0G6DAFkDV45k/8=;
        b=WkV61moQyxWml4iQ9ldVVjFOQo4w0QGnZxr4+B7Uyj2DPel9s6CoP6Vd3G4BKhv1tN
         g4Uux9ZF62k+z3wQfgc89t2r25o+5Razjf1ZyBN37P1Lt1G9TQCuCf5FNR6X2eH+6FH2
         LIEbgYzEgNA5bnb2n5e0bg7cXhCg4gB7/lmwphd858cwmsmJmAaNKm4yzbn0r1fX3FoB
         Wu2H7UeihlLrrvxfaOKVwcbQauc1qmy5txwXb2bzo+6piQXn78kHUlvDfTEz6Vh9cFaT
         kR49b7dFqO4Kjt96nDmAP5KG5tfQgVwKelXBJg6tDeTi1HzI6DQN/HmeDKyMuF9UAEHR
         eDrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612319; x=1797217119;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8LDEdQX++dBvCsnxAGyc2XrYbjyJ0G6DAFkDV45k/8=;
        b=BS6NKkGTxyajIxUaJb3LeZPV3XFBAz2VY6VFpPZxBj/aipvrCoQfKMgsRsYNrWshag
         Q4rGwzmeg7B2wZ1iC87IUOe/Crr+guZMaSFXoRQx4efawZuHuuDBr5UeqPhdDf9mJHmi
         agqG/ackBVw79dZUBCwFCt/TJ0umLPDLPGWupIK2yMpBE8AkqAiguDmQsRy4YJYH4TDg
         +l7Or2G654L8SaAG9wX5o5sQvrtFPz5K9Lhiji7wOUvrmwGFmZ4UYfuG+m0Wy/sl3f2M
         XiEzkqYIPxBGy6PyhtWCPZyyeiQkwgr84ZGRacLtZiUiZ3DkpcnCC1+1STHAr7V5g6KH
         v4gg==
X-Forwarded-Encrypted: i=1; AL+hErFiieNJ46D/ZyFV1xUA4hqcZxQ72x1rNTcEKN+7+DMA1dlpVdQAiKH8IPDbeB2FWzDj8yJe8vNztFX2iRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCxWgqBoHVB/GjPrPV/ZhsoQ7SiIA9sT8yU5WA/e1AmBfgS2Ie
	NqaK9AA5SPDjBZz3ShTnUL2unNjZRUL5w668B33/w1f3ZOFHRa+u6zo+5wTLw6NOaV6gJeegf8d
	xl4Y9lFkpUA==
X-Received: from dyec15.prod.google.com ([2002:a05:7300:220f:b0:386:e8d2:1d75])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:6209:b0:386:ad3b:a48a
 with SMTP id 5a478bee46e88-38751fc5a67mr10343522eec.5.1796612318931; Sun, 06
 Dec 2026 18:58:38 -0800 (PST)
Date: Sun,  6 Dec 2026 18:57:57 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-2-irogers@google.com>
Subject: [PATCH v2 01/16] perf test: Use inclusive terminology in perftool-testsuite
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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

