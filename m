Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272980;
	b=RhBsN5Xta5bQazBqDtmc8Kjd+nnXe40D8zLGjqY3UTD3pLaSHxS9KZRh7miti/57OTNq
	 z1Sz9RgUJTpopPj0W2IBIoq2rWTDkuJ4RLU5GgUqQwnbZliun8xSBX4tIBKVfMexwLUUy
	 +sjynWcTJTNsoE9Ep0UxbUjGOk4a+cEGVGX+ruQa9jgmycUbAA7sSpexhgb07ww5LJva2
	 mHgK+IqzIgq5ruoylba0KVmjTdKk9FmnhZHZ2LENYF4XvmAuxbw2Rn1oRWr3hgZSnXU5+
	 nJyOht0ka8piTv66smYLjTBVbH2K6ZnbRAhxsbgwhqxzPxDktUpFw0kOXxLbIEE8o/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=WlSFIoF6pHtokXeD6eIw1LN9RjOemoYI1zq80j/V114=;
	b=z1UttHGOZxMYbHZ4rzI8EreMe2U89zE3n9IaCMNNwLh2DIoiduHPjix2tqLhVgM6P9Hh
	 6TYCZ/L1lVyhtkoy9lFLfn3AqeyY4B3BtSVFpJu39PaWFmuxSeAcsMtbuG1S8miKShWhM
	 RbBME7McvpY9z5n00xdWw0qdTZyvrCOuypukcyTpJDBCe0KeTnrc1cGMNznAmTu9Tbt6m
	 OHAWV1S0FAJPdb9FHSovqHSLTmltMbOCuH4mBk1LnxFvav24wiFFG0gstOFHqh/I4PmbF
	 In20CJLIuWTFOKZPSP2LRMeqs2NYL3cb/yvC0aIRr/DvKxBXFreE3tEyeJHdVaIbGqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="qM/cLRwh";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6653D606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:29:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6653D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qM/cLRwh
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4db3db8687fso4649991b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272979; x=1797877779; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WlSFIoF6pHtokXeD6eIw1LN9RjOemoYI1zq80j/V114=;
        b=qM/cLRwhr3cLlIb/5sUYpksWVcrwY3UkNODdYfBv9aKhq5KTILdp4eZM5r1m3OceLo
         Btl3Wp0aR9MErgBf9nbGM1wQnMcUyWVvBrm7I4lDX/yuP62n1Evo+qa3/3mhBLNsV2Yd
         u+1rP8hU5ErLMXfr7Oa2mcPaN5t7Jaoa8X/fUHm4GMieG4dxF+WJlyQax4yzX1F23HxK
         O/TVMb/F5ranm5hTlBZZtx01XcjetVyud5MUSZ6ndAWyxqzAhDgOvWeYfMrLKJYOE4VY
         XQfpJ+75iu9ThhH938yjHWQyjH0MaEtTJVNDTz0U8+roymDTac6HhKw8y647OT3pP9X+
         1j6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272979; x=1797877779;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WlSFIoF6pHtokXeD6eIw1LN9RjOemoYI1zq80j/V114=;
        b=aWhWytkt0/KlophCpDknwRCVPR2u8MIvXx4iFSwLJY8FD2nJREqNF8HJLb10dl7Ijg
         ZxFWLmDdWyYqvZD2ppkIdtKLWJ9mxFbU6z18g00DnxEKZOYoIujiegGhN25/GWR7LwFv
         xS3nyuhdklt+qu0Yi2ljjjBQRY8ynroAaOsu0DLx33GzF+8j1WXuvvNU+hgF5P1ndA2D
         RlCPQGlyZ6Io+/vTvK7e+lS/Sw1iP588ADJe8DPonAlbJh6rivEoTsP/a3VMvr/3Ite0
         ooz/rjIiHoRObmKWphwpQOseE3NXDS/INxA8zBGQ1U4IWBm3MOQ2Nuwq+/ScKe3MNNuI
         MMzw==
X-Forwarded-Encrypted: i=1; AL+hErE8i4zcLr5QvO8UMYUNpc7lUFxNOPA6zA1Dx5iOAldi3fF/iLA8o27KyR+NxkuzH+E6ZD30hs1cpYVm0GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KBrq0toBzs3Yx1kxcAGhdGCn/+1F4z2VCb6Ip/8FYAD9te+v4
	Pf8jISSiWWHAxRI6qZD/r4eOyIOpDy7UwbWNjlE/dW684cjhz+4nMM7RXwxxPdIaYRRfEGtCP4l
	ho1wEm7PHkg==
X-Received: from oibeu26.prod.google.com ([2002:a05:6808:289a:b0:580:3917:5585])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f65:b0:4d6:93c3:3e8e
 with SMTP id 5614622812f47-57feddbf4d2mr7775974b6e.65.1797272979207; Mon, 14
 Dec 2026 10:29:39 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:10 -0800
In-Reply-To: <20261214182919.602130-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182919.602130-7-irogers@google.com>
Subject: [PATCH v13 06/15] perf symbol: Add symbols__shrink() and symbols__try_delete_unannotated()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add non-blocking symbol-container memory shrinking helpers to struct
symbols:
- Add down_read_trylock() to rwsem and symbols__any_annotated() to
  annotate.c so callers can check an entire symbol table against the
  annotations hashmap under a single non-blocking annotations_lock()
  read-trylock acquisition (returning true conservatively if contended).
- symbols__shrink(): Without blocking on contended symbols->lock,
  reclaims the secondary name-sorted index (symbols_by_name, rebuilt on
  demand by dso__sort_by_name()) and trims unused over-allocated tail
  capacity in symbols->symbols while keeping all live struct symbol
  entries intact.
- symbols__try_delete_unannotated(): Without blocking on contended
  symbols->lock or annotations_lock(), checks symbols__any_annotated()
  once, runs an optional pre_delete callback, and deletes all symbols
  without redundant per-symbol symbol__annotation_delete() probes.
  Document the locking, lifetime, and empty-table contract in symbol.h.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/annotate.c | 22 ++++++++++
 tools/perf/util/annotate.h |  1 +
 tools/perf/util/rwsem.c    | 10 +++++
 tools/perf/util/rwsem.h    |  1 +
 tools/perf/util/symbol.c   | 86 +++++++++++++++++++++++++++++++++++---
 tools/perf/util/symbol.h   | 17 ++++++++
 6 files changed, 132 insertions(+), 5 deletions(-)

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
index 5a0dbd3dbb15..5f4ed8be2d3d 100644
--- a/tools/perf/util/annotate.h
+++ b/tools/perf/util/annotate.h
@@ -455,6 +455,7 @@ struct sym_hist_entry *
 annotated_source__hist_entry(struct annotated_source *src, const struct evsel *evsel, u64 offset);
 
 bool symbol__annotated(const struct symbol *sym);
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
index a777408c0400..935db4acbbc9 100644
--- a/tools/perf/util/rwsem.h
+++ b/tools/perf/util/rwsem.h
@@ -22,6 +22,7 @@ int init_rwsem(struct rw_semaphore *sem);
 int exit_rwsem(struct rw_semaphore *sem);
 
 int down_read(struct rw_semaphore *sem) __acquires_shared(sem);
+bool down_read_trylock(struct rw_semaphore *sem) __cond_acquires_shared(true, sem);
 int up_read(struct rw_semaphore *sem) __releases_shared(sem);
 
 int down_write(struct rw_semaphore *sem) __acquires(sem);
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index f1a9a3250cfd..d468daf50ef2 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -247,11 +247,13 @@ void symbols__init(struct symbols *symbols)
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
@@ -264,7 +266,7 @@ static void symbols__delete_locked(struct symbols *symbols)
 void symbols__delete(struct symbols *symbols)
 {
 	down_write(&symbols->lock);
-	symbols__delete_locked(symbols);
+	symbols__delete_locked(symbols, /*delete_annotations=*/true);
 	up_write(&symbols->lock);
 }
 
@@ -274,6 +276,69 @@ void symbols__exit(struct symbols *symbols)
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
@@ -735,17 +800,28 @@ void symbol__set_unknown_name(struct symbol *sym)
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
index 0e27fa434990..374b8c2426cd 100644
--- a/tools/perf/util/symbol.h
+++ b/tools/perf/util/symbol.h
@@ -163,9 +163,26 @@ struct symbols {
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
+size_t symbols__shrink(struct symbols *symbols);
 void symbols__sort_read_lock(struct symbols *symbols) __acquires_shared(&symbols->lock);
 
 /* Pairs with the release in symbol__set_loaded_name(). */
-- 
2.56.1.987.g2ec0ab4260-goog

