Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245485;
	b=AbhoWHtTFAI/tSjf4IVOeba1toRZVlsoGlNhwswvgD6qk+QNOH6v2ckF1v4I2WaivF/6
	 OV4exwSFx4/0w2DaQX3rL9xKWbWrNmB6NRbgk76P+I7jDZuh3GnDE9/a9jm9lZ1ssV/Is
	 ZgtITmgsjNnVH6gTusBuIMMOwYXIu147mjZZa3E0TqZD92XE9WOeemiHmgL/lDcIGT4nR
	 g0AQ5k3SbTtuVqH+Bm1VGvvSpbWgYOdreJZuLqgeZttyAOd4H08hCfDC3viyeymxbLTJe
	 9Pr7kt9RJgwKBN5wbxqaSuVhcJKtvfAtZ5Wul2tG6hrU8DgYvUWEgT3AnjbI8dVRf9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Wf1VdF2H/6GdWOxzJuZOVo5JJXzYR7Q6hicHTwsfuZk=;
	b=s+OxZOxxdRGRhO0oUjsw4+1364NOCZRCHtiRkVvd22sBBPLFqgTr4AietKCV8yLpCDQO
	 USr8voDSIbOWuQIQkPzLNZ8KXZN6QQEVXsbX2WY3GRBNYDYMr/wFsKbMsSS4hMnCZkUxs
	 b9WKV6kcKAa64KDspMX89hlrcYvxqrdH3Tx9vol0d/dR/8Vc/yt6paDelP1zGhYKWfpLW
	 fcPh4LvZ6fgbjJ8zvE90613I5KECxY2amfDxEzxGFlNQnzjIHXRqKGhdgF3wwciOwEfFR
	 1fxne9Pk99e2YEAf2GeiCY3/L1kahhWVbcFT1WMtvTqDxtovbkeqrh77gfTIHBs1ojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Er6slO5A;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDB760A261E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDB760A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Er6slO5A
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a41f46d629so18253271b6e.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796245484; x=1796850284; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wf1VdF2H/6GdWOxzJuZOVo5JJXzYR7Q6hicHTwsfuZk=;
        b=Er6slO5AcQFFg0jdOa/BICoofAwbUlai7Xl63c1ERgFYwYkel/OaB3SrhS7MEGjcGL
         EDNvUOeJXaw9I6bH3vpw0/sFsZT2SyQHnatRlnfar3pc/3q+fs81pQEzu9h2EGUojMBQ
         00eJr6VGBAUeofDo6wGhmi1bwkCIH8jes2SA8ALoCJ9brXJRUGKke3Db0aHuEVtOYl8z
         G8Dh27dimt4EBpDVyyTG2NqPmhRqT69g2TkOQw1aP9FnqrAJmi+3MgedMV6Lu95LRPMa
         fRvoFQBuNHKeWW2Es6kIkqckaeTD6e1VRH9Zfi9z2kow7fgQpAVhdzQs7zFgap8irT3b
         Y7LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245484; x=1796850284;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wf1VdF2H/6GdWOxzJuZOVo5JJXzYR7Q6hicHTwsfuZk=;
        b=f0Pq3L827XR3fa1W0RJaKpFUvDdvXTFSrZ4N/UiKbigtVDqXgIKkeoSYIVkVLk/aZv
         vyClpO7R15pENr6ViFCaXkFtTp4XhAppLH5ZAfBVTuOCaKUdDMBu4HkPVdtBWvq6T49C
         YXlio/L3whxdnEoYCcHUTFpB4rJ5nmG84kJtJTwzUlQyZ3FxnS8huPl50d0ddlhSDQD1
         3VRkQ57aq/c9BfZr344fNWdwIUGGFHEA7/cJpg3GfJ3KWgAS2Vwx8iG3gSwbUIwcGYd5
         d1DYKGdDuQRkXv+gOHILRdGnANY+5LQFu0j/AgrVmMIGmaqqprAPR7VZWtsNmeZbFnO1
         /SqA==
X-Forwarded-Encrypted: i=1; AL+hErEwM7unGgc7YkY+CIr92QQHIudznAYdSKmSheG8v1pWzYLHzgWM2bt47Un4UdfRycT1+ekjtEQVhHuWOTg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cyJYuImdbc1QPzqbrJrrqQCW6MWuJRD6tzseQPWrh7Ul30P5C
	LEiKWw0AAchT1tS9z1+mseMtCg1lOvj0yb383cx1zsb4VT2mdNuCX+Yxin7GekRuerwPOXsEyEp
	NGhs5YxoYNw==
X-Received: from ilbej15-n1.prod.google.com ([2002:a05:6e02:4e0f:10b0:54e:93f1:313b])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6884:b0:57e:e1fd:f9e0
 with SMTP id 5614622812f47-57ee1fe1642mr6158876b6e.41.1796245484146; Wed, 02
 Dec 2026 13:04:44 -0800 (PST)
Date: Wed,  2 Dec 2026 13:04:05 -0800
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
Message-ID: <20261202210415.517651-16-bgardon@google.com>
Subject: [PATCH bpf-next v4 15/17] mm, bpf: introduce bpf_mem_cgroup_raise_max()
 kfunc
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
	Ben Gardon <bgardon@google.com>, Muchun Song <muchun.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"

Allow bpf_oom_ops handlers and proactive SYSCALL/PSI programs to resolve
memory cgroup pressure by increasing a non-root cgroup's memory.max limit via
bpf_mem_cgroup_raise_max(memcg, max_bytes).

Only strictly higher limits are permitted so updating memory.max never
triggers synchronous reclaim or recursive OOMs while oom_lock is held.

On cgroup v1, memcg1_raise_max() enforces the memory.max <= memsw.max
invariant under memcg_max_mutex and wakes waiters via memcg1_oom_recover().

The kfunc is marked KF_SLEEPABLE because memcg_wb_domain_size_changed()
acquires a spinlock and cgroup v1 acquires memcg_max_mutex.

When invoked from handle_out_of_memory() returning > 0, try_charge_memcg()
immediately retries against the expanded limit and succeeds without
terminating any task.

Suggested-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Ben Gardon <bgardon@google.com>
---
 include/linux/memcontrol.h |  7 +++++++
 mm/bpf_memcontrol.c        | 24 ++++++++++++++++++++++++
 mm/memcontrol-v1.c         | 16 ++++++++++++++++
 mm/memcontrol-v1.h         |  6 ++++++
 mm/memcontrol.c            | 38 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 91 insertions(+)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index bc30d7baecd7..1dc5176e2682 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1002,6 +1002,7 @@ void mod_memcg_lruvec_state(struct lruvec *lruvec,
 			    enum node_stat_item idx, int val);
 
 void mem_cgroup_flush_stats(struct mem_cgroup *memcg);
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 void mem_cgroup_flush_stats_ratelimited(struct mem_cgroup *memcg);
 
 void mod_lruvec_kmem_state(void *p, enum node_stat_item idx, int val);
@@ -1533,6 +1534,12 @@ static inline bool mem_cgroup_task_in_hierarchy(struct task_struct *task,
 	return true;
 }
 
+static inline int mem_cgroup_raise_max(struct mem_cgroup *memcg,
+				       unsigned long max_pages)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int mem_cgroup_init(void) { return 0; }
 #endif /* CONFIG_MEMCG */
 
diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
index d8f579c28560..8c00d98b5826 100644
--- a/mm/bpf_memcontrol.c
+++ b/mm/bpf_memcontrol.c
@@ -206,6 +206,29 @@ __bpf_kfunc long bpf_proactive_reclaim(struct mem_cgroup *memcg,
 	return nr_reclaimed * PAGE_SIZE;
 }
 
+/**
+ * bpf_mem_cgroup_raise_max() - Increase a memory cgroup's memory.max limit
+ * @memcg: target non-root memory cgroup
+ * @max_bytes: new limit in bytes (truncated to PAGE_SIZE; clamped to
+ *             PAGE_COUNTER_MAX, which represents unlimited/"max" -- callers
+ *             may pass U64_MAX)
+ *
+ * Allows a BPF OOM policy (or proactive program) to resolve a memcg OOM
+ * non-destructively by raising memory.max instead of terminating a task.
+ * Only strictly higher limits are accepted so no reclaim is needed while
+ * holding oom_lock. On cgroup v1, enforces memory.max <= memsw.max.
+ *
+ * Return: 0 on success, or a negative errno on failure.
+ */
+__bpf_kfunc int bpf_mem_cgroup_raise_max(struct mem_cgroup *memcg,
+					 u64 max_bytes)
+{
+	unsigned long max_pages = min_t(u64, max_bytes >> PAGE_SHIFT,
+					PAGE_COUNTER_MAX);
+
+	return mem_cgroup_raise_max(memcg, max_pages);
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_memcontrol_kfuncs)
@@ -218,6 +241,7 @@ BTF_ID_FLAGS(func, bpf_mem_cgroup_memory_events)
 BTF_ID_FLAGS(func, bpf_mem_cgroup_usage)
 BTF_ID_FLAGS(func, bpf_mem_cgroup_page_state)
 BTF_ID_FLAGS(func, bpf_mem_cgroup_flush_stats, KF_SLEEPABLE)
+BTF_ID_FLAGS(func, bpf_mem_cgroup_raise_max, KF_SLEEPABLE)
 
 BTF_KFUNCS_END(bpf_memcontrol_kfuncs)
 
diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
index b7f286888507..d50fe775f1f3 100644
--- a/mm/memcontrol-v1.c
+++ b/mm/memcontrol-v1.c
@@ -1418,6 +1418,22 @@ void vmpressure_unregister_event(struct mem_cgroup *memcg,
 
 static DEFINE_MUTEX(memcg_max_mutex);
 
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	int ret = 0;
+
+	mutex_lock(&memcg_max_mutex);
+	if (max_pages <= memcg->memory.max || max_pages > memcg->memsw.max)
+		ret = -EINVAL;
+	else
+		WRITE_ONCE(memcg->memory.max, max_pages);
+	mutex_unlock(&memcg_max_mutex);
+
+	if (!ret)
+		memcg1_oom_recover(memcg);
+	return ret;
+}
+
 static int mem_cgroup_resize_max(struct mem_cgroup *memcg,
 				 unsigned long max, bool memsw)
 {
diff --git a/mm/memcontrol-v1.h b/mm/memcontrol-v1.h
index 820139657184..3c22f124a5dc 100644
--- a/mm/memcontrol-v1.h
+++ b/mm/memcontrol-v1.h
@@ -63,6 +63,7 @@ enum res_type {
 bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked);
 void memcg1_oom_finish(struct mem_cgroup *memcg, bool locked);
 void memcg1_oom_recover(struct mem_cgroup *memcg);
+int memcg1_raise_max(struct mem_cgroup *memcg, unsigned long max_pages);
 
 void memcg1_commit_charge(struct folio *folio, struct mem_cgroup *memcg);
 void memcg1_uncharge_batch(struct mem_cgroup *memcg, unsigned long pgpgout,
@@ -106,6 +107,11 @@ static inline bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
 }
 static inline void memcg1_oom_finish(struct mem_cgroup *memcg, bool locked) {}
 static inline void memcg1_oom_recover(struct mem_cgroup *memcg) {}
+static inline int memcg1_raise_max(struct mem_cgroup *memcg,
+				   unsigned long max_pages)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void memcg1_commit_charge(struct folio *folio,
 					struct mem_cgroup *memcg) {}
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index afbb638e7e1c..8440cca757b9 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5025,6 +5025,44 @@ static int memory_max_show(struct seq_file *m, void *v)
 		READ_ONCE(mem_cgroup_from_seq(m)->memory.max));
 }
 
+/**
+ * mem_cgroup_raise_max() - Increase a memory cgroup's hard limit
+ * @memcg: target non-root memory cgroup
+ * @max_pages: new limit in pages (must exceed current memory.max)
+ *
+ * Safe to call from OOM handler context while oom_lock is held: only
+ * increases are permitted, so no stock draining or reclaim is required.
+ * On cgroup v1, enforces the memory.max <= memsw.max invariant under
+ * memcg_max_mutex.
+ *
+ * Return: 0 on success, or -EINVAL if @memcg is root/dying or @max_pages
+ * does not satisfy limit bounds.
+ */
+int mem_cgroup_raise_max(struct mem_cgroup *memcg, unsigned long max_pages)
+{
+	unsigned long old;
+
+	if (!memcg || mem_cgroup_is_root(memcg) || memcg_is_dying(memcg))
+		return -EINVAL;
+
+	max_pages = min_t(unsigned long, max_pages, PAGE_COUNTER_MAX);
+	if (!cgroup_subsys_on_dfl(memory_cgrp_subsys)) {
+		int ret = memcg1_raise_max(memcg, max_pages);
+
+		if (ret)
+			return ret;
+	} else {
+		old = READ_ONCE(memcg->memory.max);
+		do {
+			if (max_pages <= old)
+				return -EINVAL;
+		} while (!try_cmpxchg(&memcg->memory.max, &old, max_pages));
+	}
+
+	memcg_wb_domain_size_changed(memcg);
+	return 0;
+}
+
 static ssize_t memory_max_write(struct kernfs_open_file *of,
 				char *buf, size_t nbytes, loff_t off)
 {
-- 
2.56.1.911.g883d8bcb20-goog

