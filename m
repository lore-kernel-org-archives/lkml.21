Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407110;
	b=MyBxpLZkGVgMuxAXUVazsGiYyJh2O+xy+plWPfnvfvgMcH6PrUcgsQYOC/2f8YZ+SPDJ
	 KxD1vXQzeIFRi2gXqKAw8XrnJ1JS7g4A1IQ6Mkt+kzf2piFE+IFnGDsf0VPZ4VX9mbWNS
	 aJgSBFdK4DyrBQRvkImbjvmFXmBg8VB+GsH2yzF4sWdel9XxFPagRZD/ih1LDOTsANtJM
	 0Y3jdsimxCVVxkgmdNuGvbg/f+F0nD01XgSCXuyc3pd6nSQxY9Wpy82j3gwFgh4RxsG5y
	 BVPIJ9tE/P0vmjDXBxFk4ALHe1rZR+DC9UtB7WoICpqoeoxqZNKFbs9KxZgYyQeSe2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Tn7KfWrXoguY0RifB11TJrvvXT2krawLIhvLA0Vfbv4=;
	b=IRn58IxMYsc0RU5wN0Js0pFyi59EHVHCr4np+O+ESaJUUWa1y5hYH47ItzBjViQ7p4fq
	 uIzUb4y8NfeYEKJl7VoaOqo1ehN6KiHOHqcwotVeAZAtYbJBGlLTAfTg7OX+N7S6xIolZ
	 Jb73M7SYmEGn2fkPpqmZHlEM+5FXrsVGTnTY6g61m0it/aahjNUCk4eDB8unbvDIuvNNx
	 OqJSYa3Asa5RIB8pMTAdEeni8m2xeCTy57R0hLJkRWn7uFQ2tEj1Dkopo6X3FO6yTbSbl
	 /YuRaJDirzZeJ0aEM6oM8oYFgohqgx3hf4xJqKlr9NXAXNHTVF/kZXQvLgow8AiruHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHybe3iv;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A63606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A63606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHybe3iv
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a4824d836so3252341eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407109; x=1798011909; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tn7KfWrXoguY0RifB11TJrvvXT2krawLIhvLA0Vfbv4=;
        b=oHybe3iv0o+BDK8TuNrrICEJDa4C0/SlfZ+o1RicBr6Y0yABmkNTKWmjld/QP1bOCa
         KjSyqTL9ab4wAHW/YzMAPVfrIDzhK5vQWSwmBU1Sxhnyu2v1OMrDSWPwXoZLgTPYUDO7
         JnV8CPGy2Ve5BwUVF3mWESfTeFJUqmbDE8W1TEj7COD+HD5H2o8y20gpFA1TWi38ctGp
         bFy8WL8B5TdwA73x4ra21UmvQY3lH7BYue+5/woPuQUMC1C0Bo34AuDfbhOt5/g7gfVN
         8iQpLNc7GWF2azvhKOz7wRTYvVcs2fwu5rWh2gkSnlhhB9qhqlyoLIbg1IJzJwHc2Zjn
         CC/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407109; x=1798011909;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tn7KfWrXoguY0RifB11TJrvvXT2krawLIhvLA0Vfbv4=;
        b=VoGg1hxp06o5MnrwlQjem3nsdOLMK6nNIuSVrMPbCNeW4b+WTBOjPHp5l3iGHNyLGA
         Tj7FcNvpa9IGkckpKk821zUSBp+MiNX5D7UBD14l6obnXMKsPB1OWFXxaUJXq28q5T4m
         FtRnztfVVHTeR4kViCGFPsTr0UVV4tZFbIh1hcw5IXuoIKzyKZBXHD9HnBAXo56w/A33
         BkPhgycWPAt2TOhe89uoSLgCWvwPm8K0KsI9whUGXsdc/UR/lAJAjGCsFbL6ZX5+akEF
         MoNYpz/jKpzXuXXb1GT0UW4JW7bfclIOktsHEtH+1LHznQSTEYB7XHMYmKUZ4PiPWX08
         wxoA==
X-Forwarded-Encrypted: i=1; AL+hErERGL1fZQiondeZ3AzGxui7NsFTk5Yl3Zx4ituaryKLiv5zdQ0kg+oL+UOBPBn/0TE0D974SkugO/nV0rU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiOQ1F8k5a6S0A4YZvbv/Yl+6AZ5CGd24HtG2xZfMtoTk4V37F
	nd2AVeRgWgbden1xo47J0MXPngT2KMxi4Ckyrz30WyvWK1aNpkvCcR6RgJOEmLQppriUOrxv65o
	9yt+u/NXEpw==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b24:b0:389:e910:b742
 with SMTP id 5a478bee46e88-38a57807183mr1754993eec.32.1797407108173; Tue, 15
 Dec 2026 23:45:08 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:44 -0800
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
Message-ID: <20261216074458.971558-4-irogers@google.com>
Subject: [PATCH 03/16] perf parse-events: Intersect user CPUs with non-uncore
 PMU CPUs in __add_event()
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

Previously, __add_event() stored raw user_cpus in evsel->core.cpus and
deferred intersecting non-uncore PMUs with evsel->core.pmu_cpus until
__perf_evlist__propagate_maps(). As a result, code running during
__parse_events() (such as group sorting/splitting and x86 topdown slots
insertion) saw different evsel->core.cpus for events that open on the
same CPUs (e.g. {cpu_core/cycles,cpu=0-27/, cpu_core/instructions/} on a
hybrid system).

Intersect user_cpus with pmu_cpus in __add_event() for non-uncore PMUs
(matching __perf_evlist__propagate_maps()) when the intersection is
non-empty. Uncore PMUs still keep user_cpus verbatim so callers can
override a PMU's default cpumask, and a disjoint user_cpus is kept
non-empty so __perf_evlist__propagate_maps() removes the evsel rather
than treating empty cpus as unset.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/parse-events.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index aada1ca55b45..e6af05528bd4 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -179,7 +179,7 @@ __add_event(struct list_head *list, int *idx,
 	    struct perf_cpu_map *user_cpus, u64 alternate_hw_config)
 {
 	struct evsel *evsel;
-	bool is_pmu_core;
+	bool is_pmu_core, is_pmu_uncore;
 	struct perf_cpu_map *cpus, *pmu_cpus;
 	bool has_user_cpus = !perf_cpu_map__is_empty(user_cpus);
 
@@ -228,19 +228,38 @@ __add_event(struct list_head *list, int *idx,
 
 	if (pmu) {
 		is_pmu_core = pmu->is_core;
+		is_pmu_uncore = pmu->is_uncore;
 		pmu_cpus = perf_cpu_map__get(pmu->cpus);
 		if (perf_cpu_map__is_empty(pmu_cpus))
 			pmu_cpus = cpu_map__online();
 	} else {
 		is_pmu_core = (attr->type == PERF_TYPE_HARDWARE ||
 			       attr->type == PERF_TYPE_HW_CACHE);
+		is_pmu_uncore = false;
 		pmu_cpus = is_pmu_core ? cpu_map__online() : NULL;
 	}
 
-	if (has_user_cpus)
-		cpus = perf_cpu_map__get(user_cpus);
-	else
+	if (has_user_cpus) {
+		if (!is_pmu_uncore && !perf_cpu_map__is_empty(pmu_cpus) &&
+		    !perf_cpu_map__has_any_cpu(user_cpus) &&
+		    !perf_cpu_map__is_subset(pmu_cpus, user_cpus)) {
+			/*
+			 * Mirror __perf_evlist__propagate_maps() so evsel->core.cpus
+			 * is already accurate for non-uncore PMUs at parse time. Keep
+			 * a disjoint user_cpus non-empty so propagation still removes
+			 * the evsel instead of treating empty cpus as unset.
+			 */
+			cpus = perf_cpu_map__intersect(pmu_cpus, user_cpus);
+			if (perf_cpu_map__is_empty(cpus)) {
+				perf_cpu_map__put(cpus);
+				cpus = perf_cpu_map__get(user_cpus);
+			}
+		} else {
+			cpus = perf_cpu_map__get(user_cpus);
+		}
+	} else {
 		cpus = perf_cpu_map__get(pmu_cpus);
+	}
 
 	if (init_attr)
 		event_attr_init(attr);
@@ -267,9 +286,9 @@ __add_event(struct list_head *list, int *idx,
 	(*idx)++;
 	evsel->core.cpus = cpus;
 	evsel->core.pmu_cpus = pmu_cpus;
-	evsel->core.requires_cpu = pmu ? pmu->is_uncore : false;
+	evsel->core.requires_cpu = is_pmu_uncore;
 	evsel->core.is_pmu_core = is_pmu_core;
-	evsel->core.is_pmu_uncore = pmu ? pmu->is_uncore : false;
+	evsel->core.is_pmu_uncore = is_pmu_uncore;
 	evsel->core.reads_only_on_cpu_idx0 = perf_pmu__reads_only_on_cpu_idx0(attr);
 	evsel->pmu = pmu;
 	evsel->alternate_hw_config = alternate_hw_config;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

