Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360402;
	b=1v/H34YcQOxh1CvWcbxqv0dSlVVCccBPo28SUDAHWoACPu/Zo1GCa9g4OgX8kbBEaQA1
	 DiWhmWhpD+iIUTgtPMHDiZCgGLQATdZQxca/bPl9QlZfkVLFCzeC6MDEiknrhdmWg0noR
	 6zGi5ghJ3wUi67RCjo/Q92etMHr67XH9wCfPX+uLACPOhULIiSX40zdhFGlCPvHPCO3TC
	 3VS1WKSsr65JAmUMXAZI/f7a+CSoFUE26YYWs37i3nKNRi6kFzbeB4JqZqXEjzW89jWZt
	 OyJD761qUOxVP5K2Aw4eneOwoKWRdZY1+AOYpgjUBEb2opTsK6KW/WWEs1bi5M09COg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UYUeC/k65jzJ4rwucKOgdLHJeJdlrs5c8Wi+nw+cP0U=;
	b=pMXVns1aaZnP+rschX5t5j1ZLS9CJMuLtcP47PAyV36+kuzpKrBvfdzC7oy8zEC6XbLJ
	 kPJ4xxoy4PV+JX0E1L+FQe/eLoBdyjKVhxP99sxmhfLb726aiW6GIBD2Z0F7tw5kPbKTe
	 Oy8thhCHvigWX35113fyKToJDueMYOZtLFaYoFOrB4yxqopmAmm2fE7LdwspPzqozRWM8
	 6jq95n0ftBWYdGlVp8u9FCqaTaAUE+DMfXjjZE6Zman2oKwu/9ZJqIlyDrFsCp3M7dxMn
	 9HFDnIbYSsJsANRHColp3GwYX8yLJWAaS1EzJOitLqJKEEla6gTt9YF7Fk9XXw24TAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j+yYGCGv;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6563606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6563606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j+yYGCGv
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso706759eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796360401; x=1796965201; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYUeC/k65jzJ4rwucKOgdLHJeJdlrs5c8Wi+nw+cP0U=;
        b=j+yYGCGvwbA8ZkosSyUdS+ObwG4qpRD5Q9GfEunKGMxwY/HYUr3itgojb5EeDdq/7W
         gH7Ty7c+lm2Hsx0HItZ/PYR3vArfXsSJvikpOiQrFbZ+DQssWoLmw1NNFKXz4yk6axNJ
         BpV7kXCgxRprw5xwXV/aJU0bKSW9aTBwcqjyUyOUR5S8G+NOnj3vwyyV5XS/T1rBwIOJ
         yabLomVyHxs8gcjJrfKWoJjWvhTmbl4rZ0EOyC7oPfwpzKHsnm20ik1k3kNJHVlqzxhc
         r7oA8QSXqB6KRtTCEIUkf/tKw6FyjkTNkeC4Z2IhzBDluZMrEtvxB+YKuJUouiFPRpgm
         fGvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796360401; x=1796965201;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYUeC/k65jzJ4rwucKOgdLHJeJdlrs5c8Wi+nw+cP0U=;
        b=GJeVP+txpnBgqZvcbdwgKcWaUY965qiFLNoDmSGXEMD0w5mSyinFWt7RKFyM6E1XJG
         Rm07Cyws2a7VzZe6oEBQcd4OJSNWhl8c9iRcTjSx+hSxCWuMn/eGi4tUJlFIgctipml6
         qvzjmYNt8+RTCrdX/XUFrZCvlPYFsfyS4AEfLomKwHpT0sUZFzPqVxaAICB9JApgpOZu
         ZAgJ7WpvUsSbRhQGfYU3Y4q7VACd3xngPKy6kX9AvawIO/W67rlSO1ABObHgASxr4538
         ceJDXpFh3Y4PyPfoOdWBsY+iihF7v7/OYaygazuojwMY1dSt90oYQkRtHLIQhFJWsS2I
         Eb9g==
X-Gm-Message-State: APuU4Z/8TGvLMwwDY3q1t5+FHMutGlOgmEjR10idewNCAvh3WgsjZ4sv
	TOCVDlGr2KsA+o1mGW0b7nFx9ESlBT4tEWgAaLmgrNvhWmpMI1rgz8h3XJiLryaMWIGS7Pd47Cy
	BGuv8LM5qCg==
X-Received: from dleb8-n1.prod.google.com ([2002:a05:701b:4248:10b0:1b2:48fb:f4d0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e44:10b0:1b5:4aba:b087
 with SMTP id a92af1059eb24-1b5d7061cb7mr960476c88.3.1796360400637; Thu, 03
 Dec 2026 21:00:00 -0800 (PST)
Date: Thu,  3 Dec 2026 20:59:45 -0800
In-Reply-To: <20261204045948.2254888-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204045948.2254888-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204045948.2254888-4-irogers@google.com>
Subject: [PATCH v2 3/6] perf bench synthesize: Initialize symbols so build IDs
 can be read
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	dsahern@gmail.com, andrii@kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Since build IDs became the default in synthesized MMAP2 events, the
synthesize benchmark reads the build ID of every mapped file. The
benchmark never called symbol__init(), so elf_version() was never
called, elf_begin() fails and every build ID read fails. As no build ID
is found the DSO build ID cache is never populated, and so every mapping
re-opens its file and enters the mount namespace again on every
iteration. This made the benchmark measure a failure path that doesn't
occur in 'perf record', for example on an Intel Core i7-14700:

Before:
  Average synthesis took: 3876.387 usec (+- 13.053 usec)
  Average data synthesis took: 24886.623 usec (+- 1238.682 usec)

After (median of 10 runs):
  Average synthesis took: 258.8 usec
  Average data synthesis took: 1621.8 usec

Create a single host perf_env in bench_synthesize(), pass it to
symbol__init() so libelf is initialized and vmlinux paths match the
host, and share it with the sessions the single and multi-threaded
benchmarks create rather than each creating their own.

Fixes: 53b00ff358dc ("perf record: Make --buildid-mmap the default")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    This change was developed with the help of an AI coding assistant
    (Gemini in Jetski), which wrote the initial code, tests and
    changelog; it was reviewed, built and tested by the author.

 tools/perf/bench/synthesize.c | 52 +++++++++++++++++++----------------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/tools/perf/bench/synthesize.c b/tools/perf/bench/synthesize.c
index 265d49a913d9..fdc5465db3f0 100644
--- a/tools/perf/bench/synthesize.c
+++ b/tools/perf/bench/synthesize.c
@@ -12,6 +12,7 @@
 #include "../util/debug.h"
 #include "../util/session.h"
 #include "../util/stat.h"
+#include "../util/symbol.h"
 #include "../util/synthetic-events.h"
 #include "../util/target.h"
 #include "../util/thread_map.h"
@@ -108,23 +109,20 @@ static int do_run_single_threaded(struct perf_session *session,
 	return 0;
 }
 
-static int run_single_threaded(void)
+static int run_single_threaded(struct perf_env *host_env)
 {
 	struct perf_session *session;
 	struct target target = {
 		.pid = "self",
 	};
 	struct perf_thread_map *threads;
-	struct perf_env host_env;
 	int err;
 
 	perf_set_singlethreaded();
-	perf_env__init(&host_env);
 	session = __perf_session__new(/*data=*/NULL, /*tool=*/NULL,
-				      /*trace_event_repipe=*/false, &host_env);
+				      /*trace_event_repipe=*/false, host_env);
 	if (IS_ERR(session)) {
 		pr_err("Session creation failed.\n");
-		perf_env__exit(&host_env);
 		return PTR_ERR(session);
 	}
 	threads = thread_map__new_by_pid(getpid());
@@ -149,12 +147,12 @@ static int run_single_threaded(void)
 		perf_thread_map__put(threads);
 
 	perf_session__delete(session);
-	perf_env__exit(&host_env);
 	return err;
 }
 
-static int do_run_multi_threaded(struct target *target,
-				unsigned int nr_threads_synthesize)
+static int do_run_multi_threaded(struct perf_env *host_env,
+				 struct target *target,
+				 unsigned int nr_threads_synthesize)
 {
 	struct timeval start, end, diff;
 	u64 runtime_us;
@@ -163,18 +161,14 @@ static int do_run_multi_threaded(struct target *target,
 	int err = 0;
 	struct stats time_stats, event_stats;
 	struct perf_session *session;
-	struct perf_env host_env;
 
-	perf_env__init(&host_env);
 	init_stats(&time_stats);
 	init_stats(&event_stats);
 	for (i = 0; i < multi_iterations; i++) {
 		session = __perf_session__new(/*data=*/NULL, /*tool=*/NULL,
-					      /*trace_event_repipe=*/false, &host_env);
-		if (IS_ERR(session)) {
-			err = PTR_ERR(session);
-			goto err_out;
-		}
+					      /*trace_event_repipe=*/false, host_env);
+		if (IS_ERR(session))
+			return PTR_ERR(session);
 		atomic_set(&event_count, 0);
 		gettimeofday(&start, NULL);
 		err = __machine__synthesize_threads(&session->machines.host,
@@ -185,7 +179,7 @@ static int do_run_multi_threaded(struct target *target,
 						nr_threads_synthesize);
 		if (err) {
 			perf_session__delete(session);
-			goto err_out;
+			return err;
 		}
 
 		gettimeofday(&end, NULL);
@@ -208,12 +202,10 @@ static int do_run_multi_threaded(struct target *target,
 
 	printf("    Average time per event %.3f usec\n",
 		time_average / event_average);
-err_out:
-	perf_env__exit(&host_env);
-	return err;
+	return 0;
 }
 
-static int run_multi_threaded(void)
+static int run_multi_threaded(struct perf_env *host_env)
 {
 	struct target target = {
 		.cpu_list = "0"
@@ -239,7 +231,7 @@ static int run_multi_threaded(void)
 		printf("  Number of synthesis threads: %u\n",
 			nr_threads_synthesize);
 
-		err = do_run_multi_threaded(&target, nr_threads_synthesize);
+		err = do_run_multi_threaded(host_env, &target, nr_threads_synthesize);
 		if (err)
 			return err;
 	}
@@ -249,6 +241,7 @@ static int run_multi_threaded(void)
 
 int bench_synthesize(int argc, const char **argv)
 {
+	struct perf_env host_env;
 	int err = 0;
 
 	argc = parse_options(argc, argv, options, bench_usage, 0);
@@ -264,11 +257,24 @@ int bench_synthesize(int argc, const char **argv)
 	if (!run_st && !run_mt)
 		run_st = true;
 
+	/*
+	 * Initialize libelf, otherwise reading build IDs fails and the DSO
+	 * build ID cache is never populated.
+	 */
+	perf_env__init(&host_env);
+	err = symbol__init(&host_env);
+	if (err < 0) {
+		perf_env__exit(&host_env);
+		return err;
+	}
+
 	if (run_st)
-		err = run_single_threaded();
+		err = run_single_threaded(&host_env);
 
 	if (!err && run_mt)
-		err = run_multi_threaded();
+		err = run_multi_threaded(&host_env);
 
+	symbol__exit();
+	perf_env__exit(&host_env);
 	return err;
 }
-- 
2.56.1.915.g69d5ec7298-goog

