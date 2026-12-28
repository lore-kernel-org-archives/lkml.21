Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469293;
	b=ieEhnUP1FmMOEoIkJHHPCpWCqruoclt6rsv5ouQqiq4iMYaTE9uFxlPMNuFP4W89tiZL
	 igijvIcBd2x/hSY5KW/978Otjao4uTkyCseyynp+3LoLRRMavcKCCgDxuXa7ILunpgr9l
	 Y7hTEjgKx9BCTX8cJ5glEP4gTz0kt3YbylPe+T7o8aEWlPXUr+W4ndwzryChFsNn6Vbfk
	 7fM4Jv2X7BnFsqL4UGamxOa0Ibt5y3XsagqwKvaXccX+cITZmTHicQlP+VNeHoq+h+XA5
	 IqzEizlR+0UwKbNyutyjuZtpcy+MPvkSes4HzUnDj6TP7yUJ+7D+ITWXWzrDiVnGsSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469293;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gX0oYgSd8K47njeHnZNdV2lrFgz4VtSaodfG7LrX80I=;
	b=hDhwWpxnEujqbzWH3fB41cp04O8P4Y18MfEz6IX5dzKOGBbBVxyELNyc9aZXt7po1uhS
	 lHzSW9z1DHs032RN7IFttVOz6psHlqWaw5tV8LaM5WGG17cCnuA1nA+dom4hh5esgtUUu
	 942pxJhsAV7qk1SSb8d3AO/nwPBKnewEuAAvMppNBDjP9oJgG3XfkK+g7zraCscjDhWej
	 EPBugfUSenfN9FvKKTmVwHsmhAs6UJeqYcg7Jh8x5tE6A71SwQPciKxvjaweGhs6XZq8C
	 ItHMvONRmfy+Es+TWoTdQVU7SxhFQHpi+saJC36bT+mPo4Gxogy0OaN//WR5u6OZaMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RV+j680s;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE16A606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE16A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=RV+j680s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=gX0oYgSd8K47njeHnZNdV2lrFgz4VtSaodfG7LrX80I=;
	t=1798469292; x=2113829292; b=RV+j680skZeWWgqqGaBXzfr/mZDd1Qba1LO0xlzTvwL+wlx
	5fccxodCmd6KVhbNMmlnCKrFKiis3dp6T/OQi+8Ibww0OXkOGSV6nwV/IsNduZxdQ9mrI0bnkuZxo
	G7zsXh7AX87cRr61mFjXoY2PxS2joYaTWcWhB8PjXGviT/M523JbZsebIsnZaVeKUUEeG6yN4UDHF
	1vX1Qzp/NNf5mySEUd/yd2YOQTEzsB8YgynT2i4kFg9dR9BFBHEFf/exUQuGUGG2EAt8fDcq7VBom
	WMaGgE5fFglw81eyXZIGEZlGTfN1xpuhGcFr9b2rh4ePwT54Rm2Aj+phu8rXb+WQ==;
Received: from [58.29.145.179] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <changwoo@igalia.com>)
	id 1xiC19-0000000Akwz-3UlO;
	Mon, 28 Dec 2026 15:48:08 +0100
From: Changwoo Min <changwoo@igalia.com>
To: tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com
Cc: david.dai@linux.dev,
	Gavin Guo <gavinguo@igalia.com>,
	kernel-dev@igalia.com,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 2/2] sched_ext: scx_qmap: Cache task_ctx in p->scx.bpf_priv
Date: Mon, 28 Dec 2026 23:47:51 +0900
Message-ID: <20261228144751.613288-3-changwoo@igalia.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228144751.613288-1-changwoo@igalia.com>
References: <20261228144751.613288-1-changwoo@igalia.com>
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

Show how a scheduler uses p->scx.bpf_priv. lookup_task_ctx() runs in most
qmap callbacks and costs a task storage lookup each time. qmap_init_task()
now sets the task_ctx arena pointer in its args, which the kernel installs
when the task switches to qmap, and lookup_task_ctx() takes it with
scx_bpf_task_priv(), falling back to task storage otherwise.

scx_bpf_task_priv() returns 0 for a task that isn't on qmap, e.g. one
that has moved to a sub-sched. So the context lookup_task_ctx() returns
is always qmap's, also without the task's rq lock. As with task storage,
a lockless lookup can still race with qmap_exit_task().

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Changwoo Min <changwoo@igalia.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
---
 tools/sched_ext/scx_qmap.bpf.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/tools/sched_ext/scx_qmap.bpf.c b/tools/sched_ext/scx_qmap.bpf.c
index 3951f1f6e3c6..abd6cec42140 100644
--- a/tools/sched_ext/scx_qmap.bpf.c
+++ b/tools/sched_ext/scx_qmap.bpf.c
@@ -9,6 +9,7 @@
  * - BPF arena for scheduler state.
  * - Core-sched support.
  * - Hierarchical sub-scheduling: delegating cpus to child cgroup schedulers.
+ * - Caching the per-task context in p->scx.bpf_priv.
  *
  * scx_qmap is often used to exercise sched_ext features as they land. It is
  * coupled with the kernel it ships with and uses its sched_ext interfaces
@@ -256,12 +257,22 @@ static s32 pick_direct_dispatch_cid(struct task_struct *p, s32 prev_cid,
  */
 #define QMAP_TOUCH_ARENA() do { asm volatile("" :: "r"(&arena)); } while (0)
 
+/*
+ * qmap_init_task() caches @p's task_ctx in p->scx.bpf_priv, so that
+ * lookup_task_ctx() takes a few loads instead of a task storage lookup.
+ * scx_bpf_task_priv() returns 0 unless @p is on this sched, e.g. when @p has
+ * moved to a sub-sched, and the lookup then falls back to task storage.
+ */
 static task_ctx_t *lookup_task_ctx(struct task_struct *p)
 {
 	struct task_ctx_stor_val *v;
+	u64 priv = scx_bpf_task_priv(p);
 
 	QMAP_TOUCH_ARENA();
 
+	if (priv)
+		return (task_ctx_t *)priv;
+
 	v = bpf_task_storage_get(&task_ctx_stor, p, 0, 0);
 	if (!v || !v->taskc)
 		return NULL;
@@ -650,13 +661,12 @@ void BPF_STRUCT_OPS(qmap_dequeue, struct task_struct *p, u64 deq_flags)
 	}
 }
 
-static void update_core_sched_head_seq(struct task_struct *p)
+static void update_core_sched_head_seq(struct task_struct *p,
+				       task_ctx_t *taskc)
 {
 	int idx = weight_to_idx(p->scx.weight);
-	task_ctx_t *taskc;
 
-	if ((taskc = lookup_task_ctx(p)))
-		qa.core_sched_head_seqs[idx] = taskc->core_sched_seq;
+	qa.core_sched_head_seqs[idx] = taskc->core_sched_seq;
 }
 
 /*
@@ -857,7 +867,7 @@ void BPF_STRUCT_OPS(qmap_dispatch, s32 cid, struct task_struct *prev)
 			if (taskc->highpri)
 				__sync_fetch_and_sub(&qa.nr_highpri_queued, 1);
 
-			update_core_sched_head_seq(p);
+			update_core_sched_head_seq(p, taskc);
 			__sync_fetch_and_add(&qa.nr_dispatched, 1);
 
 			scx_bpf_dsq_insert(p, SHARED_DSQ, slice_ns, 0);
@@ -1059,6 +1069,7 @@ s32 BPF_STRUCT_OPS_SLEEPABLE(qmap_init_task, struct task_struct *p,
 		return -ENOMEM;
 	}
 	v->taskc = taskc;
+	scx_init_task_args_set_priv(args, (u64)taskc);
 	return 0;
 }
 
@@ -1124,17 +1135,15 @@ void BPF_STRUCT_OPS(qmap_dump_cid, struct scx_dump_ctx *dctx, s32 cid, bool idle
 
 void BPF_STRUCT_OPS(qmap_dump_task, struct scx_dump_ctx *dctx, struct task_struct *p)
 {
-	struct task_ctx_stor_val *v;
 	task_ctx_t *taskc;
 
 	QMAP_TOUCH_ARENA();
 
 	if (suppress_dump)
 		return;
-	v = bpf_task_storage_get(&task_ctx_stor, p, NULL, 0);
-	if (!v || !v->taskc)
+	taskc = lookup_task_ctx(p);
+	if (!taskc)
 		return;
-	taskc = v->taskc;
 
 	scx_bpf_dump("QMAP: force_local=%d core_sched_seq=%llu",
 		     taskc->force_local, taskc->core_sched_seq);
-- 
2.98.0

