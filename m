Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407628;
	b=wF6jPmwIgLK38+dQeJqMeasSXGElx1I9ixbf/V2yWGkzYyy5idRYX5zHVguNW2Y592ek
	 6aNJ8a+xFPddEyy1cyTA2VcucKm8Kowr3HZyU75PFi9rU3LTxeFsYWhrBKFPwlQQq4Xmi
	 gkE0TURA/qaQR9/TJEyfjkpi+KYUT/C/0iO8wYMWlos6iDt49kpI7EnBE/7c6FeW6Rsbh
	 /SQP1WeqDv/svojvVd0aF/5O/GbAIsxVtQb8B4djyGERGOL9bNDcpC952UviIfMZe8nU6
	 13TBggsPQ7bS3+LF7Xv/m+KW+EL21MdYokgAnmGptRkZPVxxdOsIucZ9hNYSFkdp6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=W1fDpudWYSBV0hhO9bRad34TkpnHCYuJ59KsLMfn6RU=;
	b=yJkdg20NzCXWchjP7HEVV5gbaOJMnrKgjnAXWhoMZWTI0Ik+mCJaljhd0Jq2viHz9+Xw
	 eraa5tcAzbSd2K2kefmCOH/ADCGWTsRh2n7zwbS/5fo0lFbgU7dj2Ds/uRiozKJu9EjVn
	 6USH9Jbq+eTqy9LKGTZ/E34LuCdT+Ftm1fdeiphEl7IjnxBW97PO7AcSoY+RG5VXLg1HF
	 1kh6cCwu4iC5jT36ftcEHbcoN51cJAxClSqBjJBuEANwW7BDPaRi0ObbrjdaCCMVWx5Jk
	 XfOSa/ILg6PWpApVJ+VJZ0rChh9M8t0307Hbakypwyt2HkpjV3J45das6F5PPB2p3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dls+4ClA;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05E5606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dls+4ClA
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b6202bd000so3202829c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407627; x=1798012427; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1fDpudWYSBV0hhO9bRad34TkpnHCYuJ59KsLMfn6RU=;
        b=dls+4ClAlMdn4p7jgJxjjTDLnRG/8lrEewFDoMl+rKH17pa0Cgt7ErneLNsFu94dGv
         pjFILDz4kx2wiLSHTT9wRIG7rJuymxVIuZH5khFPhWze7h7UL6+3kG89pSMGZ7LTKI7T
         wpC7QUPPIs5mIlZ1SWTud482RG3UPmpnIt3/amdOlCXbdef/fuXSedidwox/NKIMOWrA
         pupCjXOUj1o7GWqBHWcQkyaKmS6ZTAOSISYmv/VCGkQDI4UigFkUtrQYnb490OZKy6kp
         KNszvSYc4k6gJNe8NMer3an3GCk+cZmUlwugSoDW4hX9dj4Hkz0Bu8jziXw/HF5fnU2X
         QP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407627; x=1798012427;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W1fDpudWYSBV0hhO9bRad34TkpnHCYuJ59KsLMfn6RU=;
        b=Mj4kqPlX6NsT9QUKRYaxGB0W3VM/7VmNVmN64qiKldP46Z7KpRpb9cEkPo0SO9I4i5
         x54juiXUVpSmOqpFkA8vJkNbrrmIGk7P6O17Yt//GdE4gbm1N3aTKzYClfY+bZR7kwEC
         ywr0FwfBs+ubfyJ0SMbz0xzZukJw3I/JxcjXPijCanJzCxvzoDNSA2UqpNoghUmVkhVk
         yi2w+0RZHBFNlQZs+9mZu1b0amM6MP+Q5KFiL1nX3wR+GFhAY99e5baSNRHW3EwvIE3S
         yp+SqcA9j9yYydxyazRPrPyIzWwRsPAz6kCm/cMnqXy5gtMsVjqY5qFX8I9kab+o0OYP
         ptcQ==
X-Forwarded-Encrypted: i=1; AL+hErHTZj1MFpmq7kduiGeGXl41hqrZwsz4wDytvVpr/PvSSnDL6rjatXg6TdfFpt0eWHfgoeU62DbDHW5Bts0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVfU3Mg4dlcKDYxg1F/OHmMZ5cCgssYACbb0M5Fxv3m00PPe0Y
	X8yrGHSMBoIK+mnrGPemC3V7E4AHwx7oBvmqmbqVCNXuUzUu9ijOiX9t52KU3iFks7eZHUK/Qzr
	GDq4Wyr/BcQ==
X-Received: from dli23-n2.prod.google.com ([2002:a05:7022:297:20b0:1b7:79d2:9a01])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:699e:20b0:1b7:89dd:56e8
 with SMTP id a92af1059eb24-1b8eb821fc9mr1381089c88.16.1797407626640; Tue, 15
 Dec 2026 23:53:46 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:35 -0800
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216075243.1039370-2-irogers@google.com>
Subject: [PATCH v3 1/9] perf stat bperf cgroup: Populate maps before attaching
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
2.98.0.rc1.278.g4ba0cf19fe-goog

