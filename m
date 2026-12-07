Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618178;
	b=5GTT/FWP5iIu0gUSdPYX8MByxt9q8rNQWkOkuTuDVyFGuewLKOQQwwe6bqmGsmTp/1p7
	 A/fYWE2F4/9A6A9MJZ/d/Vkq+isg1M9xdYdjgzwrTJW+MXw3JJv4tVfHnB9f1pCCo0m+Z
	 v2XkEJU9gTRqW2reTEF82/9GOrd6er7MZGS1CpPp3I2kArZYXDm3q6BxFZtPqUnvQFBr5
	 HJqf8K3p87tIhTUsdb8YVlliIX8F2f9+TouNDGI0SB72dCrP168uWqRfRR5QkjaobDjy1
	 5oabC761o7z4PIfG5Yq4Q0DgC3K2L+bxIk0lefA5n/TDpbB7NKgk/StiJC5dImmGQ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mxibz2LJ8iva8qR7FSeQAJ+s323ge/r+y6WryWYEQAQ=;
	b=ocDKP62I5SEyRHerxtK9T4t3ygzZEWjlysqrA0TAtY7iqILWGWDaRQCKxB6s2rSrRFd/
	 Jc/gDMok541VngIOMYSmN6AxzyJlTWTYXw4LLPYk7LBFyDF7dncVKUEm5G9qnpFGsztvj
	 8J52JSx1EejD5am8EUUanJJ6HI4y/v6O5Xv6Tw5CXRe8lys1WCNgfGOgYoLxrDUv84cVK
	 Xhu9qoOD/cU6ZOtYfSdkWRMGR3UijbcKGQdzO0iF0Uu6Lb1z06MNOEmWXWDlAkvnsLRj2
	 ylJU6McRfsPKJkil59Xzgw2HZhoODXgaQAZ/A7HksBK5VOZ17gkSSFzK0IBS0JAy6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYwut2ly;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB22B606A691
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB22B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TYwut2ly
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57489477aabso3008588b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618177; x=1797222977; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mxibz2LJ8iva8qR7FSeQAJ+s323ge/r+y6WryWYEQAQ=;
        b=TYwut2lyCkoH4S+tUWYQoSi65ka59Gy1Uy5b0FgOXT+ZAPmqdmQCaMsY+RPUo1mXHr
         s2nruh5zxFshVey8YEdtOSOlO69oPpC4B3j128TyYPrv9bvrXChEFsL9wFqJ/AmdKauP
         Tp6lQXCqE0Wv2BbU4t/r224You0pepPW+nM1BsWWhb4JIf1DhAKD7Pm/wSDQTXF7uz64
         7+RLw8XYglPHU0KYZcV60B8aQg0WcTSbJxzqB6C7VXtFX5BmumgGFpoox7NahGzzzbVH
         ps4fwR3a0+usK6Eq39Gr0m2jZc3UPDayDCbxOm6Kjc5X4NjrWERHKvQO62TC68wfamqb
         BfvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618177; x=1797222977;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mxibz2LJ8iva8qR7FSeQAJ+s323ge/r+y6WryWYEQAQ=;
        b=jixrGUh9/EAk+n1j4wfva8gXyHRJtxbfjj5WS/8mlHL45lWZfrdLM8V9AGS6AWzLBH
         mbvzoPc4gY4cFucJVbw3O8XeHbW6zqJiVBi0HGt7yjNZIgSnGhEh3EmRUGxlar1YU4BC
         TvMh2MkPn6DWjbbGcDJi0o9+N7bP3WQnhD4CC+pfLyQoRHOM120Wg1Vq9/9elwQoxMFF
         eWvznEjn5U4B0aHJd8RusKdkj/QeJmyvllmLvk/JPr4xIHcIjzECHgUaHNW4SThlfSUs
         ZeQjMfBJRiseVkhZVmyZdHVL4YxnZiYBP66PfQFRSU2WlrK4c4432eClawoonmikhl1E
         X5zg==
X-Forwarded-Encrypted: i=1; AL+hErHwAtrwHwqbYTUZoFTilvHhH3ABqxMe8B/qzEt/yMp3+QtdJwZdl/ciefz7cs3QkpvLDKLlL60aL6a7nY4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s5vuRNC/uDHAbLDMkdoL90xVJfNZwvBNsDy0g071gqyeqbuDX
	DqgrBYa0JnxVkg3WBoaW7Ezgh10gQe1xNcozCE1JH0C4JV709scUMxeVB+60iEaVQW0m2zxrKhy
	VrasWcNuqPw==
X-Received: from oixq18-n1.prod.google.com ([2002:a05:6809:252:10b0:564:3a7d:b173])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:124d:b0:574:524d:f24b
 with SMTP id 5614622812f47-57f20792f7fmr8781700b6e.11.1796618176555; Sun, 06
 Dec 2026 20:36:16 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:29 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-12-irogers@google.com>
Subject: [PATCH v4 11/16] perf pmu: Probe memory profiling events and sample formats
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() with try_open_mem_evlist() and
probe_mem_events() to test which perf_mem_events types (such as
ldlat-loads and ldlat-stores) can be opened on the PMU and which
additional memory sample formats (PERF_SAMPLE_WEIGHT,
PERF_SAMPLE_WEIGHT_STRUCT, PERF_SAMPLE_PHYS_ADDR,
PERF_SAMPLE_DATA_PAGE_SIZE, PERF_SAMPLE_TRANSACTION) are supported with
them.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 139 ++++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/pmu.h |   7 +++
 2 files changed, 146 insertions(+)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 30fd8d5ba475..a94f4192047e 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -3950,6 +3950,142 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 		*out_pred_precise_mask = pred_precise_mask;
 }
 
+static bool try_open_mem_evlist(struct evlist *evlist,
+				const struct perf_event_attr *base_attr,
+				pid_t pid, int cpu, unsigned long flags,
+				int precise_ip, u64 sample_type)
+{
+	int fds[16];
+	size_t nr_fds = 0;
+	int leader_fd = -1;
+	struct evsel *evsel;
+	bool ok = true;
+
+	evlist__for_each_entry(evlist, evsel) {
+		struct perf_event_attr attr = evsel->core.attr;
+		int fd;
+
+		if (nr_fds >= ARRAY_SIZE(fds)) {
+			ok = false;
+			break;
+		}
+
+		attr.disabled = (leader_fd < 0) ? 1 : 0;
+		attr.sample_period = attr.sample_period ?: 10000;
+		attr.sample_type = sample_type;
+		attr.exclude_user = base_attr->exclude_user;
+		attr.exclude_kernel = base_attr->exclude_kernel;
+		attr.exclude_hv = base_attr->exclude_hv;
+		attr.exclude_idle = base_attr->exclude_idle;
+		attr.exclude_host = base_attr->exclude_host;
+		attr.exclude_guest = base_attr->exclude_guest;
+		if (evsel->precise_max || precise_ip > 0)
+			attr.precise_ip = precise_ip;
+
+		fd = sys_perf_event_open(&attr, pid, cpu, leader_fd, flags);
+		if (fd < 0) {
+			ok = false;
+			break;
+		}
+		if (leader_fd < 0)
+			leader_fd = fd;
+		fds[nr_fds++] = fd;
+	}
+
+	for (size_t i = nr_fds; i > 0; i--)
+		close(fds[i - 1]);
+
+	return ok && nr_fds > 0;
+}
+
+/*
+ * Probe which perf_mem_events types (e.g. ldlat-loads, ldlat-stores) and
+ * additional memory sample formats can be opened on @pmu.
+ */
+static void probe_mem_events(struct perf_pmu *pmu,
+			     const struct perf_event_attr *base_attr,
+			     pid_t pid, int cpu, unsigned long flags)
+{
+	static const u64 extra_mem_stypes[] = {
+		PERF_SAMPLE_WEIGHT,
+		PERF_SAMPLE_WEIGHT_STRUCT,
+		PERF_SAMPLE_PHYS_ADDR,
+		PERF_SAMPLE_DATA_PAGE_SIZE,
+		PERF_SAMPLE_TRANSACTION,
+	};
+
+	if (!pmu->mem_events)
+		return;
+
+	perf_pmu__mem_events_init_pmu(pmu);
+
+	for (int j = 0; j < PERF_MEM_EVENTS__MAX; j++) {
+		struct perf_mem_event *e = perf_pmu__mem_events_ptr(pmu, j);
+		const char *s;
+		char buf[256];
+		struct evlist *evlist;
+		struct parse_events_error err;
+		struct evsel *first;
+		int max_p, min_p, working_p = -1;
+		u64 base_stype = PERF_SAMPLE_IP | PERF_SAMPLE_ADDR | PERF_SAMPLE_DATA_SRC;
+		int ret;
+
+		if (!e || !e->tag || !e->supported)
+			continue;
+
+		s = perf_pmu__mem_events_name(pmu, j, buf, sizeof(buf));
+		if (!s)
+			continue;
+
+		evlist = evlist__new();
+		if (!evlist)
+			continue;
+
+		parse_events_error__init(&err);
+		ret = __parse_events(evlist, s, /*pmu_filter=*/NULL,
+				     /*cputype_filter=*/false, &err, /*fake_pmu=*/false,
+				     /*warn_if_reordered=*/false, /*fake_tp=*/false);
+		parse_events_error__exit(&err);
+		if (ret || evlist__empty(evlist)) {
+			evlist__put(evlist);
+			continue;
+		}
+
+		first = evlist__first(evlist);
+		if (first->precise_max) {
+			max_p = pmu->probed.max_precise > 0 ? pmu->probed.max_precise : 3;
+			min_p = 1;
+		} else {
+			max_p = first->core.attr.precise_ip;
+			min_p = first->core.attr.precise_ip;
+		}
+
+		for (int p = max_p; p >= min_p; p--) {
+			if (try_open_mem_evlist(evlist, base_attr, pid, cpu,
+						flags, p, base_stype)) {
+				working_p = p;
+				break;
+			}
+		}
+
+		if (working_p >= 0) {
+			pmu->probed.mem_events_mask |= (1u << j);
+			pmu->probed.mem_sample_types |= PERF_SAMPLE_ADDR | PERF_SAMPLE_DATA_SRC;
+
+			for (size_t k = 0; k < ARRAY_SIZE(extra_mem_stypes); k++) {
+				u64 st = base_stype | extra_mem_stypes[k];
+
+				if (try_open_mem_evlist(evlist, base_attr, pid, cpu,
+							flags, working_p, st)) {
+					pmu->probed.mem_sample_types |= extra_mem_stypes[k];
+				}
+			}
+		}
+
+		evlist__put(evlist);
+	}
+}
+
 /*
  * Pack @value into the perf_event_attr config field named by the sysfs format
  * @name of @pmu, e.g. "rdpmc" defined as "config1:1". Returns false if the
@@ -4390,6 +4526,9 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 				   &pmu->probed.intr_pred_precise_mask);
 	}
 
+	/* 3c. Memory event types and memory sample formats */
+	probe_mem_events(pmu, &base_attr, pid, cpu, flags);
+
 	/* 4. Privilege / exclusion modifiers */
 	pmu->probed.exclude_user =
 		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_USER);
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 5d9ad885fa87..b8f0be144ae4 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -304,11 +304,18 @@ struct perf_pmu {
 		int user_regs_abi;
 		/** @probed.intr_regs_abi: ABI flags for intr_regs_mask. */
 		int intr_regs_abi;
+		/** @probed.mem_events_mask: Bitmask of memory event types verified by probing. */
+		unsigned int mem_events_mask;
 		/**
 		 * @probed.sample_types: Bitmask of supported
 		 * enum perf_event_sample_format flags.
 		 */
 		u64 sample_types;
+		/**
+		 * @probed.mem_sample_types: Bitmask of memory sample formats
+		 * verified on mem_events.
+		 */
+		u64 mem_sample_types;
 		/** @probed.user_regs_mask: Bitmask of supported sample_regs_user registers. */
 		u64 user_regs_mask;
 		/** @probed.intr_regs_mask: Bitmask of supported sample_regs_intr registers. */
-- 
2.56.1.915.g69d5ec7298-goog

