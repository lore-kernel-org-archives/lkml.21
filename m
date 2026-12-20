Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795466;
	b=HmaX9VP39bAAVJF7hohs8QauFbFbJ2sYMhJteok5Vjt0YMnS2Q6XLVaQP9mLeILk99Ga
	 zzy7VRWKBxL7lxZIzwW1W8Igm6uewDeY8LhayDPLPMmEps/PZOenFUzegBPKy/vU5tzBj
	 WoxSHHXTI8jlBtU/dMxbZhJlRI1a/GWpvQs0UCLCKhswfIsaaw2XBkeKzBoTcQ/XXMVYY
	 0c+GJyIYih5Ox1+FN+VZZC0v+nXSuTGlghxq+kvrNHQciDnl/YHTJKRza/zfttkRWXeNv
	 uKscTFpSP6yFynZXrjodn/psWQBL8APr6Lvbt/aB7gAebDaFxndul7LahDJ6+pAecLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
	b=O/5oNzfdXb0XDQvhnfxWRnzswd/25v2/VlaZ1c/T10R8vMm/GkNFhRFATORS5/KmIRar
	 CbySI4BhHlcsaTYKRQJaUV4X4j/t5aNub6ch5beFuxF4qnlXqgaJKangV5oAm7mxExLvO
	 KdoWZvw5g/LKaH645jmPrbI/AW2ktSXyTNSOdPj4Bjnmb5KxMAPAZXL2Xzav8HNT3C7Zq
	 7Uu8RJ7OpH8QWYtSAveXtDkTZE18rpf+BviU9wzC9gIdNIcGY9h3OP4Lt1ideETe0rA4Y
	 o0QsBK7jvzAFVx6Ziuo9mUZbPT9FbqGD6xgC5KasMAuxjD/anlgGrEoxK+0zSzcSRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gl6MFH67;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2FFD606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2FFD606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gl6MFH67
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-679b4ca950fso848839d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 11:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795465; x=1798400265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
        b=gl6MFH67tT+w7lpP3f0dG1393nxS5hQeEJRJBTrqaN1eTb5+Yrqq4o82mRzBusyq7s
         bwZ7XKK5dNxzCHowQUY4vx5xDkBJ5IC4WFclxOtN+o0u+0TOhg8OXlfQm134h/BFf3bE
         4NvB3y+t6bq7fVJZWauLJV60etB9tuXPAj6gijyeEU7tRis6zv4gnVAY/APKd6l72MPe
         So2K/+/NX9hkuJMZJCM/2519lXwEaNudhcyhZiCth73zeWitnn9lau9uTawdHInLcZdk
         40tb439wLJK5Evu4YhO8wKFArv7d+XQeTSWSOYj2R/BmYCrU6GB3s1paVjDuPLSYhR+2
         eotw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795465; x=1798400265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnijPCAG3sCfhR8G3mq2Vc5mrVJZguD22fmiERrVXsU=;
        b=sPRjRWqg7ARJbIGXF4/Jy5smKqZQdICE4uUHlkHhEDD5UQsSrMWk9tbnrQPeSEaQFc
         vNAt+PnpZv82AJizWwQD4PMtWdvokvFtgJnuRAVrzP6l/gMye23JEGIz+1aISLUc9VLY
         b+0pr5EEfY99rNRq2Gfg/HppRlegwDF+d6t/eVIvfxGb2ynhXovWld2WiVaLR7MXDyVv
         WkzUCikouGXs7eSoaRL8Xoevq6w5pzOi+Ij/LNVlKnr3NC/BUeD1jRd8RaUdNgKfRWtK
         ryC+WWwOUEJ3Ni6otUfUIc9k8ceu0X05zEwPM/63Goxw7eS+JerqmKvTJYSuq5NL9Rkv
         AiUg==
X-Forwarded-Encrypted: i=1; AL+hErHTUWHIX2bWNq7Fy4AYZCoJoqrlYkl226QAiRGaXP6u/q0wpQEjWVk3rCMosEHSAh7fuVc59lJy74S5uwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOL7XpskgTYMFmBVQGlF6fyAzbVkS4uTuRmtH6O3tYJZh1cBjJ
	P15hr2iqmoUerofwMEdNn3B/lDEraiPtMR1bGfiC0HxL23a5Aq6E4XQ=
X-Gm-Gg: AZFdTZddCYn3ROOAww6CID8251U95ik6Sv/QRQEdhIFYvzdozzU5xIb8Ms2Fps2jBJ+
	h2QyrqNwnqkUUiehz81Aji0VZjPtJrUrGFtgOCaEX2CpeadYf7+Ua0gzFgeaZgf6wurtN9Xss3K
	EqvuXKm2tg6YRHbQ8Q/xmZf4fvb4nyA2qjTB27aFV7Breysntwds6kiNrOOpawxg9/VDtTw7PtT
	z5j9Dw698qoQa9tTymlQPzDd0bw52di2qXfrhWwMi7r+GjzcbwfajkjyH912SjNj/6R79YpvAqT
	4Cvb88xHcCV5D6D3rHFtBBp57yad5M2wZuT1i/iyIyusoCIuboKNCpo65uNf/t1FlPeqNwteBpQ
	q3eKQeYne73VVNRJmFKTFYJxOiI96voh8wk4K6nzMIIa0an388kVMNA4jDcMQxf5PVT4nzEq9Dx
	tvhHpGPAV8s0Dxjei5f4/s2tD7dDCq6yT4RRdt7gPd0Su0hFNhP1sv5DLVDhCrgEYW0SUB3M+Vs
	TGIf0YGssTXFMCj+6XiTUZtzw7gK4fnAghjMufivYkbAR05SY/wsqBMWrSY08DQtPkqkLcScwdT
	ufrAeEGPc8h5zzxblD80jf40gCVjjcn8Jjrhpe+T8St30tKWUlF4+oyhZk+3Vwjz0RUi4l8Tg2B
	kE5RlVmft/qFAr1RQhA==
X-Received: by 2002:a05:690e:1407:b0:67e:98f7:209 with SMTP id 956f58d0204a3-681d9edb726mr1421417d50.39.1797795464927;
        Sun, 20 Dec 2026 11:37:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1933359d50.13.2026.12.20.11.37.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:44 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org,
	dave@stgolabs.net
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	gourry@gourry.net,
	rientjes@google.com,
	weixugc@google.com,
	corbet@lwn.net,
	bijan311@gmail.com,
	ajayjoshi@micron.com,
	honggyu.kim@sk.com,
	yunjeong.mun@sk.com,
	akinobu.mita@gmail.com,
	lianux.mm@gmail.com,
	kunwu.chan@gmail.com,
	jic23@kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [RFC PATCH v6 3/9] perf/core: add a kernel counter for physical address sampling
Date: Sun, 20 Dec 2026 11:37:27 -0800
Message-ID: <20261220193733.65292-4-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193733.65292-1-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261220193733.65292-1-ravis.opensrc@gmail.com>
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

Userspace normally opens perf events with
perf_event_open(). That path checks permissions
and validates the event attributes.

A kernel consumer may instead receive numeric
attributes through sysfs and create events in
the kernel. It must not bypass those checks.

Add a per-CPU counter helper that:
- checks open, kernel and CPU profiling permissions
- rejects trace probes and unsupported PMUs
- accepts only a disabled PHYS_ADDR sampler
- allows type, config, period or frequency,
  precise_ip, wakeup_events of at least one,
  exclude_kernel/hv
- passes config1/config2 to the PMU as-is,
  without validating their PMU-specific values
- on the software PMU, accepts page faults only
- resolves hybrid extended types, consults PMU filters,
  and returns -ENOENT when the PMU filter rejects the CPU

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 include/linux/perf_event.h |   4 +
 kernel/events/core.c       | 171 ++++++++++++++++++++++++++++++++++---
 2 files changed, 164 insertions(+), 11 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..5be012358709 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -1255,6 +1255,10 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr,
 				 perf_overflow_handler_t callback,
 				 void *context);
 
+extern struct perf_event *
+perf_event_create_kernel_phys_counter(struct perf_event_attr *attr, int cpu,
+				perf_overflow_handler_t callback, void *context);
+
 extern void perf_pmu_migrate_context(struct pmu *pmu,
 				     int src_cpu, int dst_cpu);
 extern int perf_event_read_local(struct perf_event *event, u64 *value,
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 5170f67d8aa3..cc0b0fa35fcc 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11851,20 +11851,16 @@ static void perf_event_free_filter(struct perf_event *event)
 	ftrace_profile_free_filter(event);
 }
 
-/*
- * returns true if the event is a tracepoint, or a kprobe/upprobe created
- * with perf_event_open()
- */
-static inline bool perf_event_is_tracing(struct perf_event *event)
+static inline bool perf_pmu_is_tracing(struct pmu *pmu)
 {
-	if (event->pmu == &perf_tracepoint)
+	if (pmu == &perf_tracepoint)
 		return true;
 #ifdef CONFIG_KPROBE_EVENTS
-	if (event->pmu == &perf_kprobe)
+	if (pmu == &perf_kprobe)
 		return true;
 #endif
 #ifdef CONFIG_UPROBE_EVENTS
-	if (event->pmu == &perf_uprobe)
+	if (pmu == &perf_uprobe)
 		return true;
 #endif
 	return false;
@@ -11879,7 +11875,7 @@ static int __perf_event_set_bpf_prog(struct perf_event *event,
 	if (event->state <= PERF_EVENT_STATE_REVOKED)
 		return -ENODEV;
 
-	if (!perf_event_is_tracing(event))
+	if (!perf_pmu_is_tracing(event->pmu))
 		return perf_event_set_bpf_handler(event, prog, bpf_cookie);
 
 	is_kprobe = event->tp_event->flags & TRACE_EVENT_FL_KPROBE;
@@ -11945,7 +11941,7 @@ void perf_event_free_bpf_prog(struct perf_event *event)
 	if (!event->prog)
 		return;
 
-	if (!perf_event_is_tracing(event)) {
+	if (!perf_pmu_is_tracing(event->pmu)) {
 		perf_event_free_bpf_handler(event);
 		return;
 	}
@@ -12405,7 +12401,7 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
 		return PTR_ERR(filter_str);
 
 #ifdef CONFIG_EVENT_TRACING
-	if (perf_event_is_tracing(event)) {
+	if (perf_pmu_is_tracing(event->pmu)) {
 		ret = perf_allow_kernel();
 		if (!ret) {
 			struct perf_event_context *ctx = event->ctx;
@@ -14616,6 +14612,159 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr, int cpu,
 }
 EXPORT_SYMBOL_GPL(perf_event_create_kernel_counter);
 
+static bool perf_phys_pmu_supported(struct pmu *pmu, u64 config)
+{
+	if (pmu == &perf_swevent &&
+		config != PERF_COUNT_SW_PAGE_FAULTS &&
+		config != PERF_COUNT_SW_PAGE_FAULTS_MIN &&
+		config != PERF_COUNT_SW_PAGE_FAULTS_MAJ)
+		return false;
+	if (pmu->type == PERF_TYPE_BREAKPOINT)
+		return false;
+	/*
+	 * perf_pmu_is_tracing() lives under CONFIG_EVENT_TRACING;
+	 * reject trace probes by type/name so the check also
+	 * holds without it.
+	 */
+	if (pmu->type == PERF_TYPE_TRACEPOINT ||
+	    (pmu->name && (!strcmp(pmu->name, "kprobe") ||
+			   !strcmp(pmu->name, "uprobe"))))
+		return false;
+	return pmu != &perf_cpu_clock && pmu != &perf_task_clock &&
+		!pmu->setup_aux &&
+		!(pmu->capabilities & (PERF_PMU_CAP_NO_INTERRUPT |
+				PERF_PMU_CAP_ITRACE));
+}
+
+/*
+ * Disabled PHYS_ADDR sampler only, wakeup_events >= 1 (zero
+ * can route precise samples to a nonexistent ring), and only
+ * exclude_kernel/hv among exclude flags.  config, config1
+ * and config2 are passed unchecked; reject other fields
+ * perf_event_alloc() would trust.
+ */
+static bool perf_phys_attr_valid(struct perf_event_attr *attr)
+{
+	static_assert(sizeof(*attr) == PERF_ATTR_SIZE_VER10,
+			"update whitelist for new perf_event_attr fields");
+	if (attr->size != sizeof(*attr) || !attr->disabled ||
+		attr->sample_type != PERF_SAMPLE_PHYS_ADDR ||
+		!attr->sample_period || !attr->wakeup_events ||
+		(!attr->freq && (attr->sample_period & (1ULL << 63))))
+		return false;
+	if (attr->freq &&
+		attr->sample_freq > sysctl_perf_event_sample_rate)
+		return false;
+
+	return !attr->read_format && !attr->inherit && !attr->pinned &&
+		!attr->exclusive && !attr->exclude_user &&
+		!attr->exclude_idle && !attr->mmap && !attr->comm &&
+		!attr->inherit_stat && !attr->enable_on_exec &&
+		!attr->task && !attr->watermark && !attr->mmap_data &&
+		!attr->sample_id_all && !attr->exclude_host &&
+		!attr->exclude_guest && !attr->exclude_callchain_kernel &&
+		!attr->exclude_callchain_user && !attr->mmap2 &&
+		!attr->comm_exec && !attr->use_clockid &&
+		!attr->context_switch && !attr->write_backward &&
+		!attr->namespaces && !attr->ksymbol && !attr->bpf_event &&
+		!attr->aux_output && !attr->cgroup && !attr->text_poke &&
+		!attr->build_id && !attr->inherit_thread &&
+		!attr->remove_on_exec && !attr->sigtrap &&
+		!attr->defer_callchain && !attr->defer_output &&
+		!attr->__reserved_1 && !attr->bp_type &&
+		!attr->branch_sample_type && !attr->sample_regs_user &&
+		!attr->sample_stack_user && !attr->clockid &&
+		!attr->sample_regs_intr && !attr->aux_watermark &&
+		!attr->sample_max_stack && !attr->aux_sample_size &&
+		!attr->aux_action && !attr->sig_data && !attr->config3 &&
+		!attr->config4 && !attr->sample_simd_regs_enabled &&
+		!attr->sample_simd_pred_reg_qwords &&
+		!attr->sample_simd_vec_reg_qwords && !attr->__reserved_2 &&
+		!attr->__reserved_4 && !attr->sample_simd_pred_reg_intr &&
+		!attr->sample_simd_pred_reg_user &&
+		!attr->sample_simd_vec_reg_intr &&
+		!attr->sample_simd_vec_reg_user;
+}
+
+/*
+ * Open a disabled per-CPU PHYS_ADDR sampler for userspace;
+ * trace/AUX and non-fault software events are rejected.
+ */
+struct perf_event *
+perf_event_create_kernel_phys_counter(struct perf_event_attr *attr, int cpu,
+				perf_overflow_handler_t callback,
+				void *context)
+{
+	struct perf_event *event;
+	struct pmu *pmu;
+	bool extended_type = false;
+	u32 type;
+	int err;
+
+	if (!attr || !callback || (unsigned int)cpu >= nr_cpu_ids ||
+		!perf_phys_attr_valid(attr))
+		return ERR_PTR(-EINVAL);
+
+	err = security_perf_event_open(PERF_SECURITY_OPEN);
+	if (!err)
+		err = perf_allow_kernel();
+	if (!err)
+		err = perf_allow_cpu();
+	if (err)
+		return ERR_PTR(err);
+
+	type = attr->type;
+	if (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE) {
+		type = attr->config >> PERF_PMU_TYPE_SHIFT;
+		if (!type)
+			type = PERF_TYPE_RAW;
+		else
+			extended_type = true;
+	}
+
+	guard(srcu)(&pmus_srcu);
+	scoped_guard (rcu)
+		pmu = idr_find(&pmu_idr, type);
+	if ((extended_type || type >= PERF_TYPE_MAX) && !pmu)
+		return ERR_PTR(-ENOENT);
+	if (pmu && !perf_phys_pmu_supported(pmu, attr->config))
+		return ERR_PTR(-EOPNOTSUPP);
+	/*
+	 * An explicitly selected PMU, by type or by the extended type
+	 * encoded in config for a hybrid PMU, must not be armed on a
+	 * CPU its filter rejects: perf would create the event but
+	 * never schedule it there.
+	 */
+	if (pmu && (attr->type == type || extended_type) &&
+		pmu->filter && pmu->filter(pmu, cpu))
+		return ERR_PTR(-ENOENT);
+
+	event = perf_event_create_kernel_counter(attr, cpu, NULL, callback,
+						context);
+	if (IS_ERR(event))
+		return event;
+
+	/*
+	 * Recheck the PMU perf actually attached, which can differ
+	 * from the resolved one after forwarding or fallback.
+	 */
+	if (!perf_phys_pmu_supported(event->pmu, event->attr.config)) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-EOPNOTSUPP);
+	}
+	if (extended_type && event->pmu != pmu) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-ENOENT);
+	}
+	if (event->pmu->filter && event->cpu >= 0 &&
+		event->pmu->filter(event->pmu, event->cpu)) {
+		perf_event_release_kernel(event);
+		return ERR_PTR(-ENOENT);
+	}
+
+	return event;
+}
+
 static void __perf_pmu_remove(struct perf_event_context *ctx, struct pmu *pmu,
 			      struct list_head *events)
 {
