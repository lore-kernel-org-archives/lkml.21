Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400439;
	b=Lm+5layaxq2MyImwWnCIe8Z1xZ4zbuWRG51ommovyvm2S3wC2i5EQ0eHad3b26xpinhg
	 oQgydQlKsujahrmGPq/ZhOX/G5rBJI3ON0ou79lm85rKX2rvpI0BAtvKrngQO90/hrmgz
	 +Ov/LYT0/DH/Cek3SKOU/DHP+6VH3cPGbMOVmpRM5QD/YU5IpFIhORMyZ5XNlwrZr+rdl
	 aRBx/iKVWqQeFWyP1WP5ujM4iqvsH4Y8Vv3noTVpb2AHi9FmMM9BE4nZkXRqq/kvHlJ/q
	 imlYxuJuPMJmdIQgil0emELlHE9/4D2JXmwnmSYPv1jExhWshiuPjH7ZNudMBJa6GdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gdWqcDKJ/NY3hMqR5seJnvcWqpNqbwlwSQAyE/VXbf4=;
	b=BQScQKDkwFsxTmlEZjE7dDdMg3c4iJpW1oMPnmy7WVcL7lk82m/VQc+E6sLDWPipSi46
	 vv/G0aI6FuAT4Om0fKPtq5VSq3D13S6VppvtcWaWhnW+PUQPONhHkMYpX/bblKsbWCRQr
	 aMEtST/8aCCQJmE4de14w3id1nne6ZMTOgB3j3MTGSqFbcTnKd7K+klASuGM74wOH2FNg
	 sEobu0yn3ij0cMfR/9R07WKSHRR/g5mEd6AAAo99hWm/u6wBX1Gy0t7Ebqx88+nJeM3kA
	 95RzgrI3xmDFXN5KjnfbWAVJwU0UVQNqz76fh03SmukDddv59j8JCM2BAHcxQXchvZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1QZqPf7;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12489606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12489606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c1QZqPf7
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87860so1809232c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400438; x=1798005238; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gdWqcDKJ/NY3hMqR5seJnvcWqpNqbwlwSQAyE/VXbf4=;
        b=c1QZqPf7SQW/rwYbp6OeBXeCNid+/GilX9JTjbYvPcQLu606Mw+qTridAR/0V6Hgjg
         nzF7yizQgXAP4KsQFgGdsnBDtmqTiSZ0hSIxnQoYoBfcnjSNVooda5Gj8y+tRevG/fNp
         TkhNg8K6XFunHPooijQ+prJ/Ap4P6OkWg9UwXqtOqsB3zj3zua8hpAmMMd8oTqreV7SJ
         Ag0I0wjgCG5y6FE5qoieMbUxeBZSQf/lop8dO1kB5rOMboj1DG9rAVzoNw6X2Glxlynw
         Hcnflx4LSomnoaSzJxLHNy4isxgBMpzkiblscnJmIz3FoHnWjcB8ZaUqsLdZgbE93UZO
         BKsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400438; x=1798005238;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gdWqcDKJ/NY3hMqR5seJnvcWqpNqbwlwSQAyE/VXbf4=;
        b=jdiz5UiWYurhT9c0GkMO9j7EEYgZyvhn/KZk24jC6z2JYmWSm1K9Dz5sW0gF5IV+7z
         kSM/GE2TG+ZEJoTdtylSO95ERY8sItboyTR8GWYUreyXAzvyLqdrKEnBYuP2dMSKCVrk
         0tXboph24XOLERWTVW3EhPg+e6rQB/RkguaIQAULcv4KfS6599BBMu5PQ4gVCoFe82l2
         BeM/S5OVS+D6NSsFc/2BKFykuvgb4AtObqgXN+Xv8yRRE3SB8RfhuXqc1l3GrZ5/Y2yK
         ifWJrgcMuUSzvXTVawzEdvb/xYprg7jarJwODFEN2nWfDfGPHMeIyYxVCZ6bjHmYnr+A
         +2fA==
X-Forwarded-Encrypted: i=1; AL+hErHJ9TXmwurgGAoP/XKZmZNid0LZLKmxdGWEyRykWETnH9NgI8MY0BxWGXezZxxekGI921EdJSGS4ABLDU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR0WCd+6bDfb2C7ozgj22KuO1yCSnA7W++jO/mfe/z0O9lHhCi
	rd4xSMT3MPPr9YRGcym7sRnqyT1QuDIN8SDnPPZB2RCjlSBRJiaoTpkwZAqPxXJg5M2w4svwjAG
	8Wp9bEifPfg==
X-Received: from dlae25.prod.google.com ([2002:a05:701b:2319:b0:1b7:704d:af9f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc44:10b0:1b6:aa23:a352
 with SMTP id a92af1059eb24-1b852b0cdedmr1815135c88.3.1797400437772; Tue, 15
 Dec 2026 21:53:57 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:04 -0800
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
Message-ID: <20261216055313.281856-16-irogers@google.com>
Subject: [PATCH v14 15/24] perf symbol: Add symbols__shrink() and symbols__try_delete_unannotated()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.com>, Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add non-blocking memory-reclamation helpers for struct symbols along
with down_read_trylock() in util/rwsem and a batched non-blocking
symbols__any_annotated() check in util/annotate:
- symbols__shrink(): Uses down_write_trylock(&symbols->lock) to free the
  secondary name-sorted index (symbols_by_name, rebuilt on demand by
  dso__sort_by_name()) and trim excess over-allocated tail capacity in
  symbols->symbols without touching live symbol entries or blocking on
  contended locks.
- symbols__try_is_empty(): Non-blocking check under
  down_read_trylock(&symbols->lock) returning true only when cnt == 0
  (conservatively false on contention).
- symbols__try_delete_unannotated(): Uses down_write_trylock() and a
  single non-blocking down_read_trylock(annotations_lock()) pass in
  symbols__any_annotated() to verify none of the symbols are annotated,
  runs an optional pre_delete callback (e.g. freeing inlines/srclines)
  while holding symbols->lock, and deletes all symbols via
  symbol__delete_unannotated() without re-acquiring annotations_lock().
  Document the trylock and external-serialization contract in annotate.h
  and symbol.h.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/annotate.c | 22 +++++++++
 tools/perf/util/annotate.h |  7 +++
 tools/perf/util/rwsem.c    | 10 ++++
 tools/perf/util/rwsem.h    |  1 +
 tools/perf/util/symbol.c   | 98 ++++++++++++++++++++++++++++++++++++--
 tools/perf/util/symbol.h   | 23 +++++++++
 6 files changed, 156 insertions(+), 5 deletions(-)

diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
index 60ce28971484..d25a34c78fbb 100644
--- a/tools/perf/util/annotate.c
+++ b/tools/perf/util/annotate.c
@@ -206,6 +206,28 @@ bool symbol__annotated(const struct symbol *sym)
 	return found;
 }
 
+bool symbols__any_annotated(struct symbol *const *syms, size_t cnt)
+{
+	bool found = false;
+
+	if (!cnt || atomic_load_explicit(&nr_annotations, memory_order_acquire) == 0)
+		return false;
+
+	if (!down_read_trylock(annotations_lock()))
+		return true;
+
+	if (annotations) {
+		for (size_t i = 0; i < cnt; i++) {
+			if (syms[i] && hashmap__find(annotations, (long)syms[i], NULL)) {
+				found = true;
+				break;
+			}
+		}
+	}
+	up_read(annotations_lock());
+	return found;
+}
+
 struct annotation *symbol__annotation(struct symbol *sym)
 {
 	struct annotation *notes = NULL;
diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
index 5a0dbd3dbb15..c89dec43a0f9 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -455,6 +455,13 @@ struct sym_hist_entry *
 annotated_source__hist_entry(struct annotated_source *src, const struct evsel *evsel, u64 offset);
 
 bool symbol__annotated(const struct symbol *sym);
+/*
+ * Non-blocking check for whether any symbol in @syms[0..cnt-1] has an entry in
+ * the annotations hashmap. Uses down_read_trylock(annotations_lock()) and
+ * conservatively returns true if the lock is contended. Callers must
+ * externally serialize against concurrent symbol__annotation() calls on @syms.
+ */
+bool symbols__any_annotated(struct symbol *const *syms, size_t cnt);
 struct annotation *symbol__annotation(struct symbol *sym);
 void symbol__annotation_delete(struct symbol *sym);
 
diff --git a/tools/perf/util/rwsem.c b/tools/perf/util/rwsem.c
index ee0af897d135..ae4b285896cc 100644
--- a/tools/perf/util/rwsem.c
+++ b/tools/perf/util/rwsem.c
@@ -37,6 +37,16 @@ int down_read(struct rw_semaphore *sem)
 #endif
 }
 
+bool down_read_trylock(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+#if RWS_ERRORCHECK
+	return mutex_trylock(&sem->mtx);
+#else
+	return perf_singlethreaded ? true : (pthread_rwlock_tryrdlock(&sem->lock) == 0);
+#endif
+}
+
 int up_read(struct rw_semaphore *sem)
 	__no_context_analysis
 {
diff --git a/tools/perf/util/rwsem.h b/tools/perf/util/rwsem.h
index e8b9e2c1f3c8..27532238e4a3 100644
--- a/tools/perf/util/rwsem.h
+++ b/tools/perf/util/rwsem.h
@@ -23,6 +23,7 @@ int init_rwsem(struct rw_semaphore *sem);
 int exit_rwsem(struct rw_semaphore *sem);
 
 int down_read(struct rw_semaphore *sem) __acquires_shared(sem);
+bool down_read_trylock(struct rw_semaphore *sem) __cond_acquires_shared(true, sem);
 int up_read(struct rw_semaphore *sem) __releases_shared(sem);
 
 int down_write(struct rw_semaphore *sem) __acquires(sem);
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 54394a0a03a2..afe5248d6088 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -267,11 +267,13 @@ void symbols__init(struct symbols *symbols)
 	symbols->allocated = 0;
 }
 
-static void symbols__delete_locked(struct symbols *symbols)
+static void __symbol__delete(struct symbol *sym, bool delete_annotation);
+
+static void symbols__delete_locked(struct symbols *symbols, bool delete_annotations)
 	__must_hold(&symbols->lock)
 {
 	for (unsigned int i = 0; i < symbols->cnt; i++)
-		symbol__delete(symbols->symbols[i]);
+		__symbol__delete(symbols->symbols[i], delete_annotations);
 
 	zfree(&symbols->symbols);
 	zfree(&symbols->symbols_by_name);
@@ -284,7 +286,7 @@ static void symbols__delete_locked(struct symbols *symbols)
 void symbols__delete(struct symbols *symbols)
 {
 	down_write(&symbols->lock);
-	symbols__delete_locked(symbols);
+	symbols__delete_locked(symbols, /*delete_annotations=*/true);
 	up_write(&symbols->lock);
 }
 
@@ -294,6 +296,81 @@ void symbols__exit(struct symbols *symbols)
 	exit_rwsem(&symbols->lock);
 }
 
+bool symbols__try_delete_unannotated(struct symbols *symbols,
+				     void (*pre_delete)(void *ctx), void *ctx)
+{
+	if (!down_write_trylock(&symbols->lock))
+		return false;
+
+	if (symbols__any_annotated(symbols->symbols, symbols->cnt)) {
+		up_write(&symbols->lock);
+		return false;
+	}
+
+	if (pre_delete)
+		pre_delete(ctx);
+
+	symbols__delete_locked(symbols, /*delete_annotations=*/false);
+	up_write(&symbols->lock);
+	return true;
+}
+
+bool symbols__try_is_empty(struct symbols *symbols)
+{
+	bool empty;
+
+	if (!down_read_trylock(&symbols->lock))
+		return false;
+
+	empty = symbols->cnt == 0;
+	up_read(&symbols->lock);
+	return empty;
+}
+
+/*
+ * Reclaim auxiliary memory from @symbols without blocking on @symbols->lock or
+ * freeing live symbol entries (whose lifetimes are owned by the containing
+ * struct dso):
+ * - Free the secondary name-sorted index (@symbols_by_name), which is
+ *   rebuilt on demand by dso__sort_by_name().
+ * - Trim unused over-allocated tail capacity in @symbols->symbols.
+ *
+ * Returns the number of buffers reclaimed/shrunk.
+ */
+size_t symbols__shrink(struct symbols *symbols)
+{
+	size_t freed = 0;
+
+	if (!down_write_trylock(&symbols->lock))
+		return 0;
+
+	if (symbols->symbols_by_name) {
+		zfree(&symbols->symbols_by_name);
+		freed++;
+	}
+
+	if (symbols->cnt == 0) {
+		if (symbols->allocated > 0) {
+			zfree(&symbols->symbols);
+			symbols->sorted_cnt = 0;
+			symbols->sorted_tail_cnt = 0;
+			symbols->allocated = 0;
+			freed++;
+		}
+	} else if (symbols->cnt < symbols->allocated) {
+		struct symbol **shrunk = realloc(symbols->symbols,
+						 symbols->cnt * sizeof(struct symbol *));
+		if (shrunk) {
+			symbols->symbols = shrunk;
+			symbols->allocated = symbols->cnt;
+			freed++;
+		}
+	}
+
+	up_write(&symbols->lock);
+	return freed;
+}
+
 /*
  * Order symbols by start address only, preserving insertion order among
  * symbols sharing the same start address (matching the previous rbtree
@@ -755,17 +832,28 @@ void symbol__set_unknown_name(struct symbol *sym)
 	symbol__set_loaded_name(sym, (char *)unknown_name);
 }
 
-void symbol__delete(struct symbol *sym)
+static void __symbol__delete(struct symbol *sym, bool delete_annotation)
 {
 	if (!sym)
 		return;
 	if (atomic_load_explicit(&sym->flags, memory_order_relaxed) &
 	    SYMBOL_FLAG_NAME_ALLOCATED)
 		free(sym->name);
-	symbol__annotation_delete(sym);
+	if (delete_annotation)
+		symbol__annotation_delete(sym);
 	free(sym);
 }
 
+void symbol__delete(struct symbol *sym)
+{
+	__symbol__delete(sym, /*delete_annotation=*/true);
+}
+
+void symbol__delete_unannotated(struct symbol *sym)
+{
+	__symbol__delete(sym, /*delete_annotation=*/false);
+}
+
 void symbol__set_ignore(struct symbol *sym, bool ignore)
 {
 	if (ignore)
diff --git a/tools/perf/util/symbol.h b/tools/perf/util/symbol.h
index 209acb5fe314..dfed7ae58787 100644
--- a/tools/perf/util/symbol.h
+++ b/tools/perf/util/symbol.h
@@ -163,9 +163,32 @@ struct symbols {
 };
 
 void symbol__delete(struct symbol *sym);
+void symbol__delete_unannotated(struct symbol *sym);
 void symbols__init(struct symbols *symbols);
 void symbols__exit(struct symbols *symbols);
 void symbols__delete(struct symbols *symbols);
+/*
+ * Delete all symbols under @symbols->lock (without blocking if contended) when
+ * none have entries in the annotations hashmap.
+ *
+ * Locking & lifetime:
+ * - Callers must externally guarantee that no borrowed struct symbol pointers
+ *   or concurrent symbol__annotation() calls exist (for example, the owning
+ *   struct dso has refcnt == 1 under write-locked dsos->lock).
+ * - @pre_delete(@ctx), if non-NULL, runs while @symbols->lock is write-held
+ *   and must not re-enter symbols__* helpers or acquire dso__lock() (which
+ *   would invert dso__named_symbols()'s lock order).
+ * - If @symbols->cnt == 0, @pre_delete(@ctx) still runs and true is returned.
+ */
+bool symbols__try_delete_unannotated(struct symbols *symbols,
+				     void (*pre_delete)(void *ctx), void *ctx);
+/*
+ * Non-blocking check for whether @symbols has zero entries. Uses
+ * down_read_trylock(&symbols->lock) and conservatively returns false if the
+ * lock is contended.
+ */
+bool symbols__try_is_empty(struct symbols *symbols);
+size_t symbols__shrink(struct symbols *symbols);
 void symbols__sort_read_lock(struct symbols *symbols) __acquires_shared(&symbols->lock);
 
 /* Pairs with the release in symbol__set_loaded_name(). */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

