Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407112;
	b=F0QPdGu2cIPzLB86WY5MGvlkGqbqKEDmGM/Tu+MlqvSevDHKShZCrGobUQkpYax5cXLe
	 NZ+qFrXuf2vi6JGt0OQtLg0p8Nb8VARPTOWOPT8nReEKlRApl4xjBNjgnB/cFERWV9+PO
	 YmBMARVhgR02WKWEo00ayXPJ4l0ytOUe7uVa40RYXg18ZsZR5vbdARZKcaKTi1Ulbcjik
	 ypmktU4Yh0Dci/4GCJwINRVS0pTpezNd3eyDPwOHRmkCBYUo4425+p6aCDPaveel7xjx+
	 D4l4A+o3xnzUtxR3TDAZ7adND9USQQRiLzg0xwHxeWN2UXwFh2faXLxe/BniFVog1KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tldFtV0aQ2r1/lVmqD5qZtzF3DmmOdPquMqTpZNrYhM=;
	b=oHmv+Jk9HkByd6BIK6esQqZ3CEZDc8XYtl9MkkX/D1SDCbVAYmGuGQgMqVAfOwzn/CPr
	 LNMWIQIWO6cMKoI/WBCst6nGwi4QM95z0+6zehYyEJTWZ5LE6/g/9K7FYJKo34AkD6aBR
	 gcGDee/9efIQW5spbN/mHUK+4MfWr32cRqV9+8TjvU5YA4O9i5FWX3sIbr9qAJh742Tim
	 iZ+IAdMH0xMdhBCtC4AvM+PsSctSU7ipgxVm7qEgKsZqhycxrmik878PHILDrQ4/F8Q6u
	 hIqYAOm7fuRPF44NmkIy9+2N/XNHUIUThHiEx4Rp2AhMVJ+YTwvFDcRBRO+W/AyxLag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVmID1ma;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03F0606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVmID1ma
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so1495044c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407111; x=1798011911; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tldFtV0aQ2r1/lVmqD5qZtzF3DmmOdPquMqTpZNrYhM=;
        b=FVmID1mazA0E7iOAgJaq/VKHFXGuT+Y00R6/wUOHsxCWquF54hEuJP4RZWphJHPtjU
         aJWo/nZZQPtPWWdy6vjBfb0nxbxvCu7OVqi1Co9c2D9gdSoY65WANNREaVpuOXYw+t40
         GxV/dlBqZAsFbC9Dh4m9LGGKgtR8lkI1jxP0K+Ygvzxv2HAsW46GhEl2nLKXqtDYEQkr
         gRUCrvb4QPmv7SRvaOEyi0Iptux43wUAAb7ADnhQmwyY79mZw41ix2lvocDrfJJOGl7K
         t0bOnzYESSzFat1wbMKXN+DdVlFn9YzFR0jPQump3Vm3TTN4eP67rp+gQvQLsSCB9VE7
         zYhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407111; x=1798011911;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tldFtV0aQ2r1/lVmqD5qZtzF3DmmOdPquMqTpZNrYhM=;
        b=vUvFqhSusX4XDhDuHYJsLJe/0Xc38PWe65rCnXPcXs88pK1XysoHiq7A5A3uvC9sL1
         gJEWlfvViGUSh1t/ncCtW2WRelo7TiRbdVr3zi+1U/k7HmJbOMoFfLh7+xgqdIkVy2Lo
         jFQ2rCt4xp6n5DZgoX/CfjdFcVJcxQlTGF3ZnlQOdlTp+v502Ve2fUJGJvm5B8nJwDgH
         7AsIFiHlBATLbey75boFr7mmJkdBdAqw5eE75x9q2V7eMBpDl7i6y67IfPBqpk2KtsEP
         zDUbSa3eIKxcVZbr6XXX9Tb8gDQiDPAjJwBYOWsGU6pM8kcs/hBGco7cK1+10Ro37qAA
         xr1w==
X-Forwarded-Encrypted: i=1; AL+hErGOxLd/st+FtyjLKrkTYCYAUzRcNs0PLR5S7EVI7QOvijTzQSZBHoMUSDsJoCc1hz6NOO+3WRDUCEe3HTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBTqtkH8vqCVNe5uHNFgJMNKq/qjJxiIRrxisU+sfyezoiYDMY
	ZcG7j/f6HbMslatuL7RZ62qBVa+fr2ARcWVStBkzoBJlWGMThTpN/OpXigqA01mI6/lH5HlCcsQ
	HdNVecr9VEQ==
X-Received: from dled11-n2.prod.google.com ([2002:a05:701b:42cb:20b0:1b7:7295:9234])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9da:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b85879394cmr1973791c88.15.1797407110618; Tue, 15
 Dec 2026 23:45:10 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:45 -0800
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
Message-ID: <20261216074458.971558-5-irogers@google.com>
Subject: [PATCH 04/16] libperf evlist: Populate empty pmu_cpus even when
 evsel->cpus is set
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

In __perf_evlist__propagate_maps(), initializing an empty evsel->pmu_cpus
to online CPUs was nested inside if (perf_cpu_map__is_empty(evsel->cpus)).
When a non-uncore event without a sysfs PMU (such as a breakpoint when
/sys/bus/event_source/devices/breakpoint is absent) already has user
CPUs in evsel->cpus, evsel->pmu_cpus stayed NULL and the subsequent
intersection with evsel->pmu_cpus cleared evsel->cpus, silently removing
the event.

Move the empty evsel->pmu_cpus fallback outside the evsel->cpus empty
check so user-specified CPUs are intersected against online CPUs.

Fixes: 811082e4b668 ("perf parse-events: Support user CPUs mixed with threads/processes")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/lib/perf/evlist.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index 2344fa942140..9355b73a3ad6 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -36,14 +36,15 @@ void perf_evlist__init(struct perf_evlist *evlist)
 static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
 					  struct perf_evsel *evsel)
 {
+	if (perf_cpu_map__is_empty(evsel->pmu_cpus)) {
+		/*
+		 * Assume the unset PMU cpus were for a system-wide
+		 * event, like a software or tracepoint.
+		 */
+		perf_cpu_map__put(evsel->pmu_cpus);
+		evsel->pmu_cpus = perf_cpu_map__new_online_cpus();
+	}
 	if (perf_cpu_map__is_empty(evsel->cpus)) {
-		if (perf_cpu_map__is_empty(evsel->pmu_cpus)) {
-			/*
-			 * Assume the unset PMU cpus were for a system-wide
-			 * event, like a software or tracepoint.
-			 */
-			evsel->pmu_cpus = perf_cpu_map__new_online_cpus();
-		}
 		if (evlist->has_user_cpus && !evsel->system_wide) {
 			/*
 			 * Use the user CPUs unless the evsel is set to be
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

