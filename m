Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016172;
	b=BifQChO+gdX6kSVTG0U7cB1Z8AMGyr1o887GIvktcyaE0ppgktidaTf+GUYsYxZ8PW5X
	 QLi3bmyVNrVaxHcICKhmCjcnaLzjTZOFzuK0mJZ7JuxzXratyfdazB8HlL4AWQNRaQcu5
	 sES7Y/iz12eQUxv3cADkZPX3VCPJuaKUPejk7iLMf2MAhRtvprkNFGyppOGsSSspjNl+k
	 y2A9VwN7Owkh+Mt/ygWqb0aBOgpokFC8dRNZtQygf53o+0pLOUMeqyUTiyTzscalu7fjU
	 Un4iP9a7T5KB89DuQ6Q71lw9vIdjI7Mrnj1qkF37zoTkzf9Bj92zO8rLOzGNo36jdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FcILjeOfbDiScLN7yyexe6O0e9L1rjy76xI6FavrgZA=;
	b=kymvhpzymBMzlFkytSDApQ04nJrkhopHKjmhRaCBtm585nybNy4fldQwuYA0s7cfIb5I
	 RUeweQNLrjZFTk+ZA3TTqcYT18OPh2v59C4JaZ2pDTVLpY8mgfkk6zzcEZdm44flXuXIG
	 YQGh6sliWrxlLWtHFG/EmyPy6OnzEZiu4T1zpW4eDS71PIqSx8/M4slSabPCkOzwOFng/
	 iTspaUx8oBT4v38apDx/VHJmCvQGdzjoEkXcy0mmEBYDMr0KvOfRvG7ue0rPZNFZ0NDIl
	 0aD/GIuDT09L7rGP0R83Cb0WqpPJOVL3uScAOgODaKNUZn9jtdgt05nWscPNkvxwEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cn3vGxO7;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C348F606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C348F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cn3vGxO7
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5276e8e301so69529966b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016170; x=1797620970; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FcILjeOfbDiScLN7yyexe6O0e9L1rjy76xI6FavrgZA=;
        b=Cn3vGxO72njp24bNgYvgOhVvw5sdzGjREIJRB36AmtYMGieDH+jv52ApJm6gVY9NJa
         TbSnu7/ggLFy34AJRi9RNrnE/GmTLocy5qixHbVhxkNfuVmBprfrjPOAW7ZMzGxVAvf3
         9NVulj1zNpDzShRUASDr3pAsS2SUWwn3nRP9DbG8Da1jWBeItXaiFaj9/4wHS41LE4Bn
         14WZALNPVcu8JcjAG0roZeNj1EX/B9hUk9I5HsKm3TgXicFGswfdgcYQN93uyFYw0btq
         lJTwvyGy44VNS9QKDmyhF1tLxE/I73970YoYh38pMv1DEcwZZdYXXjZbJMFVh0lH21xQ
         q1bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016170; x=1797620970;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FcILjeOfbDiScLN7yyexe6O0e9L1rjy76xI6FavrgZA=;
        b=O0hP1e4YrRKsHSa8884uLLDTBfqVAGl7Wx+bWT7qBFagRKhuZNlw0MGNWyt2x+UeDV
         ZWy/13kmOcgcVcWK8KBQoC1HlIIeT4EoDBjvY9cm5PMakOM1mdskl0C+TaDkxKFHFmuD
         Dahr8nn2LOPcNh0SVCmB9GW6fQlUFfS9eLaqXNis7Sl81MvvvKFI2letlK+2lbtMTJfT
         CVpuMFfRoCwyiDrKt/RuidfFXczQl3hJAoWIZE1c6T2ow86Gfge3wS6imotu/GiKzcIA
         VeoCDyThxj2K7AItKtH6MvqTrjmRB9DPump/7cvzx7EFlhE6HNSW4JqqfHrnKS73bR0W
         6Thw==
X-Forwarded-Encrypted: i=1; AL+hErH66/pz9OTTgzo3KGvqbr0YrIFOG9LizFPvZOB0ptf8zu0nhvsiFjRZe+gXf+SYzyRaCwLLDSNu6IofRL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uErog9MhcBI67/xAAAek/9zBMUnYQ6TBojm6rQ6zljT+Wj+Wnr5
	TxAaTUJULnkxJ8GvyGwwSBeYXTUSw7ox0OgyRuGl//eRxpr+Hd88CYMz+NOMXN+rdtGHdmzVkZq
	J6DYQT/dTaxh/HA==
X-Received: from ejbks25.prod.google.com ([2002:a17:906:f859:b0:c3f:e2e4:401c])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:96a5:b0:c55:8da8:cd4f with SMTP id a640c23a62f3a-c55d0cc29e5mr253775166b.2.1797016170006;
 Fri, 11 Dec 2026 11:09:30 -0800 (PST)
Date: Fri, 11 Dec 2026 19:09:25 +0000
In-Reply-To: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190756.2674089-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190756.2674089-3-jpiecuch@google.com>
Subject: [PATCH 2/4] sched_ext: Factor out __dispatch_one() from dispatch_one()
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Split dispatch_one() into __dispatch_one() and a dispatch_one() wrapper.
__dispatch_one() computes and returns the scx_dsp_verdict directly, and
dispatch_one() owns SCX_RQ_IN_DISPATCH and the post-dispatch IMMED
reenqueue check. This removes the has_tasks label and the duplicated
flag-clear exit path.

No functional change.

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 52 ++++++++++++++++++++----------------------
 1 file changed, 25 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 6872d9e30d93..e52bf1b4f18f 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -3436,15 +3436,12 @@ static inline void maybe_queue_balance_callback(struct rq *rq)
 	rq->scx.flags &= ~SCX_RQ_BAL_CB_PENDING;
 }
 
-static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev)
+static enum scx_dsp_verdict __dispatch_one(struct rq *rq, struct task_struct *prev)
 {
 	struct scx_sched *root_sch = scx_root_protected_live();
 	enum scx_dsp_verdict verdict;
 	s32 cpu = cpu_of(rq);
 
-	lockdep_assert_rq_held(rq);
-	rq->scx.flags |= SCX_RQ_IN_DISPATCH;
-
 	scx_process_sync_ecaps(rq, prev);
 
 	if ((root_sch->ops.flags & SCX_OPS_HAS_CPU_PREEMPT) &&
@@ -3461,10 +3458,8 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 	}
 
 	/* the ecaps sync may have dropped the rq lock */
-	if (scx_dsp_prev_stale(rq, prev)) {
-		verdict = SCX_DSP_RETRY;
-		goto has_tasks;
-	}
+	if (scx_dsp_prev_stale(rq, prev))
+		return SCX_DSP_RETRY;
 
 	if (prev->sched_class == &ext_sched_class) {
 		update_curr_scx(rq);
@@ -3495,25 +3490,21 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		 * scheduler wants to handle this explicitly, it should
 		 * implement ->cpu_release().
 		 */
-		if ((prev->scx.flags & SCX_TASK_QUEUED) && prev->scx.slice) {
-			verdict = SCX_DSP_PREV;
-			goto has_tasks;
-		}
+		if ((prev->scx.flags & SCX_TASK_QUEUED) && prev->scx.slice)
+			return SCX_DSP_PREV;
 	}
 
 	/* if there already are tasks to run, nothing to do */
-	if (rq->scx.local_dsq.nr) {
-		verdict = SCX_DSP_LOCAL;
-		goto has_tasks;
-	}
+	if (rq->scx.local_dsq.nr)
+		return SCX_DSP_LOCAL;
 
 	verdict = scx_dispatch_sched(root_sch, rq, prev, false);
 
 	/* scx_dispatch_sched() may have dropped the rq lock */
 	if (scx_dsp_prev_stale(rq, prev))
-		verdict = SCX_DSP_RETRY;
+		return SCX_DSP_RETRY;
 	if (verdict != SCX_DSP_NONE)
-		goto has_tasks;
+		return verdict;
 
 	/*
 	 * Didn't find another task to run. Keep running @prev unless its own
@@ -3527,8 +3518,7 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		if ((!(prev_sch->ops.flags & SCX_OPS_ENQ_LAST) ||
 		     scx_bypassing(prev_sch, cpu)) && scx_task_can_stay_on_cpu(rq, prev)) {
 			__scx_add_event(prev_sch, SCX_EV_DISPATCH_KEEP_LAST, 1);
-			verdict = SCX_DSP_PREV;
-			goto has_tasks;
+			return SCX_DSP_PREV;
 		}
 
 		/*
@@ -3554,15 +3544,22 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 		 * would come after the pick settled on idle. Keep it running on
 		 * the remainder here.
 		 */
-		if (unlikely(prev == scx_rescuee(rq)) && scx_rescue_keep(rq, prev)) {
-			verdict = SCX_DSP_PREV;
-			goto has_tasks;
-		}
+		if (unlikely(prev == scx_rescuee(rq)) && scx_rescue_keep(rq, prev))
+			return SCX_DSP_PREV;
 	}
-	rq->scx.flags &= ~SCX_RQ_IN_DISPATCH;
+
 	return SCX_DSP_NONE;
+}
+
+static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev)
+{
+	enum scx_dsp_verdict verdict;
+
+	lockdep_assert_rq_held(rq);
+	rq->scx.flags |= SCX_RQ_IN_DISPATCH;
+
+	verdict = __dispatch_one(rq, prev);
 
-has_tasks:
 	/*
 	 * @rq may have extra IMMED tasks without reenq scheduled:
 	 *
@@ -3576,7 +3573,8 @@ static enum scx_dsp_verdict dispatch_one(struct rq *rq, struct task_struct *prev
 	 * - When dispatch keeps @prev, even a lone IMMED task queued during the
 	 *   dispatch can't run right away.
 	 */
-	if (unlikely((rq->scx.local_dsq.nr > 1 || verdict == SCX_DSP_PREV) &&
+	if (verdict != SCX_DSP_NONE &&
+	    unlikely((rq->scx.local_dsq.nr > 1 || verdict == SCX_DSP_PREV) &&
 		     rq->scx.nr_immed))
 		scx_schedule_reenq_local(rq, 0);
 
-- 
2.56.1.987.g2ec0ab4260-goog

