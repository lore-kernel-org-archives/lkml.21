Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731995;
	b=KI4I49bxIgGR3dc+GdKvYTKPzdgBlwYlIlzl6Y5EP27wv4D90sQ1Sq5B9OmT5hjn1wJ0
	 Wrv83pGHd1TDGNnk7cdJO6j3Z4BgFW3upAaKwvPrt0NOe1oVMZX+kqQCYDof1bE12OhMK
	 StsggXji8eh33SGsYVQzQCaCiT8woZb/QmXrngS9wJ7wgUHNgrvm2Dy71qRnNPPupFdie
	 hY4NzQ1CoTVVe0GpQNye1sgfENGtpUaZrCgfpzI7daFHuwE4PBIkiYjTCuTg458pdp+uz
	 TGGJKBPsgtpojUfFwr0LU/wmvEsAwFobfymptkD4Uq/+OFD/z4CwDYBxyvLU6Td+hSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jWXNrXaVc4d/G+QisuZLvnc66uKaE9peu/JpuSycX6Y=;
	b=17p01wkyXAWR8DiEkAZcLfexnzGmfdv1ekET67qZB9RlqL7s1q1taQ2QdBM7lGhRHtsQ
	 p0Q61Roi399QYxGZGFHtGYryuhpBYcEan+bd1aGyRYpKLSiKfK53GAOwv8ZWPIowELaJi
	 zdRiDU6OuyMkXr5zBDD0Gdm5Lr9zLonzPRqcY4OdPSI1H77oyoXUAg7TrR0B4cLBWrobJ
	 zqjuNlNOOOTb9WmDCm9IkxyaosHO0H2uDoLinWOsoBbxkYJqfvmo+cGHwLTahfi8fW5IG
	 CLyBLPjqLgwYVs/HmS1NqLVVyQrMSgAc7YkB0RN9lkoG1kxabE8aeaqbbgys1pRMUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7GuJlrh;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14D9606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:13:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14D9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f7GuJlrh
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4dddb4066baso415068f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796731993; x=1797336793; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWXNrXaVc4d/G+QisuZLvnc66uKaE9peu/JpuSycX6Y=;
        b=f7GuJlrh0tmNpsOtFpUPSDJPLuRuCCSOiLRgOdNg2+o/JuFv1f1fY0kpcGydIimCMz
         efLSPELTHuLYtKM2kf7AV4VaTh5ZvbMARy0LwFP4ZoMRAOweblBVxzONNZob+K29ly5y
         5UVpbSfiaixrG4i8aePFIYWsU9chmX5sgxmySw63hkWd/WP66tDjVgeLPTOfA93Y5Etc
         CC14lUxd3m8HHRMh3Zq+gKwmjkmncqc6WyQYADDmc/cqPHFTWCjHp8L01XXdixPWV8yA
         oayLeAwORp5OAAJHAG6KjcSLssXnJPexMDcI+aJnbZowLYSGgx2Q1CJ6CgYBDqR3DIZY
         vjuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731993; x=1797336793;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWXNrXaVc4d/G+QisuZLvnc66uKaE9peu/JpuSycX6Y=;
        b=QnUhJsFhlRfDcrmUby+s93mvsLjDKnQBAQzWYluedVUUmYlsX2gpC2XBfowWf6sbH6
         3XaJucpIqs9z47EILi7MiB6K/N1+cPqIYx9EujQVjhVBUDj7BBjlQfJJoEJOHSLxYg4C
         4lNuaAt4zJs/Eoi/fUgm/i55C8JSzXLeMsfY9zD6Z8mTnF1eQFJWjaxYRVLG6tuNEAo/
         FdodDmYvCF+RTeeTVEsBk77WHzY5e5koLCraI4Gp1pj7YviLhNw6eX5rS+OhYVXE8uen
         vd5RTNh1BmLjiAxr5RRqU2S161pjdtGiHLWDOObq/Au8VL126YBMKtOXjWEVFaOFm0g+
         V64g==
X-Forwarded-Encrypted: i=1; AL+hErGxLXLPlI0SlGGpns2s+y5Ek7fFTiXBwkN/suOQ2zBpDedYCtdPATP/zzKdOzHIFbZ9nSUI2j2W2fe9Abs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD2sBX+3R6ydkr37RddWjYNMmZ3PA/iIhQx343iO86D+raek81
	5KekI09qirmP9QdnCMPD/wm8uu9ICVbQI1wo7FKupXwqL1H3Su+jQ/ejdXRbzP6cKeXCoMKWRRU
	ePBTjBI/9JpiB4A==
X-Received: from wrpg13.prod.google.com ([2002:adf:f3cd:0:b0:48f:c51a:3a5f])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4a08:b0:499:527f:ce55 with SMTP id ffacd0b85a97d-4dd83ddb9bamr5588261f8f.27.1796731993036;
 Tue, 08 Dec 2026 04:13:13 -0800 (PST)
Date: Tue,  8 Dec 2026 12:13:09 +0000
In-Reply-To: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208120928.224840-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208120928.224840-4-jpiecuch@google.com>
Subject: [PATCH 6.18.y v2 3/3] sched_ext: Fix this_rq() assumptions in
 dispatch kfuncs
From: Kuba Piecuch <jpiecuch@google.com>
To: stable@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>, Andrea Righi <arighi@nvidia.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Kuba Piecuch <jpiecuch@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 3dd52416e44a70bc993adb96d2e0d71b9ea21359 ]

Under core scheduling, dispatch runs from within the core-wide pick and can
target a sibling rq, so ops.dispatch() may execute on a CPU different from
the dispatched rq's. Several kfunc paths assumed the two always coincide:

- scx_dsq_move() decided whether an rq lock is held by testing this_rq()'s
  rq flags and lock-danced accordingly. A dispatch for a sibling took the
  unlocked-context branch and acquired the source rq lock on top of the
  already held dispatched rq lock which could deadlock.

- scx_bpf_sub_dispatch() dispatched this_rq() with its stashed
  sub_dispatch_prev, which is NULL when dispatching for a sibling.

- finish_dispatch(), scx_bpf_dsq_reenq() and scx_bpf_dsq_nr_queued()
  resolved SCX_DSQ_LOCAL to this CPU's local DSQ rather than the dispatched
  rq's. The latter two are callable from other rq-locked operations too,
  where SCX_DSQ_LOCAL now likewise resolves to the op's rq. This changes
  behavior also without core scheduling, e.g. for ops.enqueue() running a
  remote wakeup on the waking CPU, and is intended: which CPU happens to
  execute an operation is incidental, the op's rq is what it is operating
  on, and the resolution now matches the insert side where SCX_DSQ_LOCAL
  dispatches land on the task's rq.

Use the rq tracked by scx_locked_rq(), which is set to the dispatched rq
around ops invocations and NULL in unlocked contexts.

Fixes: 4c95380701f5 ("sched/ext: Fold balance_scx() into pick_task_scx()")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: The bug affects 6.18.y because balance_scx() runs
  balance_one() for SMT sibling rqs under core scheduling since commit
  7b0888b7cc19 ("sched_ext: Implement core-sched support"). Adapted path
  to kernel/sched/ext.c, kept scx_breather(), and dropped the
  scx_bpf_sub_dispatch() and scx_bpf_dsq_reenq() hunks which do not exist
  in 6.18.y. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext.c | 45 ++++++++++++++++++++++++++-------------------
 1 file changed, 26 insertions(+), 19 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index e22b8326a966..bd1d84f8179b 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2082,7 +2082,7 @@ static void finish_dispatch(struct scx_sched *sch, struct rq *rq,
 
 	BUG_ON(!(p->scx.flags & SCX_TASK_QUEUED));
 
-	dsq = find_dsq_for_dispatch(sch, this_rq(), dsq_id, p);
+	dsq = find_dsq_for_dispatch(sch, rq, dsq_id, p);
 
 	if (dsq->id == SCX_DSQ_LOCAL)
 		dispatch_to_local_dsq(sch, rq, dsq, p, enq_flags);
@@ -5818,9 +5818,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 {
 	struct scx_sched *sch = scx_root;
 	struct scx_dispatch_q *src_dsq = kit->dsq, *dst_dsq;
-	struct rq *this_rq, *src_rq, *locked_rq;
+	struct rq *p_rq, *src_rq, *locked_rq;
 	bool dispatched = false;
-	bool in_balance;
 	unsigned long flags;
 
 	/*
@@ -5836,19 +5835,23 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 		return false;
 
 	/*
-	 * Can be called from either ops.dispatch() locking this_rq() or any
-	 * context where no rq lock is held. If latter, lock @p's task_rq which
-	 * we'll likely need anyway.
+	 * Can be called from either ops.dispatch() holding the dispatched rq's
+	 * lock or any context where no rq lock is held. If latter, lock @p's
+	 * task_rq which we'll likely need anyway.
 	 */
 	src_rq = task_rq(p);
 
 	local_irq_save(flags);
-	this_rq = this_rq();
-	in_balance = this_rq->scx.flags & SCX_RQ_IN_BALANCE;
 
-	if (in_balance) {
-		if (this_rq != src_rq)
-			switch_rq_lock(this_rq, src_rq);
+	/*
+	 * Under core scheduling, dispatch can run for a sibling rq, so the
+	 * locked rq is not necessarily this CPU's.
+	 */
+	locked_rq = scx_locked_rq();
+
+	if (locked_rq) {
+		if (locked_rq != src_rq)
+			switch_rq_lock(locked_rq, src_rq);
 	} else {
 		raw_spin_rq_lock(src_rq);
 	}
@@ -5860,7 +5863,7 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	 */
 	scx_breather(src_rq);
 
-	locked_rq = src_rq;
+	p_rq = src_rq;
 	raw_spin_lock(&src_dsq->lock);
 
 	/*
@@ -5876,7 +5879,7 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	}
 
 	/* @p is still on $src_dsq and stable, determine the destination */
-	dst_dsq = find_dsq_for_dispatch(sch, this_rq, dsq_id, p);
+	dst_dsq = find_dsq_for_dispatch(sch, locked_rq ?: this_rq(), dsq_id, p);
 
 	/*
 	 * Apply vtime and slice updates before moving so that the new time is
@@ -5889,14 +5892,14 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 		p->scx.slice = kit->slice;
 
 	/* execute move */
-	locked_rq = move_task_between_dsqs(sch, p, enq_flags, src_dsq, dst_dsq);
+	p_rq = move_task_between_dsqs(sch, p, enq_flags, src_dsq, dst_dsq);
 	dispatched = true;
 out:
-	if (in_balance) {
-		if (this_rq != locked_rq)
-			switch_rq_lock(locked_rq, this_rq);
+	if (locked_rq) {
+		if (locked_rq != p_rq)
+			switch_rq_lock(p_rq, locked_rq);
 	} else {
-		raw_spin_rq_unlock_irqrestore(locked_rq, flags);
+		raw_spin_rq_unlock_irqrestore(p_rq, flags);
 	}
 
 	kit->cursor.flags &= ~(__SCX_DSQ_ITER_HAS_SLICE |
@@ -6328,6 +6331,10 @@ __bpf_kfunc void scx_bpf_kick_cpu(s32 cpu, u64 flags)
  *
  * Return the number of tasks in the DSQ matching @dsq_id. If not found,
  * -%ENOENT is returned.
+ *
+ * %SCX_DSQ_LOCAL resolves to the local DSQ of the rq the current scheduler
+ * operation is locked to - e.g. the rq being dispatched for in ops.dispatch() -
+ * or the calling CPU's when no rq is locked.
  */
 __bpf_kfunc s32 scx_bpf_dsq_nr_queued(u64 dsq_id)
 {
@@ -6344,7 +6351,7 @@ __bpf_kfunc s32 scx_bpf_dsq_nr_queued(u64 dsq_id)
 	}
 
 	if (dsq_id == SCX_DSQ_LOCAL) {
-		ret = READ_ONCE(this_rq()->scx.local_dsq.nr);
+		ret = READ_ONCE((scx_locked_rq() ?: this_rq())->scx.local_dsq.nr);
 		goto out;
 	} else if ((dsq_id & SCX_DSQ_LOCAL_ON) == SCX_DSQ_LOCAL_ON) {
 		s32 cpu = dsq_id & SCX_DSQ_LOCAL_CPU_MASK;
-- 
2.56.1.987.g2ec0ab4260-goog

