Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583700;
	b=pSN6a0KHHBZfdIDQ+luVZEj+Dhx1Zigv8anFkhz55dJD+wjHoCeCzhQXBsYKrvzWHuIr
	 mU6ta0c4BC0N057vyGwt00IshQ9bJwlGtZxCgD6jqfS0cdrzt2oIq9H9Vm9nw7ZInqmDm
	 /J2xsC6MKxFnMv40xfvdmwpGbANHhKr/9XQVe8nF6i3Czzh3iQML1em22WS2WonANxk++
	 2Rhr05lPTSEQ3XfqIdqA35sR59HawVUE411DULrv+imIX4dsp3b6k9BP2RyJSNZ08MHIj
	 hZWRx1DhJUIJM3QzE+M6z/pObxw1WTnEHWP4+R+f01JMpEfsVb6ey5Ch12O9IxIKJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=azk/+GiXkqcfsNR4s2EBNvmoc5k4IlH+xHAae0GyQ38=;
	b=mjbXDLIshms9yV2Vsn9EFuqypoTV4z3OIZ5QY7+688FykHsapFq8YXe7Mr8uQl+7FFPv
	 ZoehrPuQuAqtgBBFhiYO4afThi2XiUxrqZb8ZQv9XPJC3/2W1wVFg1PRT40QMHwlsSZGS
	 nsC+7+fmSv3FG1ebSGYVLrcD2Ti69JaiWNvaBu8nOq4QUZQpA0PzU4Hw13LEteRSxTMf+
	 A6iV99gCUxDJyTLVE1RNbd8LKp7Z77ycj7j+1dCpmW/JEcH9KJaSjk0QxM2S1jX0H0mPT
	 7r8q9nakjW1B1RPf+iqC0olyrGhAmzLVbAU8A8WR/SsmyS3pYLU6phgZeuhOi6Ivu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=krKVZ53H;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9C8606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA9C8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=krKVZ53H
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3875029077eso8492543eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583699; x=1797188499; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=azk/+GiXkqcfsNR4s2EBNvmoc5k4IlH+xHAae0GyQ38=;
        b=krKVZ53HwxVh5hc9RzUxAmvr21+rCTG8+HyQP+DhrnG4hgP+2f1oHRdrewb7bpnW37
         9YhvVGs8rCEtm1xBnYLD77sSK0+mpVkJ84vXWY/7CoTrIwYwpyWUdlpNvq9tbASQO73K
         sDHUl5XbCtekXLtE7SgmsgOz6ep0TFTYRMQo+KTIdmLrVYQxEm7mjF95BfzxMWS8t9tc
         G1FxjS594tXK1s7W763U7XPTz05nJT4rga7PzT78q/nxjb14Y8Q+khfL4PPTjpwYlwhl
         xq2902ZC9hHjUR4gSb7kgC7J5WOBEGhNRBTNuPAe9946dVbiFXQOcoXmKnv4tGXYIpTM
         Uhdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583699; x=1797188499;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=azk/+GiXkqcfsNR4s2EBNvmoc5k4IlH+xHAae0GyQ38=;
        b=hIeRJugd0XkswRqrXv5rqvYgbF+gEkahKppPcxmM9gID6fs0wt4mAgdnKsbhgxLOUs
         pgcndpceeGxQfXwWjHNYl21zGmDic/HVpJ11TumzjYevdOWCsSyoNkvw6acViJg/3KSh
         QaFyzS4GAFZa00kKl+kkjIgo9iGuRMvGM+nTTngNHfC3yJB6irWtj3X8tlOBV/E1Vpyy
         /hpldCq8bK+rAXvvHen99nkm8XfY+TwJZ3mbwGmYIz9pZArYEe7MS0/jwjJx9VG9w8Bz
         T2ctSV5yswmNA71hBonSK0hwkoM0sJIcsFPOTxpLWPA6Ka5gj6PNf3VbzngZSkqtaiGF
         M2ig==
X-Forwarded-Encrypted: i=1; AL+hErFn8qbPpTh1dok/9V/AKLxc775IYDKz5VTVZ8abuajaAF98Hs8LC11GHfPlgeMspLh51skOAUmpTfnIEf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpyoTurhh5RbYpHi1reVs9YuDszM9kOWP0dlvmOuGji0KqJFs1
	AH22jU9PKb9xGbsffK1yr0sxKLSBzz4XaXZ6YQ/DH8F+BX+58d2WPG/wGUh2eqNoICXpYpywChR
	wQnIHqY6jhQ==
X-Received: from dybqf19.prod.google.com ([2002:a05:7301:6493:b0:386:b61f:b88e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:428e:b0:37a:cafa:6d78
 with SMTP id 5a478bee46e88-3875217d87dmr8959519eec.33.1796583698636; Sun, 06
 Dec 2026 11:01:38 -0800 (PST)
Date: Sun,  6 Dec 2026 11:00:50 -0800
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
Message-ID: <20261206190053.3584-10-irogers@google.com>
Subject: [PATCH v12 09/12] perf session: Add dso__session() and session-scoped
 allocation wrappers
From: Ian Rogers <irogers@google.com>
To: Namhyung Kim <namhyung@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Alireza Haghdoost <haghdoost@uber.com>, Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add explicit session-scoped memory allocation wrappers:
- perf_session__malloc(session, size)
- perf_session__zalloc(session, size)
- perf_session__calloc(session, nmemb, size)
- perf_session__realloc(session, ptr, size)
- perf_session__strdup(session, s)

When an allocation fails and returns NULL, if a non-NULL struct
perf_session is provided, the wrapper invokes perf_session__shrink() to
evict unreferenced symbols, DSOs, and cached debuginfo across the
session's machines and then retries the allocation once. This avoids
the thrashing overhead of periodic heuristic shrinking while allowing
perf to recover from memory exhaustion.

Document the unlocked-caller precondition shared with
perf_session__shrink() (callers must not hold machines->lock for write,
dsos->lock, dso__lock(), or symbols->lock), and guard against re-entrant
shrinking via a thread-local flag.

Also plumb a back-pointer from struct dsos to its owning struct machine
so machine__session(machine) and dso__session(dso) can resolve the
active perf_session.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/dso.c     |  7 ++++
 tools/perf/util/dso.h     |  2 ++
 tools/perf/util/dsos.c    |  1 +
 tools/perf/util/dsos.h    |  1 +
 tools/perf/util/machine.c |  1 +
 tools/perf/util/machine.h |  5 +++
 tools/perf/util/session.c | 70 +++++++++++++++++++++++++++++++++++++++
 tools/perf/util/session.h | 12 +++++++
 8 files changed, 99 insertions(+)

diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
index 33040577856c..8e00dcda8f5a 100644
--- a/tools/perf/util/dso.c
+++ b/tools/perf/util/dso.c
@@ -1956,6 +1956,13 @@ void dso__delete(struct dso *dso)
 	__dso__delete(dso, /*close_data=*/true);
 }
 
+struct perf_session *dso__session(const struct dso *dso)
+{
+	struct dsos *dsos = dso ? RC_CHK_ACCESS(dso)->dsos : NULL;
+
+	return dsos ? machine__session(dsos->machine) : NULL;
+}
+
 bool dso__can_shrink_symbols(const struct dso *dso)
 {
 	const char *name;
diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
index 8f603aa3d4e5..4b9a406b3ff4 100644
--- a/tools/perf/util/dso.h
+++ b/tools/perf/util/dso.h
@@ -20,6 +20,7 @@
 struct machine;
 struct map;
 struct perf_env;
+struct perf_session;
 
 #define DSO__NAME_KALLSYMS	"[kernel.kallsyms]"
 #define DSO__NAME_KCORE		"[kernel.kcore]"
@@ -852,6 +853,7 @@ static inline refcount_t *dso__refcnt(struct dso *dso)
 bool dso__can_shrink_symbols(const struct dso *dso);
 bool dso__try_evict(struct dso *dso);
 size_t dso__shrink(struct dso *dso);
+struct perf_session *dso__session(const struct dso *dso);
 
 char *dso__filename_with_chroot(const struct dso *dso, const char *filename);
 
diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
index db3021bb1382..7d240dc02f36 100644
--- a/tools/perf/util/dsos.c
+++ b/tools/perf/util/dsos.c
@@ -19,6 +19,7 @@ void dsos__init(struct dsos *dsos)
 {
 	init_rwsem(&dsos->lock);
 
+	dsos->machine = NULL;
 	dsos->cnt = 0;
 	dsos->allocated = 0;
 	dsos->dsos = NULL;
diff --git a/tools/perf/util/dsos.h b/tools/perf/util/dsos.h
index de10a10de777..87002b25a3bb 100644
--- a/tools/perf/util/dsos.h
+++ b/tools/perf/util/dsos.h
@@ -19,6 +19,7 @@ struct machine;
  */
 struct dsos {
 	struct rw_semaphore lock;
+	struct machine *machine;
 	struct dso **dsos __pt_guarded_by(&lock) __guarded_by(&lock);
 	unsigned int cnt __guarded_by(&lock);
 	unsigned int allocated __guarded_by(&lock);
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index d066e0a2a9a1..de6fb5bf4b76 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -82,6 +82,7 @@ int machine__init(struct machine *machine, const char *root_dir, pid_t pid)
 	memset(machine, 0, sizeof(*machine));
 	RB_CLEAR_NODE(&machine->rb_node);
 	dsos__init(&machine->dsos);
+	machine->dsos.machine = machine;
 	threads__init(&machine->threads);
 
 	machine->kmaps = maps__new(machine);
diff --git a/tools/perf/util/machine.h b/tools/perf/util/machine.h
index b42c363723c9..80ef16384aa5 100644
--- a/tools/perf/util/machine.h
+++ b/tools/perf/util/machine.h
@@ -165,6 +165,11 @@ static inline struct perf_session *machines__session(struct machines *machines)
 	return machines->session;
 }
 
+static inline struct perf_session *machine__session(const struct machine *machine)
+{
+	return machine && machine->machines ? machine->machines->session : NULL;
+}
+
 void machines__process_guests(struct machines *machines,
 			      machine__process_t process, void *data);
 
diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
index 3af3e1196340..442e54b55512 100644
--- a/tools/perf/util/session.c
+++ b/tools/perf/util/session.c
@@ -4279,3 +4279,73 @@ size_t perf_session__shrink(struct perf_session *session)
 
 	return machines__shrink(&session->machines);
 }
+
+static __thread bool perf_session__in_shrink;
+
+static bool perf_session__try_shrink(struct perf_session *session)
+{
+	size_t freed;
+
+	if (!session || perf_session__in_shrink)
+		return false;
+
+	perf_session__in_shrink = true;
+	freed = perf_session__shrink(session);
+	perf_session__in_shrink = false;
+
+	return freed > 0;
+}
+
+void *perf_session__malloc(struct perf_session *session, size_t size)
+{
+	void *ptr = malloc(size);
+
+	if (unlikely(!ptr && size != 0) && perf_session__try_shrink(session))
+		ptr = malloc(size);
+
+	return ptr;
+}
+
+void *perf_session__zalloc(struct perf_session *session, size_t size)
+{
+	void *ptr = zalloc(size);
+
+	if (unlikely(!ptr && size != 0) && perf_session__try_shrink(session))
+		ptr = zalloc(size);
+
+	return ptr;
+}
+
+void *perf_session__calloc(struct perf_session *session, size_t nmemb, size_t size)
+{
+	void *ptr = calloc(nmemb, size);
+
+	if (unlikely(!ptr && nmemb != 0 && size != 0) && perf_session__try_shrink(session))
+		ptr = calloc(nmemb, size);
+
+	return ptr;
+}
+
+void *perf_session__realloc(struct perf_session *session, void *ptr, size_t size)
+{
+	void *new_ptr = realloc(ptr, size);
+
+	if (unlikely(!new_ptr && size != 0) && perf_session__try_shrink(session))
+		new_ptr = realloc(ptr, size);
+
+	return new_ptr;
+}
+
+char *perf_session__strdup(struct perf_session *session, const char *s)
+{
+	char *dup;
+
+	if (!s)
+		return NULL;
+
+	dup = strdup(s);
+	if (unlikely(!dup) && perf_session__try_shrink(session))
+		dup = strdup(s);
+
+	return dup;
+}
diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
index 5418ed0f5bcb..f83ce9ac602e 100644
--- a/tools/perf/util/session.h
+++ b/tools/perf/util/session.h
@@ -223,4 +223,16 @@ uint16_t perf_session__e_machine(struct perf_session *session, uint32_t *e_flags
  */
 size_t perf_session__shrink(struct perf_session *session);
 
+/*
+ * Session-scoped allocation wrappers that invoke perf_session__shrink(@session)
+ * once and retry on allocation failure. Must follow the same unlocked-caller
+ * rules as perf_session__shrink(): do not call while holding machines->lock
+ * (write), dsos->lock, dso__lock(), or symbols->lock.
+ */
+void *perf_session__malloc(struct perf_session *session, size_t size);
+void *perf_session__zalloc(struct perf_session *session, size_t size);
+void *perf_session__calloc(struct perf_session *session, size_t nmemb, size_t size);
+void *perf_session__realloc(struct perf_session *session, void *ptr, size_t size);
+char *perf_session__strdup(struct perf_session *session, const char *s);
+
 #endif /* __PERF_SESSION_H */
-- 
2.56.1.915.g69d5ec7298-goog

