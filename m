Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618173;
	b=b7GYkzXD9vJyu9rFhybdzwWYCsqeJIS/00yMBO/X4VUvO8aTopClVIoM4mWOSra3uQAO
	 z0wAznZg1xHYIKBkxGbVc8PCA337rs+NYAVhjVTQHU1ugzPLa9I3UfzH8DcDzg6fttC05
	 46Fnog6IYa0a13lx/ynMa2hl+5xOtzGtejjEGKq3QtbGOYsXXwix8Wv3R02xqvzFu4dFW
	 4h9xvbyJfYiMFFPOHA77VneKmayApBwBW63eAaa77sttVBp28xezQysSfII9MPAyAaGZa
	 +1GDSeukhIaCb3HwmM2tsBfJPRe1leM92zDZVPANWwHvz5DAxgHYTk6xdOuZ6Rqc7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4VWyWt4Ari7DS8uCzWbQJ7bz88Gjvh8D53wBE0spr9w=;
	b=eIXd6uzeOKHTIaqzRbtyrmwZEd7M9v5kIedrwPR4DCY7n+4vo7TkiUXcUhqBSSvOIXTX
	 3y8KE1Lb4VNoqjDwZwg4UV/ccMPDG3nP2QZDyi+SJEt3xt5AYUdCEbGPOE+q8g/mGgQFy
	 SKJO1hY+hyFJOW4aUXgF5Y9+rcKvTLm3bSAtu5aRyFdKs5m1bMM1nVmUDac4pyheGskyy
	 9VKyJX3dU7vnEEo0W4EwojjlEZxLqe9XEMHuAaEtxZ5b8+kglGpMUfWDenG528+RV2hf/
	 YCs23bJ1EMxjcGQXFvtbbKcjK/+Y9m6+Rh1N3EQkVI+C+3lZ7o3cUPATXFiJuYLFAug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1YIYocq;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540A8606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540A8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1YIYocq
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-448d51840c4so1602871fac.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618172; x=1797222972; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VWyWt4Ari7DS8uCzWbQJ7bz88Gjvh8D53wBE0spr9w=;
        b=F1YIYocqgmpNiqAF5xpVyMJ2Tvf3exB01Hp2eKgXcVWCfEBxhWkYC1TYfLGybmU8+K
         4IsibT5wSA9uvNeexei+8NLpZbI1jVcthrk2uejcpoyAG7Nd0JrDiUQwBqdS7nHHwWZn
         OU6vuE0u5F7I725xj1kffweWFioj/XLXNDsf31yWt3EXEECAqyzTcVEOnv0ke+0Dlqs1
         +5fAEugTGaJAlv+HsV9GgXIC7ioH/k42RpAsA8O3RNzK9RLjKJbbTVGacgr6rD6MJBGX
         ++otdc045dlIWjXiyDRMNoIv12zI6IxiS4wC0cE4J96ekdepKXlNrLxP1GeUi6RbzCMo
         kaGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618172; x=1797222972;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VWyWt4Ari7DS8uCzWbQJ7bz88Gjvh8D53wBE0spr9w=;
        b=i97KlPw13o6MYHkfwC9aLh5avROi3WBDa+eOTgRUZ6BzmgpjjhlgtfBm7t6HMx09cJ
         MqUSSOG1N+ndwjKkJzExTLiR+fZLKk6z0YsxNrmzH4fnqlblVWf9KYw5RxcLBLqtPlqj
         eah1vxliLsFOry1n4FLbWhjuE6QwhLInV9kSVknIfS5dgQpSOS/R9l79jkZ+ptkaFB67
         uipteGfyZohUsSjC1ONCGmTbingMoMYOtEE1hlj4JFs5IilqKzkebDYq/u6cVho6XhQj
         zUzDNBWi1RzfDJFF2pniSw+0mxvlXe8agS53UaODOQ3HlfAYNIyNyrE+nULgYLPLiuTo
         v57Q==
X-Forwarded-Encrypted: i=1; AL+hErGZObjKNfv7MyR5rwZHRFW/9kokpmX4dpIMCmYxvrMqrSTOv8dCq3yRWzly3TikUdRfmtGXXnwe2stzHfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLUTPMEZah+IWC4uCRhO+3/qi0ua0Kxwzcx+BWvJiAfVdPVrWn
	HNuYhYsYJRYqLUsAQsECInRWmhKGoE3WCxcqDKlq0h03IO3XQARP66NJa6T2enF4HeY42JGddod
	Tr0jiFeHG6g==
X-Received: from oabqg23.prod.google.com ([2002:a05:6870:de17:b0:49e:165f:f6bf])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:b93:b0:4ad:91bf:17ce
 with SMTP id 586e51a60fabf-4e3d7bc48dbmr7234560fac.48.1796618171927; Sun, 06
 Dec 2026 20:36:11 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:28 -0800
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
Message-ID: <20261207043534.1163844-11-irogers@google.com>
Subject: [PATCH v4 10/16] perf pmu: Probe interrupt registers that require
 precise sampling
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Some interrupt registers can only be sampled with precise sampling, for
example on x86 the XMM registers are captured in PEBS records and
x86_pmu_hw_config() rejects them in sample_regs_intr without precise_ip.
The interrupt register probe tried precise sampling as a fallback, or
for the legacy extended registers unconditionally, so the probed mask
didn't show which registers require it.

Add probe_regs_open() that opens without precise sampling first and
records when only the precise open succeeds, and record the interrupt
registers and SIMD register classes that require precise sampling in
intr_regs_precise_mask, intr_simd_precise_mask and
intr_pred_precise_mask.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/pmu.c | 122 ++++++++++++++++++++++++++----------------
 tools/perf/util/pmu.h |  16 ++++++
 2 files changed, 93 insertions(+), 45 deletions(-)

diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index afeb8e21f41d..30fd8d5ba475 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -3706,10 +3706,38 @@ static void init_simd_reg_attr(struct perf_event_attr *attr,
 	}
 }
 
+/*
+ * Open @attr, if that fails and @try_precise then retry with precise sampling,
+ * setting @needs_precise when only the precise open succeeds. Returns whether
+ * either open succeeded.
+ */
+static bool probe_regs_open(const struct perf_event_attr *attr, pid_t pid,
+			    int cpu, unsigned long flags, bool try_precise,
+			    bool *needs_precise)
+{
+	struct perf_event_attr a = *attr;
+	int fd = sys_perf_event_open(&a, pid, cpu, -1, flags);
+
+	*needs_precise = false;
+	if (fd < 0 && errno != E2BIG && try_precise && !a.precise_ip) {
+		a = *attr;
+		a.precise_ip = 1;
+		fd = sys_perf_event_open(&a, pid, cpu, -1, flags);
+		*needs_precise = fd >= 0;
+	}
+	if (fd < 0)
+		return false;
+	close(fd);
+	return true;
+}
+
 /*
  * Probe supported general-purpose, extended GPR, and SIMD vector/predicate
  * register sampling masks for either PERF_SAMPLE_REGS_USER (!@intr) or
- * PERF_SAMPLE_REGS_INTR (@intr).
+ * PERF_SAMPLE_REGS_INTR (@intr). For interrupt registers, the registers and
+ * register classes that can only be sampled with precise sampling are
+ * recorded in @out_precise_mask, @out_simd_precise_mask and
+ * @out_pred_precise_mask, which may be NULL for user registers.
  */
 static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 			       const struct perf_event_attr *base_attr,
@@ -3717,8 +3745,13 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 			       int max_precise, bool intr,
 			       u64 *out_mask, int *out_abi,
 			       u64 *out_simd_mask, u64 *out_pred_mask,
-			       u8 out_simd_nr_regs[64], u8 out_pred_nr_regs[64])
+			       u8 out_simd_nr_regs[64], u8 out_pred_nr_regs[64],
+			       u64 *out_precise_mask, u64 *out_simd_precise_mask,
+			       u64 *out_pred_precise_mask)
 {
+	bool try_precise = intr && max_precise > 0;
+	u64 precise_mask = 0, simd_precise_mask = 0, pred_precise_mask = 0;
+	bool needs_precise;
 	int dummy_abi = -1;
 	u64 gpr_mask = intr ? perf_intr_reg_mask(EM_HOST, &dummy_abi) :
 			      perf_user_reg_mask(EM_HOST, &dummy_abi);
@@ -3789,15 +3822,11 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 			else
 				e_attr.sample_regs_user = ext_gpr_mask;
 
-			fd = sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
-			if (fd < 0 && errno != E2BIG && intr && max_precise > 0) {
-				e_attr.size = sizeof(e_attr);
-				e_attr.precise_ip = 1;
-				fd = sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
-			}
-			if (fd >= 0) {
-				close(fd);
+			if (probe_regs_open(&e_attr, pid, cpu, flags, try_precise,
+					    &needs_precise)) {
 				mask |= ext_gpr_mask;
+				if (needs_precise)
+					precise_mask |= ext_gpr_mask;
 				abi |= PERF_SAMPLE_REGS_ABI_SIMD;
 				ext_batch_ok = true;
 			}
@@ -3806,24 +3835,16 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 				for (int b = 0; b < 64; b++) {
 					if (!(ext_gpr_mask & BIT_ULL(b)))
 						continue;
-					e_attr.size = sizeof(e_attr);
-					e_attr.precise_ip = base_attr->precise_ip;
 					if (intr)
 						e_attr.sample_regs_intr = BIT_ULL(b);
 					else
 						e_attr.sample_regs_user = BIT_ULL(b);
-					fd = sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
-					if (fd < 0 && errno != E2BIG && intr && max_precise > 0) {
-						e_attr.size = sizeof(e_attr);
-						e_attr.precise_ip = 1;
-						fd = sys_perf_event_open(&e_attr, pid, cpu, -1,
-									 flags);
-					}
-					if (fd >= 0) {
-						close(fd);
-						mask |= BIT_ULL(b);
-						abi |= PERF_SAMPLE_REGS_ABI_SIMD;
-					}
+					if (!probe_regs_open(&e_attr, pid, cpu, flags,
+							     try_precise, &needs_precise))
+						continue;
+					mask |= BIT_ULL(b);
+					precise_mask |= needs_precise ? BIT_ULL(b) : 0;
+					abi |= PERF_SAMPLE_REGS_ABI_SIMD;
 				}
 			}
 		}
@@ -3832,7 +3853,7 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 	for (int is_pred = 0; is_pred <= 1; is_pred++) {
 		bool pred = is_pred != 0;
 		u64 class_mask = perf_simd_reg_class_probe_candidates(EM_HOST, pred);
-		u64 supported_classes = 0;
+		u64 supported_classes = 0, precise_classes = 0;
 
 		for (int reg_c = 0; reg_c < 64; reg_c++) {
 			u16 qwords = 0;
@@ -3851,29 +3872,28 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 
 				init_simd_reg_attr(&s_attr, base_attr, intr, pred,
 						   bitmaps[b_idx], qwords);
-				fd = sys_perf_event_open(&s_attr, pid, cpu, -1, flags);
-				if (fd < 0 && errno != E2BIG && intr && max_precise > 0) {
-					s_attr.size = sizeof(s_attr);
-					s_attr.precise_ip = 1;
-					fd = sys_perf_event_open(&s_attr, pid, cpu, -1, flags);
-				}
-				if (fd >= 0) {
-					close(fd);
+				if (probe_regs_open(&s_attr, pid, cpu, flags, try_precise,
+						    &needs_precise)) {
 					supported_classes |= BIT_ULL(reg_c);
 					if (pred)
 						out_pred_nr_regs[reg_c] = fls64(bitmaps[b_idx]);
 					else
 						out_simd_nr_regs[reg_c] = fls64(bitmaps[b_idx]);
+					if (needs_precise)
+						precise_classes |= BIT_ULL(reg_c);
 					abi |= PERF_SAMPLE_REGS_ABI_SIMD;
 					break;
 				}
 			}
 		}
 
-		if (pred)
+		if (pred) {
 			*out_pred_mask = supported_classes;
-		else
+			pred_precise_mask = precise_classes;
+		} else {
 			*out_simd_mask = supported_classes;
+			simd_precise_mask = precise_classes;
+		}
 	}
 
 	if (!(abi & PERF_SAMPLE_REGS_ABI_SIMD)) {
@@ -3886,8 +3906,6 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 		x_attr.disabled = 1;
 		x_attr.sample_period = base_attr->sample_period ?: 10000;
 		x_attr.sample_type = sample_type;
-		if (intr && max_precise > 0)
-			x_attr.precise_ip = 1;
 
 		if (ext_mask) {
 			if (intr)
@@ -3895,10 +3913,11 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 			else
 				x_attr.sample_regs_user = ext_mask;
 
-			fd = sys_perf_event_open(&x_attr, pid, cpu, -1, flags);
-			if (fd >= 0) {
-				close(fd);
+			if (probe_regs_open(&x_attr, pid, cpu, flags, try_precise,
+					    &needs_precise)) {
 				mask |= ext_mask;
+				if (needs_precise)
+					precise_mask |= ext_mask;
 				batch_ok = true;
 			}
 		}
@@ -3911,10 +3930,11 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 					x_attr.sample_regs_intr = BIT_ULL(b);
 				else
 					x_attr.sample_regs_user = BIT_ULL(b);
-				fd = sys_perf_event_open(&x_attr, pid, cpu, -1, flags);
-				if (fd >= 0) {
-					close(fd);
+				if (probe_regs_open(&x_attr, pid, cpu, flags, try_precise,
+						    &needs_precise)) {
 					mask |= BIT_ULL(b);
+					if (needs_precise)
+						precise_mask |= BIT_ULL(b);
 				}
 			}
 		}
@@ -3922,6 +3942,12 @@ static void probe_pmu_regs_one(const struct perf_pmu *pmu,
 
 	*out_mask = mask;
 	*out_abi = abi;
+	if (out_precise_mask)
+		*out_precise_mask = precise_mask;
+	if (out_simd_precise_mask)
+		*out_simd_precise_mask = simd_precise_mask;
+	if (out_pred_precise_mask)
+		*out_pred_precise_mask = pred_precise_mask;
 }
 
 /*
@@ -4345,7 +4371,10 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 				   &pmu->probed.user_simd_mask,
 				   &pmu->probed.user_pred_mask,
 				   pmu->probed.user_simd_nr_regs,
-				   pmu->probed.user_pred_nr_regs);
+				   pmu->probed.user_pred_nr_regs,
+				   /*out_precise_mask=*/NULL,
+				   /*out_simd_precise_mask=*/NULL,
+				   /*out_pred_precise_mask=*/NULL);
 	}
 	if (pmu->probed.sample_types & PERF_SAMPLE_REGS_INTR) {
 		probe_pmu_regs_one(pmu, &base_attr, pid, cpu, flags,
@@ -4355,7 +4384,10 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 				   &pmu->probed.intr_simd_mask,
 				   &pmu->probed.intr_pred_mask,
 				   pmu->probed.intr_simd_nr_regs,
-				   pmu->probed.intr_pred_nr_regs);
+				   pmu->probed.intr_pred_nr_regs,
+				   &pmu->probed.intr_regs_precise_mask,
+				   &pmu->probed.intr_simd_precise_mask,
+				   &pmu->probed.intr_pred_precise_mask);
 	}
 
 	/* 4. Privilege / exclusion modifiers */
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 8cd110375200..5d9ad885fa87 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -333,6 +333,22 @@ struct perf_pmu {
 		 * register classes.
 		 */
 		u64 intr_pred_mask;
+		/**
+		 * @probed.intr_regs_precise_mask: Subset of intr_regs_mask that
+		 * can only be sampled with precise sampling, such as x86 XMM
+		 * registers that are captured by PEBS.
+		 */
+		u64 intr_regs_precise_mask;
+		/**
+		 * @probed.intr_simd_precise_mask: Subset of intr_simd_mask that
+		 * can only be sampled with precise sampling.
+		 */
+		u64 intr_simd_precise_mask;
+		/**
+		 * @probed.intr_pred_precise_mask: Subset of intr_pred_mask that
+		 * can only be sampled with precise sampling.
+		 */
+		u64 intr_pred_precise_mask;
 		/**
 		 * @probed.user_simd_nr_regs: Number of registers supported for
 		 * each class bit set in user_simd_mask.
-- 
2.56.1.915.g69d5ec7298-goog

