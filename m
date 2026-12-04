Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365419;
	b=Bv84NFnkw5ShZM+PeDEKklkCQJkmocLp78auyZOkUEnf2KxcXm3PUsWdwKf376TNpM32
	 lpkXjJCN5Nrt0+oawv/SjpQoWBabV73EwQk8WJZe+EXsiOo8q/iLg772QYgJZFXM9fTzq
	 dQUaW99knsxrU9+KXCkql0Xn56U/2tr4SVxWjKXoa5m4noZYTQT145GNaFc6hg/+IR9fa
	 s916nMwwgcIKNjV+0wNEyN+abk1pvVyCRURUrZLTXvPxLUNA32mL/qpqRmmOt7pRpBv+1
	 HlCWOzMHXFsDMT6VWv3NTyybNk0Nx+nLa4ZnLodcutDF4ZIAQ5gJS7dYXm+iieV4J6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UYUeC/k65jzJ4rwucKOgdLHJeJdlrs5c8Wi+nw+cP0U=;
	b=hB0CDzJ+jX25RWFKTuAZDPnqp2saUtv8M3uXl8BwIehaLqmGS+x25iL46+7TdMptP+YN
	 zGeBjUrU+t7bBnQQLBU4nxG4lu2nKktFLGKMywY4slLgDrbXz3v994AIs1BpBZW8cJZgM
	 3QBQqjUB1JPCXok+ShImUyemSrXogj31mnOXYVEwDeJkwPI/7YhyqMEcVwAFzn8qD7Tvd
	 38KAf2sbWigbPi3HaGGWGbYez+OQhDBkSK4/1sVlvuYsHj1QSlbs1u83EBa7Y2tChVg6g
	 eUaZ167bSvDtYTuMdj1ixS12gFiovEGWu9U5R26PG7Q7zGZQG1RpG+C/RzNnZvuHyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gnt4PYmF;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE84606A69A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE84606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gnt4PYmF
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so1678867eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796365418; x=1796970218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UYUeC/k65jzJ4rwucKOgdLHJeJdlrs5c8Wi+nw+cP0U=;
        b=gnt4PYmFHI3rLagT6/KSbkFymdJifuvaLfhypOd6cmygRsxSh6zKQpeJcXdyNwy1gV
         1jjeUTtSECEzaGsYHQtiNWCl/cUX2u04OU6DCqeHnX5VFR7KT8NWZvHUG+pROJLYvmPe
         encXSyaPDh3JSaZHHRUdt5r9lALcZHk4Q0LeXITFXgXUYA+JRg1IP1kmlUzc7I/mBOiJ
         y/DlPibDOaIJymD2d2wgpYZUByjAY6YLF7jEfmhs5/4QA2LFyi36Z2dJA8Brty+hG/jt
         fY01hAn81XmDmMnLZp+FD/6Hqbi7nJ/E2UnICH58JD7Ce6NhwO+TJf+ZB6yWKc0p7prL
         f6EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365418; x=1796970218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UYUeC/k65jzJ4rwucKOgdLHJeJdlrs5c8Wi+nw+cP0U=;
        b=gh01l6GzcXN2PIMnD6MxIoFwYLjDPNwPXSMGYTm2uYMuvzZaY3cnrkWSlWzkY85q4h
         Z9psESIshNKnhQuwqh8tyW4+ohjBHA7tHM/W5dFi66E5LwbNZOBUgmFStuY+0pgZmzHo
         Rk7JQQ9Qg0WqqeDhSlbXLU4hVXg3UaA+QiJBMoJT+IjWnUYscYmrX2bbLVGsJiyt9Swc
         Nhd9mTQGWxT+MPoJfi8GZpvmprHQ2K1azQ6OOYsBvc4IhiYm1vN1J51i/WR84Zo43SNe
         9FohO6bFGuaIBNLNBylfjIPgodll0zZG8E5b5k/ykurNgNNwQ0ju2fffQY/6yK8LwzGI
         j9aA==
X-Gm-Message-State: APuU4Z+0l3S/rBAKrXlnpn799FgMkQJ3yQ5E51R6d9gof0RndS74pL/8
	3vVl93br20kqaizfmeat9W81PFQ23llvJzxYaOCAja6DcOklxIACoOH4zpYsDeOXTvkVcmnMINc
	U/BqRq8SbOg==
X-Received: from dycpp2.prod.google.com ([2002:a05:7301:dd82:b0:381:6d21:2e90])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:430b:b0:384:988d:6ec2
 with SMTP id 5a478bee46e88-387521f68dfmr1746538eec.33.1796365417395; Thu, 03
 Dec 2026 22:23:37 -0800 (PST)
Date: Thu,  3 Dec 2026 22:23:24 -0800
In-Reply-To: <20261204062328.2508164-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204062328.2508164-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204062328.2508164-4-irogers@google.com>
Subject: [PATCH v3 3/7] perf bench synthesize: Initialize symbols so build IDs
 can be read
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	acme@kernel.org, namhyung@kernel.org, jolsa@kernel.org, 
	adrian.hunter@intel.com, james.clark@linaro.org, dsahern@gmail.com, 
	andrii@kernel.org, Ian Rogers <irogers@google.com>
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

