Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394690;
	b=BdkeSQ175IUiqqh+9QSKYjo64LEoKOxT7QIHdTouPRy60Nd7zCqDbHnU8J7w3jABAzND
	 j1tqr1fPYzKXlz0JmYIasOF6wcLCXO0IxYQk/7LNJg+vpiNDtCjRIXwoq3oRL0Ae5IDii
	 R+LoVlUAnrFg0vLmK6uNbPtvI96/2pPRUElhxFoAZSx14La/YmW96lFJ8ecE1VjHbk3E1
	 1xiInMLLo/ggZwjvBDnx4rqbQhQ7cCZGDa4U7g8l79yuWzSZwCuRmUpPd+3iwnJ8a2eGi
	 A4J+S0UAFbLNVEw3MfAvoL0M0IH71asNe30GQ8Z8a0AvSbhwHFn+m+0CMJ+u3O07f0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
	b=z3SB/IUZgBMsRCtYYtxL/m10rDVFW4PGrZQRF0hPerboNvqMXIXCMGd8Pj+b4aS9nKnr
	 nSSkPGHE14IfMSeIFT2vHdHZC3xwhYR6Jtuu31x49i9Nbg9nd05jNLFu2Qo1vfboJ9vJ8
	 A2Wf7SZ5xpmuOtQ653KPfB5M9/tNtRu0wo4vCzyMllczvKLhfNqKizZykds9rR0uFLGzs
	 5P3+1QDDkWQnmLiiieFCQIXCAJAT35qA+C/VAAO2NgP6Ex4tXT4bi5mIEpiEgUjKEC7p2
	 Sfeb/DWfs2fP5J1NNN0cOnBq2ZujAr//AhHQerqpj9QoWp5GeiMtYyk7HaU6t5ldvkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rte5X4ON;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA90606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rte5X4ON
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b83df6aef6so760873a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394688; x=1797999488; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
        b=Rte5X4ON2EMCDG+5DkgODvP8HSqG/lcTBYFWDY02sXM7oT2bm2wiO/4Xi6Sj8BGF1u
         PyBbxsAu6U6BlEsgFKLpLUU5QOa4SMhjiTDXneSw8w0vKLPnJaPvMgRw8exlVq3j0iMu
         QjtZY4ASQUEKY//aGSDnOLOttuOjfuTfbdqpvxqbMTJPwUpnxw93qyLQPGcMyQHnSfIc
         JpvW7pGAD7HPPjMMl4h04zew/TSmPsOQkrZbLxNIn1Rq4DwQKxgCIynWzxZnTh36PeNl
         scXtBlIBpIbjkBAirevRXjl9RCKRjQhAXkY2esvhkopM0pv8UaGxzb2BpbFoPIVvpNro
         TWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394688; x=1797999488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5f9hCRtNiNmHKxL6DAP53nnVeLOLJxdgXzbEqkbUarQ=;
        b=rK2ZWDpuqwlQX7H36NKtfQUBLXfdhbwfSgkW+10FWy0jEQqI3L1T5DtojZxjQQybcO
         h1ZrbX0NEOHLnqmWCOKQyxgJDiNo1oDjlfJgK5X1qkWPzCdCBfokgLkyGRXq267gH11s
         XvayMUtSKHxTJZe3du95k0kr88MowhaDYOKUsqTa5rTuSjO08MoRB+2Bj1h3IofA12r5
         hCsKn1hrYFUjPoUKX0VMTiTOBmmLkmkN+YVUrnV/evE4p9/+1pTYZRirtTdSHgMT+SZ6
         p1L3hLvxO3dGcAvY4ziojd2s+YNWPCnr6dwsV8JDE5M3kCAke9kZRWr3yGWPDM1h+Jin
         C3UA==
X-Forwarded-Encrypted: i=1; AL+hErEes4rtkRMlNqLnE2tS95keSxvyDtGzsfL854uoKEJ32NFvUNxy8rTeDJetwLNlN9VDBIU34VI0pYYFwRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzVHQqd0+gNQvQ+xcC5b2OMUOA1qc6NelwZm9N1nrWn3T+jiUg
	AhKQIh9IvWmq6Wqqj3PQS4CpvCqCgsGPahrMDWjLj5Y7+Jmadjj6mUsN
X-Gm-Gg: AZFdTZeD0Ix8YSINGp893LbJGlJeOp+MbHpt5xxMBz3fE3qxsKgKeLCx2kdFJ3bknGb
	bT7ugg3dww/X3q+1LrXlGG0vcxXWi6JdOd6A1bLb5rJoxPAGi/XXHZLswqsA1s6qm/liA5egUsi
	TOeMI6tEQY0pNNWACdj1DzLxJyc3qZU4NbVx4b8hhhkGDiV+e0qFU7/Y1S55Y9/jtAWGp8IlJi2
	eEDKCBxY/5a4aPq9ZfRbNwyiZBDL/Hh/PE5XouegSw//wVLMjjY8uQDy5zSBxWutywQUvsHCrkW
	ZMqHVqiGdOsfDU9sYPkJ+JAml4oY5+4IK6FvpyPl8P1AoTdTWPLVxIxBplWHEo/hhmNVvfhrsCp
	m1LVJczgYonwfCKPA28b3zuNAgIhIbs74OU7tZ+VzeiXTmw/awGXef31xYn5who8i3W4oDbu51n
	5uIC+gom/tFq6OMtqKxpqQQ/WolKlr+AyhRLCL1fnqoJL1y9+3QKDQhbiLfO7EmxFQM9TVi1U/R
	bor0NNUj0iM+2muJydcVn6pgDrGrDU8b186FRnufCxrBy7ekA5GoXFir4TlUv2mRmKTa5fpsU6l
	LcS8CTDLhVbSocWZ1v5l+Bl/OWnhkyyUU9xg7GQp2YXgL7IubIzYDhTb++oSCqk=
X-Received: by 2002:a17:90b:4e86:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b94c96dda4mr781327a91.15.1797394688475;
        Tue, 15 Dec 2026 20:18:08 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm7146489a91.4.2026.12.15.20.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:18:07 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: david@kernel.org,
	vbabka@kernel.org,
	rostedt@goodmis.org,
	hannes@cmpxchg.org,
	akpm@linux-foundation.org,
	ljs@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	hughd@google.com,
	Alexander.Krabler@kuka.com
Cc: liam@infradead.org,
	rppt@kernel.org,
	mhocko@suse.com,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	surenb@google.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	matthew.brost@intel.com,
	joshua.hahnjy@gmail.com,
	byungchul@sk.com,
	gourry@gourry.net,
	apopple@nvidia.com,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	jannh@google.com,
	riel@surriel.com,
	harry@kernel.org,
	lance.yang@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 1/3] mm/compaction: prepare a per-task context to detect compaction
Date: Wed, 16 Dec 2026 12:17:23 +0800
Message-ID: <20261216041725.3378564-2-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216041725.3378564-1-chenwandun1@gmail.com>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

Add a per-task compaction_context field to indicate whether the task is
running compaction. To avoid growing task_struct, it reuses the
capture_control slot and keeps the capture functionality by having struct
compaction_context carry the capture pointer.

A non-NULL task->compaction_context indicates the task is in compaction;
if its capture pointer is non-NULL as well, the task is in direct
compaction.

With compact_unevictable_allowed=0, compaction can still select folios
for migration if they have lost their mlock state while still mapped in
a locked VMA, or if their PG_mlocked flag has not been set yet when
compaction isolates them, so they are mistakenly considered compactable.
A follow-up change skips these folios when compact_unevictable_allowed=0
(the default in RT), and needs to know whether the current task is running
compaction.

The reason why not use MR_COMPACTION is: migrate_pages_batch() can split
large folios during compaction. The split path calls try_to_migrate() to
install migration entries for mapped anonymous folios. Propagating
MR_COMPACTION to that call would couple the split APIs to a
migration-specific parameter.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 include/linux/sched.h |  4 ++--
 kernel/sched/core.c   |  2 +-
 mm/compaction.c       |  5 +++++
 mm/internal.h         | 41 ++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.c       | 13 +++++++++----
 5 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..be65033c638a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -62,8 +62,8 @@ struct blk_plug;
 struct bpf_local_storage;
 struct bpf_run_ctx;
 struct bpf_net_context;
-struct capture_control;
 struct cfs_rq;
+struct compaction_context;
 struct fs_struct;
 struct io_context;
 struct io_uring_task;
@@ -1328,7 +1328,7 @@ struct task_struct {
 	struct io_context		*io_context;
 
 #ifdef CONFIG_COMPACTION
-	struct capture_control		*capture_control;
+	struct compaction_context	*compaction_context;
 #endif
 	/* Ptrace state: */
 	unsigned long			ptrace_message;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8f5e15af3c4e..344b14a6e4bb 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4709,7 +4709,7 @@ static void __sched_fork(u64 clone_flags, struct task_struct *p)
 #endif
 
 #ifdef CONFIG_COMPACTION
-	p->capture_control = NULL;
+	p->compaction_context = NULL;
 #endif
 	init_numa_balancing(clone_flags, p);
 	p->wake_entry.u_flags = CSD_TYPE_TTWU;
diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..883d1102057a 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2568,6 +2568,7 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 	const bool sync = cc->mode != MIGRATE_ASYNC;
 	bool update_cached;
 	unsigned int nr_succeeded = 0, nr_migratepages;
+	struct compaction_context ctx = {};
 	int order;
 
 	/*
@@ -2594,6 +2595,8 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 			return ret;
 	}
 
+	compaction_context_enter(&ctx);
+
 	/*
 	 * Clear pageblock skip if there were failures recently and compaction
 	 * is about to be retried after being deferred.
@@ -2794,6 +2797,8 @@ compact_zone(struct compact_control *cc, struct capture_control *capc)
 
 	VM_BUG_ON(!list_empty(&cc->migratepages));
 
+	compaction_context_exit(&ctx);
+
 	return ret;
 }
 
diff --git a/mm/internal.h b/mm/internal.h
index de48d84ab65c..3cb66ab63bbc 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -897,6 +897,16 @@ struct compact_control {
 	bool alloc_contig;		/* alloc_contig_range allocation */
 };
 
+unsigned long
+isolate_freepages_range(struct compact_control *cc,
+			unsigned long start_pfn, unsigned long end_pfn);
+int
+isolate_migratepages_range(struct compact_control *cc,
+			   unsigned long low_pfn, unsigned long end_pfn);
+
+#endif /* CONFIG_COMPACTION || CONFIG_CMA */
+
+#ifdef CONFIG_COMPACTION
 /*
  * Used in direct compaction when a page should be taken from the freelists
  * immediately when one is created during the free path.
@@ -914,14 +924,31 @@ struct capture_control {
 	struct page *page;
 };
 
-unsigned long
-isolate_freepages_range(struct compact_control *cc,
-			unsigned long start_pfn, unsigned long end_pfn);
-int
-isolate_migratepages_range(struct compact_control *cc,
-			   unsigned long low_pfn, unsigned long end_pfn);
+struct compaction_context {
+	struct capture_control *capture;
+};
 
-#endif /* CONFIG_COMPACTION || CONFIG_CMA */
+static inline void compaction_context_enter(struct compaction_context *ctx)
+{
+	struct compaction_context *cur_ctx = current->compaction_context;
+
+	barrier();
+	if (!cur_ctx)
+		WRITE_ONCE(current->compaction_context, ctx);
+	else if (ctx->capture)
+		WRITE_ONCE(cur_ctx->capture, ctx->capture);
+}
+
+static inline void compaction_context_exit(struct compaction_context *ctx)
+{
+	struct compaction_context *cur_ctx = current->compaction_context;
+
+	if (cur_ctx == ctx)
+		WRITE_ONCE(current->compaction_context, NULL);
+	else if (ctx->capture)
+		WRITE_ONCE(cur_ctx->capture, NULL);
+}
+#endif
 
 struct cma;
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..6e9be6f9fc0d 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -715,7 +715,12 @@ static inline void set_buddy_order(struct page *page, unsigned int order)
 #ifdef CONFIG_COMPACTION
 static inline struct capture_control *task_capc(struct zone *zone)
 {
-	struct capture_control *capc = current->capture_control;
+	struct compaction_context *ctx = current->compaction_context;
+	struct capture_control *capc;
+
+	if (!ctx)
+		return NULL;
+	capc = ctx->capture;
 
 	return unlikely(capc) &&
 		!(current->flags & PF_KTHREAD) &&
@@ -4176,6 +4181,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 		.page = NULL,
 	};
 	int compact_order = ac->reclaim_compact_order;
+	struct compaction_context ctx = { .capture = &capc };
 
 	if (!compact_order)
 		return NULL;
@@ -4190,8 +4196,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 	 * capture control, in case we are interrupted and the interrupt handler
 	 * frees a page.
 	 */
-	barrier();
-	WRITE_ONCE(current->capture_control, &capc);
+	compaction_context_enter(&ctx);
 
 	*compact_result = try_to_compact_pages(gfp_mask, compact_order,
 					       alloc_flags, ac, prio, &capc);
@@ -4201,7 +4206,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 	 * page pointer, otherwise an interrupt could free and capture a page
 	 * and we would leak it.
 	 */
-	WRITE_ONCE(current->capture_control, NULL);
+	compaction_context_exit(&ctx);
 	page = READ_ONCE(capc.page);
 
 	/*
-- 
2.43.0

