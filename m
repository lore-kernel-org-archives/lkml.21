Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272984;
	b=m5BiSiAyZ5dpprfBtO887O5DzcvA6jIVMQMy4DIylS+yAGJeRokj3OFvBaLmRfbyAV7O
	 ++QztNnGacDDL+8DlkoeYKJo0cPV703ud83EfoHvxhLIaB1NIhBoOVxfd2eAmLyBXWao/
	 EJgPVrc3WQMFlplgCnhbFjWn6KNiaXflVeP0W9Fn99y+Mmu+8yMl8upS/zeZ9G/A/pG97
	 jh4nPCqzThDfuBffxpLQioCIF0CSZbPWVByx12X9MIfLahWXyeui/2zNEt2VIsq1fECMy
	 xbfnc8nyvJIV3o6umqnv00D1KxYuMhHAR5W5FMG7vMrduwtG7GzhXliBdOxCxcbkbhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Jqlv8fQ/XBZL/L67IuquBZgGEuMDQuzoEOEo6FgNMDA=;
	b=j6JCG8FMiI3m5AKzg4S68PbErbKb3uwktkcf8kgrz+BDHzspQ1swZcHzMkc1lhm67vvw
	 aDs6mF+ummGBdPK2EobdSggqaEPCIGcecEdnDf8PUymazIdUXR5mFYrXQkBKMC/36idjD
	 R44z0LvUuq9wFoWHhfHMNdguEdHVEukQVKjgDvfU1Lt3pQMVHM4rww3Ic76w3s8Jmz69v
	 1nRo4xKRCawgkrRclxz3j2awzKLJSx22TjI7htxxO++qiy3IRcrlmuMb/IrWfIxlVuYu3
	 VEQsoOMOoGmrhP7IYwmGtJe4F7NYJ7L/olKu8dT6cDQOlu9jKpJhdFp2qSAanNmmKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eW1Tg8en;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A7606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81A7606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eW1Tg8en
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso5241731eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:29:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272983; x=1797877783; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jqlv8fQ/XBZL/L67IuquBZgGEuMDQuzoEOEo6FgNMDA=;
        b=eW1Tg8enzR/v4dkTOUxziatNvpb08DwaxAyHQ2JbU3DWUHeLQUIb4rNR9mgLidMjnU
         v1YmJojIiWNwe5o5Q4ipmt0BM7V3vjUvduhLXlALDRZ3u3HvaxZqF0+gXY+hv6IdwvCn
         eh+wBlR+0BFkV2rf33ac1qJsugzttO8q7Uq/0JgHfb8Ejnx6YZt4O6oRtLtcWk3/vDoy
         67xCOmPO9rbwrp5kf58PCLRj5zwfZ98ND5mcOud1PSZyaIdS3A9zOsS2a564h9EXSp3n
         yf2knNjGBE+JMiYDXuKKw0bHV9ebGb7ZNV7fpSSjKnA2eH2dc46xNz3++875o+F+QNwP
         LzgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272983; x=1797877783;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jqlv8fQ/XBZL/L67IuquBZgGEuMDQuzoEOEo6FgNMDA=;
        b=aNLDEOfSd24whPpzngVuZnSfrNg1c8C8hINRCVY8ZIrcTvlBZnnUUVUp7QcPN5GjdH
         x0+k5Wrv2Fb8atSUQpeDsQq61mrcNFCmaUCVUB0LYL7Z+N3Aa41NW/4wSoRMcrnUaPdu
         X/p7/t94IGVcUztjMrt8BnVEUxVOZ1P6lItPbCiDGvCRG2aXxeUNraS9/btnnbJ8eYDx
         /BIqbwYUVM3O6mW/hJ+rESr5LSWF/+gaafKuteye7bU3S3lrA8mCVwb7zMmSDYrjjziP
         2CtX0nsejvkwuoYZoZe8utMvLv6JKK0cKDNOy78o8WivmlM8ZIm7mzmHarV2RkCc0HYp
         r6NQ==
X-Forwarded-Encrypted: i=1; AL+hErEgFf2blKMz//T71qMl7nhHoZVDrkM+xhcPE0nDkmcG5qozbzRBdCzJor3qKRzDg6A3GxwQadMKMaUxP30=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iI0iXffZgam8ZvIbO3R35KT1An1GxrfKXbeMCJs4WhIZ1SMEI
	0eOQUJopliLH8QKryzSVfhrJ3roWMuznknEH7J41wlKkrhTcg9VU3Utd+3sYC/uQRvaeIs0lCQQ
	F+V/2Whxjbw==
X-Received: from dlak6.prod.google.com ([2002:a05:701b:2906:b0:1b6:1bb1:6713])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b056:20b0:1b5:d171:ef99
 with SMTP id a92af1059eb24-1b621b7b828mr5713574c88.27.1797272982783; Mon, 14
 Dec 2026 10:29:42 -0800 (PST)
Date: Mon, 14 Dec 2026 10:29:12 -0800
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
Message-ID: <20261214182919.602130-9-irogers@google.com>
Subject: [PATCH v13 08/15] perf session: Add dsos, machine, and perf_session shrinking
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Alireza Haghdoost <haghdoost@uber.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add container-level shrinking helpers walking DSOs across a session's
host and guest machines:
- dsos__shrink(): Acquires dsos->lock for write internally, calls
  dso__shrink() and dso__try_evict() across all DSOs, and compacts the
  array when unreferenced DSOs are evicted.
- machine__shrink(), machines__shrink(), and perf_session__shrink():
  Shrink host and guest machine DSO collections, using
  down_read_trylock(&machines->lock) for guests so callers already
  holding machines->lock for read (such as guest iteration) cannot
  deadlock under RWS_ERRORCHECK or writer-preferring rwlocks, and
  running malloc_trim(0) on glibc once after releasing locks to return
  free arena pages to the OS under memory pressure. Document the locking
  preconditions for perf_session__shrink().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dsos.c    | 41 +++++++++++++++++++++++++++++++++++++
 tools/perf/util/dsos.h    |  6 ++++++
 tools/perf/util/machine.c | 43 +++++++++++++++++++++++++++++++++++++++
 tools/perf/util/machine.h |  3 +++
 tools/perf/util/session.c |  8 ++++++++
 tools/perf/util/session.h | 15 ++++++++++++++
 6 files changed, 116 insertions(+)

diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index e095eb59ae7b..5f49e581be21 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -542,3 +542,44 @@ int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data)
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
+	return freed;
+}
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index b3c6a6e9ced5..9f676eda2848 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -55,4 +55,10 @@ struct dso *dsos__find_kernel_dso(struct dsos *dsos);
 
 int dsos__for_each_dso(struct dsos *dsos, int (*cb)(struct dso *dso, void *data), void *data);
 
+/*
+ * dsos__shrink() acquires dsos->lock for write internally and must not be
+ * called while holding dsos->lock.
+ */
+size_t dsos__shrink(struct dsos *dsos);
+
 #endif /* __PERF_DSOS */
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 5fbc5941a2bc..50667f110d9f 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -2,6 +2,9 @@
 #include <dirent.h>
 #include <errno.h>
 #include <inttypes.h>
+#ifdef __GLIBC__
+#include <malloc.h>
+#endif
 #include <regex.h>
 #include <stdlib.h>
 #include <string.h>
@@ -3448,3 +3451,43 @@ int machine__hit_all_dsos(struct machine *machine)
 {
 	return dsos__hit_all(&machine->dsos);
 }
+
+size_t machine__shrink(struct machine *machine)
+{
+	size_t freed;
+
+	if (!machine)
+		return 0;
+
+	freed = dsos__shrink(&machine->dsos);
+#ifdef __GLIBC__
+	malloc_trim(0);
+#endif
+	return freed;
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
+	freed = dsos__shrink(&machines->host.dsos);
+
+	if (down_read_trylock(&machines->lock)) {
+		for (nd = rb_first_cached(&machines->guests); nd; nd = rb_next(nd)) {
+			struct machine *pos = rb_entry(nd, struct machine, rb_node);
+
+			freed += dsos__shrink(&pos->dsos);
+		}
+		up_read(&machines->lock);
+	}
+
+#ifdef __GLIBC__
+	malloc_trim(0);
+#endif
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
index 05ea2c1ee8c9..78672a1a2986 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -211,4 +211,19 @@ int perf_event__process_finished_round(const struct perf_tool *tool,
 struct perf_env *perf_session__env(struct perf_session *session);
 uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags);
 
+/*
+ * Reclaim unreferenced symbols, DSOs, and cached debuginfo across @session's
+ * host and guest machines.
+ *
+ * Locking: callers must not hold machines->lock for write, dsos->lock,
+ * dso__lock(), dso__cache_lock(), or symbols->lock. Holding those locks can
+ * invert the lock order with dsos__shrink() / dso__named_symbols() when
+ * multithreaded, or re-enter rw_semaphore-protected structures when
+ * single-threaded (where rwsem operations are no-ops). machines__shrink()
+ * acquires machines->lock with down_read_trylock(), so callers already holding
+ * machines->lock for read (e.g. guest machine iteration) do not deadlock under
+ * RWS_ERRORCHECK or writer-preferring rwlocks.
+ */
+size_t perf_session__shrink(struct perf_session *session);
+
 #endif /* __PERF_SESSION_H */
-- 
2.56.1.987.g2ec0ab4260-goog

