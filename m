Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892894;
	b=zzLPLe4ruHrOhIyusK6mAFZVl4AeDO76rNGMw0LTeYXpGFSIk1SezOZ2sWaOJZZLE3fm
	 MxMXiBQ/8FVXzK1+099eWDvS0Dx+j1dBfrXn9BHPbKUbgTIRMj8NUBQKmdqxVnNKRYI1y
	 3RNIy2y7SX7ARLR0VCej2A89XdYTbIPJjXsRIv2KJFOf9dOPTLqVtso6hUFKZk1+tA/ge
	 8WwGPzF0nZWx42N/WQ7w1IFolUJf9zxm9z4b7xgxNQH4CXVz3w/iWNmr/0b0JmfwgZliN
	 h3GkzpyaqjIcLsI5qX87/xYjoBWy4F17Mr0Pd8Sr0B05jb8Px3AewfM0UiUq+6a6RZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892894;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QYuJ79rmdJ3N9xGW44jLOomk96Xbn/3QgpU4rb/Yxoo=;
	b=wK2gYupZrFlIVtZU9fm8Zn2Xim2crgF95bDJeK+vhl9+mBkLNy4H2RnbodYBQxf6G/UT
	 qmiCmE60mhc7T4QEmyZOcJ0La0ho0srqEPzFUzTZILhrLWDHa7j+7F6D4tSjgm2X9pgsD
	 ENz0XzA0bnsUZaAflZKAGLBTlX7Fq6vGb2ahjuyEKmGa6iyh6OEmqB2IeErQlNCW5hHEs
	 fjeRwV8So3JKLwhitvljPwOW9qLM23Di9YljsxmlZU/F68HC6DehZLoCqn9zxFgtuinEe
	 tGGDVO0YDm/Iiri/zRfiJqy64NK4SQHM/1zuWfsCVe68yZdVoQvz32OlHT7tEgH0zwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MRlzRWr8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="k/XHvoRS";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0E560A6F45;
	Thu, 10 Dec 2026 08:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B0E560A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MRlzRWr8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k/XHvoRS
Date: Thu, 10 Dec 2026 08:54:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796892891;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QYuJ79rmdJ3N9xGW44jLOomk96Xbn/3QgpU4rb/Yxoo=;
	b=MRlzRWr8eSouB8cmXt6wPtgXw1K1tPq1QaNbKZo7gJU3J17hS6prhQKl95EP1zxseRsbT6
	LHyeLkrU5k3ZWSjZS/1mXxtj0SdjpQ9vjmWGLnKtp/o2dGcGOmh/LlEaDsN2Tg6RlLMB/u
	p4BwOaXalX0Wqj2/RMOqt3GFXlg9vUZCUsZel0tqdspP/jCs6/raFIzQl2wPHO+u80r1Ta
	4Qot0bwLf8lTfJAU47PBSQGy1ZW7KFv1qPj1ikYHaqUyCdbshQLoi1LBA0qSH+MQKAMZj2
	q+O0KR9oiLjvctkKuEHRO01d/JioPkTn3ZT0Gd8qZOPNKuv//8O85nCc7jpiRQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796892891;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QYuJ79rmdJ3N9xGW44jLOomk96Xbn/3QgpU4rb/Yxoo=;
	b=k/XHvoRS3TVZ4fv28cXDj5c1yoih1SngnsRP4ZsiAkQivQLCiZ/u0bfiamPIxxz6oVg9Fq
	M9VsMgbdXQlJcSDQ==
From: "tip-bot2 for Kwonyong Lee (Null2Root)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf: Fix use-after-free read of ctx->task in
 event_function_call()
Cc: "Kwonyong Lee (Null2Root)" <larips950@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261208152038.GT2883950@noisy.programming.kicks-ass.net>
References: <20261208152038.GT2883950@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179689288990.2286038.9170901759009114918.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     6f85bca6e8f038ddcd82e79e2b139e35a239446c
Gitweb:        https://git.kernel.org/tip/6f85bca6e8f038ddcd82e79e2b139e35a23=
9446c
Author:        Kwonyong Lee (Null2Root) <larips950@gmail.com>
AuthorDate:    Tue, 08 Dec 2026 16:20:38 +01:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Thu, 10 Dec 2026 09:30:03 +01:00

perf: Fix use-after-free read of ctx->task in event_function_call()

event_function_call() loads ctx->task without taking a reference and
passes the pointer to task_function_call(), which reads task_cpu() of
it on every round of its retry loop. remote_function() reads it once
more from the IPI.

ctx::mutex, which the callers hold, does not keep that task around.
perf_event_context_sched_out() hands a context to the next task without
taking ctx::mutex when the two contexts are clones of each other. The
task that was loaded then owns the other context, so it can exit, be
reaped and have its task_struct freed while event_function_call() is
still using the pointer. The reload of ctx->task under ctx::lock has
the same problem once the lock is dropped for the "goto again".

event_function_call() has used ctx->task this way since it was added,
and the open-coded loops it replaced did the same.

KASAN reports the stale read:

  BUG: KASAN: slab-use-after-free in event_function_call+0x32f/0x3a0
  Read of size 4 at addr ffff888103340014 by task poc/62

A second report for the same object comes from remote_function().

The context holds a reference on ctx->task and the pointer only changes
under ctx::lock. Take a reference under that lock, for the initial load
as well as for the reload, and drop it after task_function_call().

The problem was found by LLM-based code review and confirmed with a
KASAN reproducer. Tested with that reproducer on KASAN and on KASAN +
PROVE_LOCKING kernels: the reports are gone and lockdep stays quiet.

[peterz: cleanup patch]
Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
Signed-off-by: Kwonyong Lee (Null2Root) <larips950@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261208152038.GT2883950@noisy.programming.kic=
ks-ass.net
---
 kernel/events/core.c | 44 +++++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index ef2a0e3..aa60e71 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -334,6 +334,7 @@ static void event_function_call(struct perf_event *event,=
 event_f func, void *da
 		.func =3D func,
 		.data =3D data,
 	};
+	int ret;
=20
 	if (!event->parent) {
 		/*
@@ -353,28 +354,31 @@ static void event_function_call(struct perf_event *even=
t, event_f func, void *da
 		return;
=20
 again:
-	if (!task_function_call(task, event_function, &efs))
-		return;
+	scoped_guard (irq) {
+		cpuctx =3D this_cpu_ptr(&perf_cpu_context);
+		guard(perf_ctx_lock)(cpuctx, ctx);
+		/*
+		 * Reload the task pointer, it might have been changed by
+		 * a concurrent perf_event_context_sched_out().
+		 */
+		task =3D ctx->task;
+		if (task =3D=3D TASK_TOMBSTONE)
+			return;
+		if (ctx->is_active) {
+			/*
+			 * event_function() will double-check/validate
+			 * the task <-> ctx relation.
+			 */
+			get_task_struct(task);
+			break;
+		}
+		return func(event, NULL, ctx, data);
+	}
=20
-	local_irq_disable();
-	cpuctx =3D this_cpu_ptr(&perf_cpu_context);
-	perf_ctx_lock(cpuctx, ctx);
-	/*
-	 * Reload the task pointer, it might have been changed by
-	 * a concurrent perf_event_context_sched_out().
-	 */
-	task =3D ctx->task;
-	if (task =3D=3D TASK_TOMBSTONE)
-		goto unlock;
-	if (ctx->is_active) {
-		perf_ctx_unlock(cpuctx, ctx);
-		local_irq_enable();
+	ret =3D task_function_call(task, event_function, &efs);
+	put_task_struct(task);
+	if (ret)
 		goto again;
-	}
-	func(event, NULL, ctx, data);
-unlock:
-	perf_ctx_unlock(cpuctx, ctx);
-	local_irq_enable();
 }
=20
 /*
