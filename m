Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583685;
	b=Qro2YKZ0mfhydJjNNXHxA7j0tvHefdfUBpmyNiyz19CYoF6gW+pWeOso8UmDXNRCSl+C
	 WA/GF9jxdoLE/PJ1pW19jUOhbDoh9Qf9S0NutHU4tVzXpcnI2GstfC0xDyy+reBqVaG8Q
	 swxTtLWsHC/6WVzwtD6YlKwQ+M9awrd2ZXDL6KxwoqwodFHqDr/TodgofFol2om//L2GC
	 yOlVCRlXrRHvQpcOsx3/jqLDu2+r7nofWJwldbBWf9UMwhkVQrxfNVtesb1GNIigxc6nS
	 Eg6CNMYJvnLpf6BakgxuU9seBxfS+inIrGGreqOzbf3qq4Y3ZIhGEy6LL69pH95RZFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YcQ+nQohxYUNYdaZkYnyIL1fGQHYAZnFn1Ec7uUJjzU=;
	b=X4RsC5n3febxxp4xIj9QmQZKf6i0Juixp/KEBQAnovVQKLHXHkR5iVbuSjD3JkWVpO1m
	 OWeUS6KGn7rA7/FwfyovHIenLb4pVz/zeaK8ENqjlP5Pwpn6AZpcUlxV0Exk/sPV54Sjt
	 ATa0WSMC9ZnKSBYTbVq5DunFjZwCLY+M97Auzgbcn450oCeaBoVngELXu+95stvt/RLDJ
	 alPzZBGUoeibZHgUstFZBTr8C9hngKJkOHWkCQPO+E/Qu87m6CElLEo9jhmBoeFcaSgvm
	 HspSpYUhfzoVMhuNPZmQOmNT1066JgjXS2Ost5o0JtiRG0pHCbrfU4zfo9ia/NwwjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRGfQ2sG;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E78606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E78606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRGfQ2sG
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702a3e438dbso2110242eaf.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583684; x=1797188484; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YcQ+nQohxYUNYdaZkYnyIL1fGQHYAZnFn1Ec7uUJjzU=;
        b=JRGfQ2sGaNghHy3acqGx3ngLDgtmxAqQT6vU+ElWuYV6vdtwda3yQxnKki61EOoM61
         u4apk7TID4WWKgeHWdsQhzgrzSrxDodrcEm8DCDA+opmAmvGINPyHFQa90Q08dbhxSmU
         1h0dN6GwdMGAGJ4EGdgKIgBQX4XFA8qadasJpq72V7cDF2/sl/NkB98CS65SomE85x8Y
         gaFywgFPJH8Wn0INKtd/d649iaGxorWJbgL5KzL4/xvTxsdyF/iNF826RVOHhkcYDZWi
         GZMFRPMrnwUaq48VSLHYP6kgkJiQNCQq6sL3vcKz91IjnmJQrf2vnKcjXVsvy8fpMoZ1
         6iRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583684; x=1797188484;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcQ+nQohxYUNYdaZkYnyIL1fGQHYAZnFn1Ec7uUJjzU=;
        b=J3Knau3Qa9oHwTOeOgEbSshLeMMfCN+r0NYdJCTXbDdLmckWP9JCoLDpAciyCLLhhI
         //qu6fNOkIq9wjetyiam/p6yResF0MZVaMnsN8aaUelMNOIRuOt6o6l6S1Xf+mxkTfCt
         IY5vwUc389ZJ+tqyYt8ka1oMNeThGeHF/g8hT9Jf4nlRtMoMcPJF1xompoASwxuAlT9g
         OEn9vQw4SCrQeK97151z7Uq0YPT/hMUZKqj0VrvnrmtKk280+XH0pBYMKK4vPb/AX0YR
         QBW8atP02GsvQl4a6Mxc6+fhHs9LxAB+F9D6tc5TXdf5EySgIx9Z8r0VIhru/Nh7B5pp
         4glg==
X-Forwarded-Encrypted: i=1; AL+hErFL5Pwp8X2PbLLRCOVwVaDK3IcTvdp9Kd5UbQAZXHlcD3XV4zaSWn3YaV6dLlX8GfXXM1wmV/JzMgmNkyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O4lPj208cHSBt0MuaqP/bMcHSFakVam9PZA8mZGuNmCZpqXn6
	1m/6suH9wxi3SfwtjDEnS9QhfO95gDz1s9JGWy5x+3YkafGTF59bnVNM0r2q52v3lA/ExrcuWp3
	P+y0dt6FSrg==
X-Received: from oarb22-n2.prod.google.com ([2002:a05:6870:c056:20b0:46a:40e5:1fa8])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:2226:b0:71a:f794:49af
 with SMTP id 006d021491bc7-71bf2076260mr7375328eaf.56.1796583683496; Sun, 06
 Dec 2026 11:01:23 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:48 -0800
In-Reply-To: <20261206190053.3584-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206190053.3584-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206190053.3584-8-irogers@google.com>
Subject: [PATCH v12 07/12] perf session: Add dsos, machine, and perf_session shrinking
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add container-level shrinking helpers walking DSOs across a session's host
and guest machines:
- dsos__shrink(): Calls dso__shrink() and dso__try_evict() across all DSOs
  under dsos->lock, compacts the array when unreferenced DSOs are evicted,
  and calls malloc_trim(0) on glibc when memory was reclaimed.
- machine__shrink(), machines__shrink(), and perf_session__shrink():
  Shrink host and guest machine DSO collections. Document the unlocked
  caller requirement for perf_session__shrink() (must not hold
  machines->lock for write, dsos->lock, dso__lock(), or symbols->lock).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dsos.c    | 50 +++++++++++++++++++++++++++++++++++++++
 tools/perf/util/dsos.h    |  2 ++
 tools/perf/util/machine.c | 29 +++++++++++++++++++++++
 tools/perf/util/machine.h |  3 +++
 tools/perf/util/session.c |  8 +++++++
 tools/perf/util/session.h | 12 ++++++++++
 6 files changed, 104 insertions(+)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index 9ae27ee93413..db3021bb1382 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -6,6 +6,9 @@
 #include "vdso.h"
 #include <errno.h>
 #include <linux/perf_event.h>
+#ifdef __GLIBC__
+#include <malloc.h>
+#endif
 #include <stdlib.h>
 #include <string.h>
 #include <symbol.h> // filename__read_build_id_ns
@@ -506,3 +509,50 @@ int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data)
 	up_read(&dsos->lock);
 	return err;
 }
+
+size_t dsos__shrink(struct dsos *dsos)
+{
+	unsigned int write_idx = 0;
+	size_t freed = 0;
+	bool any_removed = false;
+
+	down_write(&dsos->lock);
+
+	for (unsigned int read_idx = 0; read_idx < dsos->cnt; read_idx++) {
+		struct dso *dso = dsos->dsos[read_idx];
+
+		freed += dso__shrink(dso);
+
+		if (dso__try_evict(dso)) {
+			any_removed = true;
+			freed++;
+			continue;
+		}
+		dsos->dsos[write_idx++] = dso;
+	}
+
+	dsos->cnt = write_idx;
+	if (any_removed) {
+		if (write_idx == 0) {
+			zfree(&dsos->dsos);
+			dsos->allocated = 0;
+			dsos->sorted = true;
+		} else if (write_idx < dsos->allocated / 2) {
+			struct dso **shrunk = realloc(dsos->dsos,
+						      write_idx * sizeof(struct dso *));
+			if (shrunk) {
+				dsos->dsos = shrunk;
+				dsos->allocated = write_idx;
+			}
+		}
+	}
+
+	up_write(&dsos->lock);
+
+#ifdef __GLIBC__
+	if (freed > 0)
+		malloc_trim(0);
+#endif
+
+	return freed;
+}
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index cc7e3a42f9cb..de10a10de777 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -51,4 +51,6 @@ struct dso *dsos__find_kernel_dso(struct dsos *dsos);
 
 int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data), void *data);
 
+size_t dsos__shrink(struct dsos *dsos);
+
 #endif /* __PERF_DSOS */
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 2750d507aecc..d066e0a2a9a1 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -3448,3 +3448,32 @@ int machine__hit_all_dsos(struct machine *machine)
 {
 	return dsos__hit_all(&machine->dsos);
 }
+
+size_t machine__shrink(struct machine *machine)
+{
+	if (!machine)
+		return 0;
+
+	return dsos__shrink(&machine->dsos);
+}
+
+size_t machines__shrink(struct machines *machines)
+{
+	struct rb_node *nd;
+	size_t freed;
+
+	if (!machines)
+		return 0;
+
+	freed = machine__shrink(&machines->host);
+
+	down_read(&machines->lock);
+	for (nd = rb_first_cached(&machines->guests); nd; nd = rb_next(nd)) {
+		struct machine *pos = rb_entry(nd, struct machine, rb_node);
+
+		freed += machine__shrink(pos);
+	}
+	up_read(&machines->lock);
+
+	return freed;
+}
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index 67d517742fb6..b42c363723c9 100644
--- a/tools/perf/util/machine.h
+++ b/tools/perf/util/machine.h
@@ -339,4 +339,7 @@ int machine__resolve(struct machine *machine, struct addr_location *al,
 
 int machine__hit_all_dsos(struct machine *machine);
 
+size_t machine__shrink(struct machine *machine);
+size_t machines__shrink(struct machines *machines);
+
 #endif /* __PERF_MACHINE_H */
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 4d9450ef5df8..3af3e1196340 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -4271,3 +4271,11 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
 	 */
 	return perf_env__e_machine_nocache(env, e_flags);
 }
+
+size_t perf_session__shrink(struct perf_session *session)
+{
+	if (!session)
+		return 0;
+
+	return machines__shrink(&session->machines);
+}
diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
index 05ea2c1ee8c9..5418ed0f5bcb 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -211,4 +211,16 @@ int perf_event__process_finished_round(const struct perf_tool *tool,
 struct perf_env *perf_session__env(struct perf_session *session);
 uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags);
 
+/*
+ * Reclaim unreferenced symbols, DSOs, and cached debuginfo across @session's
+ * host and guest machines.
+ *
+ * Locking: callers must not hold machines->lock (write), dsos->lock,
+ * dso__lock(), or symbols->lock. Holding those locks can invert the lock
+ * order with dsos__shrink() / dso__named_symbols() when multithreaded or
+ * re-enter rw_semaphore-protected structures when single-threaded (where
+ * rwsem operations are no-ops).
+ */
+size_t perf_session__shrink(struct perf_session *session);
+
 #endif /* __PERF_SESSION_H */
-- 
2.56.1.915.g69d5ec7298-goog

