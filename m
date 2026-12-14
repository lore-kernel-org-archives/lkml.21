Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227686;
	b=dUcCZv47z6HnJpfQj95l+C3QgLXJfdoloozmaCN3KqyEh/X+B6X0zybtrk1EtT/p7igl
	 vRMPAn92ZGYfQMjdUnHcwPGyFbe39XLqtTdWN5dm4HlY1KbzxaJ+8JIpCnGVk3IMB9ud5
	 4e8oZqwXkBt9BHrm+D39zT9TOUlPIwZyWsoaxfP9kkl8nD0VhumAi/zqIBh5rByJR6tPi
	 uc4IVGycR7GRYoNqx1P7kR6yu67psv8FMv6yeCj16W2ff9FocCzQyezI2W0bB2DaTfJl3
	 ZOrbx6imWEg//UV7I+EV+sdU0ReFj9qEphG2FLK00RthpsZ94S+RkQUoiqNdoYMbVxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
	b=nYS2Gsm7SXpGCa/9RZp3k5LG1S9qeA+k5OvldoGzebzwiWrN0EqF0v4j9OcAY9X2m3qk
	 YjwjHMr7IOrC53eqVi5XWez/DLmf6ozLJPt7Xjy8AYiuhJx/bY8b1jlnNNZyIOEgUIGOZ
	 m4DRwOGNyQp37SMabGer0biGf58AW5TDwGFotWoC3HYD0tbZCxiZk8jjxO7DeZ57zfmt1
	 +hY8CKn0G6+/IXpPAb7av1JqLjn5ThFIWLP+uUTDqHGYVrILoJuuXEPD2ZZKqEXtOGxk4
	 2E5/NxUUDZ2CKQQbc+gWgiSlE0eNNNiLS/ewqRYnw/05+DNlI2voSOv0TZXBZvlrDUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pzljzC0M;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9E0606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9E0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pzljzC0M
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so4330460eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227685; x=1797832485; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
        b=pzljzC0Mo3SNVA6Ih99PkeLc3a5FxviwFFBmSj4FeWW4AfnTHtlKS9mk8QoiZVCcx9
         8cgGUbPWWF6aYTA2H/Amz4jbDtJU2Zi36CDHylbEg5C7GTBv++L+rgLDGn0aEePiONd8
         xOj1XVx09Mg72kRc5DjLMg2PhVZzbmrbxZDFtqpVRa+GTjv+WgGmhaJxQqNqiiXzysGs
         FbCiu7vbEEGt/gR14fCPJ8ul1fDsNEFT5VXo0B/8PB9DEUYzUQ3/7syOe0RsZmDeakS2
         2tUCjvyNflqyolT+tXuBUDzbMTuyoomT27gsSxS8TEBxEPkPivlDDECby5j3lTq+smas
         npDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227685; x=1797832485;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XPINcZL6rPuQ/yDPG9QkEQjoO1mMfmhFeoMMju8+fE=;
        b=VRJjgPPabo+6zAYaUUa4V8aFMKnVDlGONZZqstGIbvuqksbzyAJBQh8ejdaBxWYnjo
         nq0rP6RQmoS9zTXDGwkogacaRXCTVMR3aLXYj+OqELbTJe/jqBeZMxMFRU0s0LQyFgv5
         gDAEMdevms/UjqovdNsBXCj78Q3Zw7NPZYM6TvOzAsnVp//OaOKBpYRZb3WjYdWOOIBF
         IeKlslM7L57kMGZX0gd6WQg6t8Rc91h+jgrWLW2XjIPFedUyP+rNaLOjZNNBTcyyOl1C
         NZ2nrNClZL+SS+WogovEWIR3ztk22F9KyPH/kM9Yw0cmcY+0JsiP2C/vTf93W/wldEfs
         d1vQ==
X-Forwarded-Encrypted: i=1; AL+hErHTUMgrVXZvbwQf8d9uACvmgBQq2EX8LwRZ59TE0/y+Qegp+T62A4STtGkvyJXTKekM8hHbGZ5lIHw4T6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdutbUvb/KoEUK/DNPH4z5xn0dl/gpSOlbxSMt7Pd8XMdbFZaQ
	mS0uuUGuiTvo0+a06M0RsDMHNuWVRfssQoPbtaUIfRnKaPZt0zyn9FoeL+hQJQCMNGgzBxDIGr0
	ipn+cdGzBrA==
X-Received: from dybpn10.prod.google.com ([2002:a05:7301:438a:b0:369:fbca:f649])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b1a:b0:386:b494:8642
 with SMTP id 5a478bee46e88-389fc90a273mr6125374eec.13.1797227684708; Sun, 13
 Dec 2026 21:54:44 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:24 -0800
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055428.1575757-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214055428.1575757-3-irogers@google.com>
Subject: [PATCH v1 2/6] perf stat bperf cgroup: Transpose events
 perf_event_array to per-CPU contiguous layout
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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
2.56.1.987.g2ec0ab4260-goog

