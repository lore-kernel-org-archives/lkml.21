Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400462;
	b=AMBcaAYB/d2wGgExxaSRra8I8y2XzHLMcWxw1VDBE4fXwnsugqqe/HDeIapXVzUmqz9P
	 YFS1yNUQaaNt/LFHHpIVUjJiFGBpDp9Z8uGlCbfgjRPtTnPOth48QpSIddhmwfrJ4oq+9
	 I0TtkyHtInh5DaJphZoiDuJUuyQGXLifZPtY/7IaFJ4Ay3lE2g2oxYdYfkOlM+TB7e2eK
	 3SJzTj8NyZ9IOhzdOc0J0Q0rZf6bLgBlpFjq/nlcSQCGxm9ErVV+8o4TYLiYFL4lPbGcY
	 Q4i1V2xNSnXBAibPLEoK2cgQNThuSilHzQjATxmsuE4e6RW8rdrilwS5lyx6k8bo4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bNbpjxbT8LbSYDQoyrjgHXsnpC8eSyxnqs3/QSx6aKo=;
	b=ayEB8ASAF7iCDpmuKq8P8le0vzgegsDOsyyE7KHsNdadYQ02j/11lpoos8qWE6VAXueY
	 bMsHu9mPbOlP8F7XFjg8pM3j6SSqlUX+t39eHTA7Sr8ZAhLTyQjDC3bjiVfHxpi6hh+NH
	 EOWLRvz5U8fbSTPVMacCrZLvJKmwjzdT3Ue0cbKH7ZYg7bXjxAd/YJ4+KMaE3NhQtsL2Y
	 zlT5huGgtsz0pWmpxoG4W5BGkqYhhmFGJl5tWPeL+D8z2EY80MIPmhbxNmjLhPhwIjT7m
	 yBWyVKdkNRpsfdGjNqC755tyT/f7rmGYEi4Yczr2dY9hGySWoyg4zZnqv2xucJhiUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iHJTYL+e;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700E4606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700E4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iHJTYL+e
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3425098ae4bso267736eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400462; x=1798005262; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bNbpjxbT8LbSYDQoyrjgHXsnpC8eSyxnqs3/QSx6aKo=;
        b=iHJTYL+e2FwOp+e37DfhXRoZJcojr8Su+v+wIJtXFaCiPiiZLsXie3PGlv18E3ojEm
         URHqX9uyF9rRu/qzY7/6/9wfIiU3L7PRscpr7byqYqAxhRoOYr5Q9C/WJnwhPMhJXBOa
         eYKXDvNqqayhbqeky+haqNAn7tKs/ryKGCt7Ee3sxJfKruSrbCuZAjL7U40KeXXoTjoO
         3YevNVXV7QedDQ58TJ2ClhaUzj7b/ycA0tOyayvxRoaAAHXBhdDq3i/Mvgfn7s5PIyNA
         AjTAt2TwHuU1vc+OrmDsDiMHjoZKP9B9TOSkJHF8yeBvXvbaABatGRnrMJaP4I8D5bou
         Cl+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400462; x=1798005262;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNbpjxbT8LbSYDQoyrjgHXsnpC8eSyxnqs3/QSx6aKo=;
        b=T9l3GeUMUl/0D4/ik+v52GVVpMapW5uap4GG3SxYpvXNlyouFwXa6F4hYBZx4L1YwG
         v/nQ6eebH5uwY+nKtfUlTw2XaitqVMCi1bpLrJ7CuSO559rResx2I2x8q2ieNaBwzEZP
         FIbpghewi4k3hOmYf1dB9LuJr52rhh3aEIwXkd8hd+/7CN1iyeJ/g40lMWhzE1OVdvJz
         K0na+otkUZk1TtuOeTdx2gDCs+7PkkLLYb83op+csZuGfMpcXMY21bgZWwti1GYAWVoP
         r5xOqnzeyxt13m0BPkMTTeyYp+/NTfulc6EN45CUV17ESQ4ddKHEE4JMHsCy7FLyDp+C
         rFSg==
X-Forwarded-Encrypted: i=1; AL+hErEaLMy5xBYy2QZPT2/61QZGpNHjoHgkzQFhFCU2s+7uxg4Pv6dnrPhQhr/gqIhVKL940uIrgSjzyf6KgTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX/PKpN+CfYE1fG1fyuUppOalfLrUvQkIRmb7vD3g5Ehqs6Z2Y
	BHMTn8+naYuzW+1hMClC2TeKjiCpVvmsoOjsCp29u+MobwbRc+tDiC8OdrIk0rUa1D6ag5Tj2CZ
	msfwnf5UGow==
X-Received: from dled7-n2.prod.google.com ([2002:a05:701b:42c7:20b0:1b7:770a:fdf7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:286:20b0:1b7:81c7:6200
 with SMTP id a92af1059eb24-1b8eec8b409mr1078017c88.10.1797400461197; Tue, 15
 Dec 2026 21:54:21 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:13 -0800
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
Message-ID: <20261216055313.281856-25-irogers@google.com>
Subject: [PATCH v14 24/24] perf test symbols: Add session allocation wrapper
 and lock contention tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add test_session_alloc_shrink() to tools/perf/tests/symbols.c covering:
- machine__session() and dso__session() resolution.
- perf_session__malloc(), zalloc(), calloc(), realloc(), and strdup().
- perf_session__try_shrink() eviction of unreferenced DSOs,
  perf_session__try_shrink_since() reusing a completed reclaim across
  generation counters, and empty-shrink cooldown suppression.
- Multithreaded contention between unlocked perf_session__shrink() and a
  worker thread exercising dso__find_binary_type() and
  dso__named_symbols() (acquiring dso__data_open_lock and dso__lock()),
  using non-existent paths under a private mkdtemp() directory.
- perf_session__e_machine() -> threads__for_each_thread() multithreaded
  shard lookup without self-deadlock, placing a non-leader thread before
  its leader in the same shard and priming table->last_match to the
  non-leader so thread__e_machine_endian() misses last_match in
  threads__find() and exercises down_write(&table->lock) to update
  table->last_match to the leader.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/symbols.c | 299 +++++++++++++++++++++++++++++++++++++
 1 file changed, 299 insertions(+)

diff --git a/tools/perf/tests/symbols.c b/tools/perf/tests/symbols.c
index 915ed38b8051..d03fbf03f62c 100644
--- a/tools/perf/tests/symbols.c
+++ b/tools/perf/tests/symbols.c
@@ -8,6 +8,8 @@
 #include <errno.h>
 #include <inttypes.h>
 #include <limits.h>
+#include <pthread.h>
+#include <stdatomic.h>
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdio.h>
@@ -19,6 +21,7 @@
 #include "dso.h"
 #include "env.h"
 #include "machine.h"
+#include "session.h"
 #include "srcline.h"
 #include "thread.h"
 #include "symbol.h"
@@ -365,6 +368,298 @@ static int test_dsos_shrink(void)
 	return ret;
 }
 
+struct shrink_lock_race_args {
+	struct dso *dso;
+	atomic_bool stop;
+};
+
+static void *shrink_lock_race_worker(void *arg)
+{
+	struct shrink_lock_race_args *args = arg;
+
+	while (!atomic_load_explicit(&args->stop, memory_order_relaxed)) {
+		mutex_lock(dso__lock(args->dso));
+		RC_CHK_ACCESS(args->dso)->bintype_searched = 0;
+		mutex_unlock(dso__lock(args->dso));
+		dso__find_binary_type(args->dso);
+		(void)dso__named_symbols(args->dso);
+	}
+
+	return NULL;
+}
+
+static int first_thread_tid_cb(struct thread *thread, void *data)
+{
+	*(pid_t *)data = thread__tid(thread);
+	return 1;
+}
+
+static int test_session_alloc_shrink(void)
+{
+	struct perf_session *session = zalloc(sizeof(*session));
+	struct dso *dso;
+	struct thread *th, *leader;
+	pid_t pid = getpid();
+	char tmpdir[] = "/tmp/perf-test-shrink-XXXXXX";
+	char session_path[PATH_MAX], contended_path[PATH_MAX], evict_path[PATH_MAX];
+	char *p1 = NULL, *p2 = NULL, *p3 = NULL, *s = NULL, *tmp;
+	bool tmpdir_created = false;
+	int ret = TEST_FAIL;
+
+	if (!session)
+		return TEST_FAIL;
+
+	perf_env__init(&session->header.env);
+	if (machines__init(&session->machines, session)) {
+		perf_env__exit(&session->header.env);
+		free(session);
+		return TEST_FAIL;
+	}
+	session->machines.host.env = &session->header.env;
+	if (machine__session(&session->machines.host) != session) {
+		pr_debug("machine__session did not return owning session!\n");
+		goto out;
+	}
+
+	if (!mkdtemp(tmpdir)) {
+		pr_debug("mkdtemp failed!\n");
+		goto out;
+	}
+	tmpdir_created = true;
+	snprintf(session_path, sizeof(session_path), "%s/session_dso", tmpdir);
+	snprintf(contended_path, sizeof(contended_path), "%s/contended_dso", tmpdir);
+	snprintf(evict_path, sizeof(evict_path), "%s/evict_dso", tmpdir);
+
+	dso = machine__findnew_dso(&session->machines.host, session_path);
+	if (!dso)
+		goto out;
+	if (dso__session(dso) != session) {
+		pr_debug("dso__session did not return owning session!\n");
+		dso__put(dso);
+		goto out;
+	}
+	dso__put(dso);
+
+	p1 = perf_session__malloc(session, 64);
+	p2 = perf_session__zalloc(session, 64);
+	p3 = perf_session__calloc(session, 4, 16);
+	s = perf_session__strdup(session, "perf_session_alloc_test");
+	if (!p1 || !p2 || !p3 || !s || strcmp(s, "perf_session_alloc_test") != 0) {
+		pr_debug("perf_session allocation wrappers failed!\n");
+		goto out;
+	}
+
+	tmp = perf_session__realloc(session, p1, 128);
+	if (!tmp) {
+		pr_debug("perf_session__realloc failed!\n");
+		goto out;
+	}
+	p1 = tmp;
+
+	{
+		unsigned long gen = perf_session__shrink_gen(session);
+
+		if (!perf_session__try_shrink(session)) {
+			pr_debug("perf_session__try_shrink failed to evict unreferenced DSO!\n");
+			goto out;
+		}
+		if (!perf_session__try_shrink_since(session, gen)) {
+			pr_debug("perf_session__try_shrink_since missed completed reclaim!\n");
+			goto out;
+		}
+	}
+	if (perf_session__shrink(session) != 0) {
+		pr_debug("perf_session__shrink unexpectedly reported freed on empty dsos!\n");
+		goto out;
+	}
+	/*
+	 * Verify the empty shrink armed the cooldown, then pin the deadline to
+	 * UINT64_MAX so host preemption >100ms cannot flake the suppression
+	 * check below.
+	 */
+	mutex_lock(&session->machines.shrink_lock);
+	if (!session->machines.shrink_empty_until_ns) {
+		mutex_unlock(&session->machines.shrink_lock);
+		pr_debug("perf_session__shrink failed to arm empty-shrink cooldown!\n");
+		goto out;
+	}
+	session->machines.shrink_empty_until_ns = UINT64_MAX;
+	mutex_unlock(&session->machines.shrink_lock);
+
+	dso = machine__findnew_dso(&session->machines.host, evict_path);
+	if (!dso)
+		goto out;
+	dso__put(dso);
+	if (perf_session__try_shrink(session)) {
+		pr_debug("perf_session__try_shrink bypassed empty-shrink cooldown!\n");
+		goto out;
+	}
+	down_read(&session->machines.host.dsos.lock);
+	if (session->machines.host.dsos.cnt != 1) {
+		up_read(&session->machines.host.dsos.lock);
+		pr_debug("perf_session__try_shrink evicted DSO during cooldown!\n");
+		goto out;
+	}
+	up_read(&session->machines.host.dsos.lock);
+
+	/* Explicit perf_session__shrink() bypasses cooldown and clears it. */
+	if (perf_session__shrink(session) == 0) {
+		pr_debug("perf_session__shrink failed to evict unreferenced DSO!\n");
+		goto out;
+	}
+	mutex_lock(&session->machines.shrink_lock);
+	if (session->machines.shrink_empty_until_ns != 0) {
+		mutex_unlock(&session->machines.shrink_lock);
+		pr_debug("perf_session__shrink failed to clear empty-shrink cooldown!\n");
+		goto out;
+	}
+	mutex_unlock(&session->machines.shrink_lock);
+	down_read(&session->machines.host.dsos.lock);
+	if (session->machines.host.dsos.cnt != 0) {
+		up_read(&session->machines.host.dsos.lock);
+		pr_debug("perf_session__shrink left unreferenced DSO behind!\n");
+		goto out;
+	}
+	up_read(&session->machines.host.dsos.lock);
+
+	/*
+	 * Stress concurrent unlocked perf_session__shrink() (acquiring
+	 * dsos->lock and trylocking dso__data_open_lock and dso__lock())
+	 * against a worker thread acquiring dso__data_open_lock and
+	 * dso__lock() via dso__find_binary_type() and dso__named_symbols().
+	 */
+	dso = machine__findnew_dso(&session->machines.host, contended_path);
+	if (!dso)
+		goto out;
+	{
+		bool was_singlethreaded = perf_singlethreaded;
+		bool saved_lazy = symbol_conf.lazy_load_symbols;
+		struct shrink_lock_race_args race_args = {
+			.dso = dso,
+			.stop = false,
+		};
+		pthread_t worker;
+
+		symbol_conf.lazy_load_symbols = true;
+		perf_set_multithreaded();
+		if (pthread_create(&worker, NULL, shrink_lock_race_worker, &race_args) != 0) {
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			symbol_conf.lazy_load_symbols = saved_lazy;
+			dso__put(dso);
+			goto out;
+		}
+		for (int i = 0; i < 200; i++) {
+			struct dso *evict = machine__findnew_dso(&session->machines.host,
+								 evict_path);
+
+			dso__put(evict);
+			perf_session__shrink(session);
+		}
+		atomic_store_explicit(&race_args.stop, true, memory_order_relaxed);
+		pthread_join(worker, NULL);
+		if (was_singlethreaded)
+			perf_set_singlethreaded();
+		symbol_conf.lazy_load_symbols = saved_lazy;
+	}
+	dso__put(dso);
+	perf_session__shrink(session);
+
+	/*
+	 * Verify perf_session__e_machine() -> threads__for_each_thread() does
+	 * not self-deadlock on table->lock when a non-leader thread looks up
+	 * its leader thread in the same shard via machine__find_thread() and
+	 * updates table->last_match under down_write(&table->lock).
+	 */
+	{
+		bool was_singlethreaded = perf_singlethreaded;
+		struct threads_table_entry *table =
+			&session->machines.host.threads.table[(unsigned int)pid %
+							      THREADS__TABLE_SIZE];
+		bool last_match_was_th = false, last_match_updated = false;
+		uint16_t e_machine;
+		pid_t tid = 0;
+
+		perf_set_multithreaded();
+		leader = machine__findnew_thread(&session->machines.host, pid, pid);
+		th = NULL;
+		if (!leader) {
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			goto out;
+		}
+		/*
+		 * Pick a non-leader tid in the same shard that
+		 * threads__for_each_thread() visits before @leader so
+		 * perf_session__e_machine_cb() does not short-circuit on
+		 * @leader first.
+		 */
+		for (int k = 1; k <= 64; k++) {
+			pid_t cand_tid = pid + k * THREADS__TABLE_SIZE;
+			pid_t first_tid = -1;
+			struct thread *cand = machine__findnew_thread(&session->machines.host,
+								      pid, cand_tid);
+			if (!cand)
+				break;
+			threads__for_each_thread(&session->machines.host.threads,
+						 first_thread_tid_cb, &first_tid);
+			if (first_tid == cand_tid) {
+				th = cand;
+				tid = cand_tid;
+				break;
+			}
+			machine__remove_thread(&session->machines.host, cand);
+			thread__put(cand);
+		}
+		if (!th) {
+			thread__put(leader);
+			if (was_singlethreaded)
+				perf_set_singlethreaded();
+			pr_debug("failed to place non-leader thread before leader in shard!\n");
+			goto out;
+		}
+		/*
+		 * Creating @th ran thread__init_maps() which reset
+		 * table->last_match back to @leader. Look up @th so
+		 * table->last_match points to @th before calling
+		 * perf_session__e_machine(), forcing threads__find(pid) to miss
+		 * last_match and acquire down_write(&table->lock) to set
+		 * table->last_match = @leader.
+		 */
+		thread__put(machine__find_thread(&session->machines.host, pid, tid));
+		down_read(&table->lock);
+		last_match_was_th = table->last_match && RC_CHK_EQUAL(table->last_match, th);
+		up_read(&table->lock);
+		thread__put(th);
+
+		e_machine = perf_session__e_machine(session, NULL);
+		down_read(&table->lock);
+		last_match_updated = table->last_match && RC_CHK_EQUAL(table->last_match, leader);
+		up_read(&table->lock);
+		thread__put(leader);
+		if (was_singlethreaded)
+			perf_set_singlethreaded();
+		if (e_machine == EM_NONE || !last_match_was_th || !last_match_updated) {
+			pr_debug("perf_session__e_machine failed (e_machine=%u, was_th=%d, updated=%d)!\n",
+				 e_machine, last_match_was_th, last_match_updated);
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	if (tmpdir_created)
+		rmdir(tmpdir);
+	free(p1);
+	free(p2);
+	free(p3);
+	free(s);
+	machines__exit(&session->machines);
+	perf_env__exit(&session->header.env);
+	free(session);
+	return ret;
+}
+
 struct shrink_reload_find_args {
 	struct symbol *kept;
 	u64 first_start;
@@ -1007,6 +1302,10 @@ static int test__symbols(struct test_suite *test __maybe_unused, int subtest __m
 	if (ret != TEST_OK)
 		return ret;
 
+	ret = test_session_alloc_shrink();
+	if (ret != TEST_OK)
+		return ret;
+
 	ret = init_test_info(&ti);
 	if (ret != TEST_OK)
 		return ret;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

