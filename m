Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835037;
	b=uGbKU+0OR2hity/U20AWpDmXhL2KpdUghEmGMpbGIYubxPsBK59SgQt5Zoy7C6+OLxgk
	 jne0C++yQ+ZaJGl9z+hp+69thfPXVrYGZfQHKGQIYMrWk3Z+VJgcjbOyHfy3UYMAZcoY4
	 H0BjpoVDGfi/Rm4KsbQFbrt7WKDMlOnAGoPu7CR0y8sL4gg2TtPKvtNoSBDbBxXjf+nHm
	 YBR7tQ+CUy9SJxtGmeScWXGkpc+Lo1EjqWk/NAZ5fntex5n0BADJazl7CBbfdyvurx+kU
	 HE5J+SMHdfcEkOBO3F2X2uwSnSXKUNo2NSh0RyQEdk3tnVOgj/Ioo7owFfuVvRI7YyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NmpWMrjZPIifxK8N7DZ+iCu3hS96QVvScVEI2fC7+og=;
	b=IZKILx3h6bWpu+OU0c8k/QLz1plwT6JkEJNe68RXwbwuwSrW2OG6hPHqfAxl+a0x6o6Z
	 H+p1yvVPK2pObcLSlwSpJXvimB5LByRdK+HRXLMiUvPW9ki3C81HXX+UqHFAXNbLQiMq+
	 D9+1NECu25ZW256hVJppcN3W2njCd1oVaEeF1BU4W1V7DKAjn22O6CoD2PXiJcjHIHb9H
	 CEZH1EmNj6Il1jP7RbnFvtcQTSbHE127YzNtIq0bMwfCLFShs4vtsW4aP6aS5Zly9cWet
	 frQTATsU4HElAcYncGnZ3toEQnr+pOd1PfGLlrRqiEWIGfZEAjoBIAdMqeVp+VCtlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lDqGlClH;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F013B606A699
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F013B606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lDqGlClH
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4b9f361d9b8so819910f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835035; x=1797439835; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NmpWMrjZPIifxK8N7DZ+iCu3hS96QVvScVEI2fC7+og=;
        b=lDqGlClHCDK1Ggzz4t/07UnSiqq7V2LM8/DYURtwbJ7cIWP9trep4mop8QZ5xlubBb
         l7Qlzv8l/yQr0JDWQF/kBQHowr2VZnMwCJEHJwM8W/vd3WKU+RPmRHwGLJ8qsdKcRF6l
         S63S98n7GVeF9SVtpV1bFJNWYIWp+EsNIzHjMRrNbVtVaP2bao2/qrj1dFdZEcg21lN/
         /mwMa6k2iWNnPd9SQd07N9slBrn+W2SYVbSdKRpLc1HSv7RY+KSte+lLEgk4VLRuesqo
         Q3oj2uOeHUcfx41cIdPpOiz1Hhfwhfvj3xSLPzY7XjWVlAWGnNn+Ak8bPDsB5izrA9DJ
         6Awg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835035; x=1797439835;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NmpWMrjZPIifxK8N7DZ+iCu3hS96QVvScVEI2fC7+og=;
        b=l3z7v4mTj4OK7TmrzWujsnSmzvKO2djcL8FG987/qTry9ci+ZqWfWB6Lm4Y0RnlcSE
         TlkUc/PHIDVcK5AFjIQFQjbD9n1f3YIws3LmwKJdsvxKyinV+Yrtmb9XA+RhtHalBLc1
         GpYY4sR9sCPZ3eDECU0fnPoEGn+74bmgklqeSslmoIePjTYklswJAHQr+SAgFXbElAtQ
         CMJrgGYenhs8qBjxfco/DMPs7d8/cJn0KFOhfa8/fe6T5+ot0NfZ2f91RIlKvA7MD+TE
         vWPumRLBy107GYNb9w2Up6QU8AKhSOXC1l4EIuxZwypwiTxShocDXCNjjUG2nPnTbwaX
         kvFA==
X-Forwarded-Encrypted: i=1; AL+hErEoMyjFyXN863Ipqf2vH8lLnC0zZ/0wenc7d0L831Bth/0oWwVri8zO8MinvJYP/8hA0Rpu6TWD7IC5znQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4YqWJty2nczjLLC8/sP44mdPp+B/60IDrxBotWzJXQX7/pwRk
	5n7ZwbHC0Df9kmE6l7HlMNSKRsxdPYg+12mYNflVj+ChO8aUbB844hJqJlJGbe5QCdzV+5t3z7Q
	qFMY195faTAnrBg==
X-Received: from wrnt11.prod.google.com ([2002:adf:eb8b:0:b0:4dd:ba26:dac9])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:460b:b0:4a4:ee9f:a3d9 with SMTP id ffacd0b85a97d-4e04b4a36a7mr5640827f8f.16.1796835035164;
 Wed, 09 Dec 2026 08:50:35 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:29 +0000
In-Reply-To: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164840.1867875-3-jpiecuch@google.com>
Subject: [RFC PATCH v2 2/5] sched_ext: Park running proxy owners instead of
 reenqueueing them
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Under proxy execution, a lock owner can execute on a CPU (rq->curr) using
another task's scheduling context (rq->donor) while remaining queued in
sched_ext. A same-CPU local DSQ insertion can place that running owner on
its own CPU's local DSQ, because the existing proxy guards only run on
cross-CPU moves. When reenq_local() drains it (for example, an
SCX_ENQ_IMMED task with rq_is_open() false), it reenqueues a task that is
already executing and asks the BPF scheduler to place it again. If the
scheduler puts it back on the local DSQ with SCX_ENQ_IMMED, the reenqueue
repeats, and reenq_cnt isn't reset because set_next_task_scx() never runs
for the owner; the scheduler is then ejected at SCX_REENQ_MAX_REPEAT.

In reenq_local(), after dequeueing a candidate from the local DSQ, divert
it to rq->scx.reject_dsq via scx_proxy_reject_task() if it is executing
as a proxy owner (sched_proxy_exec() && task_on_cpu(rq, p) &&
!task_current_donor(rq, p)). scx_reenq_reject() keeps it parked and
rearms SCX_RQ_PROXY_RETRY until it leaves the CPU, then reenqueues it
once with SCX_TASK_REENQ_PROXY (replacing the original reenqueue reason).
Move the SCX_EV_REENQ_IMMED event increment out of
local_task_should_reenq() so parked tasks aren't counted as IMMED
reenqueues.

Fixes: c6fe97c34a1a ("sched: Allow enabling proxy exec with sched_ext")
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/ext/ext.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 32729a8b6418..52978ff5d4c8 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2885,9 +2885,9 @@ static bool task_proxy_unsafe_to_move(struct task_struct *p)
 }
 
 /*
- * Park a task whose remote transfer raced with proxy execution. Reenqueueing
- * from the source rq makes the task's owning scheduler choose its placement
- * again and preserves sub-scheduler containment.
+ * Park a task whose placement raced with proxy execution. Reenqueueing from
+ * the source rq makes the task's owning scheduler choose its placement again
+ * and preserves sub-scheduler containment.
  */
 static void scx_proxy_reject_task(struct scx_sched *sch, struct rq *rq,
 				  struct task_struct *p, u64 enq_flags)
@@ -5035,7 +5035,6 @@ static bool local_task_should_reenq(struct rq *rq, struct task_struct *p,
 
 	if ((p->scx.flags & SCX_TASK_IMMED) &&
 	    (!first || !(*reenq_flags & SCX_REENQ_TSR_RQ_OPEN))) {
-		__scx_add_event(scx_task_sched(p), SCX_EV_REENQ_IMMED, 1);
 		*reason = SCX_TASK_REENQ_IMMED;
 		return true;
 	}
@@ -5107,6 +5106,26 @@ static u32 reenq_local(struct scx_sched *sch, struct rq *rq, u64 reenq_flags)
 		scx_wait_dispatching(p);
 		scx_dispatch_dequeue(rq, p);
 
+		/*
+		 * A proxy owner running on another task's scheduling context
+		 * can sit on the local DSQ. Don't ask the BPF scheduler to
+		 * place a running task. Park it on the reject DSQ, which
+		 * reenqueues it once it leaves the CPU.
+		 *
+		 * The current donor is not parked. ops.cpu_release() can call
+		 * scx_bpf_reenqueue_local() from put_prev_task_scx() before
+		 * rq->donor and on_cpu update, and the outgoing donor must
+		 * still be reenqueued normally.
+		 */
+		if (unlikely(sched_proxy_exec() && task_on_cpu(rq, p) &&
+			     !task_current_donor(rq, p))) {
+			scx_proxy_reject_task(task_sch, rq, p, 0);
+			continue;
+		}
+
+		if (reason == SCX_TASK_REENQ_IMMED)
+			__scx_add_event(task_sch, SCX_EV_REENQ_IMMED, 1);
+
 		WARN_ON_ONCE(p->scx.flags & SCX_TASK_REENQ_REASON_MASK);
 		p->scx.flags |= reason;
 
-- 
2.56.1.987.g2ec0ab4260-goog

