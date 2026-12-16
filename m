Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400428;
	b=N9SSyLO8Ki/efg+4LyBQ5L3F8xPKRTMw8XP+Iqc3LdnEYVxOasHkwJXV2UNNSo1VBFkw
	 VH7e8vk+V5JCwzbZHT5/myKRDeX2Qmr7I6n0gJVW++CYNJPDs2z0G1s/Zo4mpg347xOkK
	 aagIXTMKiqi4NBqxO1bNegGZw2+PeD6M0vQx2Gav28zEf6zVzbkHeE5caYEG7w/leIhgH
	 8slErPBte1PO3aiQWVFnLBInODnr1T7IBGFAdpLHxAr3NGihzSrCEMsyfUNJml4KrCGvn
	 HyS6oWieERnY75aTTsQXxdRwtLj999PaDZNGhUflleVp2cqq+iMZMRoxge7PJZhsKdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6xxpRl0ZHxDctQHP7Pv/onYhEuqDIuz+qTB9DnJAHkc=;
	b=ix68V+ZfPZ4rFXbWQRSOyD/MeTH9CsHcnfIbqhSq7NyeTJ6hrjUGG5z2R5CvwHgL/JBp
	 LfvRrrGQUDFq8nuPH3mDwhzRoKk0mV41VjavL0V9eiL737jqk3llPAFFfT/VvpeVbGAzl
	 4ocwqhnwv+wohDaCUWIoUh2iljeXuIjGEKXTJtXmQL1LCf+u/ymvznui8XzLodeEu79ge
	 61h3/5D5aUwsk4F4/khycMgtkvpW/FZ/rahjEKZPt6601Hf9GGvFZNVSr8ancYfepmX4L
	 I66+bmXtJdwKpPMv9tfEKJc6RtbalQTHy7BFGIi37IKb2aTlk/UvjuRcn/JuQg0JOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EFQDcqEI;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEB0606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEB0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EFQDcqEI
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4f327bb8235so1756989fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400427; x=1798005227; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xxpRl0ZHxDctQHP7Pv/onYhEuqDIuz+qTB9DnJAHkc=;
        b=EFQDcqEI5EXdqhv10fAtYm0yw0DOuBSW180xEi+9cDC3bK1YCEyYlnIWWbSBZt0vvU
         b+P+XJmKYWdWbABqS/MhuWx1pTEGXmcizbnYcQKPSi0VZ1X+hTzQ5WHVPpszLuLkoB+P
         cZUzpLoFO71VuPIkkR/s/pTnStsQXWg3rlLO6sHgBd/hNzes62s7yTZMnyrSccOnEglL
         gP2MK/Kc06sfDvkMqv57rowzmD1Y+Ik7HCX0LfuJ/1Qq6ZgVXRWelNzC+gklKiYGgE7m
         Smsf7N51GqHzMaJMd+OPktLUEjhE3vcdgPMdO0JaD+mkmeN9T+y8YGZrAEnlrVmBRM0p
         e1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400427; x=1798005227;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xxpRl0ZHxDctQHP7Pv/onYhEuqDIuz+qTB9DnJAHkc=;
        b=VZmRRA6VwR5GjzdC6uBeZBbmoweqiwIDVC97EmSGtmh8KCT14uV2SWkTEf18xpKtKL
         wXatsmiJ3jYGsR7T8RCQT7eiCBhzHxomyY6G7HOvBUC1/KPNCxp51dBoAYRSnSVwjpmD
         ui/P6Z9NH6zYillkhd8znfC/ksssKt/D1818kTgVHrCMuIKJTvtzrIxvUZtmojm4a0ET
         gLExpUz+RIfrcuyUNq7RXUHbaG1mYetSg7KycCgm2SAVEUUw9Ein6wgmzTDTL4ZJBIfP
         aWLZo9E6OAYqtsO26euuftgF1nJiMYtZqL3lQPcy1oGxoKSmMXfWdWSe+VeS4xoQw45/
         yzYA==
X-Forwarded-Encrypted: i=1; AL+hErFkoCGeVUP2EgIUX2tm4ew5vFLEhpYBAzzGhQJXglT//iZMZi5MQWNMPpRn+/8+h2KefJtMOzeJ3Lpsw/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNZP3VSmihUE+ig0Yksb4cQcUFfokn/0A9WSjVE8tzKdIWc+j7
	y9hMu0M2WyzKpWChKOWq9CKS43mAkq4Zi3Q2TuiC0JwEpGpSynaMdfOVAsbCsrYwAmHEVFhJgd6
	bfMPrx4PT2w==
X-Received: from oafa32.prod.google.com ([2002:a05:6870:a1a0:b0:4a6:d38f:a0b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:c2b3:b0:4a7:c737:5a13
 with SMTP id 586e51a60fabf-5091d3589b4mr1460513fac.4.1797400427008; Tue, 15
 Dec 2026 21:53:47 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:00 -0800
In-Reply-To: <20261216055313.281856-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216055313.281856-12-irogers@google.com>
Subject: [PATCH v14 11/24] perf config: Add core.lazy-load-symbols config and
 CLI options
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Previously only perf report, perf script, and perf top exposed
--lazy-load-symbols, and perfconfig had no knob to toggle
symbol_conf.lazy_load_symbols for other subcommands.

Add:
- core.lazy-load-symbols in tools/perf/util/config.c (documented in
  perf-config.txt) so any perf subcommand can enable or disable lazy
  symbol loading via perfconfig or PERF_CONFIG.
- --[no-]lazy-load-symbols to perf annotate, perf c2c report, perf
  diff, perf probe, perf trace, and perf bench internals symbols
  (along with documentation in perf-{annotate,c2c,diff,probe,trace,
  bench}.txt).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-annotate.txt | 5 +++++
 tools/perf/Documentation/perf-bench.txt    | 2 ++
 tools/perf/Documentation/perf-c2c.txt      | 5 +++++
 tools/perf/Documentation/perf-config.txt   | 6 ++++++
 tools/perf/Documentation/perf-diff.txt     | 5 +++++
 tools/perf/Documentation/perf-probe.txt    | 5 +++++
 tools/perf/Documentation/perf-trace.txt    | 5 +++++
 tools/perf/bench/symbols.c                 | 9 ++++++++-
 tools/perf/builtin-annotate.c              | 2 ++
 tools/perf/builtin-c2c.c                   | 2 ++
 tools/perf/builtin-diff.c                  | 2 ++
 tools/perf/builtin-probe.c                 | 2 ++
 tools/perf/builtin-trace.c                 | 2 ++
 tools/perf/tests/builtin-test.c            | 7 ++++---
 tools/perf/util/config.c                   | 3 +++
 15 files changed, 58 insertions(+), 4 deletions(-)

diff --git a/tools/perf/Documentation/perf-annotate.txt b/tools/perf/Documentation/perf-annotate.txt
index d27eff28ba4f..48251acf66d3 100644
--- a/tools/perf/Documentation/perf-annotate.txt
+++ b/tools/perf/Documentation/perf-annotate.txt
@@ -147,6 +147,11 @@ include::itrace.txt[]
 --demangle-kernel::
 	Demangle kernel symbol names to human readable form (for C++ kernels).
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 --percent-type::
 	Set annotation percent type from following choices:
 	  global-period, local-period, global-hits, local-hits
diff --git a/tools/perf/Documentation/perf-bench.txt b/tools/perf/Documentation/perf-bench.txt
index ca53d6de2851..9d4056f6eb83 100644
--- a/tools/perf/Documentation/perf-bench.txt
+++ b/tools/perf/Documentation/perf-bench.txt
@@ -355,6 +355,8 @@ Suite for evaluating perf's event synthesis performance. The
 
 *symbols*::
 Suite for evaluating ELF symbol loading, sorting, and lookup performance.
+The --[no-]lazy-load-symbols option controls whether symbol names are read
+lazily from the binary only when needed.
 
 *maps*::
 Suite for evaluating maps insertion, sorting, and lookup performance.
diff --git a/tools/perf/Documentation/perf-c2c.txt b/tools/perf/Documentation/perf-c2c.txt
index 7a0cf31be7ed..c6ac619618c2 100644
--- a/tools/perf/Documentation/perf-c2c.txt
+++ b/tools/perf/Documentation/perf-c2c.txt
@@ -154,6 +154,11 @@ REPORT OPTIONS
 --objdump=<path>::
         Path to objdump binary.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 C2C RECORD
 ----------
 The perf c2c record command setup options related to HITM cacheline analysis
diff --git a/tools/perf/Documentation/perf-config.txt b/tools/perf/Documentation/perf-config.txt
index e68d6bfa32c3..9d1e0a8a85f8 100644
--- a/tools/perf/Documentation/perf-config.txt
+++ b/tools/perf/Documentation/perf-config.txt
@@ -222,6 +222,12 @@ core.*::
 	addr2line-timeout::
 		Sets a timeout (in milliseconds) for parsing 'addr2line'
 		output.  The default timeout is 5s.
+	lazy-load-symbols::
+		Read and demangle userspace ELF symbol names only when perf
+		needs them, reducing memory use when samples reference only a
+		small fraction of a binary's symbols. Defaults to 'false'. Can
+		be overridden by --[no-]lazy-load-symbols on supported
+		subcommands.
 
 	hybrid-merge::
 		Merge matching events from all hybrid core PMUs into one display
diff --git a/tools/perf/Documentation/perf-diff.txt b/tools/perf/Documentation/perf-diff.txt
index 8e4a3f093135..688da8a3ea82 100644
--- a/tools/perf/Documentation/perf-diff.txt
+++ b/tools/perf/Documentation/perf-diff.txt
@@ -189,6 +189,11 @@ OPTIONS
 	Enable hot streams comparison. Stream can be a callchain which is
 	aggregated by the branch records from samples.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 COMPARISON
 ----------
 The comparison is governed by the baseline file. The baseline perf.data
diff --git a/tools/perf/Documentation/perf-probe.txt b/tools/perf/Documentation/perf-probe.txt
index 2e5790325430..aa47b487f21b 100644
--- a/tools/perf/Documentation/perf-probe.txt
+++ b/tools/perf/Documentation/perf-probe.txt
@@ -154,6 +154,11 @@ OPTIONS
 	Demangle kernel symbols. --no-demangle-kernel is also available
 	for disabling kernel demangling.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 In absence of -m/-x options, perf probe checks if the first argument after
 the options is an absolute path name. If its an absolute path, perf probe
 uses it as a target module/target user space binary to probe.
diff --git a/tools/perf/Documentation/perf-trace.txt b/tools/perf/Documentation/perf-trace.txt
index fabb37258751..92a5b584a626 100644
--- a/tools/perf/Documentation/perf-trace.txt
+++ b/tools/perf/Documentation/perf-trace.txt
@@ -237,6 +237,11 @@ the thread executes on the designated CPUs. Default is to monitor all CPUs.
 	because the file may be huge. A time out is needed in such cases.
 	This option sets the time out limit. The default value is 500 ms.
 
+--lazy-load-symbols::
+	Read and demangle userspace ELF symbol names only when perf needs
+	them. Use --no-lazy-load-symbols to read every symbol name eagerly.
+	Can also be configured via core.lazy-load-symbols in perfconfig.
+
 --sort-events::
 	Do sorting on batches of events, use when noticing out of order events that
 	may happen, for instance, when a thread gets migrated to a different CPU
diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
index c5043fc08198..0dcdd0976211 100644
--- a/tools/perf/bench/symbols.c
+++ b/tools/perf/bench/symbols.c
@@ -41,6 +41,8 @@ static const struct option options[] = {
 		     "Number of incremental symbol appends per iteration (default: 200)"),
 	OPT_BOOLEAN(0, "no-demangle", &no_demangle,
 		    "Disable symbol demangling during ELF load"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_END()
 };
 
@@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
 	char exe_buf[PATH_MAX];
 	const char *path;
 	bool orig_demangle;
+	bool orig_lazy = symbol_conf.lazy_load_symbols;
 	bool skipped = false;
 	int err;
 
 	argc = parse_options(argc, argv, options, bench_usage, 0);
 	if (argc) {
 		usage_with_options(bench_usage, options);
+		symbol_conf.lazy_load_symbols = orig_lazy;
 		exit(EXIT_FAILURE);
 	}
 
-	if (symbol__init(NULL) < 0)
+	if (symbol__init(NULL) < 0) {
+		symbol_conf.lazy_load_symbols = orig_lazy;
 		return -1;
+	}
 
 	orig_demangle = symbol_conf.demangle;
 	if (no_demangle)
@@ -268,6 +274,7 @@ int bench_symbols(int argc, const char **argv)
 		err = do_synthetic_symbols_bench();
 
 	symbol_conf.demangle = orig_demangle;
+	symbol_conf.lazy_load_symbols = orig_lazy;
 	symbol__exit();
 	return err;
 }
diff --git a/tools/perf/builtin-annotate.c b/tools/perf/builtin-annotate.c
index bbac3d391082..068fac3c6cd6 100644
--- a/tools/perf/builtin-annotate.c
+++ b/tools/perf/builtin-annotate.c
@@ -799,6 +799,8 @@ int cmd_annotate(int argc, const char **argv)
 		    "Enable symbol demangling"),
 	OPT_BOOLEAN(0, "demangle-kernel", &symbol_conf.demangle_kernel,
 		    "Enable kernel symbol demangling"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_BOOLEAN(0, "show-total-period", &symbol_conf.show_total_period,
 		    "Show a column with the sum of periods"),
 	OPT_BOOLEAN('n', "show-nr-samples", &symbol_conf.show_nr_samples,
diff --git a/tools/perf/builtin-c2c.c b/tools/perf/builtin-c2c.c
index 403cdf06db49..9b57178513aa 100644
--- a/tools/perf/builtin-c2c.c
+++ b/tools/perf/builtin-c2c.c
@@ -3324,6 +3324,8 @@ static int perf_c2c__report(int argc, const char **argv)
 		   "Specify disassembler style (e.g. -M intel for intel syntax)"),
 	OPT_STRING(0, "objdump", &objdump_path, "path",
 		   "objdump binary to use for disassembly and annotations"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_PARENT(c2c_options),
 	OPT_END()
 	};
diff --git a/tools/perf/builtin-diff.c b/tools/perf/builtin-diff.c
index 9fa8e900637b..3a75b30e5221 100644
--- a/tools/perf/builtin-diff.c
+++ b/tools/perf/builtin-diff.c
@@ -1296,6 +1296,8 @@ static const struct option options[] = {
 		   "only consider symbols in these tids"),
 	OPT_BOOLEAN(0, "stream", &pdiff.stream,
 		    "Enable hot streams comparison."),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_END()
 };
 
diff --git a/tools/perf/builtin-probe.c b/tools/perf/builtin-probe.c
index a67b565278ae..66b70392bc33 100644
--- a/tools/perf/builtin-probe.c
+++ b/tools/perf/builtin-probe.c
@@ -596,6 +596,8 @@ __cmd_probe(int argc, const char **argv)
 		    "Enable symbol demangling"),
 	OPT_BOOLEAN(0, "demangle-kernel", &symbol_conf.demangle_kernel,
 		    "Enable kernel symbol demangling"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_BOOLEAN(0, "cache", &probe_conf.cache, "Manipulate probe cache"),
 	OPT_CALLBACK(0, "symfs", NULL, "directory[,layout]", SYMFS_HELP,
 		     symbol__config_symfs),
diff --git a/tools/perf/builtin-trace.c b/tools/perf/builtin-trace.c
index 101511c79c63..56f231afc59a 100644
--- a/tools/perf/builtin-trace.c
+++ b/tools/perf/builtin-trace.c
@@ -5883,6 +5883,8 @@ int cmd_trace(int argc, const char **argv)
 			"print the PERF_RECORD_SAMPLE PERF_SAMPLE_ info, for debugging"),
 	OPT_UINTEGER(0, "proc-map-timeout", &proc_map_timeout,
 			"per thread proc mmap processing timeout in ms"),
+	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
+		    "Read symbol names only when they are needed"),
 	OPT_CALLBACK('G', "cgroup", &trace, "name", "monitor event in cgroup name only",
 		     trace__parse_cgroups),
 	OPT_INTEGER('D', "delay", &trace.opts.target.initial_delay,
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 26e608167d9f..c88e96988a99 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -2468,17 +2468,18 @@ int cmd_test(int argc, const char **argv)
 
 	/*
 	 * Isolate the test suite from the user's ~/.perfconfig to ensure
-	 * behavior isn't impacted by custom variables (e.g. core.hybrid-merge).
+	 * behavior isn't impacted by custom variables (e.g. core.hybrid-merge
+	 * or core.lazy-load-symbols).
 	 * Setting PERF_CONFIG isolates the perf commands run by the shell
 	 * tests, config_exclusive_filename does the same for this process.
-	 * Config values already read by main's perf_config are reset here, so
-	 * far only the hybrid-merge value is known to alter test output.
+	 * Config values already read by main's perf_config are reset here.
 	 */
 	if (setenv("PERF_CONFIG", "/dev/null", 1) < 0)
 		return -1;
 	config_exclusive_filename = "/dev/null";
 	perf_config__exit();
 	symbol_conf.hybrid_merge = false;
+	symbol_conf.lazy_load_symbols = false;
 
 	/* Unbuffered output */
 	setvbuf(stdout, NULL, _IONBF, 0);
diff --git a/tools/perf/util/config.c b/tools/perf/util/config.c
index 83963e607506..214f3a331b55 100644
--- a/tools/perf/util/config.c
+++ b/tools/perf/util/config.c
@@ -493,6 +493,9 @@ static int perf_default_core_config(const char *var, const char *value)
 	if (!strcmp(var, "core.addr2line-disable-warn"))
 		symbol_conf.addr2line_disable_warn = perf_config_bool(var, value);
 
+	if (!strcmp(var, "core.lazy-load-symbols"))
+		symbol_conf.lazy_load_symbols = perf_config_bool(var, value);
+
 	if (!strcmp(var, "core.hybrid-merge")) {
 		/*
 		 * Note, this is for sampling tools like perf report and top.
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

