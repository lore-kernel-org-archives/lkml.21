Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407630;
	b=AssUi1wTZXCyJCs9h8KbcYukkTsq6fJj+Doz2EX5ZEpZkUNFrdOun68gY+6TAiSteBWm
	 RO/hvq85t9rP+k7ZV0xc4eYS9n/CflhG7rxmbunofNz45QXblPhQx8eMihuNJmGP0cW4A
	 3Y5p+lCRXG5gV/B+6ha9NyzFEAb99tMWP8uqge37b9/SxRCJCI1HUgV1CqQ3l3L40Pd0l
	 Zu5RCoJ5lLRJ2Kd721VAUWNL2nmYwaeScd9kfOhBIgZZ0tbk02DFwjvQ70tsXGgGiAKh5
	 HtaVIgN3s3FDnMPIo0CYNeeANXJSjXeVf77R3oj6m/ZZYxPNssRv2Qf/K1ObTA8kgNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+8zwApAEqfFweZOdfTTHuGZjniARwcLX/5JZsyi9Rfo=;
	b=iv3qPIc6FZuwOhwBM8EOjmV0oxZ70otkWQePT4MzVUFjXBpWpN6fH9KZR9SGkWPOO/XA
	 FzXnz0M80U+jts7sL1yc1NzLI+habtzi5S69DbekIIcF9fwJ+ZY2yTqjz4+Mubhpg+j6X
	 vt5qgBtFSraZLjeoAcSMqQ3BQkTa1pWNSHUCBe96HPFOaxdd1uv6G1Wn1O8Jt47gJrLlr
	 bDotk/YfhoimJ1EIim/Gxx+7U2MsQVBkib7IcCwci7Sf+s2+72xlJmxWicB89MHVYYeVU
	 jEGhAQLmD/9ywIKeu0lpog+1NkycPWnyL2Vfq0OthnSqJsx5Qk6EzQFBGALf1k9WNQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cuUcfAIr;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BB0606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7BB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cuUcfAIr
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so1754598eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407629; x=1798012429; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8zwApAEqfFweZOdfTTHuGZjniARwcLX/5JZsyi9Rfo=;
        b=cuUcfAIrXMW2De0ZSvyc4DKnrAXvPf24Fp0g8UU+SVDkHwyo02HGQX5GPkssvIyAwS
         I/B812+xx6pd2OIuP4Q9r/skoYETwKp/ar06EVAv/YMrgfSGwQueeTgmW+o8pgS9n/ma
         WQ21ulZ6KoB5pXzTHSPE+N5TGuqTeRziwku7BXowz5/yGmdAU/DTnnKt69SqDTweoRBC
         eo5Z71OE7f8xTM7T+7RCwCENliB2vH80DIXeQg9qHDoKHYPJesCUei0/mvKcfTUAPCBR
         2yJm+rWdVMhf8cfV40VHL15m7US03a9dz43PHgYkslBnMCr135BWekLJmIF8QNETyHZH
         e2yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407629; x=1798012429;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8zwApAEqfFweZOdfTTHuGZjniARwcLX/5JZsyi9Rfo=;
        b=uhjc+oYmYAKodkh65B7uefu5D4A4sKV5OqHERzzh+OGoNhg6VK3duvWRtoNt8nL6xX
         bSUajLcB4tAxPp51wT2ZbE3Q9xHR4BJRZzaKJj851dQ3oKjoqBfFuQ30h90OyKUpyylE
         TMk7tx7YFMPgnKzr7IKUj/4tfO5on+C/dWPsJJ/x/nR1Z3hf0g/xfLau7RbbWM6tcQQX
         P3zwykYJTskN51ffWRVuVHDcWWBWawWJf+Gq/evAJC+EqOFsZFS6s0gMXfLGc2ZIPO0t
         FYjc1D0OkyhYk0vAVQAX5TsQZeTGdmULenck24tfxGLARnf0lcUEfMtmeFFsqATRsRSn
         KE/Q==
X-Forwarded-Encrypted: i=1; AL+hErHetD/aJGAR/7Bmvp+11XEpDMEiK/37htRh51VqcWgAYiR7uWrIXq98gEK5058duD47bSU2gUOlYINnvrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN8sNsZmHmjkVSe7QXSVc90YNXHm2anQ4CgRS8k27/0wfDoHQw
	y8z8oR5/s+8+lfh1sZ2eT0HyGfyunVsL/+wLzxNq+h4XE0rNg7E2WKYegkHd8cE7hd/Dilp9Mj2
	By045WZC0EQ==
X-Received: from dydxu9-n1.prod.google.com ([2002:a05:693c:8949:10b0:386:ca3f:244f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:fb8c:b0:36a:79cd:12df
 with SMTP id 5a478bee46e88-38a57b0e2f1mr1898436eec.9.1797407628660; Tue, 15
 Dec 2026 23:53:48 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:36 -0800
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
Message-ID: <20261216075243.1039370-3-irogers@google.com>
Subject: [PATCH v3 2/9] perf stat bperf cgroup: Transpose events
 perf_event_array to per-CPU contiguous layout
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, the events BPF_MAP_TYPE_PERF_EVENT_ARRAY was indexed by
`idx * num_cpus + cpu`, striding across `num_cpus * sizeof(void *)`
bytes on every event read in the hot loop (e.g. a 1-2 KB stride on
128-256 CPU servers, touching a separate cache line per event).

Transpose the layout to `cpu * num_events + idx` so all event
pointers for a CPU are packed contiguously (8 pointers per 64-byte
cache line), and remove the now-unused `num_cpus` rodata variable.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        |  7 +++----
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 11 +++++++----
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 43eaa405c7b4..79ae64adb466 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -47,7 +47,6 @@ static void setup_rodata(struct bperf_cgroup_bpf *sk, int evlist_size)
 {
 	int map_size, total_cpus = cpu__max_cpu().cpu;
 
-	sk->rodata->num_cpus = total_cpus;
 	sk->rodata->num_events = evlist_size / nr_cgroups;
 
 	if (cgroup_is_v2("perf_event") > 0)
@@ -99,7 +98,7 @@ static int bperf_load_program(struct evlist *evlist)
 	struct cgroup *cgrp, *leader_cgrp;
 	unsigned int i;
 	struct perf_cpu cpu;
-	int total_cpus = cpu__max_cpu().cpu;
+	int num_events;
 	int map_fd, prog_fd, err;
 
 	set_max_rlimit();
@@ -108,6 +107,7 @@ static int bperf_load_program(struct evlist *evlist)
 		pr_err("Invalid cgroup or event count\n");
 		return -EINVAL;
 	}
+	num_events = evlist__nr_entries(evlist) / nr_cgroups;
 
 	test_max_events_program_load();
 
@@ -146,7 +146,7 @@ static int bperf_load_program(struct evlist *evlist)
 			map_fd = bpf_map__fd(skel->maps.events);
 			perf_cpu_map__for_each_cpu(cpu, j, evsel->core.cpus) {
 				int fd = FD(evsel, j);
-				__u32 idx = evsel->core.idx * total_cpus + cpu.cpu;
+				__u32 idx = cpu.cpu * num_events + evsel->core.idx;
 
 				bpf_map_update_elem(map_fd, &idx, &fd, BPF_ANY);
 			}
@@ -180,7 +180,6 @@ static int bperf_load_program(struct evlist *evlist)
 	 */
 	{
 		struct evsel *leader;
-		int num_events = evlist__nr_entries(evlist) / nr_cgroups;
 
 		evlist__for_each_entry(evlist, evsel) {
 			leader = evlist__find_evsel(evlist, evsel->core.idx % num_events);
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index 79be507e9518..db1593c27e80 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -10,7 +10,10 @@
 // NOTE: many of map and global data will be modified before loading
 //       from the userspace (perf tool) using the skeleton helpers.
 
-// single set of global perf events to measure
+/*
+ * Single set of global perf events to measure, laid out contiguously per CPU
+ * at [cpu * num_events, (cpu + 1) * num_events).
+ */
 struct {
 	__uint(type, BPF_MAP_TYPE_PERF_EVENT_ARRAY);
 	__uint(key_size, sizeof(__u32));
@@ -54,7 +57,6 @@ struct cgroup___old {
 } __attribute__((preserve_access_index));
 
 const volatile __u32 num_events = 1;
-const volatile __u32 num_cpus = 1;
 const volatile int use_cgroup_v2 = 0;
 
 int enabled = 0;
@@ -146,6 +148,7 @@ static int bperf_cgroup_count(void)
 	register int c = 0;
 	struct bpf_perf_event_value val, delta, *prev_val, *cgrp_val;
 	__u32 cpu = bpf_get_smp_processor_id();
+	__u32 base = cpu * num_events;
 	__u32 cgrp_idx[BPERF_CGROUP__MAX_LEVELS];
 	int cgrp_cnt;
 	__u32 key, cgrp;
@@ -167,8 +170,8 @@ static int bperf_cgroup_count(void)
 		if (!prev_val)
 			continue;
 
-		// read from global perf_event array
-		key = idx * num_cpus + cpu;
+		/* read from global perf_event array */
+		key = base + idx;
 		err = bpf_perf_event_read_value(&events, key, &val, sizeof(val));
 		if (err)
 			continue;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

