Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638460;
	b=ISBGYshgMw+jzarHbpXN/d8IGDjw31vQhNXONAr+aNeAuGhqT7Q+krcAVL7Zi+NfGffb
	 GbjBnRHla51ZTGJxfopvD42DRKC9dSxpM7X5sO0XNo1NLijo5WLDGsWHHVGe7dQIuncHg
	 4RHeWkRv0aGguggPYyGvLS8hFvbttMUIOSLMpyUuMG8QM+iiFrnJVLLZtBGLKkO+40d+C
	 z5J4X6pmU2Jxvse2xcbK+cGsLF+xjvWy4uhBCNpsczAaNUmC4XanBZlkgRsrsZa3sQm2J
	 AnfJqNcjC5rPNUhtbKwKdy/CTlLBp/5cZCGKki8ptWaLcKjEfBNBQWh2+WsNiJsqDHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638460;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=iWdJZUL1/O4vLdlmMdTLqTfYEHxjOl+bv3qP+N3E5Jw=;
	b=JxxcG4T9kWHyAg7d4gPLeM/p3RThR4K1s9Dea02hFlqd1oljhZqdLVrHHb0Lkq+3QJhQ
	 2RxUaIx5DZvEGlQZ7jAfBWDeZ8+D9Vr5gpXtZzvJFIiei+iOgIf8OTtd7BpdVl2S47Pov
	 4YKkI9CVLk4MbecYDy5KBNlc1RcsBJ4XSRxbHuVibge6z+BVDW4yPY4/JzbgDOqVtMIng
	 40rkvNJsjqZ4W7xex/GG9mHMFBJCVvub3cncy89A2QPwuW5M1WyqIbRQE5BL3gBgMEjwF
	 LBrbToiEHTtZEu/QAktm7jBNo+Br0qAiH0AOM3miR0AUjNrGjdlk9nxiB4xhQLbY27g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f9FZ42ec;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YrtMqVIW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7B3606A334;
	Mon,  7 Dec 2026 10:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7B3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=f9FZ42ec;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=YrtMqVIW
Date: Mon, 07 Dec 2026 10:14:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796638458;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iWdJZUL1/O4vLdlmMdTLqTfYEHxjOl+bv3qP+N3E5Jw=;
	b=f9FZ42ecwrbqjwC13yjVX8bZJI71TT9xzBUjNj3w7/jlFa2ZNy+lIqUe5na173ZOFduCV6
	5my1d1HVtNDfzxty0lFgOCkQqfeKn44So0hNxJGB0dv7HHFzjLGa+Vc/KK1dMl7lZK9kYX
	JypQpC27qVE/StpVbCnq1M3zFQrzihg/Pqid8cv9FZfl9MZPN/IRgyUd32TBh+/HeG1xDB
	ppAsBWr7lwLH+evx2J3bJyirU4CNBKbtBziLrTBoa6VwJzyOI1U0cQ0xyNMY/cnV/IekzA
	Kkd321S+bmXYXuM5j9lWSi4PrJYNPRJbFmH/UZ5V2kmwWRm4IYXANz4cCgQPDg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796638458;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iWdJZUL1/O4vLdlmMdTLqTfYEHxjOl+bv3qP+N3E5Jw=;
	b=YrtMqVIWJA/FoSUCNzpAsUPJ89PTb3as7jI/iHvrZQ991Do7r3ccN/yc9zudSoENVKoJTQ
	tvxE062ZJcnm/wAA==
From: "tip-bot2 for Peter Zijlstra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/core] sched/fair: Don't let task_tick_fair() IPI isolated CPUs
Cc: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Valentin Schneider <vschneid@redhat.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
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
Message-ID: <179663845669.2286038.13096121462168001157.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     e8bd8d4e6b31c40508cb51c2f71d4befa044a8e4
Gitweb:        https://git.kernel.org/tip/e8bd8d4e6b31c40508cb51c2f71d4befa04=
4a8e4
Author:        Peter Zijlstra <peterz@infradead.org>
AuthorDate:    Wed, 25 Nov 2026 11:53:13 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Mon, 07 Dec 2026 11:00:42 +01:00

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
Not-signed-off-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Valentin Schneider <vschneid@redhat.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261125105313.3874773-1-vschneid@redhat.com
---
 kernel/sched/fair.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 258648f..cd13759 100644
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
@@ -15401,15 +15404,17 @@ static void task_tick_fair(struct rq *rq, struct ta=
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
