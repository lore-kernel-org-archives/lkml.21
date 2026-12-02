Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245468;
	b=NKRKZkUVXujHeM0LwKMDk1noM51vzx0+NUIYFvailwdcbO9Izh3tBFzmujDXM2GAz0n/
	 f569ZCAf33QkgRkBIM6rha8jPvSFAnsIVTiI1HwlTuDVCVRK6POgQvl2O9GdMBNO/WLNJ
	 dYh7YpaduvSJi3yuvPs79r/RylD8GUYgRvN+UvFFKZifOGgTJaFudZMeyvSc7Nulnj9bA
	 LILP0gyAGuVwndYRgnEZUs2qms7G9Qc4SrujPX90E/q4ccX9TvHZQ8TZx1wSAH1wvs88D
	 Ca57QBiVxTMWji6uFLnZbZ5sKutRpW+N0qG/7jQFg1hgSQiC0rREQUJ+kVRqcQWCjUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=306Q7EXN5zrYsiMvCelk4ZKi8DWseGBUsJCcSgxw69k=;
	b=uqlP5WBlJHY25bOMNGc+a45dfQTWCLZby5YUac9bSNYXH2YmQWkFfL6zB8NzdCdvUwYX
	 o81aocWTa0pmzDhDy8GwlOcxSK/h5SUDZ3QIrq24980PE8ZpT5AqePnDOMr/h3IwsW4xz
	 M1ir4POs/O9aYUEtI49nt2EdHGKzvPfRC9Q5TXvEv6WyXQvpx5uHD2ec7+HdefVtfT4gR
	 caF7M9p8QoA01hPjeWhCRGj8wbL01G9fC58ZZ1wGbWI5gdLp2kwsFMii9x0+D69V90rg+
	 4awyMBvC0N0v1yBje1IP1iJ515H9b5O03V+NiSjITCU1m1fLlaxRcXzoLA0+q/acCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQbgBpqJ;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910A2606A68D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910A2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VQbgBpqJ
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57489477aabso13467377b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245466; x=1796850266; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=306Q7EXN5zrYsiMvCelk4ZKi8DWseGBUsJCcSgxw69k=;
        b=VQbgBpqJD9E0vjrraVuBWwMWghbPtmp+TNVGu/Qah0x7CNmM1i8ASVZBLcaQJAbcU8
         QbfgziUZlOQpa+zBCu90IMWYIFekkKp0l+q5BqiAsaU+DeVgJSP1nGiFi1IhvW0HF+bI
         qwkNAvZt1mMUKAWj1hsgiSs9SZnRk708pVdiQS1INjYgarJNV2I6c7cksxt1FJZX8SXY
         HtCiN4VaeDjVTBMmW/uMhD31W2JPJx/0XJRRbWOkbJ/DDKxc17anOdVNHh3l4Boac/V3
         m8y0zRrWUvRU/sF9OKcVnFfk8lEncUXNLxkv12CQMWg6wpjB1ZDqIlGCY8YWq5S98+KY
         A33w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245466; x=1796850266;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=306Q7EXN5zrYsiMvCelk4ZKi8DWseGBUsJCcSgxw69k=;
        b=RIcOvoldmLI6njXT5xdLkBJPA4B9WKxltSnRcnE/7AvFV+46uBLCRAZGgOxrpzeNlE
         Q5QSedAUBRwNIL8bbkt24SflCQYH89yJ/JYf7MNJONjVOBfSDRuEkYUp5Iu/da65mu9I
         rQqe8dBVc+42r0LaQMeF4fiZIXrYbd8RYApRJ9MDFsOFHKrh4dnj+gdLti0dXDs6z3e0
         ktNqW9pwcuPAE/PWGtkjj2upgBP25wJKjqkt0gMReheAukfViK2V040o8LG7DW7EUgL5
         5nzKYSmXZRGbnuo7iie7UZvoeqynALcLDUpCIQBKrYjWOwfUJ8MR5t5nWXrtBT/p25i2
         Qi5A==
X-Forwarded-Encrypted: i=1; AL+hErGuXel0RuyszeN1MYVVMLss/COIeJs44tOgvSAOh/76t8xCFxvdnwmoz8Pf2qbcO7yGKf4fre0wrtU0VUQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z97mcOS2KX3s88qZ5LseY9rm7MgPhDzBOIJzt6ie/z7jBxjoCkc
	sQbHjkrfJyJQwu4fvk+nNtnKfVAgqDatuNny/hayLX4YKho7ccv5AmgKi6K4GwEe9uUPrwuMTIZ
	GDlmLHl7iJw==
X-Received: from iogp15-n2.prod.google.com ([2002:a05:6602:c3cf:20b0:9d0:5c4f:1583])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6707:b0:56a:dc07:f222
 with SMTP id 5614622812f47-57a056cd698mr41530552b6e.4.1796245465793; Wed, 02
 Dec 2026 13:04:25 -0800 (PST)
Date: Wed,  2 Dec 2026 13:03:54 -0800
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202210415.517651-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202210415.517651-5-bgardon@google.com>
Subject: [PATCH bpf-next v4 04/17] mm, bpf: introduce bpf_out_of_memory() BPF kfunc
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, 
	linux-mm@kvack.org, cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ben Gardon <bgardon@google.com>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"

From: Roman Gushchin <roman.gushchin@linux.dev>

Introduce bpf_out_of_memory() to allow BPF programs to declare an
OOM proactively.

BPF-declared OOMs are marked via oc->bpf_declared so they do not panic the
kernel when no killable tasks remain or panic_on_oom is set. They do not
terminate the calling task via sysctl_oom_kill_allocating_task either.

Registered directly on BPF_PROG_TYPE_SYSCALL (extended to PSI tracepoints
later in the series) so bpf_oom_ops and arbitrary tracing/LSM hooks cannot
deadlock on oom_lock.

Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
Co-developed-by: Ben Gardon <bgardon@google.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v3 -> v4:
- Registered directly on BPF_PROG_TYPE_SYSCALL instead of
  BPF_PROG_TYPE_UNSPEC.
- Moved BPF_OOM_FLAGS_ALL outside BTF-exported enum bpf_oom_flags.
- Added oc->bpf_declared guard against panic() and
  sysctl_oom_kill_allocating_task, clamped oc->totalpages in
  constrained_alloc(), normalized root_mem_cgroup to NULL, rejected
  dying memcgs, and accounted MEMCG_OOM.

v3: https://lore.kernel.org/all/20260127024421.494929-10-roman.gushchin@linux.dev/

 include/linux/oom.h |  19 +++++++++
 mm/oom_kill.c       | 101 ++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 111 insertions(+), 9 deletions(-)

diff --git a/include/linux/oom.h b/include/linux/oom.h
index ca3192c42533..168b64dfb6ad 100644
--- a/include/linux/oom.h
+++ b/include/linux/oom.h
@@ -14,6 +14,12 @@ struct notifier_block;
 struct mem_cgroup;
 struct task_struct;
 
+enum bpf_oom_flags {
+	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK = BIT(0),
+};
+
+#define BPF_OOM_FLAGS_ALL	BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK
+
 enum oom_constraint {
 	CONSTRAINT_NONE,
 	CONSTRAINT_CPUSET,
@@ -55,6 +61,9 @@ struct oom_control {
 #if defined(CONFIG_CGROUP_BPF) && defined(CONFIG_MEMCG)
 	/* Active BPF OOM handler name */
 	const char *bpf_handler_name;
+
+	/* Declared via BPF outside an allocation failure */
+	bool bpf_declared;
 #endif
 };
 
@@ -63,11 +72,21 @@ static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return oc->bpf_handler_name;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return oc->bpf_declared;
+}
 #else
 static inline const char *oom_handler_name(const struct oom_control *oc)
 {
 	return NULL;
 }
+
+static inline bool is_bpf_declared_oom(const struct oom_control *oc)
+{
+	return false;
+}
 #endif
 
 extern struct mutex oom_lock;
diff --git a/mm/oom_kill.c b/mm/oom_kill.c
index 85da2a39e18a..9b5df00f98ab 100644
--- a/mm/oom_kill.c
+++ b/mm/oom_kill.c
@@ -256,7 +256,9 @@ static enum oom_constraint constrained_alloc(struct oom_control *oc)
 	int nid;
 
 	if (is_memcg_oom(oc)) {
-		oc->totalpages = mem_cgroup_get_max(oc->memcg) ?: 1;
+		unsigned long max = mem_cgroup_get_max(oc->memcg);
+
+		oc->totalpages = min(max, totalram_pages() + total_swap_pages) ?: 1;
 		return CONSTRAINT_MEMCG;
 	}
 
@@ -1024,7 +1026,8 @@ static void oom_kill_process(struct oom_control *oc, const char *message)
 	task_unlock(victim);
 
 	if (__ratelimit(&oom_rs)) {
-		dump_header(oc);
+		if (!is_bpf_declared_oom(oc))
+			dump_header(oc);
 		dump_oom_victim(oc, victim);
 	}
 
@@ -1065,8 +1068,8 @@ static void check_panic_on_oom(struct oom_control *oc)
 		if (oc->constraint != CONSTRAINT_NONE)
 			return;
 	}
-	/* Do not panic for oom kills triggered by sysrq */
-	if (is_sysrq_oom(oc))
+	/* Do not panic for oom kills triggered by sysrq or BPF */
+	if (is_sysrq_oom(oc) || is_bpf_declared_oom(oc))
 		return;
 	dump_header(oc);
 	panic("Out of memory: %s panic_on_oom is enabled\n",
@@ -1138,7 +1141,8 @@ bool out_of_memory(struct oom_control *oc)
 		oc->nodemask = NULL;
 	check_panic_on_oom(oc);
 
-	if (!is_memcg_oom(oc) && sysctl_oom_kill_allocating_task &&
+	if (!is_memcg_oom(oc) && !is_bpf_declared_oom(oc) &&
+	    sysctl_oom_kill_allocating_task &&
 	    current->mm && !oom_unkillable_task(current) &&
 	    oom_cpuset_eligible(current, oc) &&
 	    current->signal->oom_score_adj != OOM_SCORE_ADJ_MIN) {
@@ -1165,7 +1169,8 @@ bool out_of_memory(struct oom_control *oc)
 		 * system level, we cannot survive this and will enter
 		 * an endless loop in the allocator. Bail out now.
 		 */
-		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc))
+		if (!is_sysrq_oom(oc) && !is_memcg_oom(oc) &&
+		    !is_bpf_declared_oom(oc))
 			panic("System is deadlocked on memory\n");
 	}
 	if (oc->chosen && oc->chosen != (void *)-1UL)
@@ -1319,6 +1324,66 @@ __bpf_kfunc int bpf_oom_kill_process(struct oom_control *oc,
 	return 0;
 }
 
+/**
+ * bpf_out_of_memory() - Declare an OOM condition and invoke OOM handling
+ * @memcg__nullable: target memory cgroup, or NULL for system-wide OOM
+ * @order: allocation page order (0..MAX_PAGE_ORDER), passed through to
+ *         bpf_oom_ops handlers as a memory-reclaim size hint
+ * @flags: bitmask of &enum bpf_oom_flags
+ *
+ * Synchronizes on oom_lock: waits (interruptible by fatal signals) when
+ * BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK is set, or returns -EBUSY immediately if
+ * oom_lock is contended. Root @memcg__nullable is normalized to NULL
+ * (system-wide OOM); dying memory cgroups are rejected with -EINVAL.
+ *
+ * Return: 1 if forward progress was made, 0 if no process was terminated, or a
+ * negative errno on failure.
+ */
+__bpf_kfunc int bpf_out_of_memory(struct mem_cgroup *memcg__nullable,
+				  int order, u64 flags)
+{
+	struct oom_control oc = {
+		.gfp_mask = GFP_KERNEL,
+		.order = order,
+		.bpf_declared = true,
+	};
+	int ret;
+
+	if (flags & ~BPF_OOM_FLAGS_ALL)
+		return -EINVAL;
+
+	/*
+	 * Keep order so callers can signal a higher-order memory need to
+	 * reactive bpf_oom_ops handlers (or exercise high-order OOM policies).
+	 */
+	if (oc.order < 0 || oc.order > MAX_PAGE_ORDER)
+		return -EINVAL;
+
+	if (memcg__nullable && mem_cgroup_is_root(memcg__nullable))
+		memcg__nullable = NULL;
+
+	if (memcg__nullable && memcg_is_dying(memcg__nullable))
+		return -EINVAL;
+
+	oc.memcg = memcg__nullable;
+
+	if (flags & BPF_OOM_FLAGS_WAIT_ON_OOM_LOCK) {
+		ret = mutex_lock_killable(&oom_lock);
+		if (ret)
+			return ret;
+	} else if (!mutex_trylock(&oom_lock)) {
+		return -EBUSY;
+	}
+
+	if (oc.memcg)
+		memcg_memory_event(oc.memcg, MEMCG_OOM);
+
+	ret = out_of_memory(&oc);
+
+	mutex_unlock(&oom_lock);
+	return ret;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_oom_kfuncs)
@@ -1346,16 +1411,34 @@ static const struct btf_kfunc_id_set bpf_oom_kfunc_set = {
 	.filter		= bpf_oom_kfunc_filter,
 };
 
+BTF_KFUNCS_START(bpf_declare_oom_kfuncs)
+BTF_ID_FLAGS(func, bpf_out_of_memory, KF_SLEEPABLE)
+BTF_KFUNCS_END(bpf_declare_oom_kfuncs)
+
+static const struct btf_kfunc_id_set bpf_declare_oom_syscall_kfunc_set = {
+	.owner		= THIS_MODULE,
+	.set		= &bpf_declare_oom_kfuncs,
+};
+
 static int __init bpf_oom_init(void)
 {
 	int err;
 
 	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
 					&bpf_oom_kfunc_set);
-	if (err)
-		pr_warn("error while registering bpf oom kfuncs: %d\n", err);
+	if (err) {
+		pr_warn("error while registering struct_ops bpf oom kfuncs: %d\n", err);
+		return err;
+	}
+
+	err = register_btf_kfunc_id_set(BPF_PROG_TYPE_SYSCALL,
+					&bpf_declare_oom_syscall_kfunc_set);
+	if (err) {
+		pr_warn("error while registering syscall bpf oom kfuncs: %d\n", err);
+		return err;
+	}
 
-	return err;
+	return 0;
 }
 late_initcall(bpf_oom_init);
 
-- 
2.56.1.911.g883d8bcb20-goog

