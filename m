Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612382;
	b=RpnoR+5BnRFp5XJ7d8x7K7dQVX8nj6vS6nkFswc3l5FkX5dkBkc+tGgyHT++stEL9aqL
	 URNcLlJPJX1jZadL9GAdDfDg+6Gu9CSlJrEW2T6vb0M5+sDftmLVQGLgPZBQrM9nFXy7Q
	 cw4ZF9hXd/PRyGVU0sSKobREoEhxWBW2ZzqzOG7b4OtZz4R4727L4tmVJcRV9sHzxhhI8
	 4pJkcn1Ay9oh/E3Gqm/qvrOBXcspp+Oe359m6hFl/ynu6+KqeXpUzT3wDiK0ms7njr/jb
	 9M0C1SX9yf9ioKXCFZWO40ZDdY4m5cbETR5ETdu1mUwHRCPKfKZX4dENLnSlLT3gpmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ExJBgZoY8ycuAsYuTgN8i28cQFiYlwpvkfAKfMaszu8=;
	b=Be4kRKYYIaZQp8YOYMxRxTUQHoAy0+LwMdIDddOeZi5jiQz/JRcuEZc++36QIvbcEbTo
	 wwYAhMnKC1WfAX8if80wYVOb+7MTd5MVXu6h16sm/SbiqTjaYEE3AGRGfRYeDp/9MMlYk
	 xPEpbL46VXP1jFcLbiTXN/x1EGpwPc88ZUMKSf38SgsrHNqa+2gjLXyVeOqzXDxnFYsRh
	 1v52EwudWZxe/kNI+H4C4sMkOoTfirRumK4QlvnByO6vXB6Yp3M/6JHr+YOd31IHDelIC
	 cLv8DXDJSqyBdnnrpQcPp22WmQ8DdGEstNNlCZxwcVOLIjO5J/7nIKsQRsT75HTvB3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCrtfm1W;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F304606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F304606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fCrtfm1W
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4566537e644so3582775fac.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612380; x=1797217180; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ExJBgZoY8ycuAsYuTgN8i28cQFiYlwpvkfAKfMaszu8=;
        b=fCrtfm1WZmsFFAuhMAK3tFuoSkAdcClCo4WjkNrzJMV4THCdXcF4yjVV6bB2C41WkF
         a1MTCdzqrvHmggjeLttzI8n9U52r/OyLpcbJ0sbmgH6IF27iJyH0JS6Dez/3jBR2dqVs
         9W5knHsbQ4JhIr9sIkVxpQYwajDB1OynVcs+ssnNDRnyJP24TGOUYIM0scoLuuPX7c4e
         YK7ghOLpnP7ceYGS60RVHflW+zvJIjxFxtO7LHQOnrIpmUrDT3fiIM5DP9VbBT+lRyOk
         W0P7XNGO7kltWhB0Lv/Q7RPFXab23hh9IjDPJafY+Q6BXm6oqnrZ5nPb0jKtE56FAqkD
         FLHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612380; x=1797217180;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExJBgZoY8ycuAsYuTgN8i28cQFiYlwpvkfAKfMaszu8=;
        b=aKQL+G7Q5lqfSo58F3oXFVNWzq/YX6ROsdgaCrEeCKLVvFj3OboTpL2Q3j8NFdtuRT
         1+V320kjvj5YUSqkijOG7HOnSIWrpz9k5wZyxamHkRqjBdD+8vi63HiywUbcck5wMYF6
         n6A3cSW4v4W6mwfyEfWFOGD+NlGJeP5MPDV4hhoqpYrSVOv1vDz4xU5epHCaC1yo69Ln
         pRisJ3BjcKoU955ArpE3O9+FJjktAdZM7BlACHEUSWBZTTvUihyXMiNp77obnjDTc5L8
         0XcnXHdLnA0mnnmEcURtUTRJWY3Cy+UM6hSoYLXzjoFUtefdmnJ/x53UkJf0v6/jZHCz
         1xgA==
X-Forwarded-Encrypted: i=1; AL+hErFvOhTdN9MBvBLbyXkqTXIfsC5fsg1+ky6e8sL4Uq+x3P8EdOxNXROT7o6oSeksh/Oid/2xKmDOfqMcVUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fQSPedWAJVtRg0+BpwjnSt+BpPxfKIMtK6GVBTTdZMpCmz84+
	1+bNbyPgPETBu2QkdVrqAptxg0wmJQournZanb+8Gr8uLy/FRL0eRGAgVurebKoorUWGSGVUTyH
	W2FgKs0rS1g==
X-Received: from oadxf13-n1.prod.google.com ([2002:a05:6870:f00d:10b0:4ad:5fc8:fbd4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:531b:b0:4ae:4017:9886
 with SMTP id 586e51a60fabf-4e3d70e696dmr7536175fac.38.1796612380289; Sun, 06
 Dec 2026 18:59:40 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:11 -0800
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
Message-ID: <20261207025812.925633-16-irogers@google.com>
Subject: [PATCH v2 15/16] perf test: Split base_report into self-contained
 component subtests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

base_report/test_basic.sh currently depends on a separate setup.sh script
having recorded perf.data and perf.data.1 into a shared directory, and
runs 9 full perf report invocations (plus header-only checks and tar/xz
roundtrips) sequentially in a single script. On systems with large
vmlinux debuginfo, loading kernel symbols 9 times in one test exceeds the
default 120s perf test timeout.

Move the perf.data and perf.data.1 recording steps from
base_report/setup.sh into sourced prepare_report_data() and
prepare_latency_data() helpers in common/init.sh (using -F 99 for
system-wide recording to avoid lost samples and IO/CPU overload, and
skipping cleanly with exit 2 when perf record lacks permission), delete
base_report/setup.sh, scope CURRENT_TEST_DIR per script invocation in
common/settings.sh so concurrent subtests never race even when
PERFSUITE_RUN_DIR is exported, and split test_basic.sh into 7 standalone
subtest scripts:
- test_basic.sh: help message, basic run, --show-nr-samples (exclusive)
- test_cpu_utilization.sh: --showcpuutilization (exclusive)
- test_header.sh: --header-only and header timestamps (exclusive)
- test_latency.sh: latency header, default and --latency reports
- test_parallelism.sh: --hierarchy parallelism histogram
- test_pid.sh: --pid= filtering (exclusive)
- test_symbols.sh: --symbols and --symbol-filter (exclusive)

The five system-wide (-a) subtests remain (exclusive) so they do not
saturate CPUs or hit proc-map-timeout during parallel pass 1, while
test_latency.sh and test_parallelism.sh run in parallel in pass 1 and
pass even as non-root. Each subtest records only the sample file it needs
into its own isolated directory and executes at most two full perf report
runs.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/shell/base_report/setup.sh   |  52 -----
 .../tests/shell/base_report/test_basic.sh     | 178 +-----------------
 .../shell/base_report/test_cpu_utilization.sh |  48 +++++
 .../tests/shell/base_report/test_header.sh    |  77 ++++++++
 .../tests/shell/base_report/test_latency.sh   |  70 +++++++
 .../shell/base_report/test_parallelism.sh     |  46 +++++
 .../perf/tests/shell/base_report/test_pid.sh  |  43 +++++
 .../tests/shell/base_report/test_symbols.sh   |  63 +++++++
 tools/perf/tests/shell/common/init.sh         |  60 ++++++
 tools/perf/tests/shell/common/settings.sh     |   3 +-
 10 files changed, 412 insertions(+), 228 deletions(-)
 delete mode 100755 tools/perf/tests/shell/base_report/setup.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_cpu_utilization.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_header.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_latency.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_parallelism.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_pid.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_symbols.sh

diff --git a/tools/perf/tests/shell/base_report/setup.sh b/tools/perf/tests/shell/base_report/setup.sh
deleted file mode 100755
index bb49b0fabb11..000000000000
--- a/tools/perf/tests/shell/base_report/setup.sh
+++ /dev/null
@@ -1,52 +0,0 @@
-#!/bin/bash
-# perftool-testsuite :: perf_report
-# SPDX-License-Identifier: GPL-2.0
-
-#
-#	setup.sh of perf report test
-#	Author: Michael Petlan <mpetlan@redhat.com>
-#
-#	Description:
-#
-#		We need some sample data for perf-report testing
-#
-#
-
-DIR_PATH="$(dirname $0)"
-
-# include working environment
-. "$DIR_PATH/../common/init.sh"
-
-TEST_RESULT=0
-
-test -d "$HEADER_TAR_DIR" || mkdir -p "$HEADER_TAR_DIR"
-
-SW_EVENT="cpu-clock"
-
-$CMD_PERF record -asdg -e $SW_EVENT -o $CURRENT_TEST_DIR/perf.data -- $CMD_LONGER_SLEEP 2> $LOGS_DIR/setup.log
-PERF_EXIT_CODE=$?
-
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"$RE_LINE_RECORD1" "$RE_LINE_RECORD2" < $LOGS_DIR/setup.log
-CHECK_EXIT_CODE=$?
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "prepare the perf.data file"
-(( TEST_RESULT += $? ))
-
-# Some minimal parallel workload.
-$CMD_PERF record --latency -o $CURRENT_TEST_DIR/perf.data.1 bash -c "for i in {1..100} ; do cat /proc/cpuinfo 1> /dev/null & done; sleep 1" 2> $LOGS_DIR/setup-latency.log
-PERF_EXIT_CODE=$?
-
-echo ==================
-cat $LOGS_DIR/setup-latency.log
-echo ==================
-
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"$RE_LINE_RECORD1" "$RE_LINE_RECORD2" < $LOGS_DIR/setup-latency.log
-CHECK_EXIT_CODE=$?
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "prepare the perf.data.1 file"
-(( TEST_RESULT += $? ))
-
-print_overall_results $TEST_RESULT
-exit $?
diff --git a/tools/perf/tests/shell/base_report/test_basic.sh b/tools/perf/tests/shell/base_report/test_basic.sh
index 64031f170d2e..bb989ee53d1d 100755
--- a/tools/perf/tests/shell/base_report/test_basic.sh
+++ b/tools/perf/tests/shell/base_report/test_basic.sh
@@ -1,6 +1,6 @@
 #!/bin/bash
-# perf_report :: Basic perf report options (exclusive)
 # SPDX-License-Identifier: GPL-2.0
+# perf_report :: Basic perf report options (exclusive)
 
 #
 #	test_basic of perf_report test
@@ -18,6 +18,8 @@ TEST_RESULT=0
 # include working environment
 . "$DIR_PATH/../common/init.sh"
 
+prepare_report_data
+
 
 ### help message
 
@@ -106,180 +108,6 @@ CHECK_EXIT_CODE=$?
 print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "number of samples"
 (( TEST_RESULT += $? ))
 
-
-### header
-
-# '--header' and '--header-only' should show perf report header
-$CMD_PERF report -i $CURRENT_TEST_DIR/perf.data --stdio --header-only > $LOGS_DIR/basic_header.log
-PERF_EXIT_CODE=$?
-
-REGEX_LINE_TIMESTAMP="#\s+captured on\s*:\s*$RE_DATE_TIME"
-REGEX_LINE_HOSTNAME="#\s+hostname\s*:\s*$MY_HOSTNAME"
-REGEX_LINE_KERNEL="#\s+os release\s*:\s*${MY_KERNEL_VERSION//+/\\+}"
-REGEX_LINE_PERF="#\s+perf version\s*:\s*"
-REGEX_LINE_ARCH="#\s+arch\s*:\s*$MY_ARCH"
-REGEX_LINE_CPUS_ONLINE="#\s+nrcpus online\s*:\s*$MY_CPUS_ONLINE"
-REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$MY_CPUS_AVAILABLE"
-# disable precise check for "nrcpus avail" in BASIC runmode
-test $PERFTOOL_TESTSUITE_RUNMODE -lt $RUNMODE_STANDARD && REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$RE_NUMBER"
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"$REGEX_LINE_TIMESTAMP" "$REGEX_LINE_HOSTNAME" "$REGEX_LINE_KERNEL" \
-	"$REGEX_LINE_PERF" "$REGEX_LINE_ARCH" "$REGEX_LINE_CPUS_ONLINE" \
-	"$REGEX_LINE_CPUS_AVAIL" < $LOGS_DIR/basic_header.log
-CHECK_EXIT_CODE=$?
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "header"
-(( TEST_RESULT += $? ))
-
-# '--header' and '--header-only' should use creation time
-OLD_TIMESTAMP=`$CMD_PERF report --stdio --header-only -i $CURRENT_TEST_DIR/perf.data | grep "captured on"`
-PERF_EXIT_CODE=$?
-
-( tar -C $CURRENT_TEST_DIR -c perf.data | xz > $CURRENT_TEST_DIR/perf.data.tar.xz ; xzcat $CURRENT_TEST_DIR/perf.data.tar.xz | tar x -C $HEADER_TAR_DIR )
-(( PERF_EXIT_CODE += $? ))
-
-NEW_TIMESTAMP=`$CMD_PERF report --stdio --header-only -i $HEADER_TAR_DIR/perf.data | grep "captured on"`
-(( PERF_EXIT_CODE += $? ))
-
-test "$OLD_TIMESTAMP" = "$NEW_TIMESTAMP"
-CHECK_EXIT_CODE=$?
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "header timestamp"
-(( TEST_RESULT += $? ))
-
-
-### show CPU utilization
-
-# '--showcpuutilization' should show percentage for both system and userspace mode
-$CMD_PERF report -i $CURRENT_TEST_DIR/perf.data --stdio --showcpuutilization > $LOGS_DIR/basic_cpuut.log 2> $LOGS_DIR/basic_cpuut.err
-PERF_EXIT_CODE=$?
-
-REGEX_LINES_HEADER="#\s*Children\s+Self\s+sys\s+usr\s+Command\s+Shared Object\s+Symbol"
-REGEX_LINES="\s*$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER%\s+\S+\s+\[kernel\.(?:vmlinux)|(?:kallsyms)\]\s+\[[k\.]\]\s+\w+"
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"$REGEX_LINES_HEADER" "$REGEX_LINES" < $LOGS_DIR/basic_cpuut.log
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_cpuut.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "show CPU utilization"
-(( TEST_RESULT += $? ))
-
-
-### pid
-
-# '--pid=' should limit the output for a process with the given pid only
-$CMD_PERF report --stdio -i $CURRENT_TEST_DIR/perf.data --pid=1 > $LOGS_DIR/basic_pid.log 2> $LOGS_DIR/basic_pid.err
-PERF_EXIT_CODE=$?
-
-grep -P -v '^#' $LOGS_DIR/basic_pid.log | grep -P '\s+[\d\.]+%' | \
-	"$DIR_PATH/../common/check_all_lines_matched.pl" "systemd|init"
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_pid.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "pid"
-(( TEST_RESULT += $? ))
-
-
-### non-existing symbol
-
-# '--symbols' should show only the given symbols
-$CMD_PERF report --stdio -i $CURRENT_TEST_DIR/perf.data --symbols=dummynonexistingsymbol > $LOGS_DIR/basic_symbols.log 2> $LOGS_DIR/basic_symbols.err
-PERF_EXIT_CODE=$?
-
-"$DIR_PATH/../common/check_all_lines_matched.pl" \
-	"$RE_LINE_EMPTY" "$RE_LINE_COMMENT" < $LOGS_DIR/basic_symbols.log
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_symbols.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "non-existing symbol"
-(( TEST_RESULT += $? ))
-
-
-### symbol filter
-
-# '--symbol-filter' should filter symbols based on substrings
-$CMD_PERF report --stdio -i $CURRENT_TEST_DIR/perf.data --symbol-filter=map > $LOGS_DIR/basic_symbolfilter.log 2> $LOGS_DIR/basic_symbolfilter.err
-PERF_EXIT_CODE=$?
-
-grep -P -v '^#' $LOGS_DIR/basic_symbolfilter.log | grep -P '\s+[\d\.]+%' | \
-	"$DIR_PATH/../common/check_all_lines_matched.pl" "\[[k\.]\]\s+.*map"
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/basic_symbolfilter.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "symbol filter"
-(( TEST_RESULT += $? ))
-
-
-### latency and parallelism
-
-# Record with --latency should record with context switches.
-$CMD_PERF report -i $CURRENT_TEST_DIR/perf.data.1 --stdio --header-only > $LOGS_DIR/latency_header.log
-PERF_EXIT_CODE=$?
-
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	", context_switch = 1, " < $LOGS_DIR/latency_header.log
-CHECK_EXIT_CODE=$?
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency header"
-(( TEST_RESULT += $? ))
-
-
-# The default report for latency profile should show Overhead and Latency fields (in that order).
-$CMD_PERF report --stdio -i $CURRENT_TEST_DIR/perf.data.1 > $LOGS_DIR/latency_default.log 2> $LOGS_DIR/latency_default.err
-PERF_EXIT_CODE=$?
-
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"# Overhead   Latency  Command" < $LOGS_DIR/latency_default.log
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/latency_default.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "default report for latency profile"
-(( TEST_RESULT += $? ))
-
-
-# The latency report for latency profile should show Latency and Overhead fields (in that order).
-$CMD_PERF report --latency --stdio -i $CURRENT_TEST_DIR/perf.data.1 > $LOGS_DIR/latency_latency.log 2> $LOGS_DIR/latency_latency.err
-PERF_EXIT_CODE=$?
-
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"#  Latency  Overhead  Command" < $LOGS_DIR/latency_latency.log
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/latency_latency.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency report for latency profile"
-(( TEST_RESULT += $? ))
-
-
-# Ensure parallelism histogram with parallelism filter does not fail/crash.
-$CMD_PERF report --hierarchy --sort latency,parallelism,comm,symbol --parallelism=1,2 --stdio -i $CURRENT_TEST_DIR/perf.data.1 > $LOGS_DIR/parallelism_hierarchy.log 2> $LOGS_DIR/parallelism_hierarchy.err
-PERF_EXIT_CODE=$?
-
-"$DIR_PATH/../common/check_all_patterns_found.pl" \
-	"#           Latency  Parallelism / Command / Symbol" \
-	< $LOGS_DIR/parallelism_hierarchy.log
-CHECK_EXIT_CODE=$?
-"$DIR_PATH/../common/check_errors_allowlisted.pl" \
-	"$DIR_PATH/stderr-allowlist.txt" < $LOGS_DIR/parallelism_hierarchy.err
-(( CHECK_EXIT_CODE += $? ))
-
-print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "parallelism histogram"
-(( TEST_RESULT += $? ))
-
-
-# TODO: $CMD_PERF report -n --showcpuutilization -TUxDg 2> 01.log
-
 # print overall results
 print_overall_results "$TEST_RESULT"
 exit $?
diff --git a/tools/perf/tests/shell/base_report/test_cpu_utilization.sh b/tools/perf/tests/shell/base_report/test_cpu_utilization.sh
new file mode 100755
index 000000000000..84eadad80acf
--- /dev/null
+++ b/tools/perf/tests/shell/base_report/test_cpu_utilization.sh
@@ -0,0 +1,48 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf_report :: Show CPU utilization (exclusive)
+
+#
+#	test_cpu_utilization of perf_report test
+#	Author: Michael Petlan <mpetlan@redhat.com>
+#
+#	Description:
+#
+#		This test tests --showcpuutilization of perf report command.
+#
+#
+
+DIR_PATH="$(dirname "$0")"
+TEST_RESULT=0
+
+# include working environment
+. "$DIR_PATH/../common/init.sh"
+
+prepare_report_data
+
+
+### show CPU utilization
+
+# '--showcpuutilization' should show percentage for both system and userspace mode
+$CMD_PERF report -i "$CURRENT_TEST_DIR/perf.data" --stdio --showcpuutilization \
+	> "$LOGS_DIR/basic_cpuut.log" 2> "$LOGS_DIR/basic_cpuut.err"
+PERF_EXIT_CODE=$?
+
+REGEX_LINES_HEADER="#\s*Children\s+Self\s+sys\s+usr\s+Command\s+Shared Object\s+Symbol"
+REGEX_LINES="\s*$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER%\s+$RE_NUMBER%"
+REGEX_LINES+="\s+\S+\s+\[kernel\.(?:vmlinux)|(?:kallsyms)\]\s+\[[k\.]\]\s+\w+"
+"$DIR_PATH/../common/check_all_patterns_found.pl" \
+	"$REGEX_LINES_HEADER" "$REGEX_LINES" < "$LOGS_DIR/basic_cpuut.log"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/basic_cpuut.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "show CPU utilization"
+(( TEST_RESULT += $? ))
+
+# TODO: $CMD_PERF report -n --showcpuutilization -TUxDg 2> 01.log
+
+# print overall results
+print_overall_results "$TEST_RESULT"
+exit $?
diff --git a/tools/perf/tests/shell/base_report/test_header.sh b/tools/perf/tests/shell/base_report/test_header.sh
new file mode 100755
index 000000000000..08a155bb695e
--- /dev/null
+++ b/tools/perf/tests/shell/base_report/test_header.sh
@@ -0,0 +1,77 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf_report :: Header options (exclusive)
+
+#
+#	test_header of perf_report test
+#	Author: Michael Petlan <mpetlan@redhat.com>
+#
+#	Description:
+#
+#		This test tests --header-only and header timestamp handling
+#	of perf report command.
+#
+#
+
+DIR_PATH="$(dirname "$0")"
+TEST_RESULT=0
+
+# include working environment
+. "$DIR_PATH/../common/init.sh"
+
+prepare_report_data
+
+test -d "$HEADER_TAR_DIR" || mkdir -p "$HEADER_TAR_DIR"
+
+
+### header
+
+# '--header' and '--header-only' should show perf report header
+$CMD_PERF report -i "$CURRENT_TEST_DIR/perf.data" --stdio --header-only \
+	> "$LOGS_DIR/basic_header.log"
+PERF_EXIT_CODE=$?
+
+REGEX_LINE_TIMESTAMP="#\s+captured on\s*:\s*$RE_DATE_TIME"
+REGEX_LINE_HOSTNAME="#\s+hostname\s*:\s*$MY_HOSTNAME"
+REGEX_LINE_KERNEL="#\s+os release\s*:\s*${MY_KERNEL_VERSION//+/\\+}"
+REGEX_LINE_PERF="#\s+perf version\s*:\s*"
+REGEX_LINE_ARCH="#\s+arch\s*:\s*$MY_ARCH"
+REGEX_LINE_CPUS_ONLINE="#\s+nrcpus online\s*:\s*$MY_CPUS_ONLINE"
+REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$MY_CPUS_AVAILABLE"
+# disable precise check for "nrcpus avail" in BASIC runmode
+if [ "$PERFTOOL_TESTSUITE_RUNMODE" -lt "$RUNMODE_STANDARD" ]; then
+	REGEX_LINE_CPUS_AVAIL="#\s+nrcpus avail\s*:\s*$RE_NUMBER"
+fi
+"$DIR_PATH/../common/check_all_patterns_found.pl" \
+	"$REGEX_LINE_TIMESTAMP" "$REGEX_LINE_HOSTNAME" "$REGEX_LINE_KERNEL" \
+	"$REGEX_LINE_PERF" "$REGEX_LINE_ARCH" "$REGEX_LINE_CPUS_ONLINE" \
+	"$REGEX_LINE_CPUS_AVAIL" < "$LOGS_DIR/basic_header.log"
+CHECK_EXIT_CODE=$?
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "header"
+(( TEST_RESULT += $? ))
+
+# '--header' and '--header-only' should use creation time
+OLD_TIMESTAMP=$($CMD_PERF report --stdio --header-only \
+	-i "$CURRENT_TEST_DIR/perf.data" | grep "captured on")
+PERF_EXIT_CODE=$?
+
+(
+	tar -C "$CURRENT_TEST_DIR" -c perf.data | xz > "$CURRENT_TEST_DIR/perf.data.tar.xz"
+	xzcat "$CURRENT_TEST_DIR/perf.data.tar.xz" | tar x -C "$HEADER_TAR_DIR"
+)
+(( PERF_EXIT_CODE += $? ))
+
+NEW_TIMESTAMP=$($CMD_PERF report --stdio --header-only \
+	-i "$HEADER_TAR_DIR/perf.data" | grep "captured on")
+(( PERF_EXIT_CODE += $? ))
+
+test "$OLD_TIMESTAMP" = "$NEW_TIMESTAMP"
+CHECK_EXIT_CODE=$?
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "header timestamp"
+(( TEST_RESULT += $? ))
+
+# print overall results
+print_overall_results "$TEST_RESULT"
+exit $?
diff --git a/tools/perf/tests/shell/base_report/test_latency.sh b/tools/perf/tests/shell/base_report/test_latency.sh
new file mode 100755
index 000000000000..163d4facd71f
--- /dev/null
+++ b/tools/perf/tests/shell/base_report/test_latency.sh
@@ -0,0 +1,70 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf_report :: Latency profiling
+
+#
+#	test_latency of perf_report test
+#	Author: Dmitry Vyukov <dvyukov@google.com>
+#
+#	Description:
+#
+#		This test tests latency profiling report output of perf report.
+#
+#
+
+DIR_PATH="$(dirname "$0")"
+TEST_RESULT=0
+
+# include working environment
+. "$DIR_PATH/../common/init.sh"
+
+prepare_latency_data
+
+
+### latency profiling
+
+# Record with --latency should record with context switches.
+$CMD_PERF report -i "$CURRENT_TEST_DIR/perf.data.1" --stdio --header-only \
+	> "$LOGS_DIR/latency_header.log"
+PERF_EXIT_CODE=$?
+
+"$DIR_PATH/../common/check_all_patterns_found.pl" \
+	", context_switch = 1, " < "$LOGS_DIR/latency_header.log"
+CHECK_EXIT_CODE=$?
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency header"
+(( TEST_RESULT += $? ))
+
+# The default report for latency profile should show Overhead and Latency fields (in that order).
+$CMD_PERF report --stdio -i "$CURRENT_TEST_DIR/perf.data.1" \
+	> "$LOGS_DIR/latency_default.log" 2> "$LOGS_DIR/latency_default.err"
+PERF_EXIT_CODE=$?
+
+"$DIR_PATH/../common/check_all_patterns_found.pl" \
+	"# Overhead   Latency  Command" < "$LOGS_DIR/latency_default.log"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/latency_default.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "default report for latency profile"
+(( TEST_RESULT += $? ))
+
+# The latency report for latency profile should show Latency and Overhead fields (in that order).
+$CMD_PERF report --latency --stdio -i "$CURRENT_TEST_DIR/perf.data.1" \
+	> "$LOGS_DIR/latency_latency.log" 2> "$LOGS_DIR/latency_latency.err"
+PERF_EXIT_CODE=$?
+
+"$DIR_PATH/../common/check_all_patterns_found.pl" \
+	"#  Latency  Overhead  Command" < "$LOGS_DIR/latency_latency.log"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/latency_latency.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "latency report for latency profile"
+(( TEST_RESULT += $? ))
+
+# print overall results
+print_overall_results "$TEST_RESULT"
+exit $?
diff --git a/tools/perf/tests/shell/base_report/test_parallelism.sh b/tools/perf/tests/shell/base_report/test_parallelism.sh
new file mode 100755
index 000000000000..6edb9296c08e
--- /dev/null
+++ b/tools/perf/tests/shell/base_report/test_parallelism.sh
@@ -0,0 +1,46 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf_report :: Parallelism histogram
+
+#
+#	test_parallelism of perf_report test
+#	Author: Dmitry Vyukov <dvyukov@google.com>
+#
+#	Description:
+#
+#		This test tests parallelism histogram output of perf report.
+#
+#
+
+DIR_PATH="$(dirname "$0")"
+TEST_RESULT=0
+
+# include working environment
+. "$DIR_PATH/../common/init.sh"
+
+prepare_latency_data
+
+
+### parallelism histogram
+
+# Ensure parallelism histogram with parallelism filter does not fail/crash.
+$CMD_PERF report --hierarchy --sort latency,parallelism,comm,symbol \
+	--parallelism=1,2 --stdio -i "$CURRENT_TEST_DIR/perf.data.1" \
+	> "$LOGS_DIR/parallelism_hierarchy.log" \
+	2> "$LOGS_DIR/parallelism_hierarchy.err"
+PERF_EXIT_CODE=$?
+
+"$DIR_PATH/../common/check_all_patterns_found.pl" \
+	"#           Latency  Parallelism / Command / Symbol" \
+	< "$LOGS_DIR/parallelism_hierarchy.log"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/parallelism_hierarchy.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "parallelism histogram"
+(( TEST_RESULT += $? ))
+
+# print overall results
+print_overall_results "$TEST_RESULT"
+exit $?
diff --git a/tools/perf/tests/shell/base_report/test_pid.sh b/tools/perf/tests/shell/base_report/test_pid.sh
new file mode 100755
index 000000000000..7072bf7e25a4
--- /dev/null
+++ b/tools/perf/tests/shell/base_report/test_pid.sh
@@ -0,0 +1,43 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf_report :: Filter by PID (exclusive)
+
+#
+#	test_pid of perf_report test
+#	Author: Michael Petlan <mpetlan@redhat.com>
+#
+#	Description:
+#
+#		This test tests --pid= filtering of perf report command.
+#
+#
+
+DIR_PATH="$(dirname "$0")"
+TEST_RESULT=0
+
+# include working environment
+. "$DIR_PATH/../common/init.sh"
+
+prepare_report_data
+
+
+### pid
+
+# '--pid=' should limit the output for a process with the given pid only
+$CMD_PERF report --stdio -i "$CURRENT_TEST_DIR/perf.data" --pid=1 \
+	> "$LOGS_DIR/basic_pid.log" 2> "$LOGS_DIR/basic_pid.err"
+PERF_EXIT_CODE=$?
+
+grep -P -v '^#' "$LOGS_DIR/basic_pid.log" | grep -P '\s+[\d\.]+%' | \
+	"$DIR_PATH/../common/check_all_lines_matched.pl" "systemd|init"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/basic_pid.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "pid"
+(( TEST_RESULT += $? ))
+
+# print overall results
+print_overall_results "$TEST_RESULT"
+exit $?
diff --git a/tools/perf/tests/shell/base_report/test_symbols.sh b/tools/perf/tests/shell/base_report/test_symbols.sh
new file mode 100755
index 000000000000..85cfa06abb4e
--- /dev/null
+++ b/tools/perf/tests/shell/base_report/test_symbols.sh
@@ -0,0 +1,63 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# perf_report :: Symbol filtering (exclusive)
+
+#
+#	test_symbols of perf_report test
+#	Author: Michael Petlan <mpetlan@redhat.com>
+#
+#	Description:
+#
+#		This test tests --symbols and --symbol-filter options
+#	of perf report command.
+#
+#
+
+DIR_PATH="$(dirname "$0")"
+TEST_RESULT=0
+
+# include working environment
+. "$DIR_PATH/../common/init.sh"
+
+prepare_report_data
+
+
+### non-existing symbol
+
+# '--symbols' should show only the given symbols
+$CMD_PERF report --stdio -i "$CURRENT_TEST_DIR/perf.data" \
+	--symbols=dummynonexistingsymbol \
+	> "$LOGS_DIR/basic_symbols.log" 2> "$LOGS_DIR/basic_symbols.err"
+PERF_EXIT_CODE=$?
+
+"$DIR_PATH/../common/check_all_lines_matched.pl" \
+	"$RE_LINE_EMPTY" "$RE_LINE_COMMENT" < "$LOGS_DIR/basic_symbols.log"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/basic_symbols.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "non-existing symbol"
+(( TEST_RESULT += $? ))
+
+
+### symbol filter
+
+# '--symbol-filter' should filter symbols based on substrings
+$CMD_PERF report --stdio -i "$CURRENT_TEST_DIR/perf.data" --symbol-filter=map \
+	> "$LOGS_DIR/basic_symbolfilter.log" 2> "$LOGS_DIR/basic_symbolfilter.err"
+PERF_EXIT_CODE=$?
+
+grep -P -v '^#' "$LOGS_DIR/basic_symbolfilter.log" | grep -P '\s+[\d\.]+%' | \
+	"$DIR_PATH/../common/check_all_lines_matched.pl" "\[[k\.]\]\s+.*map"
+CHECK_EXIT_CODE=$?
+"$DIR_PATH/../common/check_errors_allowlisted.pl" \
+	"$DIR_PATH/stderr-allowlist.txt" < "$LOGS_DIR/basic_symbolfilter.err"
+(( CHECK_EXIT_CODE += $? ))
+
+print_results $PERF_EXIT_CODE $CHECK_EXIT_CODE "symbol filter"
+(( TEST_RESULT += $? ))
+
+# print overall results
+print_overall_results "$TEST_RESULT"
+exit $?
diff --git a/tools/perf/tests/shell/common/init.sh b/tools/perf/tests/shell/common/init.sh
index cd63f1a58869..dff9302f5a77 100644
--- a/tools/perf/tests/shell/common/init.sh
+++ b/tools/perf/tests/shell/common/init.sh
@@ -169,3 +169,63 @@ check_sdt_support()
 {
 	$CMD_PERF list sdt | grep sdt > /dev/null 2> /dev/null
 }
+
+# base report utility
+prepare_report_data()
+{
+	local sw_event="cpu-clock"
+	local perf_exit_code check_exit_code
+
+	$CMD_PERF record -asdg -F 99 -e "$sw_event" -o "$CURRENT_TEST_DIR/perf.data" \
+		-- $CMD_LONGER_SLEEP 2> "$LOGS_DIR/setup.log"
+	perf_exit_code=$?
+
+	if [ "$perf_exit_code" -ne 0 ] &&
+	   grep -qE "Access to performance monitoring|Permission denied|Operation not permitted" \
+		"$LOGS_DIR/setup.log"; then
+		print_overall_skipped
+		exit 2
+	fi
+
+	"$DIR_PATH/../common/check_all_patterns_found.pl" \
+		"$RE_LINE_RECORD1" "$RE_LINE_RECORD2" < "$LOGS_DIR/setup.log"
+	check_exit_code=$?
+
+	if ! print_results "$perf_exit_code" "$check_exit_code" \
+		"prepare the perf.data file"; then
+		print_overall_results 1
+		exit 1
+	fi
+}
+
+prepare_latency_data()
+{
+	local perf_exit_code check_exit_code
+
+	# Some minimal parallel workload.
+	$CMD_PERF record --latency -o "$CURRENT_TEST_DIR/perf.data.1" \
+		bash -c "for i in {1..100} ; do cat /proc/cpuinfo 1> /dev/null & done; sleep 1" \
+		2> "$LOGS_DIR/setup-latency.log"
+	perf_exit_code=$?
+
+	if [ "$perf_exit_code" -ne 0 ] &&
+	   grep -qE "Access to performance monitoring|Permission denied|Operation not permitted" \
+		"$LOGS_DIR/setup-latency.log"; then
+		print_overall_skipped
+		exit 2
+	fi
+
+	echo ==================
+	cat "$LOGS_DIR/setup-latency.log"
+	echo ==================
+
+	"$DIR_PATH/../common/check_all_patterns_found.pl" \
+		"$RE_LINE_RECORD1" "$RE_LINE_RECORD2" < "$LOGS_DIR/setup-latency.log"
+	check_exit_code=$?
+
+	if ! print_results "$perf_exit_code" "$check_exit_code" \
+		"prepare the perf.data.1 file"; then
+		print_overall_results 1
+		exit 1
+	fi
+}
diff --git a/tools/perf/tests/shell/common/settings.sh b/tools/perf/tests/shell/common/settings.sh
index ac88753142f0..d47c251b8435 100644
--- a/tools/perf/tests/shell/common/settings.sh
+++ b/tools/perf/tests/shell/common/settings.sh
@@ -99,7 +99,8 @@ fi
 #     dirs will be used for that
 PERFSUITE_RUN_DIR=$(readlink -f "$PERFSUITE_RUN_DIR")
 export PERFSUITE_RUN_DIR
-export CURRENT_TEST_DIR="$PERFSUITE_RUN_DIR/$TEST_NAME"
+CURRENT_TEST_DIR="$PERFSUITE_RUN_DIR/$TEST_NAME/$(basename "$0" .sh).$$"
+export CURRENT_TEST_DIR
 export MAKE_TARGET_DIR="$CURRENT_TEST_DIR/examples"
 export LOGS_DIR="$CURRENT_TEST_DIR/logs"
 export HEADER_TAR_DIR="$CURRENT_TEST_DIR/header_tar"
-- 
2.56.1.915.g69d5ec7298-goog

