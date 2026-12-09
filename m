Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826154;
	b=fF5JHXhJ5W5ZpE7IU/W88QZ55/43w0IfQhjrDFjRmVVltgRj/omrNo/VXHLIpMd9SPfR
	 1GqS13bx9MtxvGOPsaA5gWR5Dqvx2+65vdYw9ZFgGr5vvvHY1aOxYdZmy4ZtyyM0Vl1nU
	 loi9I1PCqbgxxXd9bCR/l2Hz19LaQ+9QJFo8yq+F+yqXREJYqHqaoTndOGxnchpzFxp20
	 57kySe05R+OPWPo8JdbSAE0dWigDR62ki5TlD45pDm946MbScSz3N31tCJ11XZEs7oxof
	 NmZL14itTPQgpExBqnrwCtKFaKNMl/Bk9VqxjkKrNGQ7nyXT71IABGYh8rtSmBDv4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y77LfcdfgBJNfQrNgmRdt1LDvV0hHikr3HV6xnTREHI=;
	b=vPSh5vGHnf+HN66KlBwmPUrAQDI726RmDkkC4sYzjRrhVrOJJlPPmaotcYdBp8qjpcCB
	 iryc06gQygDqARk7hyg2TcKGYiW9z5InUz/b/hCHtKeWW2PfLqcdRL9lI5U4BGoiiY5Hc
	 XAkLesENyUA2/ILMmSaoky5kDyEBcVSMUnGxuupL2dPN1KUaRLjFv4AG8thHHmposB+Gw
	 yM7s3cG1cbztfJJoauW+Reb68F2YYVp8zY7VCOJaFNjgs2ZHcMM/o5qE44/v3DC6HEDJP
	 X98sgZH0PSCq5I9UkxivPy8Xft7WjEkqhRHdZD855vMZXd7U2T0T9inbp9dyIvMoZ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmMGCDyy;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1B9606A69F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1B9606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmMGCDyy
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so217448a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826153; x=1797430953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y77LfcdfgBJNfQrNgmRdt1LDvV0hHikr3HV6xnTREHI=;
        b=jmMGCDyyMfz+uXachCt/aKsP3u6RLQ0wBdo5tGL9NsPKCb1EQS48LgOgnDXMytY5lD
         jNIMYfgaB9zJurpg1BJZ9grDzdnXzTi+B4JzlheurgNiwhSwjwqK/hAOVy+3FirlNTRT
         v5RqaaTAnkoDq32MUIyRDEkCDLGW2Hq4WWzj7ckP0uuGCoKc13aKADwVKkI0qeYzSFjd
         9ujA56i6up2XXakRk/7Ol696J5Iot4Sur2cOZzvgZYAIgZTk/fS51Fz1ZPEsi0FbDhya
         j8fjjLTVRqRXMxqJNfNQvFohZARBNT1eEtN7c+3cqv4RwJczLJFPDEMXOKbthrKhd3Uz
         HerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826153; x=1797430953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y77LfcdfgBJNfQrNgmRdt1LDvV0hHikr3HV6xnTREHI=;
        b=BLvBrVKH/uY/Fl73oEeZFko8QVY1ra5ePqXdUWYHEqfcTf/NYm/GGkju8b4wKU5/UG
         ad9Y2egx2CWHMRDsvAJBtgoM3DujXKTVEBkyu+oPIeifqgDZgUvIF4U2iBvl6czY/Ke+
         kIMJJ5GZhGFaCR0TLQIF7oQtFlH5tmXaH7fdlu0R2EZ/Eal60CTwUVo9Bkems9lAFn/h
         yRqFHk2LD1n3FOciZruhiGnTexBj2yDdPHMvfuH3n9ts25c7ZMoJrlTlDlV7j7WZJljT
         zB+8+1yob9SUKrYNGkRVwfNainnWpewxWUVloT2wipujSfFLHCT4bJNBM/T6eDsOwQv0
         EPvA==
X-Forwarded-Encrypted: i=1; AL+hErElI2DPOtYun1c0yPEz6UzmX0T6w/Wu+2EZZbJcyC4AH37FJIVzqiq7hI4/Qu8OtudOjJvzVUO8qSRI/ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb4IufHym+F+qaq2GvWDLVb9zZnFY9PbqXfpR/4scH5EQDwcC4
	zV1UZrbgFpZ28QL0Qb9qGzqHny0rp+VSvkjY926u2Asf7VldeccrRF+q
X-Gm-Gg: AZFdTZd2eVNuI1wRkufmUBty4e2vDrAEqSlVtym+PM7D2N+AAzrkthDeDrX3HFLXhgt
	ozcMVuajWO/LU5Gwvz88LWCAK96ddAqloC7xO2uBotfYpfzuiUVqpKzMldBGUIJUZq36oWSW9vu
	aGZ5H8RdX/lhv9oS5ccL9062CrotVVFQLaKplbnvk6FZo81J3E4ZrX6OxqGKrpkF0rfEKsWEYIq
	lT1gb6eGtRlWctHflm7ujvDbZNVqAQCWU4GeKdf6SlgrfyX3SHu0CA3r3w6KsgkuO4E4Fg0K9Uc
	LAelF2Nfs1JVQLL2tyhribIYpNA9+uK7WGcC8t8Rp7R2kM1LgjbtDwynG6dHvlv6VnzMB4IxalP
	n9OxM9skbPffFFJtNa1km/oq4SweA9/GVG0e6uNIRfZ5Dgc11gGIZvqSs+H1lJ1wlksypaUnWT/
	2Jlnid/QvgVjJLmyFqvRR7wPRblL429w158dGXaDW/Kwu6eCyLoLkJgRZud7t3F0rKPnycrgjpy
	XJ/4fokyBmkuYi6atpt+UBHohRZBvcsE1JkPoNOhqsVdV6Vr/TakqXS+TNZv+0ZKCUhhBdyPnQX
	2cj8lsPJFvRA+nL24ofxgUF2U8wbYIN5xzfgiU+n
X-Received: by 2002:a17:90b:5410:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b86f6b8849mr3245769a91.22.1796826153381;
        Wed, 09 Dec 2026 06:22:33 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fdf46sm17606325ad.69.2026.12.09.06.22.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:32 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Song Liu <song@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Xianying Wang <wangxianying546@gmail.com>,
	linux-perf-users@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Lower the perf_event_max_stack limit
Date: Wed,  9 Dec 2026 22:22:21 +0800
Message-ID: <20261209142221.174832-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

kernel.perf_event_max_stack accepts values up to 640 * 1024, but values
that large cannot work.

The per-CPU callchain buffers are sized from the sysctl and allocated
with kmalloc_node(): PERF_NR_CONTEXTS entries of
(1 + max_stack + max_contexts_per_stack) u64 each.  With 4K pages and
the default MAX_PAGE_ORDER and perf_event_max_contexts_per_stack, any
value above 131063 makes this larger than KMALLOC_MAX_SIZE.  The first
callchain event or BPF stack map then triggers a warning and fails with
-ENOMEM:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x134/0x180
  Call Trace:
   __kmalloc_large_node_noprof+0x20/0x120
   __kmalloc_node_noprof+0x586/0x750
   get_callchain_buffers+0x244/0x4e0
   perf_event_alloc+0x2db0/0x5830
   __do_sys_perf_event_open+0x6e9/0x2de0
   do_syscall_64+0x116/0x630

Values above U16_MAX are broken even when the allocation succeeds.
perf_event_attr::sample_max_stack is a __u16, and the sysctl value it
takes as a default is truncated: 65541, for example, makes callchains
stop after 5 frames.  Below that, perf_event_header::size is a u16 as
well, so a sample cannot carry much more than 8k callchain entries.
With a deeper user stack the size wraps, only a few bytes are reserved
in the ring buffer, and the rest of the callchain is written past them.

Limit the sysctl to the largest number of frames that fits in a sample
holding only the callchain and PERF_MAX_CONTEXTS_PER_STACK context
entries, which is 8181.  That is still well above the 1024+ frame stacks
that motivated the sysctl, and keeps the per-CPU buffers below 300 KiB
even with perf_event_max_contexts_per_stack at its maximum of 1000.
Larger values are now rejected with -EINVAL.  BPF stack maps and
bpf_get_stack() are bounded by the same sysctl and get the same limit.

Fixes: c5dfd78eb798 ("perf core: Allow setting up max frame stack depth via sysctl")
Reported-by: Xianying Wang <wangxianying546@gmail.com>
Closes: https://lore.kernel.org/all/CAOU40uAHO9-59HB2VmCBfC5OiNg3BZBd-32jphtRd-nkvhD6Dg@mail.gmail.com/
Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Peter suggested a limit near 8k in the report thread [1].  The exact
value comes from the sample size, so that a callchain-only sample at the
limit still fits; a round 8192 would not.

Tested on tip perf/core 9ab83cacdf4c in QEMU (x86_64, KASAN, lockdep).
Before the patch, 131064 triggers the warning above, 65541 truncates
callchains to 5 frames, and 8191 with a 9000-frame user stack produces
samples whose header.size is 16.  With the patch these writes fail with
-EINVAL, and 8181 with the same stack gives correctly sized samples.
The default value, 8181 with perf_event_max_contexts_per_stack at 1000,
and a BPF stack trace map with 8181-frame values work in both kernels.

Ian's BUILD_ID_OFFSET series [2] sizes more per-CPU buffers from the
same sysctl, so the lower limit applies to those as well.

[1] https://lore.kernel.org/all/20251126111921.GU4067720@noisy.programming.kicks-ass.net/
[2] https://lore.kernel.org/all/20261125005108.1020003-6-irogers@google.com/

 kernel/events/callchain.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..b952494e9680 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -22,7 +22,14 @@ struct callchain_cpus_entries {
 
 int sysctl_perf_event_max_stack __read_mostly = PERF_MAX_STACK_DEPTH;
 int sysctl_perf_event_max_contexts_per_stack __read_mostly = PERF_MAX_CONTEXTS_PER_STACK;
-static const int six_hundred_forty_kb = 640 * 1024;
+/*
+ * The size of a sample is limited by the u16 perf_event_header::size.  Allow
+ * at most as many frames as fit in a sample that holds only the callchain
+ * and PERF_MAX_CONTEXTS_PER_STACK context entries.
+ */
+static const int max_stack_limit =
+	(U16_MAX - sizeof(struct perf_event_header) - sizeof(u64)) /
+	sizeof(u64) - PERF_MAX_CONTEXTS_PER_STACK;
 
 static inline size_t perf_callchain_entry__sizeof(void)
 {
@@ -308,7 +315,7 @@ static const struct ctl_table callchain_sysctl_table[] = {
 		.mode		= 0644,
 		.proc_handler	= perf_event_max_stack_handler,
 		.extra1		= SYSCTL_ZERO,
-		.extra2		= (void *)&six_hundred_forty_kb,
+		.extra2		= (void *)&max_stack_limit,
 	},
 	{
 		.procname	= "perf_event_max_contexts_per_stack",

base-commit: 9ab83cacdf4ce4e00c2240dd2e748166f6132b89
-- 
2.43.0

