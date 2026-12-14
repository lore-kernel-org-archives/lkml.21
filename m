Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292392;
	b=DKBuhak1Z1vtFuw9k4TRs+Y2klY44DRB5gKltNkAjrW+AM8KEB1PM45Y9uQvyDjahZQr
	 1VA1kyupzYybUlbQAukpSC7ZBeB/VqoUYTfpEEknTSHbPTY/AhH6g2CoDwtmpczmtffJH
	 QadwpIcacKkmkl5gRBjFjAvOBZYnExkfJ4jR4PUN//EuJGRC8AIacXuBcxGjmInA1IcDr
	 oXCN0FbB2fuHxvl6H9H254DrIXz8Cm6WttrNvYM27SFmApPqFOKA6YU8ObozQWzE9btph
	 J1hBqYCVonrH3fBNGLaxS9NQlccLa3RSjDkE4Su6BLVN5X7VPxiPcVYaECHWd/SyOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
	b=hJdbYCDUa9QOG29+QTfs9W+UV3xbI7xwmvGxUj9rzrKPV+CX0+Sb7FCryxlYwoHnuIvW
	 /99L5rlqG2c0XG6ZMXIEjNvR53gfTEJgqJwUzy0oIhbHf1x/A0eu757KBUzwpL09W0H+/
	 IWfv7LXFAZ/PN9HiyyEwc8lzlrU6CouowgWtsYS9yQpakChKFCZ4qvdydY2cXr/wmcqWV
	 IMGf4k7PFUhudqmnyQcsbeySRA8yxRp4DZkGSZmPE3M6vblbKA8kG6jhyge/kLIzlTSvZ
	 FctWWnN8NAy3KDvobBIe2s0AR6XbDGoDDw8uQe06brsx6FkVId25xv4s5JmQ2D5CfTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlD0JAWu;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC58606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlD0JAWu
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71b793871dcso369221eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292390; x=1797897190; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
        b=ZlD0JAWub2zghlxbkMMQetQN+GUacbt4PlzumbDDzkgoi2rVKViRMcYVirJ/O0gbqG
         14Nbq6B4fs95V1AXQe9MQSiydjtfo37yRRY+TaPzfXMdfgGKf4C3XBqnwCCXEBwcPq4L
         YIoC8arKISaxVwjKQRu74wi7c8zHrbTihXkTfWbidh5qtiTXBtIG79GZQAvHI/qtI7nd
         oCqY5hEdVLeoW7SSLoxGxzS/IHq7Ju3vcXKXQhvDCHZO80f1ePDfXi2yqEwaIuIKWKWj
         DZblZAsflOAQu+G5pHRCg3Nob21Lp/fw+0tGx7PmKhmiV2z4oHFsrbJCJRU8PFTeLjsb
         t7kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292390; x=1797897190;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
        b=ERK7HNOMSp8MBxTou4ZPc9jt/8VqeNfB2Vek1424fSHSU9Mqmy+UKTd6UOOhQokRzu
         qh76N+L6ZNNranuZ6qZVXTvwm4sFX1jVz9G9Jf135UDNUl7HLnP7PyFSxthrB16PFOl3
         eXOekr8c+6/uyzjZSEPeiyt3KlbJhdP66f6Og8Qsokkupw+BekUOyl3sEAp/yQ3MlC0u
         caJbJ6H2bh+2YrVxQBcPFRGP3yLqO/RFsMvxAE4Se7XCgVDejZNn1uVHJLQHot72urpm
         94N9rhgdklDxIb7Yo3UUPFgqAk0zzucpMNOFT/d05NWouGUPuApQDuovLoErCyjGGPbM
         anmQ==
X-Forwarded-Encrypted: i=1; AL+hErGBt9Qwiy512wPVYdyVeOOZscJRjWLhrVqc/sO8Rd7zX3FMxRay9KM3tFsIwCRjLqnaCmFgS4IHEeEVa3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M/T4nofzxCIaf4rcDMeeaUSy/n9PUs/0O5eJhFltionHyC/nV
	NVfz8C6P7UMLAeh+5Lq4gAzSTqa2EWn8eIIn0Pf07PRmvp7zwwOhIxxX6GfDhipUdjMDR4H4GDz
	AcJtpZuezxA==
X-Received: from jagp12-n1.prod.google.com ([2002:a05:6638:8c:10b0:624:431a:23ce])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:8105:b0:71c:5797:360d
 with SMTP id 006d021491bc7-71c62520248mr7272738eaf.80.1797292389592; Mon, 14
 Dec 2026 15:53:09 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:53 -0800
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235301.2946772-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235301.2946772-2-irogers@google.com>
Subject: [PATCH v2 1/9] perf stat bperf cgroup: Populate maps before attaching
 and drop dead PERCPU_ARRAY updates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In bperf_load_program(), on_cgrp_switch was attached to the per-CPU
PERF_COUNT_SW_CGROUP_SWITCHES events before the global events and
cgrp_idx maps were populated. Early cgroup switches could therefore
observe partially initialized maps (and would cache stale empty
entries once ancestor caching is added).

Reorder bperf_load_program() so both events and cgrp_idx are fully
populated before opening cgrp_switch and attaching on_cgrp_switch.
Also drop the dead bpf_map_update_elem() fallbacks after NULL
lookups on BPF_MAP_TYPE_PERCPU_ARRAY maps (prev_readings and
cgrp_readings), since PERCPU_ARRAY elements are pre-allocated and
lookup only returns NULL for out-of-bounds keys.

Fixes: 944138f048f7 ("perf stat: Enable BPF counter with --for-each-cgroup")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        | 38 ++++++++++-----------
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 13 ++-----
 2 files changed, 21 insertions(+), 30 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 4e5f4b9dd442..43eaa405c7b4 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -124,26 +124,9 @@ static int bperf_load_program(struct evlist *evlist)
 		goto out;
 	}
 
-	err = -1;
-
-	cgrp_switch = evsel__new(&cgrp_switch_attr);
-	if (evsel__open_per_cpu(cgrp_switch, evlist__core(evlist)->all_cpus, -1) < 0) {
-		pr_err("Failed to open cgroup switches event\n");
-		goto out;
-	}
-
-	perf_cpu_map__for_each_cpu(cpu, i, evlist__core(evlist)->all_cpus) {
-		link = bpf_program__attach_perf_event(skel->progs.on_cgrp_switch,
-						      FD(cgrp_switch, i));
-		if (IS_ERR(link)) {
-			pr_err("Failed to attach cgroup program\n");
-			err = PTR_ERR(link);
-			goto out;
-		}
-	}
-
 	/*
-	 * Update cgrp_idx map from cgroup-id to event index.
+	 * Populate global perf events and cgrp_idx before attaching
+	 * on_cgrp_switch so early context switches see initialized maps.
 	 */
 	cgrp = NULL;
 	i = 0;
@@ -206,6 +189,23 @@ static int bperf_load_program(struct evlist *evlist)
 		}
 	}
 
+	err = -1;
+	cgrp_switch = evsel__new(&cgrp_switch_attr);
+	if (evsel__open_per_cpu(cgrp_switch, evlist__core(evlist)->all_cpus, -1) < 0) {
+		pr_err("Failed to open cgroup switches event\n");
+		goto out;
+	}
+
+	perf_cpu_map__for_each_cpu(cpu, i, evlist__core(evlist)->all_cpus) {
+		link = bpf_program__attach_perf_event(skel->progs.on_cgrp_switch,
+						      FD(cgrp_switch, i));
+		if (IS_ERR(link)) {
+			pr_err("Failed to attach cgroup program\n");
+			err = PTR_ERR(link);
+			goto out;
+		}
+	}
+
 	/*
 	 * bperf uses BPF_PROG_TEST_RUN to get accurate reading. Check
 	 * whether the kernel support it
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index c2298a2decc9..79be507e9518 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -164,14 +164,8 @@ static int bperf_cgroup_count(void)
 		key = idx;
 		// this is per-cpu array for diff
 		prev_val = bpf_map_lookup_elem(&prev_readings, &key);
-		if (!prev_val) {
-			val.counter = val.enabled = val.running = 0;
-			bpf_map_update_elem(&prev_readings, &key, &val, BPF_ANY);
-
-			prev_val = bpf_map_lookup_elem(&prev_readings, &key);
-			if (!prev_val)
-				continue;
-		}
+		if (!prev_val)
+			continue;
 
 		// read from global perf_event array
 		key = idx * num_cpus + cpu;
@@ -197,9 +191,6 @@ static int bperf_cgroup_count(void)
 					cgrp_val->counter += delta.counter;
 					cgrp_val->enabled += delta.enabled;
 					cgrp_val->running += delta.running;
-				} else {
-					bpf_map_update_elem(&cgrp_readings, &key,
-							    &delta, BPF_ANY);
 				}
 			}
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

