Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334763;
	b=i8mgM6ss/Uittr3D6NEIZT0K1UVjgBMW380YdGBmqr+v0PpHc1kA3lH6oLxuMAeHDvFU
	 yEqCaA21YLAcbuhHX584h5LYAewfK+nhgpMwDIrQ7bB1+gKHHlCo0p4xrrY1v8U7xaAYz
	 y4P9ZP8lmdoOMgqOjtae5K2bsSgtZ+E+jt9qA5OGDXsimr64YoXCJyKT+N5njJk0dhupE
	 9jD2AqIaMNSMjEDYG11a9RoR8RlLYEtJpvPr0Q83PUjvQN9o6VPKeHVNjLNuAdEm8u0Gl
	 nzQ4wn2m7TfjM05Y9Oga2EeEjiWhgi4PMZ4MHv/vFal/9rRnt6HXSGDtenRN5yPG1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=flEXuSfpDpipR+eieJpjMwPKIIYuAqY/vhQqyEU2N3o=;
	b=mxE+BdQiqm1YCAUiFQOa/wvLev3W+Z3rfYFnkOwtwPoohQw/tKI/DryF6RG9e/5kJBmC
	 DthBJhjE1h+L4InaEO2wsy7r+MmVE09VkCTGPhLlJ7N62Yzs0P481H+ksU6U7WKKH9p4w
	 uWEYu44p94ulb34QpjstPsQHPSdBoI6Lkg007edYgnhMSXf4TfJ94ag1AhCvbadPjI/Up
	 GiK93EGyIwwduaObOYj4VjUs/atIQNBmN+kgFrUV6MB07YX/O8oO9WnzFjbeSmuJ2tZwR
	 8YT6Bfa6u73wl14ttWrLugN8Lzo2MHi9EndQUC/mgPRbrsooKoV/uHVRDKR9U4YeO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VXC7kasm;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04075606A68B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04075606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VXC7kasm
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso97556eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334762; x=1796939562; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=flEXuSfpDpipR+eieJpjMwPKIIYuAqY/vhQqyEU2N3o=;
        b=VXC7kasmujYZojeaR3Eia0Ox6wlOkIjPm0aZoiZfKn6AmJBhb7A8zFJxBHmnnQ43aE
         uQWdM2+QhSFeTCznuseap9sihs9nHXu19pk9LaV9vePQKOwY00hSYVvYZJgsOzixprZs
         0x6T0Gu0ZcbwdHbUhwk2/g1CyD71HP/wfNXIdP6tKVanQYu9Gu0A0XdATJ6rEmRN34+3
         FaRrw4K+IldZK3BhgOtOnYzb7JSViT+ID8t4Tgni4IA/mmJzM6ctggQy5+jraP7vQVDn
         YISILTVe9y1ZtAYWlW55yNTMFxK6z3t3oelOMbUcKk88iQD9Fjf3MDAuCB0cCmS0wsAb
         0nKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334762; x=1796939562;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=flEXuSfpDpipR+eieJpjMwPKIIYuAqY/vhQqyEU2N3o=;
        b=wFi1treXO6vlVMZLQ31hwf9R+kIw4KnPjiTr1LBgDZGR16oz0qyNo4hkoXBDfa97HB
         4MqfCOqFt1zS2CFetNhXRPkHuRWKvbLife1AEcFoyZU7Zq9lyoMARCdWorhtV5El7+aK
         VXM5KUohwWEkuil0YxHD9UTpawvhyeabuMBCHIj9JfUuNS8t/eCgOe5/FZkeByeWS6V8
         DE6oWf0Ixuw2OXzCVD+9RKtxy73nL8UlkqejVTgEf7365NExQh0P5QKTZkmJDS9IdV0j
         wDbiL0V5jFGZurNqUHf0/JnHCBpB5HoddPVMy9HGckll+7gl9r8TC0SOddwQEI9Ud0t0
         tTmw==
X-Forwarded-Encrypted: i=1; AL+hErH57uBMGwx+5DDfCPr1IZkIswP/e4myF80fVeTLJPgMz4q4dZCwtee3fWJSxwT+xZQINsxg7zSQMnz94xY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PNOq+DVvHb1v5OAxzPqdEzpUof0mE8+LaS/Ur0fG5ptWuqRKd
	vb3hLHnYjCN8Q7K4wZdRB7XqK5OezuDtC0Fvs4JbpTBN63DSF32gOSyjl6O9FkmBeKwXp4mRwn3
	rYzUWgz2+nw==
X-Received: from dyjt21.prod.google.com ([2002:a05:7300:7b15:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:d806:b0:386:e571:4bb4
 with SMTP id 5a478bee46e88-3875215ef99mr102888eec.13.1796334761795; Thu, 03
 Dec 2026 13:52:41 -0800 (PST)
Date: Thu,  3 Dec 2026 13:52:15 -0800
In-Reply-To: <20261203215222.1392035-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203215222.1392035-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203215222.1392035-7-irogers@google.com>
Subject: [PATCH v2 06/13] perf tool_pmu: Respect group leader disabled state
 and CPU maps
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Athira Rajeev <atrajeev@linux.ibm.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Howard Chu <howardchu95@gmail.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Song Liu <songliubraving@fb.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Tool PMU events can be grouped with other tool PMU events (such as
'{user_time,system_time}' and '{duration_time,user_time}'). In
create_perf_stat_counter(), attr.disabled is only set on the group
leader, so evsel__tool_pmu_open() left non-leader tool events enabled
at open time and counting during '-D' / '--control' disabled windows.

In addition, duration_time sets reads_only_on_cpu_idx0 while user_time
and system_time may span multiple CPUs, so evsel__enable_cpu() and
evsel__disable_cpu() passed the leader's cpu_map_idx directly to
members with mismatched CPU maps.

Check evsel__leader(evsel)->core.attr.disabled in
evsel__tool_pmu_open(), map member CPUs properly for
reads_only_on_cpu_idx0 and mismatched CPU maps in evsel__enable_cpu()
and evsel__disable_cpu(), and exclude fake PMUs from
evsel__is_non_perf_event_open_pmu().

Fixes: 0b18bced5444 ("perf tool_pmu: Make tool PMU events respect enable/disable")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/evsel.c    | 59 ++++++++++++++++++++++++++++++++++----
 tools/perf/util/tool_pmu.c |  6 ++--
 2 files changed, 58 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index f04db2e01292..48f7269a2a60 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -430,7 +430,8 @@ void evsel__set_sample_id(struct evsel *evsel,
 
 bool evsel__is_non_perf_event_open_pmu(const struct evsel *evsel)
 {
-	return evsel->pmu && evsel->pmu->type > PERF_PMU_TYPE_PE_END;
+	return evsel->pmu && evsel->pmu->type > PERF_PMU_TYPE_PE_END &&
+	       !perf_pmu__is_fake(evsel->pmu);
 }
 
 /**
@@ -1922,7 +1923,7 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 				 * group leader. We must manually enable them in
 				 * userspace.
 				 */
-				int mem_err;
+				int mem_err = 0;
 
 				/*
 				 * A member the kernel never opened keeps no
@@ -1937,7 +1938,31 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 				if (!member->core.fd)
 					continue;
 
-				mem_err = evsel__enable_cpu(member, cpu_map_idx);
+				/*
+				 * Userspace PMUs may have different CPU maps
+				 * (e.g. duration_time sets
+				 * reads_only_on_cpu_idx0 while user_time has
+				 * all CPUs). Enable matching member CPUs.
+				 */
+				if (evsel->core.reads_only_on_cpu_idx0) {
+					if (cpu_map_idx == 0) {
+						int nr = perf_cpu_map__nr(member->core.cpus);
+
+						for (int m = 0; m < nr && !mem_err; m++)
+							mem_err = evsel__enable_cpu(member, m);
+					}
+				} else if (member->core.reads_only_on_cpu_idx0) {
+					if (cpu_map_idx == 0 &&
+					    perf_cpu_map__nr(member->core.cpus) > 0)
+						mem_err = evsel__enable_cpu(member, 0);
+				} else {
+					struct perf_cpu cpu = perf_cpu_map__cpu(evsel->core.cpus,
+										cpu_map_idx);
+					int mem_idx = perf_cpu_map__idx(member->core.cpus, cpu);
+
+					if (mem_idx >= 0)
+						mem_err = evsel__enable_cpu(member, mem_idx);
+				}
 
 				if (mem_err)
 					return mem_err;
@@ -2016,7 +2041,7 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 				 * kernel when disabling the group leader. We must
 				 * manually disable them in userspace.
 				 */
-				int mem_err;
+				int mem_err = 0;
 
 				/*
 				 * A member with no descriptor was never
@@ -2028,7 +2053,31 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 				if (!member->core.fd)
 					continue;
 
-				mem_err = evsel__disable_cpu(member, cpu_map_idx);
+				/*
+				 * Userspace PMUs may have different CPU maps
+				 * (e.g. duration_time sets
+				 * reads_only_on_cpu_idx0 while user_time has
+				 * all CPUs). Disable matching member CPUs.
+				 */
+				if (evsel->core.reads_only_on_cpu_idx0) {
+					if (cpu_map_idx == 0) {
+						int nr = perf_cpu_map__nr(member->core.cpus);
+
+						for (int m = 0; m < nr && !mem_err; m++)
+							mem_err = evsel__disable_cpu(member, m);
+					}
+				} else if (member->core.reads_only_on_cpu_idx0) {
+					if (cpu_map_idx == 0 &&
+					    perf_cpu_map__nr(member->core.cpus) > 0)
+						mem_err = evsel__disable_cpu(member, 0);
+				} else {
+					struct perf_cpu cpu = perf_cpu_map__cpu(evsel->core.cpus,
+										cpu_map_idx);
+					int mem_idx = perf_cpu_map__idx(member->core.cpus, cpu);
+
+					if (mem_idx >= 0)
+						mem_err = evsel__disable_cpu(member, mem_idx);
+				}
 
 				if (mem_err)
 					return mem_err;
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index d2f7591747d9..a62a7cb390ae 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -272,7 +272,8 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 		if (evsel->core.attr.sample_period) /* no sampling */
 			return -EINVAL;
 		evsel->duration_time.accumulated_time = 0;
-		if (evsel->core.attr.disabled) {
+		if (evsel->core.attr.disabled ||
+		    evsel__leader(evsel)->core.attr.disabled) {
 			evsel->disabled = true;
 			evsel->duration_time.start_time = INVALID_START_TIME;
 		} else {
@@ -321,7 +322,8 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 					evsel->process_time.accumulated_times, idx, thread);
 				*accumulated_time = 0;
 
-				if (evsel->core.attr.disabled) {
+				if (evsel->core.attr.disabled ||
+				    evsel__leader(evsel)->core.attr.disabled) {
 					evsel->disabled = true;
 					*start_time = INVALID_START_TIME;
 				} else {
-- 
2.56.1.915.g69d5ec7298-goog

