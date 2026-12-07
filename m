Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618075;
	b=jhjjRYw1VnFJjB9IDsmJTaobDmZ/dYBs5kEbsUoFQQNYT6rLgyG5nw7fvVvc99SoblYL
	 bjQSybvQq51WBq8QFFfS/XVRVnMjz9BnJtvcx5zHA7AanSuEHIWZBjjnWfk0fEwzML/Dj
	 a9x+0jFCYxFu1m3TSYwqMPt/IopKAR4LrKf36/20dF/4DoLb4DsH5582UiOqjPP1De7ER
	 9K0kovIfql/vqlYFGCq7wax66rLYpu1YInEjAtUDExStH8idCBRKFVasNz2N+Em+aSOL9
	 SXj+j8cEzoDTy1tIaUFOqkbtlOQ8EuRxLCkiW1GcXdpvdVDwrLfMhRCiNWKCG4RntBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UqU8Hr/c9z18YsETnl/UUT6nY2n9uoVMpQ5EjX2Niu4=;
	b=Fbd90rXkuYUaS9r6asbCcwh2NDYDwqmV6F20gMdLJ4lWb4kj2fC7q+V5JbbKl2qhN2Xz
	 GrfA6al1sAmB8XJPwTxNI6h3QkxTbX8rMHQ2eWQ6ROMZWeY5NJ3ldcmHtydUNdugDKNhn
	 7gEJXaFaKvwaIwLDmw03fFDG2z5nGo3G8xH6Rl8AdxadyE50hyDQa2voIBTuCAXTI/eqy
	 ZAgd546ja0/0YCf6+yOaTkBPcrET/0eKGvNnmQX8QtdFvSuAjbRMVOR5rMRyWai8dKp5M
	 XiLJJQwGiAhZN6Zvoeei2RqzXH1Fanio1jR4aJp9AFB23H1M/ACFZuOFqpUg74xVk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jmvm5qpM;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77C7606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jmvm5qpM
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5e46459so3585468c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618074; x=1797222874; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UqU8Hr/c9z18YsETnl/UUT6nY2n9uoVMpQ5EjX2Niu4=;
        b=Jmvm5qpMG2KzO/y6d9Q/ltJsAJ0Gf85sn+VQ/5Pdaroqym40eDrXpNRQie8G1X5Axy
         mqN6mj3g8BJh2Ek5bWYHiN7z6aQN+/Y9wLNwHIhP21Pq2h5WpK6seSQsa3K8nLybZW6r
         yNUzW5k5XlNUPTea/O8MvIcorY2ApTKX6TAUOhwasK+MT7oesBHUp+AkCo7C2plF2q0M
         6CJValZouil0awLi3oN0sjaB7UK2vO5ZjAZw6BEvWTqZ16jXy/N0eYwQs31ZvNemFS2B
         k+UDgvpsAqgrm65GM5D+qP4nnzAlDsHhvd5gQVhT3lfILwfEXfKirPDT7hfvqr2OzgL/
         CqfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618074; x=1797222874;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UqU8Hr/c9z18YsETnl/UUT6nY2n9uoVMpQ5EjX2Niu4=;
        b=gGTcr7QoKlFJ5dnBR24BWF/TqTKZJB0qFbeYvWYJkMpuRwLi16znlZhoVijakWy13D
         WZvCdQYrp5aWUWbhQCcPkZjhPlQoPIBId1pGE1KLr2kTir5Ssa28j/IEKLoF2EUW6W3V
         ZbQ/SEbnAbM5Q+kWKzSJEt4hzvbHZeg0hLVnSvX8L/fEEj/KjX2s8wvzrW7suNneq366
         jTd6Y0oKp2nRl0w+6r7Go9kRstuGBWWgmXRpyS4BvUIHbsBv6zcfTHGnbjnMAAkCf+MH
         rZZU12taeWxh06GiwgHOSHrzo/fN38Rg2xajNq8toaAVCbn5ZZ2U5HfQrcnKPGS8QkKc
         YpEQ==
X-Forwarded-Encrypted: i=1; AL+hErEUBaiGfvqro8bsBCWXhY46+GzqL5xgin2FeDtSEmOzJGOiAEIYEL0TKX30OK+dR7rQWz8+9HQbXZdEUjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CFoloqdjHxpHgc7W4NTCAo7ocLlIyu/9Mtw9j3QbZx3e1sCo2
	muHK1TTs6YC3iU81F332Bpoz6rMNEdXetqB9xpZ+fVnTVqwLu8ga5y2eo5e6c57VXvjypJin7dF
	xQw9mEQr++g==
X-Received: from dlec7-n2.prod.google.com ([2002:a05:701b:4287:20b0:1b5:df43:df43])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ccca:20b0:14a:d8fe:3390
 with SMTP id a92af1059eb24-1b5d7258d2emr9611177c88.32.1796618073782; Sun, 06
 Dec 2026 20:34:33 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:03 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-21-irogers@google.com>
Subject: [PATCH v4 20/32] perf parse-events: Decode metric-id terms when
 adding events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Metric events are parsed from an event string where the identifier from
the metric expression is passed as a metric-id term. As characters such
as '@' and ',' can't appear in a term value the metricgroup code encodes
them and, after parsing, walked the parsed evlist replacing each evsel's
metric_id with its decoded version.

Move the encoding and decoding to parse-events.c, adding
parse_events__encode_metric_id() for the metricgroup code, and store the
decoded metric-id on the evsel when it is created in __add_event(). This
avoids rewriting the metric_id of evsels after parsing, leaving
metricgroup with only the replacement of the evsel names of metric
events by friendlier versions of the metric-id. While moving the
decoding, fix the out of bounds check on the encoded character index
and return -EINVAL for a bad encoding.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/metricgroup.c  | 110 ++++++++---------------------
 tools/perf/util/parse-events.c | 123 ++++++++++++++++++++++++++++++---
 tools/perf/util/parse-events.h |   1 +
 3 files changed, 141 insertions(+), 93 deletions(-)

diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 628d6e7a5f7a..fdad5e50bc6c 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -610,57 +610,13 @@ int metricgroup__add_matching_metrics(struct evlist *evlist, bool system_wide)
 					    find_matching_metrics_cb, &args);
 }
 
-static const char *code_characters = ",-=@";
-
-static int encode_metric_id(struct strbuf *sb, const char *x)
-{
-	int ret = 0;
-
-	for (; *x; x++) {
-		const char *c = strchr(code_characters, *x);
-		if (c) {
-			ret = strbuf_addch(sb, '!');
-			if (ret)
-				break;
-
-			ret = strbuf_addch(sb, '0' + (c - code_characters));
-			if (ret)
-				break;
-		} else {
-			ret = strbuf_addch(sb, *x);
-			if (ret)
-				break;
-		}
-	}
-	return ret;
-}
-
-static int decode_metric_id(struct strbuf *sb, const char *x)
-{
-	const char *orig = x;
-	size_t i;
-	char c;
-	int ret;
-
-	for (; *x; x++) {
-		c = *x;
-		if (*x == '!') {
-			x++;
-			i = *x - '0';
-			if (i > strlen(code_characters)) {
-				pr_err("Bad metric-id encoding in: '%s'", orig);
-				return -1;
-			}
-			c = code_characters[i];
-		}
-		ret = strbuf_addch(sb, c);
-		if (ret)
-			return ret;
-	}
-	return 0;
-}
-
-static int decode_all_metric_ids(struct evlist *perf_evlist, const char *modifier)
+/*
+ * The metric events are parsed with a metric-id holding the identifier used in
+ * the metric expression. If the evsel name is just the parsed event, which
+ * contains the encoded metric-id, use the metric-id to give a more friendly
+ * display version.
+ */
+static int set_metric_event_names(struct evlist *perf_evlist, const char *modifier)
 {
 	struct evsel *ev;
 	struct strbuf sb = STRBUF_INIT;
@@ -668,51 +624,39 @@ static int decode_all_metric_ids(struct evlist *perf_evlist, const char *modifie
 	int ret = 0;
 
 	evlist__for_each_entry(perf_evlist, ev) {
-		if (!ev->metric_id)
+		bool has_slash = false;
+
+		if (!ev->metric_id || !strstr(ev->name, "metric-id="))
 			continue;
 
 		ret = strbuf_setlen(&sb, 0);
 		if (ret)
 			break;
 
-		ret = decode_metric_id(&sb, ev->metric_id);
+		ret = strbuf_addstr(&sb, ev->metric_id);
 		if (ret)
 			break;
 
-		free((char *)ev->metric_id);
-		ev->metric_id = strdup(sb.buf);
-		if (!ev->metric_id) {
-			ret = -ENOMEM;
-			break;
+		zfree(&ev->name);
+		for (cur = strchr(sb.buf, '@') ; cur; cur = strchr(++cur, '@')) {
+			*cur = '/';
+			has_slash = true;
 		}
-		/*
-		 * If the name is just the parsed event, use the metric-id to
-		 * give a more friendly display version.
-		 */
-		if (strstr(ev->name, "metric-id=")) {
-			bool has_slash = false;
-
-			zfree(&ev->name);
-			for (cur = strchr(sb.buf, '@') ; cur; cur = strchr(++cur, '@')) {
-				*cur = '/';
-				has_slash = true;
-			}
 
-			if (modifier) {
-				if (!has_slash && !strchr(sb.buf, ':')) {
-					ret = strbuf_addch(&sb, ':');
-					if (ret)
-						break;
-				}
-				ret = strbuf_addstr(&sb, modifier);
+		if (modifier) {
+			if (!has_slash && !strchr(sb.buf, ':')) {
+				ret = strbuf_addch(&sb, ':');
 				if (ret)
 					break;
 			}
-			ev->name = strdup(sb.buf);
-			if (!ev->name) {
-				ret = -ENOMEM;
+			ret = strbuf_addstr(&sb, modifier);
+			if (ret)
 				break;
-			}
+		}
+		ev->name = strdup(sb.buf);
+		if (!ev->name) {
+			ret = -ENOMEM;
+			break;
 		}
 	}
 	strbuf_release(&sb);
@@ -787,7 +731,7 @@ static int metricgroup__build_event_string(struct strbuf *events,
 			ret = strbuf_addstr(events, "/metric-id=");
 			RETURN_IF_NON_ZERO(ret);
 		}
-		ret = encode_metric_id(events, id);
+		ret = parse_events__encode_metric_id(events, id);
 		RETURN_IF_NON_ZERO(ret);
 		ret = strbuf_addstr(events, "/");
 		RETURN_IF_NON_ZERO(ret);
@@ -1521,7 +1465,7 @@ static int parse_ids(bool metric_no_merge, bool fake_pmu,
 		parse_events_error__print(&parse_error, events.buf);
 		goto err_out;
 	}
-	ret = decode_all_metric_ids(parsed_evlist, modifier);
+	ret = set_metric_event_names(parsed_evlist, modifier);
 	if (ret)
 		goto err_out;
 
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index 7dcb645d2636..d84a9602d609 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -171,6 +171,76 @@ static void fix_raw(struct parse_events_terms *config_terms, struct perf_pmu *pm
 	}
 }
 
+/*
+ * Characters that can't appear in a metric-id term value are encoded as '!'
+ * followed by the character's index in this string.
+ */
+static const char *metric_id_code_characters = ",-=@";
+
+/**
+ * parse_events__encode_metric_id - Encode a metric identifier as a metric-id
+ *                                  term value.
+ * @sb: The buffer the encoded identifier is appended to.
+ * @x: The metric identifier to encode.
+ *
+ * Return: 0 on success or the strbuf error.
+ */
+int parse_events__encode_metric_id(struct strbuf *sb, const char *x)
+{
+	int ret = 0;
+
+	for (; *x; x++) {
+		const char *c = strchr(metric_id_code_characters, *x);
+
+		if (c) {
+			ret = strbuf_addch(sb, '!');
+			if (ret)
+				break;
+
+			ret = strbuf_addch(sb, '0' + (c - metric_id_code_characters));
+			if (ret)
+				break;
+		} else {
+			ret = strbuf_addch(sb, *x);
+			if (ret)
+				break;
+		}
+	}
+	return ret;
+}
+
+/*
+ * Decode a metric-id term value encoded by parse_events__encode_metric_id()
+ * into @sb.
+ */
+static int parse_events__decode_metric_id(struct strbuf *sb, const char *x)
+{
+	const char *orig = x;
+	size_t i;
+	char c;
+	int ret;
+
+	for (; *x; x++) {
+		c = *x;
+		if (*x == '!') {
+			x++;
+			i = *x - '0';
+			if (i >= strlen(metric_id_code_characters)) {
+				if (sb)
+					pr_err("Bad metric-id encoding in: '%s'\n", orig);
+				return -EINVAL;
+			}
+			c = metric_id_code_characters[i];
+		}
+		if (sb) {
+			ret = strbuf_addch(sb, c);
+			if (ret)
+				return ret;
+		}
+	}
+	return 0;
+}
+
 static struct evsel *
 __add_event(struct list_head *list, int *idx,
 	    struct perf_event_attr *attr,
@@ -178,12 +248,14 @@ __add_event(struct list_head *list, int *idx,
 	    const char *name, const char *metric_id,
 	    struct perf_pmus *pmus, struct perf_pmu *pmu,
 	    struct list_head *config_terms, struct evsel *first_wildcard_match,
-	    struct perf_cpu_map *user_cpus, u64 alternate_hw_config)
+	    struct perf_cpu_map *user_cpus, u64 alternate_hw_config,
+	    int *err_out)
 {
 	struct evsel *evsel;
 	bool is_pmu_core;
 	struct perf_cpu_map *cpus, *pmu_cpus;
 	bool has_user_cpus = !perf_cpu_map__is_empty(user_cpus);
+	int err = -ENOMEM;
 
 	/*
 	 * Ensure the first_wildcard_match's PMU matches that of the new event
@@ -251,6 +323,8 @@ __add_event(struct list_head *list, int *idx,
 	if (!evsel) {
 		perf_cpu_map__put(cpus);
 		perf_cpu_map__put(pmu_cpus);
+		if (err_out)
+			*err_out = -ENOMEM;
 		return NULL;
 	}
 
@@ -261,7 +335,14 @@ __add_event(struct list_head *list, int *idx,
 	}
 
 	if (metric_id) {
-		evsel->metric_id = strdup(metric_id);
+		struct strbuf sb = STRBUF_INIT;
+		int ret = parse_events__decode_metric_id(&sb, metric_id);
+
+		if (ret)
+			err = ret;
+		else
+			evsel->metric_id = strdup(sb.buf);
+		strbuf_release(&sb);
 		if (!evsel->metric_id)
 			goto out_err;
 	}
@@ -293,6 +374,8 @@ __add_event(struct list_head *list, int *idx,
 	zfree(&evsel->name);
 	zfree(&evsel->metric_id);
 	free(evsel);
+	if (err_out)
+		*err_out = err;
 	return NULL;
 }
 
@@ -305,7 +388,8 @@ struct evsel *parse_events__add_event(int idx, struct perf_event_attr *attr,
 	return __add_event(/*list=*/NULL, &idx, attr, /*init_attr=*/false, name,
 			   metric_id, pmus, pmu, /*config_terms=*/NULL,
 			   /*first_wildcard_match=*/NULL, /*cpu_list=*/NULL,
-			   /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
+			   /*alternate_hw_config=*/PERF_COUNT_HW_MAX,
+			   /*err_out=*/NULL);
 }
 
 static int add_event(struct list_head *list, struct parse_events_state *parse_state,
@@ -313,10 +397,12 @@ static int add_event(struct list_head *list, struct parse_events_state *parse_st
 		     const char *metric_id, struct list_head *config_terms,
 		     u64 alternate_hw_config)
 {
+	int err = -ENOMEM;
+
 	return __add_event(list, &parse_state->idx, attr, /*init_attr*/true, name, metric_id,
 			   parse_state->pmus, /*pmu=*/NULL, config_terms,
 			   /*first_wildcard_match=*/NULL, /*cpu_list=*/NULL,
-			   alternate_hw_config) ? 0 : -ENOMEM;
+			   alternate_hw_config, &err) ? 0 : err;
 }
 
 /**
@@ -668,6 +754,7 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 	struct perf_event_attr attr;
 	LIST_HEAD(config_terms);
 	const char *name;
+	int ret;
 
 	memset(&attr, 0, sizeof(attr));
 	attr.bp_addr = addr;
@@ -698,8 +785,11 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 
 	name = get_config_name(head_config);
 
-	return add_event(list, parse_state, &attr, name, /*mertic_id=*/NULL,
+	ret = add_event(list, parse_state, &attr, name, /*mertic_id=*/NULL,
 			&config_terms, /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
+	/* Free the config terms if they weren't moved to an evsel. */
+	free_config_terms(&config_terms);
+	return ret;
 }
 
 static int check_type_val(struct parse_events_term *term,
@@ -906,6 +996,12 @@ do {											\
 		break;
 	case PARSE_EVENTS__TERM_TYPE_METRIC_ID:
 		CHECK_TYPE_VAL(STR);
+		if (parse_events__decode_metric_id(/*sb=*/NULL, term->val.str)) {
+			parse_events_error__handle(parse_state->error, term->err_val,
+						   strdup("Bad metric-id encoding"),
+						   NULL);
+			return -EINVAL;
+		}
 		break;
 	case PARSE_EVENTS__TERM_TYPE_RAW:
 		CHECK_TYPE_VAL(STR);
@@ -1454,10 +1550,12 @@ static int __parse_events_add_numeric(struct parse_events_state *parse_state,
 	name = get_config_name(head_config);
 	metric_id = get_config_metric_id(head_config);
 	cpus = get_config_cpu(head_config, parse_state);
-	ret = __add_event(list, &parse_state->idx, &attr, /*init_attr*/true, name,
+	ret = -ENOMEM;
+	if (__add_event(list, &parse_state->idx, &attr, /*init_attr*/true, name,
 			metric_id, parse_state->pmus, pmu, &config_terms,
 			first_wildcard_match, cpus,
-			/*alternate_hw_config=*/PERF_COUNT_HW_MAX) ? 0 : -ENOMEM;
+			/*alternate_hw_config=*/PERF_COUNT_HW_MAX, &ret))
+		ret = 0;
 	perf_cpu_map__put(cpus);
 	free_config_terms(&config_terms);
 	return ret;
@@ -1527,6 +1625,7 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 	struct parse_events_terms parsed_terms;
 	bool alias_rewrote_terms = false;
 	struct perf_cpu_map *term_cpu = NULL;
+	int add_err = -ENOMEM;
 
 	if (verbose > 1) {
 		struct strbuf sb;
@@ -1555,7 +1654,8 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 				    /*init_attr=*/true, /*name=*/NULL,
 				    /*metric_id=*/NULL, parse_state->pmus, pmu,
 				    /*config_terms=*/NULL, first_wildcard_match,
-				    /*cpu_list=*/NULL, alternate_hw_config);
+				    /*cpu_list=*/NULL, alternate_hw_config,
+				    /*err_out=*/NULL);
 		return evsel ? 0 : -ENOMEM;
 	}
 
@@ -1623,11 +1723,14 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 	evsel = __add_event(list, &parse_state->idx, &attr, /*init_attr=*/true,
 			    get_config_name(&parsed_terms),
 			    get_config_metric_id(&parsed_terms), parse_state->pmus, pmu,
-			    &config_terms, first_wildcard_match, term_cpu, alternate_hw_config);
+			    &config_terms, first_wildcard_match, term_cpu,
+			    alternate_hw_config, &add_err);
 	perf_cpu_map__put(term_cpu);
 	if (!evsel) {
+		/* The config terms weren't moved to an evsel. */
+		free_config_terms(&config_terms);
 		parse_events_terms__exit(&parsed_terms);
-		return -ENOMEM;
+		return add_err;
 	}
 
 	if (evsel->name)
diff --git a/tools/perf/util/parse-events.h b/tools/perf/util/parse-events.h
index 8df8e3cb69fe..68efbd24df9b 100644
--- a/tools/perf/util/parse-events.h
+++ b/tools/perf/util/parse-events.h
@@ -245,6 +245,7 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 struct evsel *parse_events__add_event(int idx, struct perf_event_attr *attr,
 				      const char *name, const char *metric_id,
 				      struct perf_pmu *pmu);
+int parse_events__encode_metric_id(struct strbuf *sb, const char *x);
 
 int parse_events_multi_pmu_add(struct parse_events_state *parse_state,
 			       const char *event_name,
-- 
2.56.1.915.g69d5ec7298-goog

