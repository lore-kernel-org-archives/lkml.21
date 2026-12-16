Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412040;
	b=fmnEMkUNvrfAVUEqqTF6CJEiP7BYPM5/4i5Hp96RnE+AGr1LFWgr0b1Ihd24BNFb65qb
	 BvCUI9CKhquABMfQ2tKQWQiXL98VtDZuB7oByTjveLF4fSMCjq+ipcwCnd1SBeY1BAwJH
	 V2RWg+ByjNuP53sQ1Q4WRdbRVVxuJjucL1n7YMSAYkTJhj8ca8qdk0ebVRo3n7BZQdy9v
	 0JtmTpjSZWW+lwaYCBuJuXc6HYWMvrvfHLmDnohnqWhZWtgCcTZJXrHazC5fmJ3aQLJzr
	 AyfbPKQxLwwcVM8xqA1Whe6E9VGyI/YSBVuqhzDYkwQ8MszwYhA+R9pKc6/53vWClng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412040;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zpv6DysSozMn54kwM8Eotk2PZRIwwKwck3px5q3kg/8=;
	b=LDsMTUtYP11ReP9nyv0lrgC44WXve2UeeqzlysPTETaRm5fw0E3AToyyMeBwUG+ei96P
	 qoHbQMCp6fmespeTRDFETP/rKXuPofqAzbstllr+/spKwTbvfOIrWgqwo82mNsLmc5cbX
	 K8lr3cFYVfJWx3PY24hQOT5ilMWgRB6KDorA2MubHzIFD8nt8nxpCOwyDWUvpk2IXs2Bs
	 I6VLF9dvDCxTR2RmFC9JsPHgb5wnwQAtZbMsLhR7Ko01bl78R2+EjDgL5fR3svJ6YNuLj
	 ybXhZddW8nHbL1j+ExFtqoj7WYFe88598t656uqPMYCG3RmCiuGB7Z2suSrtLiERsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0ySzreys;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=p1D99kMf;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F47606A31F;
	Wed, 16 Dec 2026 09:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F47606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0ySzreys;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=p1D99kMf
Date: Wed, 16 Dec 2026 09:07:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797412038;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zpv6DysSozMn54kwM8Eotk2PZRIwwKwck3px5q3kg/8=;
	b=0ySzreysKnOHdheyKKcamFNRl2L5EIqTYw97WOTC3tQindoDnx62sc5rr4EwpaIYzGeq8m
	gmvms7nJMdAp1zRgwUoEz9wlXB62PNIPlQrfaXOlm6J7KSYP8WMy7qtkpfe9U6aFjtCGjY
	sdayGR28bfFxaMUk0WqGlNAVCETEu9WSdd8O9Cf+7G9diGHPkx5Ozr3+pwhaIU1uH6vDqv
	ObM0yi0oknNL25Y40++/B+hY1x0Urr+LYaz2aPP/vYfnZmwAjx2xRJYSpwuNP3vH9SUJ6+
	Oey7q/sZDrCuImoqn6+sW8paWJvjBXZngsQotEt2hIaXH6+pQjIp7hg1yGECLA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797412038;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zpv6DysSozMn54kwM8Eotk2PZRIwwKwck3px5q3kg/8=;
	b=p1D99kMfrOm1orflej7r7T2h4jxwPwfdkqHgBmz6DIkjrvcvP77gzvXalwjdK9eiIdpzlh
	Nf2aSMbUzg27fdCQ==
From: "tip-bot2 for Tejun Heo" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/core: Don't lower rq->next_class in
 proxy_reset_donor()
Cc: Tejun Heo <tj@kernel.org>, "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261102192907.2177529-1-tj@kernel.org>
References: <20261102192907.2177529-1-tj@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741203779.3929465.5556938446979553140.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     e604ec6f3c03a222d3d17e2458c05307e9efac91
Gitweb:        https://git.kernel.org/tip/e604ec6f3c03a222d3d17e2458c05307e9e=
fac91
Author:        Tejun Heo <tj@kernel.org>
AuthorDate:    Mon, 02 Nov 2026 09:29:07 -10:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Wed, 16 Dec 2026 09:55:47 +01:00

sched/core: Don't lower rq->next_class in proxy_reset_donor()

A pick that drops the rq lock, sched_balance_newidle() or
do_pick_task_scx(), first lowers rq->next_class to its own class if it's
above. After relocking, it restarts if rq_modified_above() shows a higher
class wakeup. proxy_reset_donor() sets next_class to rq->curr's class
unconditionally and can lower it in that window. With a sched_ext task as
rq->curr:

1. fair's queue is empty and sched_balance_newidle() drops the rq lock with
   next_class at ext from the last pick.
2. An RT wakeup raises next_class to rt and calls resched_curr().
3. rq->donor, which proxy exec migrated to this CPU, wakes up.
   proxy_needs_return() calls proxy_reset_donor(), which sets next_class
   back to ext.
4. rq_modified_above() sees nothing above fair, sched_ext returns a task and
   __schedule() clears need_resched. The RT task runs only at the CPU's next
   schedule.

This needs a sched_ext donor. With a fair donor, fair's queue isn't empty
and newidle doesn't run, and RT and DL donors are picked before fair. Proxy
exec with sched_ext became possible with c6fe97c34a1a ("sched: Allow
enabling proxy exec with sched_ext").

Only raise next_class in proxy_reset_donor(). next_class above rq->curr's
class is what wakeup_preempt() leaves after any higher class wakeup, and the
->wakeup_preempt() methods ignore a donor of another class since
fa02b2868420 ("sched/core: Fix inter-class wakeup_preempt()"). The
resched_curr() in proxy_reset_donor() makes the next pick set next_class.
The raise stays so that rq_modified_above() still catches a reset to a curr
of a higher class.

Fixes: c6fe97c34a1a ("sched: Allow enabling proxy exec with sched_ext")
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261102192907.2177529-1-tj@kernel.org
---
 kernel/sched/core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b5..4fa1c4b 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3838,7 +3838,12 @@ static inline void proxy_reset_donor(struct rq *rq)
 	WARN_ON_ONCE(rq->donor =3D=3D rq->curr);
=20
 	put_prev_set_next_task(rq, rq->donor, rq->curr);
-	rq->next_class =3D rq->curr->sched_class;
+	/*
+	 * A pick that dropped the rq lock checks next_class after relocking to
+	 * catch a higher class wakeup, see rq_modified_above(). Don't lower it.
+	 */
+	if (sched_class_above(rq->curr->sched_class, rq->next_class))
+		rq->next_class =3D rq->curr->sched_class;
 	rq_set_donor(rq, rq->curr);
 	zap_balance_callbacks(rq);
 	resched_curr(rq);
