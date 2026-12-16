Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407133;
	b=g61wjVcDoovQqtnsIrRMhLBQzQsO0qqSR4Tg9iCQNSvDYycPopWT+Y62i8SCgd3CtfcJ
	 YGVhjGhv/PTmZhubCqsMiGgn/02CIfQpNkCEIkPSi9+Gfo+jDbnOw1l3B2GAba0xaRbaV
	 fbxp4SSB59hBqWnljeyxzJYh1xX+ZRqVaSs+gVAJTzP0DFUXK6sWLHyQOa2ftZWBuFSdp
	 ailfQzgcCIsN9XVauL1LzjLo/TsqWYKeGyNy383BxGs+cZcOYheYovw+6LZ3cog5T5gtl
	 1b3IrRUE4d4ancygExU/AORRPyiWioJSN3BByC4IWSVIbPkHWpFw5GMUrhY46nCU+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QmKd33xFP4+91zCjonKkOF806XS6EJE1/18uvudgj2A=;
	b=CPfDt0p3GJtueK+vrQU+Arhx1/LPncREPXOtn/hrZQwsPAPgub4w30Qx6NwdALdrAtjt
	 YTgEmC08DhHUs0be6YvLTPwLVJL9jD+owiaYwVlO1H+f5591B9qAvMfoB+4qQe/jXyFid
	 DisIkb6clkWXerngRQgyeyB24u9NzVRMZGjuO9pHxL016aSAtYJYZAsuXbogcRrCHtbfi
	 3MK9o4qMlZu3w/QrTZojKt+SJFttP2Y4181e+n7+3hRuMFob7iC+N+YEWGindfvySUmFQ
	 nPEVeTs10dzLj1fJBVJVo9+reTfPkjopONrYWonp4hjmsdQQ4i1GbOHO0j1QTXcpV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HGIfrUhR;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F69A606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F69A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HGIfrUhR
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so4016557eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407132; x=1798011932; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QmKd33xFP4+91zCjonKkOF806XS6EJE1/18uvudgj2A=;
        b=HGIfrUhRUCAAd+FfO+TvSCJwgw3KLO5fEkG50yQ17cmFnZBU+fR4hMYlYZPzqYmJ6Z
         95yh90fJGIdW5Az84NyhAT6GD3dOXw8f5NZbGCKvcHVSKMRsPv6qWCwrDRxeAQWX3CAE
         OoALQ0F5JK3kJwRH0y3msEVf8Q7WXSM54aKvo6M+OMIV0egA3dQwPmF2MymmcDF1BxC9
         IuBcs/WyC/YP1JtQEIS5enEw2rSh4AynWcR6O9ttnpLIU9ZM/YSre9qjkmhwvgplf9Nr
         1z1+Q6gSrGVPqm/J8lNbf26JpLTl/gwZFp+wAgXGM7TOrUQABvkrE7k4y/UgMaocyhau
         MhIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407132; x=1798011932;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmKd33xFP4+91zCjonKkOF806XS6EJE1/18uvudgj2A=;
        b=CGK2w9iRY5Ei4kNBPUklSDndhB+a6+LooLroE1TVmI/DL5ts7Zia8qm2HHR+BGFA6O
         hEqdWGfjvko1c5WlmWLo6wmfZRa5xFjh/5FolA+1fvKg8ff7niCgML2xhd5eR3HeeAtq
         JLdDw8+FgUklsrrMLK/taqEqYStqlcUKyDZ9E/LLqfKQyGrdWomzyxcNjkNJBupSSY9W
         oYNEdzehv8D5Nk5CZnBe2PRPl5w898tBu9W3xuQ7DZhY6VQb6Dpe8fC0uiGS7PnQiTqE
         MHAVECnfkZbD9qq1E9A3hw554oneUq9TnkP/e/kBDuygECTlPo2amgTmlreiAZPQnoUN
         rvzw==
X-Forwarded-Encrypted: i=1; AL+hErEcQxbJk2zkEFZibJy71bN88USVX4fpqHM5TrwX3/jIPEJEks9jlFgay+Z9ywKG7zplulCHDtJ2su/bItc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgShdzZzToZNfb1Drl/uvvzKQJCY+j6osxMQ/I5xJPSsUCX6W4
	aH0DhOCs2zscElH8q6hJITC06rdw6DHvJFwDs/f5+QEkl0RWs5NBlrc6xCpUJ/p7fxRENyKxBjG
	+IJNvrj5I0A==
X-Received: from dycam4.prod.google.com ([2002:a05:7300:fc04:b0:38a:2499:dc7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a189:b0:387:4975:eb1a
 with SMTP id 5a478bee46e88-38a546f2e08mr2899856eec.29.1797407132156; Tue, 15
 Dec 2026 23:45:32 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:52 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-12-irogers@google.com>
Subject: [PATCH 11/16] perf stat: Gate NMI watchdog hint on counter matching
 aggr id
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Factor cpu_map_matches_aggr_id(), evsel_merges_aliases(), and
evsel_or_alias_matches_aggr_id() out of should_skip_zero_counter() so
they can be reused in printout() and also cover merged hybrid core
aliases under --hybrid-merge.

In printout(), short-circuit on !config->print_free_counters_hint and
verify that a core counter actually monitors os->id before setting
config->print_free_counters_hint. This avoids triggering a spurious NMI
watchdog hint when a zero core counter is displayed for an aggregation
ID outside its CPU mask (such as for split-CPU metrics).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/stat-display.c | 127 ++++++++++++++++++++++++---------
 1 file changed, 92 insertions(+), 35 deletions(-)

diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.c
index 493ed6c88685..ec2a77dbe444 100644
--- a/tools/perf/util/stat-display.c
+++ b/tools/perf/util/stat-display.c
@@ -792,6 +792,90 @@ static bool evlist__has_hybrid_pmus(struct evlist *evlist)
 	return false;
 }
 
+/**
+ * cpu_map_matches_aggr_id() - Check whether any CPU in @cpus maps to @id.
+ * @config: Perf stat configuration providing the aggregation callback.
+ * @cpus: CPU map to inspect.
+ * @id: Target aggregation ID.
+ *
+ * Return: %true if at least one CPU in @cpus maps to @id, %false otherwise.
+ */
+static bool cpu_map_matches_aggr_id(struct perf_stat_config *config,
+				    const struct perf_cpu_map *cpus,
+				    const struct aggr_cpu_id *id)
+{
+	struct perf_cpu cpu;
+	unsigned int idx;
+
+	perf_cpu_map__for_each_cpu(cpu, idx, cpus) {
+		struct aggr_cpu_id own_id = config->aggr_get_id(config, cpu);
+
+		if (aggr_cpu_id__equal(id, &own_id))
+			return true;
+	}
+	return false;
+}
+
+/**
+ * evsel_merges_aliases() - Check if @evsel merges wildcard aliases in stat output.
+ * @config: Perf stat configuration providing aggregation and hybrid-merge settings.
+ * @evsel: Event to inspect.
+ *
+ * Mirrors evsel__merge_stats() and print_counter_aggrdata(): in aggregated
+ * modes, non-core events and hybrid core events under --hybrid-merge fold
+ * wildcard aliases whose @first_wildcard_match points to @evsel.
+ *
+ * Return: %true if @evsel merges wildcard aliases, %false otherwise.
+ */
+static bool evsel_merges_aliases(const struct perf_stat_config *config,
+				 const struct evsel *evsel)
+{
+	if (config->aggr_mode == AGGR_NONE || !evsel->evlist)
+		return false;
+	if (!evsel->pmu || !evsel->pmu->is_core)
+		return true;
+	return config->hybrid_merge && evsel__is_hybrid(evsel);
+}
+
+/**
+ * evsel_or_alias_matches_aggr_id() - Check if @evsel or a merged alias matches @id.
+ * @config: Perf stat configuration providing the aggregation mode and callback.
+ * @evsel: Event to check.
+ * @id: Target aggregation ID.
+ *
+ * In addition to checking @evsel directly, checks any merged uncore or hybrid
+ * wildcard aliases whose @first_wildcard_match points to @evsel when aggregating.
+ *
+ * Return: %true if @evsel or one of its merged aliases maps to @id,
+ *         %false otherwise.
+ */
+static bool evsel_or_alias_matches_aggr_id(struct perf_stat_config *config,
+					   const struct evsel *evsel,
+					   const struct aggr_cpu_id *id)
+{
+	struct evsel *alias;
+
+	if (cpu_map_matches_aggr_id(config, evsel->core.cpus, id))
+		return true;
+
+	if (!evsel_merges_aliases(config, evsel))
+		return false;
+
+	/*
+	 * A merged uncore or hybrid counter also counts on the CPUs of the
+	 * other PMU instances merged into it, for example on another socket
+	 * or core type.
+	 */
+	evlist__for_each_entry(evsel->evlist, alias) {
+		if (alias->first_wildcard_match != evsel)
+			continue;
+
+		if (cpu_map_matches_aggr_id(config, alias->core.cpus, id))
+			return true;
+	}
+	return false;
+}
+
 static void printout(struct perf_stat_config *config, struct outstate *os,
 		     double uval, u64 run, u64 ena, double noise, int aggr_idx)
 {
@@ -820,9 +904,11 @@ static void printout(struct perf_stat_config *config, struct outstate *os,
 	if (run == 0 || ena == 0 || counter->counts->scaled == -1) {
 		ok = false;
 
-		if (counter->supported) {
+		if (counter->supported && !config->print_free_counters_hint) {
 			if (!evlist__has_hybrid_pmus(counter->evlist) &&
-			    counter->pmu && counter->pmu->is_core)
+			    counter->pmu && counter->pmu->is_core &&
+			    (!config->aggr_get_id ||
+			     cpu_map_matches_aggr_id(config, counter->core.cpus, &os->id)))
 				config->print_free_counters_hint = 1;
 		}
 	}
@@ -875,7 +961,7 @@ static void printout(struct perf_stat_config *config, struct outstate *os,
 }
 
 /**
- * should_skip_zero_count() - Check if the event should print 0 values.
+ * should_skip_zero_counter() - Check if the event should print 0 values.
  * @config: The perf stat configuration (including aggregation mode).
  * @counter: The evsel with its associated cpumap.
  * @id: The aggregation id that is being queried.
@@ -894,10 +980,6 @@ static bool should_skip_zero_counter(struct perf_stat_config *config,
 				     struct evsel *counter,
 				     const struct aggr_cpu_id *id)
 {
-	struct evsel *alias;
-	struct perf_cpu cpu;
-	unsigned int idx;
-
 	/*
 	 * Skip unsupported default events when not verbose. (default events
 	 * are all marked 'skippable').
@@ -936,37 +1018,12 @@ static bool should_skip_zero_counter(struct perf_stat_config *config,
 
 		return !aggr_cpu_id__equal(id, &own_id);
 	}
-	/*
-	 * Skip value 0 when the counter's cpumask doesn't match the given aggr
-	 * id.
-	 */
-
-	perf_cpu_map__for_each_cpu(cpu, idx, counter->core.cpus) {
-		struct aggr_cpu_id own_id = config->aggr_get_id(config, cpu);
-
-		if (aggr_cpu_id__equal(id, &own_id))
-			return false;
-	}
-
-	if (config->aggr_mode == AGGR_NONE || !counter->pmu || counter->pmu->is_core)
-		return true;
 
 	/*
-	 * A merged uncore counter also counts on the CPUs of the other PMU
-	 * instances merged into it, for example on another socket.
+	 * Skip value 0 when the counter's cpumask (or any merged alias)
+	 * doesn't match the given aggr id.
 	 */
-	evlist__for_each_entry(counter->evlist, alias) {
-		if (alias->first_wildcard_match != counter)
-			continue;
-
-		perf_cpu_map__for_each_cpu(cpu, idx, alias->core.cpus) {
-			struct aggr_cpu_id own_id = config->aggr_get_id(config, cpu);
-
-			if (aggr_cpu_id__equal(id, &own_id))
-				return false;
-		}
-	}
-	return true;
+	return !evsel_or_alias_matches_aggr_id(config, counter, id);
 }
 
 static void print_counter_aggrdata(struct perf_stat_config *config,
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

