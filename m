Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378549;
	b=EY5tloYMUuPMh+ukwwZQ+sHdTsARLzc2LarYP6pSQ6HUV6zjN27Kg1l/S34JSGKZxlEX
	 tmY6pxDF7LE0FdYROpuuqzDVOMH+tTSh5XNEvTTyrBGZzvqQgCZxEE+dMBWz6nxKhVoc8
	 9D24BJVhRVJypUcrSuJz2cleAeD0JWafJJQf3TNbAXgESR5mbC1iI+w0mmfut+ayrVl4m
	 9bBky4lVLA4qDt2WIT0VvgoAD6tTTkggSP+KUgK3SQcXQ4WEQamUbu3LXyGiK9sZKpoA1
	 nFiznWmzXCdVttWobpM+IM7BVrHsFrh6cMPhpa/WIQItu2cQFFid7gu5GOW4cuCwdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=HhWiSM+AQ/inNOFgmEJVVWzeDu5sTZAesTv5Du8N/wk=;
	b=VfeAx0r8MIP9wthetm7OO2DhMeKD8p1ecN5bxIVOI3rBO1P8xaMqBu0tLk2tWAwDo8uU
	 xlL4FaRQ/eqhprro/xusedzHKYaV7Z2NAwr5BDrLctmF+d9QIgiaLNwdqxSahqXJE+4Xq
	 gNj+7rQqQ9lPnmF1OrsDQugVeg53kr2Cynf1fJWO8SNvfsbplXEnIXuZPWKboRSIoGS6M
	 jhQgZerO7xngyN3khMIcB9xdKW+iwHcbNBP3Y/jvbTLcL2hUV14/aWzyrRrCYxoS1HCt9
	 Y5jnMYQcLrI8CtctX16PRW1P8k4te6BKr1QK03qHzM5biplRx0cYAnp6nKKzSoVKGDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6AHuzuS;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C5E606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C5E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g6AHuzuS
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45ecb9dd589so820822fac.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378547; x=1797983347; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HhWiSM+AQ/inNOFgmEJVVWzeDu5sTZAesTv5Du8N/wk=;
        b=g6AHuzuSXK//EzJPpb9+qRvvhcntb3DoxKyzv7K04H1zdJEMmGTlWBWcteeO4hF7xW
         YJaE4NpdJNcxriuTQBGN6U8VMWAnja/FhZBvR9U2fTEuff5ju7OabeO59oA+vYzBTCr0
         UrUfvGAKJJ3aq6Q1YUbtu5WgLyt5+RuZ4zE3D7aFpPGCRe8f+OfRO5GKd7CtL0rPpClj
         phbBTUEZnknESojBOGwy37pBnFc0JQcSDXh76h9tmwWkZf4W6LziHNFAny76UHpA7Fvv
         eheMNtkPUiPoy8QBkA47IZZy+GbRuYWZ7vTAvy+rZtqSldpF70xQnIZy3bT5ASicyMjP
         8V3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378547; x=1797983347;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhWiSM+AQ/inNOFgmEJVVWzeDu5sTZAesTv5Du8N/wk=;
        b=wAi0uVOth+CNR+GkJ1sfjykpYKHUoS4hWgRkpDkBBJ4LaRLg5hxrtkj8+CfQzEefNB
         mX+WvqNiKc72EWNi9ohLAM0BuOGN5h3pAST3GTidc4oe3w9CrOidiekLv5HxeKIj1GWE
         W0+EaQ0UFXDqCdTMvHcdDkydR0nTOopZE994WP5JFUN/UyasMu4oZiF929KnSK5qVpBG
         JPHzyYCfgPGp+MVRZ1wwGWa/8E0410vz8TI1A3CYSHTbNlka5lIoWnnTeFqVCI1pGjxK
         EWwAmbp28KjjtHXDIlmmxWcrpwhLwei1OTNe1qwnEUncPs7kNz3a6sI/mGqUoHocd6ER
         yn6A==
X-Forwarded-Encrypted: i=1; AL+hErGYS4bcBuCovy9PYYHZXAXtFSRPs90NIWW6nhlSHRWcIiHRRmMqFZsD7BP+/rxXcA7iC/r8EWdQWw241i4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFOVj8zSEn3n/gikC1mAa8FrTDJiGVZHbugwcXdXqyFoJNg0l8
	U+EbsY1xlaE4FR/sj1mNi1IZA/NNpSMxOTOcNVESUFQ1Vg2QdKc4SygQN3XI25SaxuC0DOM+9ag
	4Zp6MIyqzsA==
X-Received: from jagi1-n2.prod.google.com ([2002:a05:6639:41:20b0:61c:b6b7:f372])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:629:b0:71a:f5b7:e0c1
 with SMTP id 006d021491bc7-71ff7aed4c1mr317608eaf.74.1797378547227; Tue, 15
 Dec 2026 15:49:07 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:25 -0800
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215234834.2625121-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215234834.2625121-9-irogers@google.com>
Subject: [PATCH v5 08/16] perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

metricgroup__sys_event_iter() matched system metrics against uncore
PMUs using the live host's PMUs, so when processing a perf.data file
from another machine system metrics were matched against the wrong PMU
topology. Add a struct perf_pmus * argument to
metricgroup__for_each_metric() and use it to match the metric's compat
identifier. Callers pass the PMUs of the environment they are working
on.

Also propagate evlist__session() onto the temporary evlists created by
script_find_metrics() and parse_ids() so metric group parsing, event
parsing, and metric event setup all stay on the session's environment
rather than falling back to host_env(), and check whether @pmu is a
core PMU in setup_metric_events() via perf_pmus__scan_core(pmus, ...)
instead of querying live host sysfs via is_pmu_core().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c    | 12 ++++++++--
 tools/perf/util/metricgroup.c  | 43 ++++++++++++++++++++++++----------
 tools/perf/util/metricgroup.h  | 14 +++++++++--
 tools/perf/util/print-events.c |  3 ++-
 4 files changed, 55 insertions(+), 17 deletions(-)

diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
index 88aaf9cfd132..2a9a12a87881 100644
--- a/tools/perf/builtin-script.c
+++ b/tools/perf/builtin-script.c
@@ -2390,7 +2390,13 @@ static int script_find_metrics(const struct pmu_metric *pm,
 	struct evlist *script_evlist = args->evlist;
 	struct evlist *metric_evlist = evlist__new();
 	struct evsel *metric_evsel;
-	int ret = metricgroup__parse_groups(metric_evlist,
+	int ret;
+
+	if (!metric_evlist)
+		return -ENOMEM;
+
+	evlist__set_session(metric_evlist, evlist__session(script_evlist));
+	ret = metricgroup__parse_groups(metric_evlist,
 					/*pmu=*/"all",
 					/*cputype_filter=*/false,
 					pm->metric_name,
@@ -2528,6 +2534,7 @@ static void perf_sample__fprint_metric(struct thread *thread,
 
 	if (!init_metrics) {
 		/* One time initialization of stat_config and metric data. */
+		struct perf_env *env = evlist__env(evsel->evlist) ?: host_env();
 		struct script_find_metrics_args args = {
 			.evlist = evsel->evlist,
 			.system_wide = perf_thread_map__pid(evsel->core.threads, /*idx=*/0) == -1,
@@ -2546,7 +2553,8 @@ static void perf_sample__fprint_metric(struct thread *thread,
 						  /*needs_sort=*/false);
 		}
 
-		metricgroup__for_each_metric(pmu_metrics_table__find(), script_find_metrics, &args);
+		metricgroup__for_each_metric(perf_env__pmus(env), pmu_metrics_table__find(),
+					     script_find_metrics, &args);
 		init_metrics = true;
 	}
 
diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 5b1d0f965df9..b2fa361eb234 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -298,9 +298,20 @@ static int setup_metric_events(const char *pmu, struct hashmap *ids,
 	struct evsel *ev;
 	size_t ids_size, matched_events, i;
 	struct perf_pmus *pmus = evlist__pmus(metric_evlist);
-	bool all_pmus = !strcmp(pmu, "all") || !strcmp(pmu, "default_core") ||
-			perf_pmus__num_core_pmus(pmus) == 1 ||
-			!is_pmu_core(pmu);
+	const char *core_pmu_name = NULL;
+
+	if (strcmp(pmu, "all") && strcmp(pmu, "default_core") &&
+	    perf_pmus__num_core_pmus(pmus) > 1) {
+		struct perf_pmu *core_pmu = NULL;
+
+		while ((core_pmu = perf_pmus__scan_core(pmus, core_pmu)) != NULL) {
+			if (!strcmp(core_pmu->name, pmu) ||
+			    (core_pmu->alias_name && !strcmp(core_pmu->alias_name, pmu))) {
+				core_pmu_name = core_pmu->name;
+				break;
+			}
+		}
+	}
 
 	*out_metric_events = NULL;
 	ids_size = hashmap__size(ids);
@@ -314,8 +325,8 @@ static int setup_metric_events(const char *pmu, struct hashmap *ids,
 		struct expr_id_data *val_ptr;
 
 		/* Don't match events for the wrong hybrid PMU. */
-		if (!all_pmus && ev->pmu && evsel__is_hybrid(ev) &&
-		    strcmp(ev->pmu->name, pmu))
+		if (core_pmu_name && ev->pmu && evsel__is_hybrid(ev) &&
+		    strcmp(ev->pmu->name, core_pmu_name))
 			continue;
 		/*
 		 * Check for duplicate events with the same name. For
@@ -406,6 +417,7 @@ static bool match_pm_metric_or_groups(struct perf_pmus *pmus, const struct pmu_m
 }
 
 struct metricgroup_iter_data {
+	struct perf_pmus *pmus;
 	pmu_metric_iter_fn fn;
 	void *data;
 };
@@ -421,14 +433,15 @@ static int metricgroup__sys_event_iter(const struct pmu_metric *pm,
 		return 0;
 
 	/* Only process with the iterator if there is a a PMU that matches the ID. */
-	pmu = perf_pmus__scan_for_uncore_id(host_pmus(), pmu, pm->compat);
+	pmu = perf_pmus__scan_for_uncore_id(d->pmus, pmu, pm->compat);
 	return pmu ? d->fn(pm, table, d->data) : 0;
 }
 
-int metricgroup__for_each_metric(const struct pmu_metrics_table *table, pmu_metric_iter_fn fn,
-				 void *data)
+int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metrics_table *table,
+				 pmu_metric_iter_fn fn, void *data)
 {
 	struct metricgroup_iter_data sys_data = {
+		.pmus = pmus,
 		.fn = fn,
 		.data = data,
 	};
@@ -1125,7 +1138,7 @@ static int metricgroup__add_metric(struct perf_pmus *pmus, const char *pmu,
 	 * Iterate over all metrics seeing if metric matches either the
 	 * name or group. When it does add the metric to the list.
 	 */
-	ret = metricgroup__for_each_metric(table, metricgroup__add_metric_callback, &data);
+	ret = metricgroup__for_each_metric(pmus, table, metricgroup__add_metric_callback, &data);
 	if (!ret && !data.has_match)
 		ret = -ENOENT;
 
@@ -1287,6 +1300,7 @@ static int build_combined_expr_ctx(const struct list_head *metric_list,
  *             evlist. The encoded metric_ids are decoded.
  * @metric_no_merge: is metric sharing explicitly disabled.
  * @fake_pmu: use a fake PMU when testing metrics not supported by the current CPU.
+ * @session: optional perf session whose environment is used for parsing.
  * @ids: the event identifiers parsed from a metric.
  * @modifier: any modifiers added to the events.
  * @group_events: should events be placed in a weak group.
@@ -1295,6 +1309,7 @@ static int build_combined_expr_ctx(const struct list_head *metric_list,
  * @out_evlist: the created list of events.
  */
 static int parse_ids(bool metric_no_merge, bool fake_pmu,
+		     struct perf_session *session,
 		     struct expr_parse_ctx *ids, const char *modifier,
 		     bool group_events, const bool tool_events[TOOL_PMU__EVENT_MAX],
 		     struct evlist **out_evlist,
@@ -1351,6 +1366,7 @@ static int parse_ids(bool metric_no_merge, bool fake_pmu,
 		ret = -ENOMEM;
 		goto err_out;
 	}
+	evlist__set_session(parsed_evlist, session);
 	pr_debug("Parsing metric events '%s'\n", events.buf);
 	parse_events_error__init(&parse_error);
 	ret = __parse_events(parsed_evlist, events.buf, filter_pmu,
@@ -1456,7 +1472,8 @@ static int parse_groups(struct evlist *perf_evlist,
 		ret = build_combined_expr_ctx(&metric_list, &combined);
 
 		if (!ret && combined && hashmap__size(combined->ids)) {
-			ret = parse_ids(metric_no_merge, fake_pmu, combined,
+			ret = parse_ids(metric_no_merge, fake_pmu,
+					evlist__session(perf_evlist), combined,
 					/*modifier=*/NULL,
 					/*group_events=*/false,
 					tool_events,
@@ -1516,7 +1533,9 @@ static int parse_groups(struct evlist *perf_evlist,
 			}
 		}
 		if (!metric_evlist) {
-			ret = parse_ids(metric_no_merge, fake_pmu, m->pctx, m->modifier,
+			ret = parse_ids(metric_no_merge, fake_pmu,
+					evlist__session(perf_evlist),
+					m->pctx, m->modifier,
 					m->group_events, tool_events, &m->evlist,
 					(pmu && strcmp(pmu, "all") == 0) ? NULL : pmu,
 					cputype_filter);
@@ -1661,7 +1680,7 @@ bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
 		.metric_or_groups = metric_or_groups,
 	};
 
-	return metricgroup__for_each_metric(table,
+	return metricgroup__for_each_metric(pmus, table,
 					    metricgroup__has_metric_or_groups_callback,
 					    &data)
 		? true : false;
diff --git a/tools/perf/util/metricgroup.h b/tools/perf/util/metricgroup.h
index bc5d3d21f405..2cc28b3eb983 100644
--- a/tools/perf/util/metricgroup.h
+++ b/tools/perf/util/metricgroup.h
@@ -85,8 +85,18 @@ int metricgroup__parse_groups_test(struct evlist *evlist,
 				   const char *str,
 				   bool cputype_filter);
 
-int metricgroup__for_each_metric(const struct pmu_metrics_table *table, pmu_metric_iter_fn fn,
-				 void *data);
+/**
+ * metricgroup__for_each_metric() - Iterate over metrics in @table and system
+ *                                  metrics matching @pmus.
+ * @pmus: The PMUs used to match system metric compat identifiers.
+ * @table: Optional CPU metrics table to iterate over.
+ * @fn: Callback invoked for each metric.
+ * @data: User data passed to @fn.
+ *
+ * Return: 0 on success or the non-zero return value from @fn.
+ */
+int metricgroup__for_each_metric(struct perf_pmus *pmus, const struct pmu_metrics_table *table,
+				 pmu_metric_iter_fn fn, void *data);
 bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
 				       const char *metric_or_groups);
 unsigned int metricgroups__topdown_max_level(void);
diff --git a/tools/perf/util/print-events.c b/tools/perf/util/print-events.c
index 881d75c54183..f23002a27f16 100644
--- a/tools/perf/util/print-events.c
+++ b/tools/perf/util/print-events.c
@@ -296,7 +296,8 @@ void metricgroup__print(const struct print_callbacks *print_cb, void *print_stat
 	groups.node_cmp = mep_cmp;
 	groups.node_delete = mep_delete;
 
-	metricgroup__for_each_metric(table, metricgroup__add_to_mep_groups_callback, &groups);
+	metricgroup__for_each_metric(host_pmus(), table,
+				     metricgroup__add_to_mep_groups_callback, &groups);
 
 	for (node = rb_first_cached(&groups.entries); node; node = next) {
 		struct mep *me = container_of(node, struct mep, nd);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

