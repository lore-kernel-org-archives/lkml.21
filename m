Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618148;
	b=ttcwwpGehXqr5W6dWPZ9mbrfX8Li6PaE+GsTPrL6xWFJicqfj6wT0dYKxp76ARKeVHAV
	 roukLE0MrS5yvT5//HcF1rgRXeBofBWzX3xB0zWuUKHwjtNgCeknVPcCQrN4wG3OE4CFv
	 cheIZOdWWq/8VEg2rgNomE0jHdTjr555vFgr/QOl0d7t228fsA/Z/yPtLIFFA74u9bkeF
	 nelBaNP6CEnbXrkDCQYZw36M55WLrEMFAf4j86uEfV04PWvn9UKCNfzzE1YPd5pJ3j/Te
	 DjKLVp8E26Vg8/5hJz9c77lSeSQwDl61GKhmr2QlCvaV+N4ZISl1+XLjAlXCyySdCTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=0Ttx40to6sIUrvRkQ4crQQAFUZ+06z2k8SX4q39m4Rc=;
	b=Oy5qdyU0AvY7yvn5bz9cb8WC+ZMkBsDyfN67Dv8Bbtrbn8fdxtpSbDSoRMB+1soJYCV4
	 /JfPYkWuKCYEviZj/iX8FfqdLyRFVvug1fvUtOikTi2DnNNkaWEFyh5kNGGOpcVW/y4Yw
	 sCb9aWvMPcRQpF9osxjFmg7JXn8soOmE3rHmhMHYJf4c/iC42zEAk/M50OYtAXW6cbzjV
	 kZ+KVxOaZ3eui0i5vBJkw/dXT4WxlRE7sbY2Ka0ahzUPs87DCA5DkrFdi3b2cJExztPs2
	 Kr/EJFLskjgf9wOmKZ7xXg/X4IAw3PPj/sNdEBa/i23jgmd5eNPp8QUWVC1KWbU0uEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SwPIGHP7;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76367606A68C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76367606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SwPIGHP7
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so4905471eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:35:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618148; x=1797222948; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Ttx40to6sIUrvRkQ4crQQAFUZ+06z2k8SX4q39m4Rc=;
        b=SwPIGHP7R6t1oX0VqigzGUCW3/Pfvg4IvIQg9+zT2sCKh4+b7Ur2+cPflkT3/A/kx5
         88S/8rHVGVoJDqn6X8LyWPWLhc6ODve0hvg26MdNCC/QNMCcJaYb3gMAvvh9AvLL+K7l
         NQ1e687QAc1X7lnxL32HlgrTo3kz3hZ5Nxaic8YuHo1Y0qFF30VNBGDyRGVIfCAGaR4f
         WzjUDATsejnBXolVxQDkAtZkP1PvwBWNaITuCwsdAaAv83G2vuip7JtS0iMvRkd9jhXb
         Rh7t9bEZKmZubJ4PpTPaDI73v3ob47WL9yv7QpOwWT+k+Cuk1vAkgDM/9cjhVthNOsym
         vxQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618148; x=1797222948;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Ttx40to6sIUrvRkQ4crQQAFUZ+06z2k8SX4q39m4Rc=;
        b=kZ6AkNTDD8Sn+gdgDYPq6A7+67NmhYg0CvgdNod59pVi6qAS1uKbxkMART7vyPSPXV
         QWiajP2Kf5nb0Q2CI6AXkGyvBFde0/rFxIydqFfOg6HnpnHBaXI8dv0TMDRdEXARsc8k
         7pcjKJ3/Xrc+uasdDzYGG2UzqXhxpP8scZkgOWzsQLe+Jn0cb6kt9EfiZuqp36NRLU6m
         beZafRqrTMJduaoA9RLZc+rlds9fOuf2aRkd/wE+3BwP15pg/LA97QWscl7S2VK8SeHq
         cnwvUua5gd17Xc/GZHc1t1kljcRMZlEqdatzw2TtNRkQRhjJMGJAKdSHfK2D93Efqb8+
         XFYg==
X-Forwarded-Encrypted: i=1; AL+hErGJW8kqS6qgF5YZm01j8QiyaqDHwoL+wapH+d/X0abl2Li5ovXbXl3VZAd7JlPK6NgdY16Ch0xVzmLouis=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vH1A5UGdV9t7FovNFKsOGNkqeBO9HKVXC5F44FU5i1fhska+T
	i4bqtaNM6iBWQHknTzTMeweLYqbByPDf6X6PQp9jAwiHb0fKh9S8zUsWgs0n+0VEaqHuk7dB2T5
	8T0t9aCUrLA==
X-Received: from dlea3-n2.prod.google.com ([2002:a05:701b:4203:20b0:195:beb6:14cc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b159:10b0:138:30b1:4c00
 with SMTP id a92af1059eb24-1b5d705e185mr9059544c88.3.1796618147207; Sun, 06
 Dec 2026 20:35:47 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:22 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-5-irogers@google.com>
Subject: [PATCH v4 04/16] perf pmu: Probe supported sample_type flags
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() with probe_sample_types() to test which enum
perf_event_sample_format flags are supported by the PMU.

First test a common bulk sample_type mask with a single
perf_event_open() call to avoid per-bit syscall overhead when all
standard sample flags are supported, and then probe any remaining
PERF_SAMPLE_* bits individually (configuring required companion fields
such as branch_sample_type, sample_regs_user, sample_regs_intr, and
sample_stack_user). Populate probed.sample_types as well as convenience
booleans for branch stack, callchain, data_src, and weight sampling.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 160 ++++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/pmu.h |  13 ++++
 2 files changed, 173 insertions(+)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index ca7443fd301a..869a76029dc3 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -3233,6 +3233,162 @@ static bool try_open_attr_variants(struct perf_event_attr *attr,
 	return false;
 }
 
+static void init_sample_type_attr(struct perf_event_attr *attr,
+				  const struct perf_event_attr *base_attr,
+				  u64 sample_type, u64 user_reg_bit,
+				  u64 intr_reg_bit)
+{
+	*attr = *base_attr;
+	attr->disabled = 1;
+	attr->sample_period = base_attr->sample_period ?: 10000;
+	attr->sample_type = sample_type;
+	if (sample_type & PERF_SAMPLE_BRANCH_STACK) {
+		attr->branch_sample_type = PERF_SAMPLE_BRANCH_ANY |
+			(attr->exclude_kernel ? PERF_SAMPLE_BRANCH_USER : 0);
+	}
+	if (sample_type & PERF_SAMPLE_CALLCHAIN)
+		attr->exclude_callchain_kernel = attr->exclude_kernel;
+	if (sample_type & PERF_SAMPLE_REGS_USER)
+		attr->sample_regs_user = user_reg_bit;
+	if (sample_type & PERF_SAMPLE_REGS_INTR)
+		attr->sample_regs_intr = intr_reg_bit;
+	if (sample_type & PERF_SAMPLE_STACK_USER)
+		attr->sample_stack_user = 64;
+	if (sample_type & PERF_SAMPLE_READ)
+		attr->inherit = 0;
+}
+
+static void probe_sample_mask_bisect(struct perf_pmu *pmu,
+				     const struct perf_event_attr *base_attr,
+				     pid_t pid, int cpu, unsigned long flags,
+				     u64 mask, u64 user_reg_bit, u64 intr_reg_bit)
+{
+	struct perf_event_attr attr;
+	u64 lo = 0, hi = 0;
+	int fd, nbits = 0, half;
+
+	if (!mask)
+		return;
+
+	init_sample_type_attr(&attr, base_attr, mask, user_reg_bit, intr_reg_bit);
+
+	fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+	if (fd >= 0) {
+		close(fd);
+		pmu->probed.sample_types |= mask;
+		return;
+	}
+
+	if ((mask & (mask - 1)) == 0) {
+		if (mask != PERF_SAMPLE_IP) {
+			attr.sample_type = PERF_SAMPLE_IP | mask;
+			fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+			if (fd >= 0) {
+				close(fd);
+				pmu->probed.sample_types |= mask;
+			}
+		}
+		return;
+	}
+
+	for (u64 tmp = mask; tmp; tmp &= tmp - 1)
+		nbits++;
+	half = nbits / 2;
+	for (u64 tmp = mask; tmp; tmp &= tmp - 1) {
+		u64 bit = tmp & (~tmp + 1);
+
+		if (half-- > 0)
+			lo |= bit;
+		else
+			hi |= bit;
+	}
+	probe_sample_mask_bisect(pmu, base_attr, pid, cpu, flags, lo,
+				 user_reg_bit, intr_reg_bit);
+	probe_sample_mask_bisect(pmu, base_attr, pid, cpu, flags, hi,
+				 user_reg_bit, intr_reg_bit);
+}
+
+/*
+ * Probe which enum perf_event_sample_format flags are supported by @pmu,
+ * testing common and gated bulk masks first (bisecting on partial failure to
+ * avoid excessive per-bit open/close cycles on kprobe/uprobe PMUs) before
+ * probing any remaining flags individually.
+ */
+static void probe_sample_types(struct perf_pmu *pmu,
+			       const struct perf_event_attr *base_attr,
+			       pid_t pid, int cpu, unsigned long flags)
+{
+	int dummy_abi = -1;
+	u64 user_regs = perf_user_reg_mask(EM_HOST, &dummy_abi);
+	u64 intr_regs = perf_intr_reg_mask(EM_HOST, &dummy_abi);
+	u64 user_reg_bit = user_regs ? (user_regs & (~user_regs + 1)) : 1ULL;
+	u64 intr_reg_bit = intr_regs ? (intr_regs & (~intr_regs + 1)) : 1ULL;
+	u64 core_bulk_mask = PERF_SAMPLE_IP | PERF_SAMPLE_TID | PERF_SAMPLE_TIME |
+			     PERF_SAMPLE_ADDR | PERF_SAMPLE_READ | PERF_SAMPLE_CALLCHAIN |
+			     PERF_SAMPLE_ID | PERF_SAMPLE_CPU | PERF_SAMPLE_PERIOD |
+			     PERF_SAMPLE_STREAM_ID | PERF_SAMPLE_IDENTIFIER |
+			     PERF_SAMPLE_TRANSACTION | PERF_SAMPLE_DATA_PAGE_SIZE |
+			     PERF_SAMPLE_CODE_PAGE_SIZE;
+	u64 gated_bulk_mask = PERF_SAMPLE_RAW | PERF_SAMPLE_REGS_USER |
+			      PERF_SAMPLE_STACK_USER | PERF_SAMPLE_REGS_INTR |
+			      PERF_SAMPLE_CGROUP;
+	/*
+	 * PERF_SAMPLE_AUX requires an AUX leader with non-zero aux_sample_size
+	 * and is probed separately; PERF_SAMPLE_DATA_SRC and WEIGHT* are
+	 * silently accepted with placeholder values by the kernel core on PMUs
+	 * without hardware memory profiling support.
+	 */
+	u64 skip_mask = PERF_SAMPLE_AUX;
+
+	if (perf_pmu__has_mem_events(pmu))
+		core_bulk_mask |= PERF_SAMPLE_WEIGHT | PERF_SAMPLE_DATA_SRC;
+	else
+		skip_mask |= PERF_SAMPLE_DATA_SRC | PERF_SAMPLE_WEIGHT |
+			     PERF_SAMPLE_WEIGHT_STRUCT;
+
+	probe_sample_mask_bisect(pmu, base_attr, pid, cpu, flags,
+				 core_bulk_mask, user_reg_bit, intr_reg_bit);
+	probe_sample_mask_bisect(pmu, base_attr, pid, cpu, flags,
+				 gated_bulk_mask, user_reg_bit, intr_reg_bit);
+	skip_mask |= core_bulk_mask | gated_bulk_mask;
+
+	for (unsigned int shift = 0; (1ULL << shift) < PERF_SAMPLE_MAX; shift++) {
+		u64 bit = 1ULL << shift;
+		struct perf_event_attr attr;
+		int fd;
+
+		if ((pmu->probed.sample_types | skip_mask) & bit)
+			continue;
+
+		init_sample_type_attr(&attr, base_attr, bit, user_reg_bit, intr_reg_bit);
+
+		fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+		if (fd < 0 && bit == PERF_SAMPLE_BRANCH_STACK && attr.exclude_kernel) {
+			struct perf_event_attr no_user_attr = attr;
+
+			no_user_attr.branch_sample_type = PERF_SAMPLE_BRANCH_ANY;
+			fd = sys_perf_event_open(&no_user_attr, pid, cpu, -1, flags);
+		}
+		if (fd < 0 && bit != PERF_SAMPLE_IP) {
+			attr.sample_type = PERF_SAMPLE_IP | bit;
+			fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+			if (fd < 0 && bit == PERF_SAMPLE_BRANCH_STACK && attr.exclude_kernel) {
+				attr.branch_sample_type = PERF_SAMPLE_BRANCH_ANY;
+				fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+			}
+		}
+		if (fd >= 0) {
+			close(fd);
+			pmu->probed.sample_types |= bit;
+		}
+	}
+
+	pmu->probed.can_branch_stack = !!(pmu->probed.sample_types & PERF_SAMPLE_BRANCH_STACK);
+	pmu->probed.can_callchain = !!(pmu->probed.sample_types & PERF_SAMPLE_CALLCHAIN);
+	pmu->probed.can_data_src = !!(pmu->probed.sample_types & PERF_SAMPLE_DATA_SRC);
+	pmu->probed.can_weight = !!(pmu->probed.sample_types & PERF_SAMPLE_WEIGHT);
+}
+
 static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 {
 	struct probe_candidates cands = { .nr = 0 };
@@ -3486,6 +3642,10 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 		pmu->probed.can_sample = true;
 	}
 
+	/* 2. All enum perf_event_sample_format types */
+	if (pmu->probed.can_sample)
+		probe_sample_types(pmu, &base_attr, pid, cpu, flags);
+
 	if (keepalive_fd >= 0)
 		close(keepalive_fd);
 	pmu->probed.checked = true;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index b12629a31f7a..601160ea3e32 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -226,10 +226,23 @@ struct perf_pmu {
 		bool can_count;
 		/** @probed.can_sample: Supports interrupt-based sampling (sample_period > 0). */
 		bool can_sample;
+		/** @probed.can_branch_stack: Supports PERF_SAMPLE_BRANCH_STACK. */
+		bool can_branch_stack;
+		/** @probed.can_callchain: Supports PERF_SAMPLE_CALLCHAIN. */
+		bool can_callchain;
+		/** @probed.can_data_src: Supports PERF_SAMPLE_DATA_SRC. */
+		bool can_data_src;
+		/** @probed.can_weight: Supports PERF_SAMPLE_WEIGHT. */
+		bool can_weight;
 		/** @probed.probe_event: Name of the event used to probe the PMU. */
 		char *probe_event;
 		/** @probed.open_err: errno if open_supported is false. */
 		int open_err;
+		/**
+		 * @probed.sample_types: Bitmask of supported
+		 * enum perf_event_sample_format flags.
+		 */
+		u64 sample_types;
 	} probed;
 };
 
-- 
2.56.1.915.g69d5ec7298-goog

