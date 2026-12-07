Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618154;
	b=MVxogHb217SQKyIwTlm3XAsIq2wxsuqhNd6LDhUYk/pz7cqmzTv+4Q/As6XNV4ItT37j
	 fpqqbXTSZP3Evym9qltKx6qL4S9q8mtv1NHUmDm9XtK7EpsdPXGGx+Nw1zX26NKQcb8xw
	 TIvtEwXgKgHsx3kvvADVyUif9IOcwMBlSf8wjtX6ASRj1ceVLH+wKd9p0TnJ4gpo51tTK
	 y+yyR2fT8VHz+HRav8U4KbsjAPAN16JlrhD84dJyDeFQjiSToXkRhOHhXyrSEXnwCmY+Q
	 XmFC2Bc3cU3UYAiK5O5orb2Qdw/1v0EU//2ZZiqZ/65B16I0A1c5ZrkwVlvRveaEM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=p1vO8FPaaA1JatdTABbK74MeTrFpwz2ktVv/goyTbSo=;
	b=5qTrtp7xj08cYhXBVQ/bhyHUqOyeYSM/YtB3S+rWNZsuQwWid1MdYzqC3YJcCTak3SWR
	 0rMZcqzjhAxtg3fgUuJdiEZYMIuVYM4MseNiXtp/g8lAljbkhqIOji+iJdKQGuSocp1Pk
	 YXbgLfdb9IIH98QpOjiNqC/bMDByyq3awgQmsTCRmXu5ZCHQQQxX1qnOtqq0ty4/g+g2N
	 8jEml4HD+AOleqWakJ6xllJp8VIYtTayYcqrUZJDL58JfZJqTF290QHRt9LZufQPJva8f
	 hQUkza+mo8Kmt0teLi9U0JbLGxO69vkaErFpsCqQYsw20YO+O40NzXe5f2jVKvk79qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WbkIwH2c;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72336606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72336606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WbkIwH2c
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-83edc5c5ae9so3780679a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618152; x=1797222952; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1vO8FPaaA1JatdTABbK74MeTrFpwz2ktVv/goyTbSo=;
        b=WbkIwH2cVzLTx4TI06Iwn62jvkYvs0F9zhZfYfG7X9spoSbAkgcM4D4/wPxCfgRO2k
         nxuo9/k4wi8cuYCc5lgbMwlgvKlL4/vSDMf9OGQGV81vx0GHG+9uSyNgUduXJu7cUK8s
         TFmxn1UEmj72Xr274lo8/H59Ry1AV0tcLNE5wHVCZh5sbDZ3ED4haaEKwMA1gocYLVnj
         fD/5b3g2j3xv6fb+HGLg1Nc/Aa99apnYah08ovraFCNfYim4qtzq1qHG9uF9FJuZip2W
         +qFTOxdLh7vbqNOIx2QPA+jwrNAzBXVjovOcZoNCLcA0HCbiqE7iZ+b61IkRnczvFLnp
         eYzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618152; x=1797222952;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p1vO8FPaaA1JatdTABbK74MeTrFpwz2ktVv/goyTbSo=;
        b=WXyazJ50X21Su+Rnur/tznj5psACc57RZ9TDNDj57mgCA0aF0E7+SV7+5O2SMbs2IR
         xs4jfBCpUxwv3f7B8YoA+a9ihGwGO3KYU4rkJF+ro1gLFJkTFOlLbenIMbT2DfASlTZE
         SLNI6S8oW4xthb5dyLsi1EB2KlUWaZMIwCbci4IZgK5DUm5mfhp/fgPzoIjpsRSf3XJ9
         QBBx2p1rMJ3lQDG4R+djANf9pv91Yw5Lx4LuROEgV7ZVs16p9wXadEGC3YK/PW0X6XYo
         sp/OXR7FxE47bwNPw4d/g5it1IUcTwJCFbkuSM+8j5xfWUfJQBqnZj8oCtMpIFdOPZoe
         rtDw==
X-Forwarded-Encrypted: i=1; AL+hErHyqZ9xd19wcPqln0FDfZWBny2C287VwWYdajQQKbNFY9cueGygZLqFiKWAeU00jkqmFvzV/lPkVg+i+VE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9xM9SzIRMV2XkyoYAQNDK6zIvJmO0Wr5zpIO+FG4kDjBDYSl0
	ON7sKmm+z8nM1fsGE4XgJ0ZaBIpam+bT+OM86ho8STpQYustvkeiUjQ11OZMZOMd/Vg4Bz3EN8s
	U/2TJ03q0ng==
X-Received: from iohk17-n1.prod.google.com ([2002:a05:6602:a611:10b0:9c4:c2b7:385f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:f05:b0:572:ab7c:3920
 with SMTP id 5614622812f47-57f207135b6mr7952658b6e.27.1796618152179; Sun, 06
 Dec 2026 20:35:52 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:23 -0800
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
Message-ID: <20261207043534.1163844-6-irogers@google.com>
Subject: [PATCH v4 05/16] perf pmu: Probe precise_ip levels
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() to probe supported precise_ip levels (1..3) and
populate probed.precise_mask and probed.max_precise.

Some PMUs that do not implement hardware precise sampling (such as
software, breakpoint, or AUX trace PMUs) silently ignore attr.precise_ip
even on non-sampling events (sample_period == 0), whereas PMUs that
genuinely validate precise_ip reject precise_ip > 0 on counting events.
Check for this before probing levels 1..3 (and clear precise_ip on
sampling-only PMUs such as AMD ibs_op that accept all levels 1..3 when
opened directly, since they cannot be checked with a counting event) so
non-precise PMUs are not misreported as supporting precise_ip, while
still detecting higher precision levels when core events are forwarded
to hardware sampling units (such as AMD IBS).

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 84 +++++++++++++++++++++++++++++++++++++++++++
 tools/perf/util/pmu.h |  4 +++
 2 files changed, 88 insertions(+)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 869a76029dc3..215a65223bdb 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -3308,6 +3308,24 @@ static void probe_sample_mask_bisect(struct perf_pmu *pmu,
 				 user_reg_bit, intr_reg_bit);
 }
 
+/*
+ * On AMD CPUs, precise core PMU events (precise_ip > 0) are forwarded by the
+ * kernel to ibs_op (see forward_event_to_ibs() in arch/x86/events/amd/ibs.c).
+ * When ibs_op lacks hardware privilege filtering (IBS_CAPS_BIT63_FILTER),
+ * perf_ibs_init() rejects exclude_kernel unless config2 bit 0
+ * (IBS_SW_FILTER_MASK, exposed via ibs_op's "swfilt" format) is set.
+ */
+static bool pmu_needs_amd_ibs_swfilt(const struct perf_pmu *pmu)
+{
+	struct perf_pmu *ibs_op;
+
+	if (!pmu->is_core || !pmu->pmus || !x86__is_amd_cpu())
+		return false;
+
+	ibs_op = perf_pmus__find(pmu->pmus, "ibs_op");
+	return ibs_op && perf_pmu__has_format(ibs_op, "swfilt");
+}
+
 /*
  * Probe which enum perf_event_sample_format flags are supported by @pmu,
  * testing common and gated bulk masks first (bisecting on partial failure to
@@ -3646,6 +3664,72 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 	if (pmu->probed.can_sample)
 		probe_sample_types(pmu, &base_attr, pid, cpu, flags);
 
+	/*
+	 * 3. Precise sampling support (:p, :pp, :ppp).
+	 * PMUs that do not validate attr.precise_ip (such as software,
+	 * breakpoint, or intel_pt) silently accept precise_ip > 0 even when
+	 * sample_period == 0. A PMU that genuinely implements precise_ip
+	 * rejects precise_ip > 0 on non-sampling events. Sampling-only PMUs
+	 * (such as AMD ibs_op, where perf_ibs_init() does not inspect
+	 * attr.precise_ip on direct opens) cannot be checked with a counting
+	 * event and are filtered by the heuristic below.
+	 * Note: On AMD, core events like cycles:P are forwarded to IBS and
+	 * support higher precision than advertised in sysfs caps/max_precise.
+	 */
+	if (pmu->probed.can_sample && !pmu->auxtrace) {
+		bool ignores_precise_ip = false;
+
+		if (pmu->probed.can_count) {
+			struct perf_event_attr c_attr = base_attr;
+			int fd;
+
+			c_attr.sample_period = 0;
+			c_attr.freq = 0;
+			c_attr.sample_type = 0;
+			c_attr.precise_ip = 1;
+			fd = sys_perf_event_open(&c_attr, pid, cpu, -1, flags);
+			if (fd >= 0) {
+				close(fd);
+				ignores_precise_ip = true;
+			}
+		}
+
+		if (!ignores_precise_ip) {
+			bool try_ibs_swfilt = pmu_needs_amd_ibs_swfilt(pmu);
+
+			for (int level = 1; level <= 3; level++) {
+				struct perf_event_attr p_attr = base_attr;
+				int fd;
+
+				p_attr.sample_period = 10000;
+				p_attr.sample_type = PERF_SAMPLE_IP;
+				p_attr.precise_ip = level;
+				fd = sys_perf_event_open(&p_attr, pid, cpu, -1, flags);
+				if (fd < 0 && try_ibs_swfilt &&
+				    p_attr.exclude_kernel && p_attr.config2 == 0) {
+					/* IBS_SW_FILTER_MASK (ibs_op swfilt format, config2:0) */
+					p_attr.config2 = 1;
+					fd = sys_perf_event_open(&p_attr, pid, cpu, -1, flags);
+				}
+				if (fd >= 0) {
+					close(fd);
+					pmu->probed.precise_mask |= (1u << level);
+					pmu->probed.max_precise = level;
+				}
+			}
+			/*
+			 * Sampling-only PMUs, like AMD ibs_op, can't be checked
+			 * with a counting event. If every level, including 3
+			 * that few PMUs support, opened then assume precise_ip
+			 * is ignored.
+			 */
+			if (!pmu->probed.can_count && pmu->probed.precise_mask == 0xe) {
+				pmu->probed.precise_mask = 0;
+				pmu->probed.max_precise = 0;
+			}
+		}
+	}
+
 	if (keepalive_fd >= 0)
 		close(keepalive_fd);
 	pmu->probed.checked = true;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 601160ea3e32..e877c3d5adcb 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -238,6 +238,10 @@ struct perf_pmu {
 		char *probe_event;
 		/** @probed.open_err: errno if open_supported is false. */
 		int open_err;
+		/** @probed.max_precise: Maximum precise_ip level (0..3) supported. */
+		int max_precise;
+		/** @probed.precise_mask: Bitmask of supported precise_ip levels (1..3). */
+		unsigned int precise_mask;
 		/**
 		 * @probed.sample_types: Bitmask of supported
 		 * enum perf_event_sample_format flags.
-- 
2.56.1.915.g69d5ec7298-goog

