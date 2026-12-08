Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738886;
	b=KRZx+g9jOcnPKTxEJlmnaBaR4KIVun5hsaguiDj85ytCD633N9iZLvSy7CAVGyPKcV+X
	 04ElepUnLoFWbokrUA+3Pe9ROEexzMaezuVaFpMzKzOCSlxnvfEPT52BjFwszSIFZ5sP0
	 k3h1MAfHXFuatySHwGoAyWspEuFHgbBg7pu7X5zZNXhbwcV0KobkEkzfyMVMt0NJlWl82
	 7omBfFYWLi3PW0B9pHyqCh6p5hyTEj5PYq35Abbw3A7IDzDDZOwZoKaSsMOb1OQRfxBGC
	 fE0cDJkmGr6x6JJX2FRd55JHfUCgqMjKr4UMA7BsJv6PnQ9w6PUzzXFdy7wD/L7iJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738886;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=nN7jqg7o59e1JzP0cJAGqBgMzIENssSKMU0P2zs4/pY=;
	b=18rNDx5z/xxoHAVgCmDyQ1w9RL2LMUpJXYR/DzoDnRaY83y0sVqjxhUuDaZ06bJfbFPH
	 Co3TaESHRNeVcYwtSh9kwN9mMSXyZGjbW8hOnK5AH1z5Y9ZQe2OIcuDMPPyEOq+Ns0L82
	 IildO8/jF+lv4nwaXu7iCqqsxENriFaUwWK1kt02ysrNrdwd95ug/snzM4O5RkOrc7g5F
	 d0dQxcvpHtpR/3O/wSiFxElOIuD8LFFAMFAd+iHwqLrBqkNccl9WqzxpwxpND8W1qtQut
	 pN3xlW0Ef7q+4UMD5fPlmnhKyjNSBFHlN4/y7CpA9KvEy0gBayc1HmOs1fQ1VuIrcjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Gn4RtwDP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nehO0upc;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2E7606C081;
	Tue,  8 Dec 2026 14:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2E7606C081
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Gn4RtwDP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nehO0upc
Date: Tue, 08 Dec 2026 14:07:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738878;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nN7jqg7o59e1JzP0cJAGqBgMzIENssSKMU0P2zs4/pY=;
	b=Gn4RtwDPtLvCHdjLdh7XGxbSVtEijfKdQVR5BpIMxRlSiDBy9Kmp+aMBQkquDD8mxMcHwy
	tspaJlp9XGFSjIX0QD77CGVq5ZfpJ/bOxNp3Z/l7yDSz5FnQTOdhuYvPEOqAIoUJV6bf7o
	JAZqEXcxyqSwdVg8XkZ0z4R6aVh1j7tp86hkr5k4Avch3Jny1x90e3l5uhAW8/cf9Ec/5f
	phji9wpnsd1qdTZpB9YGAHt9RKqHj5FposjlrNYcm54ICd/RA1HLkV+lazcHn+i25bHOT8
	LT2Bqq6F6M+0BmYPkYspidcUvA0srJzUI0P1tNtuiG9sKIMgH6UaSC6TqQsoxQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738878;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nN7jqg7o59e1JzP0cJAGqBgMzIENssSKMU0P2zs4/pY=;
	b=nehO0upcBQWMmDhZvBjCfhEXZvEO0iKhByN25mthbMzjS/Zy6+xEJXF3nTPneqS0WKhVtM
	AKJkie/wmi0YcwAw==
From: "tip-bot2 for Peter Zijlstra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/fair: Don't let task_tick_fair() IPI isolated CPUs
Cc: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Valentin Schneider <vschneid@redhat.com>, Ingo Molnar <mingo@kernel.org>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125105313.3874773-1-vschneid@redhat.com>
References: <20261125105313.3874773-1-vschneid@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673887620.2286038.12993439942659093513.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     458264ed20fed9548141a379360ba2528b8959b9
Gitweb:        https://git.kernel.org/tip/458264ed20fed9548141a379360ba2528b8=
959b9
Author:        Peter Zijlstra <peterz@infradead.org>
AuthorDate:    Wed, 25 Nov 2026 11:53:13 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:53:20 +01:00

sched/fair: Don't let task_tick_fair() IPI isolated CPUs

While testing some CPU isolation / NOHZ_FULL stuff I stumbled on something
like so:

  kworker/u289:5-241489 [001] d..3.  2963.728734: ipi_send_cpu:         cpu=
=3D6 callsite=3Dtask_work_add+0x84 callback=3D0x0
  kworker/u289:5-241489 [001] d..3.  2963.728735: kernel_stack:         <stac=
k trace >
  =3D> trace_event_raw_event_ipi_send_cpu (ffffffffa6d7ba45)
  =3D> kick_process (ffffffffa6d827a2)
  =3D> task_work_add (ffffffffa6d645c4)
  =3D> task_tick_fair (ffffffffa6d9cfbe)
  =3D> sched_tick_remote (ffffffffa6d84c69)
  =3D> process_one_work (ffffffffa6d5d57b)
  =3D> worker_thread (ffffffffa6d5e1af)
  =3D> kthread (ffffffffa6d66e85)
  =3D> ret_from_fork (ffffffffa6cb3f2b)
  =3D> ret_from_fork_asm (ffffffffa6c7741a)

In this case CPU6 is isolated via isolcpus=3D, and is executing a single pure
userspace task, so should be fully leveraging dynticks.

However, because that task is SCHED_OTHER, housekeeping CPUs periodically
handle a sched_tick_remote() on its behalf, and end up kicking that task
out of userspace to run the task_cache_work().

task_tick_numa() causes the same pattern, one or the other may show up
depending on the timing of their respective balancing periods.

Let task_tick_fair() recognize when it is run against a fully isolated
CPU (no sched_domain) and return early to skip the load-balancing related
functions.

[Switched from RD to SD check]

Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Valentin Schneider <vschneid@redhat.com>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261125105313.3874773-1-vschneid@redhat.com
---
 kernel/sched/fair.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 49af8c7..9eb21d2 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4588,6 +4588,9 @@ static void task_tick_numa(struct rq *rq, struct task_s=
truct *curr)
 	struct callback_head *work =3D &curr->numa_work;
 	u64 period, now;
=20
+	if (!static_branch_unlikely(&sched_numa_balancing))
+		return;
+
 	/*
 	 * We don't care about NUMA placement if we don't have memory.
 	 */
@@ -15396,15 +15399,17 @@ static void task_tick_fair(struct rq *rq, struct ta=
sk_struct *curr, int hrtick)
 	if (hrtick)
 		return;
=20
-	if (static_branch_unlikely(&sched_numa_balancing))
-		task_tick_numa(rq, curr);
+	task_tick_core(rq, curr);
=20
+	 /* If there is no SD; there is no balancing, and none of this matters */
+	if (!rcu_dereference_sched_domain(rq->sd))
+		return;
+
+	task_tick_numa(rq, curr);
 	task_tick_cache(rq, curr);
=20
 	update_misfit_status(curr, rq);
 	check_update_overutilized_status(task_rq(curr));
-
-	task_tick_core(rq, curr);
 }
=20
 /*
