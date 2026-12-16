Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407125;
	b=Xli6sSha9jZl+z+vFXEzYuelL155I7OHgZNXVwLpQwibqxMKN8frt3eoluCX7LyfN/m4
	 9Tu7656klN4y3j6GidkdpNljdlI7u1ljTkPoI02SkIviIy/Y9IrDkWnmSguzaelOa+5AX
	 4R3uBVnz01bp3xwbPc6BmxVazpHQsKELxTqdPWW3SivH8335ICrRw83eARQMEt3+E+ZvV
	 +UGS2D4Jifc97PZhXr+YqusPmKXvOn0+I6apUfmf8bBpj5tNa5xHZ0rCHmU6W0fXvmL3T
	 40ZSHd4xczPHbC1pHh3VVDq8MCIUCz198yaDq155Itfutu6h/Xe2EQeFCtkVdQd40JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tzeQOVLxZlb2CmbOPOJGBNOzBU2dc6zJnrSXw0fhTwA=;
	b=FvPblpV85pqITG9IZP9cj81YokK2afiv5+UEP6r0Nd2QB3ToCJPwt5AplMAt1eU2IsTx
	 mqSe05wuHkxjqROEz6QIMu+4NsqX8jXjvLHJP/RCSdRFcvrt/Imm2It/76Vq282vNL5K+
	 2xvlW6sPmU3qi2yaLNoq9G8+WuEKwRhE98iKuorQHludWo76KL7uymVfyiLjsMasslbtt
	 7bt0PKDdsCtgqculm+yQ15KkO6JSjWT3w8fpJfz/7CGbH2Hj6y6qJjC1oufWqF78UiqWr
	 o0yLsuQfGyZzxIoMa681uhqGAbkR1DQ86Z7dzps+9HSMFpswDNgkvLRnnVsJM5MPF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+Ee7WEx;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8271606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8271606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+Ee7WEx
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so2070011eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407124; x=1798011924; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tzeQOVLxZlb2CmbOPOJGBNOzBU2dc6zJnrSXw0fhTwA=;
        b=A+Ee7WExBc5oxf3ALE/d64wUlZe468yWntGJpc9vhQx32R/9QE+QmHgYNRElsdDs9q
         fkGFk66QcfusH1Nz7pGx/DBCqRfyyrBHscoO7b+4DFJJ2rUrOhIKTpLrWRfZzfV9IWhl
         WZUbQcxeUH87pzaJoFNz9Uf/F0Ih3tB2EO8V77+gESSq1wJmrd801kRRVCTpcCSx9scg
         Z6T7eHQ/21rzXJZS2P806mayJBa1JZ6MJCHdr6EvSt/WYHPWbpixJj+MuRNzV9d6wa54
         zlqcX4ALApnYV0zxvkmIkGnP938Jx1rXLda2IMHxU/LTkx5UMK6QvDcKE8nJIB+58Fgw
         KnhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407124; x=1798011924;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tzeQOVLxZlb2CmbOPOJGBNOzBU2dc6zJnrSXw0fhTwA=;
        b=BJfiUq5n+L4AFdt0QfkQsVZKT+PRywq4hD9wnmRu4bKdAPFUgaYv/eYhB1u6MBsVm4
         XFJI3KMR2KHgfCYgjMf6RCRP0Lsr3OMAt6/lqq1OxaPMVMmKbSneAEeWL0XGoT1L1WAs
         E3q5n8hIxYgH/mEFPMTmUc/MFrLEMKoO+uP+CvPdTEgZgHwMmvakIagJ4cZNWHy6AFv/
         Bf3sJqYcgbDYHVNkqG+FZjPfkDVpcD6PUJm14F+2yu7Edz7ZQ5MrGq8EFJojknvrzvcr
         l30NFTQKd0+bzZ0eDtU9IYqVDb67UM01GKlTMLJZMpHria5+0jG7XeXuuiL+b98ON21z
         airA==
X-Forwarded-Encrypted: i=1; AL+hErG39JKyKi0QF6qHRBm1uXZu0CEC6lCp5x2w+O5wzJqg9EW1SUpY/6glULYt3YRAL+nula6I9RXUQw3ar/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbTR48E3g2iJsB6YlEp4GEpnOeoRwQigQs7JADWNx2CAFdqSot
	5DAGX36KC16xZePGXwHWso8lmv7IA5GItGUDh1jo/l0fQVGD1GJh6MGwpQR/oU79zxCxIeU4dcw
	2hnKThtJndw==
X-Received: from dycnr14-n1.prod.google.com ([2002:a05:7300:e9ce:10b0:385:8165:80dc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9c87:b0:387:58bf:9f57
 with SMTP id 5a478bee46e88-38a540d579fmr2894327eec.17.1797407123515; Tue, 15
 Dec 2026 23:45:23 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:49 -0800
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
Message-ID: <20261216074458.971558-9-irogers@google.com>
Subject: [PATCH 08/16] perf parse-events: Support cpu= on breakpoints and
 check missing values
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

Pass user_cpus through add_event() so parse_events_add_breakpoint()
honors cpu= (and upcoming topology) qualifiers, free config_terms on
error paths in parse_events_add_breakpoint() and parse_events_add_pmu(),
and reject valueless "cpu" terms in config_term_common().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/parse-events.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index 5550c15885f5..1066c078c1d3 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -326,11 +326,11 @@ struct evsel *parse_events__add_event(int idx, struct perf_event_attr *attr,
 static int add_event(struct list_head *list, int *idx,
 		     struct perf_event_attr *attr, const char *name,
 		     const char *metric_id, struct list_head *config_terms,
-		     u64 alternate_hw_config)
+		     struct perf_cpu_map *user_cpus, u64 alternate_hw_config)
 {
 	return __add_event(list, idx, attr, /*init_attr*/true, name, metric_id,
 			   /*pmu=*/NULL, config_terms,
-			   /*first_wildcard_match=*/NULL, /*cpu_list=*/NULL,
+			   /*first_wildcard_match=*/NULL, user_cpus,
 			   alternate_hw_config) ? 0 : -ENOMEM;
 }
 
@@ -687,7 +687,9 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 {
 	struct perf_event_attr attr;
 	LIST_HEAD(config_terms);
+	struct perf_cpu_map *cpus = NULL;
 	const char *name;
+	int ret;
 
 	memset(&attr, 0, sizeof(attr));
 	attr.bp_addr = addr;
@@ -717,9 +719,13 @@ int parse_events_add_breakpoint(struct parse_events_state *parse_state,
 	}
 
 	name = get_config_name(head_config);
+	cpus = get_config_cpu(head_config, parse_state->fake_pmu);
 
-	return add_event(list, &parse_state->idx, &attr, name, /*mertic_id=*/NULL,
-			&config_terms, /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
+	ret = add_event(list, &parse_state->idx, &attr, name, /*metric_id=*/NULL,
+			&config_terms, cpus, /*alternate_hw_config=*/PERF_COUNT_HW_MAX);
+	perf_cpu_map__put(cpus);
+	free_config_terms(&config_terms);
+	return ret;
 }
 
 static int check_type_val(struct parse_events_term *term,
@@ -963,6 +969,12 @@ do {											\
 	case PARSE_EVENTS__TERM_TYPE_CPU: {
 		struct perf_cpu_map *map;
 
+		if (term->no_value) {
+			parse_events_error__handle(parse_state->error, term->err_term,
+						   strdup("no value assigned for term"),
+						   /*help=*/NULL);
+			return -EINVAL;
+		}
 		if (term->type_val == PARSE_EVENTS__TERM_TYPE_NUM) {
 			if (term->val.num >= (u64)cpu__max_present_cpu().cpu) {
 				parse_events_error__handle(parse_state->error, term->err_val,
@@ -1660,6 +1672,7 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 
 	/* Record which bits of attr->config were changed by the user. */
 	if (get_config_chgs(pmu, &parsed_terms, &config_terms)) {
+		free_config_terms(&config_terms);
 		parse_events_terms__exit(&parsed_terms);
 		return -ENOMEM;
 	}
@@ -1679,6 +1692,7 @@ static int parse_events_add_pmu(struct parse_events_state *parse_state,
 			    &config_terms, first_wildcard_match, term_cpu, alternate_hw_config);
 	perf_cpu_map__put(term_cpu);
 	if (!evsel) {
+		free_config_terms(&config_terms);
 		parse_events_terms__exit(&parsed_terms);
 		return -ENOMEM;
 	}
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

