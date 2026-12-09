Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788804;
	b=Hfb7w6LJ85+vmY3UA2Dd1mgZLGyjX+pqxDp7pJccugQUyIn5ilEidZNySpTF9N4IwQ77
	 ZTJRiEYo4gkBlk+3ZpO2nMnjcopx+jVggrgL2huidndfogOTaRwfZjnTMrHPJH+Dv2/tJ
	 Iq3jLRNM6H47o254K+gSVaxtftqjcBkiJU1oQDu0q82bzxE/yiAN9CDutnsfTwoxokNDX
	 wG7iSr+krLnEkJ8Kq8giNZ/WA+nBc70K3g0K1Nqt+iVdPwZQA8/s8rFpMMC0DCvUISYgP
	 FU6Zyi7olQUL+HrTQB08zGXQl+5HFaWUGHJ1kgAm4vwrCnjNrqiZ3aBj76CjMoS8Ojg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oqlCBO4vF5qlYXmo3Ty4uWy6Kyoa9Z8mH7YSvQpsKdw=;
	b=slsKIXbUKeWjCzVfYSrnGcZaPGtYKY9y1HMLmj/dZ3X0PkcPIVp8TFQpVZOlQYk1Qn6O
	 IY8mI8OOsBE2tOnZeDpMyTcoVfsZTGt0DQvxlogMnHP1UIp3LKK5sTmFjIMlnCH5vKTju
	 yJTh2q36xJBFk59J+yY9Yrlo39eUH7y7/VTjFTFDcvW5zXR8g5B3z0rmTSp7JEPF+rQrc
	 i9FaNHiizHTnNwwi107hSphq4ePdDZIT23FUbTmdqFBpm9YGGhllKML3LbAiZUaEqDX9Q
	 oIhH82UCNa7MaDssK/uFlSxB7onTD55XjYJU7/RbR7Ea1PgsPkwSJZWLW1op8geXMSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b28YVxdi;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5B3606A6A3
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5B3606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b28YVxdi
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso792932eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788803; x=1797393603; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqlCBO4vF5qlYXmo3Ty4uWy6Kyoa9Z8mH7YSvQpsKdw=;
        b=b28YVxdil7bEAxbSmGpHH4ZkVexPSTo/sfbMTW3gl6Zh2v61ikSxM+rTP6mJBDcCBY
         HtFu3g73QZB2VmWvm7v+R0M+5TIRvrxDNCHPRbGoky0mQAsClajSvkyMLwZh8AXY3ku1
         XpJIfcwINFx/DpK8dj4sET72QdI8sDtFOoz8qWVWHHfGQ7t9NFoTe9hAN4o1Lek2SMxA
         oDmhu7lMPKcsm5NUrAgfPD+tgDsLdrPne4raCJqJUASJzaM1blrqn7kbr1gZYv3vbX18
         xWTL2U9r/7jb2mRi5l5inSRxE5eukPEW29AIoxXGS51GudMCUUY2oK08wUbZACsVwHzd
         nREQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788803; x=1797393603;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqlCBO4vF5qlYXmo3Ty4uWy6Kyoa9Z8mH7YSvQpsKdw=;
        b=Hj57VJbGXo17paB9MZ9YQPnAdoqKUSw032nbmTjKmjx9jTOsefV9q8BIUiVmUvtAeN
         0SG4jpQniCjgY0I6cRrCPuS2LTmIrtIzUXImYTqqx3J4mntHcV1TIzxTJzweJv63u1xB
         90hDPnPU1VSPuybxaKTWdqyPGJg2IIq8/Gt0bLPttZB0J1nCok5UyNHdvvTz4VkV2K7Q
         J9a5izPF2NSi66HuWFRP81NcG1hybcKOPYvFuySOauQ7EH28c+BY8la7xFp19Vzcc0tj
         zttCSWVdQYFfuvLQmr3GXs85Mcj7iE0UG7WlpEmwO52N/H+x//4MTrtzSoJye40Imq3S
         bL5w==
X-Forwarded-Encrypted: i=1; AL+hErE8McHv0hvJ0Gv7YyIlpCKUwdgCq53FxPGIRsNc0hYU7KYh/gU0L6HA34Z/ZxfptWhgkjLOPb+9GcJbV0o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHxcGbQmXlC6VrCD57/ewtoi0PuEIDIAcxgFyxqsNALF0dQ7mV
	d3inRTszg6ViH4ANVLDZCKNvXxaaWzn/HjbmQYU2uXNtCKqzTISKg3owawaYxFyGukEjHdjaBdU
	D1dkOhLBOqw==
X-Received: from dycaq16.prod.google.com ([2002:a05:7301:7e10:b0:368:2c6d:de10])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c7cb:b0:387:4c27:ccf4
 with SMTP id 5a478bee46e88-389bc42bb82mr1363542eec.4.1796788802716; Tue, 08
 Dec 2026 20:00:02 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:34 -0800
In-Reply-To: <20261209035943.18788-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com> <20261209035943.18788-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-9-irogers@google.com>
Subject: [PATCH v2 08/16] perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()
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
rather than falling back to host_env().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/builtin-script.c    | 12 ++++++++++--
 tools/perf/util/metricgroup.c  | 22 +++++++++++++++-------
 tools/perf/util/metricgroup.h  | 14 ++++++++++++--
 tools/perf/util/print-events.c |  3 ++-
 4 files changed, 39 insertions(+), 12 deletions(-)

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
index d75a78e18207..ae298ec2f2a1 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -406,6 +406,7 @@ static bool match_pm_metric_or_groups(struct perf_pmus *pmus, const struct pmu_m
 }
 
 struct metricgroup_iter_data {
+	struct perf_pmus *pmus;
 	pmu_metric_iter_fn fn;
 	void *data;
 };
@@ -421,14 +422,15 @@ static int metricgroup__sys_event_iter(const struct pmu_metric *pm,
 		return 0;
 
 	/* Only process with the iterator if there is a a PMU that matches the ID. */
-	pmu = perf_pmus__scan_for_uncore_id(perf_env__pmus(host_env()), pmu, pm->compat);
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
@@ -1125,7 +1127,7 @@ static int metricgroup__add_metric(struct perf_pmus *pmus, const char *pmu,
 	 * Iterate over all metrics seeing if metric matches either the
 	 * name or group. When it does add the metric to the list.
 	 */
-	ret = metricgroup__for_each_metric(table, metricgroup__add_metric_callback, &data);
+	ret = metricgroup__for_each_metric(pmus, table, metricgroup__add_metric_callback, &data);
 	if (!ret && !data.has_match)
 		ret = -ENOENT;
 
@@ -1287,6 +1289,7 @@ static int build_combined_expr_ctx(const struct list_head *metric_list,
  *             evlist. The encoded metric_ids are decoded.
  * @metric_no_merge: is metric sharing explicitly disabled.
  * @fake_pmu: use a fake PMU when testing metrics not supported by the current CPU.
+ * @session: optional perf session whose environment is used for parsing.
  * @ids: the event identifiers parsed from a metric.
  * @modifier: any modifiers added to the events.
  * @group_events: should events be placed in a weak group.
@@ -1295,6 +1298,7 @@ static int build_combined_expr_ctx(const struct list_head *metric_list,
  * @out_evlist: the created list of events.
  */
 static int parse_ids(bool metric_no_merge, bool fake_pmu,
+		     struct perf_session *session,
 		     struct expr_parse_ctx *ids, const char *modifier,
 		     bool group_events, const bool tool_events[TOOL_PMU__EVENT_MAX],
 		     struct evlist **out_evlist,
@@ -1351,6 +1355,7 @@ static int parse_ids(bool metric_no_merge, bool fake_pmu,
 		ret = -ENOMEM;
 		goto err_out;
 	}
+	evlist__set_session(parsed_evlist, session);
 	pr_debug("Parsing metric events '%s'\n", events.buf);
 	parse_events_error__init(&parse_error);
 	ret = __parse_events(parsed_evlist, events.buf, filter_pmu,
@@ -1456,7 +1461,8 @@ static int parse_groups(struct evlist *perf_evlist,
 		ret = build_combined_expr_ctx(&metric_list, &combined);
 
 		if (!ret && combined && hashmap__size(combined->ids)) {
-			ret = parse_ids(metric_no_merge, fake_pmu, combined,
+			ret = parse_ids(metric_no_merge, fake_pmu,
+					evlist__session(perf_evlist), combined,
 					/*modifier=*/NULL,
 					/*group_events=*/false,
 					tool_events,
@@ -1516,7 +1522,9 @@ static int parse_groups(struct evlist *perf_evlist,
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
@@ -1661,7 +1669,7 @@ bool metricgroup__has_metric_or_groups(struct perf_pmus *pmus, const char *pmu,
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
index fe48efe9aefb..6145367d2184 100644
--- a/tools/perf/util/print-events.c
+++ b/tools/perf/util/print-events.c
@@ -297,7 +297,8 @@ void metricgroup__print(const struct print_callbacks *print_cb, void *print_stat
 	groups.node_cmp = mep_cmp;
 	groups.node_delete = mep_delete;
 
-	metricgroup__for_each_metric(table, metricgroup__add_to_mep_groups_callback, &groups);
+	metricgroup__for_each_metric(perf_env__pmus(host_env()), table,
+				     metricgroup__add_to_mep_groups_callback, &groups);
 
 	for (node = rb_first_cached(&groups.entries); node; node = next) {
 		struct mep *me = container_of(node, struct mep, nd);
-- 
2.56.1.987.g2ec0ab4260-goog

