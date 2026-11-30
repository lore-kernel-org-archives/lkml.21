Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043986;
	b=0tl5uXyDwLaksUo+WxahAMvN3AyiOt28CRn5KLuf4CnITBac0zmBPzIjrR2U8CDZMx5f
	 b0So9u05r1QZpKPiPazVtujdGUqjKgBGqJoebK87SdotscRkowsyQkp5Ty+utYyKJJNgV
	 ML61YWwIyOqJvxFUFrX6D+62srHzm1f72yLj+OAzjmsFWJNJOc6CnSDevk/W0IVVdtp2V
	 LQmPAdQ6qep6qt/ZKTppDhXc6I+o8gVazjBX8ZRoFJmois4+UdZJbfrebNCvmRzNLSvx2
	 8Gkx29HCvREIKGW8KdGlmyGPA8x16oUyQa0bHQAdStYMMBnKlWKZ9excvMYE/L+58tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5fpOnf4yz0HUoal1xfKDWPyqjJwSU7K3gxIymIGyejA=;
	b=iqOgSVRyi1LNO6k9BwfSKC+6RslJUzfvM/NzHspU18sBpNy+kTEANW8KAXoPU4ayuSql
	 PA9SNlow76RVSOYOOOkJOMnmCD3zGk3jA7iUq2NMlJRtEaCX+9wBWuxBUwOHlhmUVxoj+
	 J9OkUhuxG/I+TQ4nQowZSv2gvM0bPZQzqMpfCGOROUOSV7hp41K34jtfDfgQHI3jJxRf3
	 Fi43wuQjiLykAzNasgfpYlYnTiybPAKms9eULlR7w9t5G8cdW78IXuUp01QT9cDs8/IFx
	 598USwHWEcFDlVoNsUovuLa4vZz/n3ZKr9OM3NbkJhyzu1dc48G7Wa8xrt4kbgfjtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVaHYuEz;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E91606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E91606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BVaHYuEz
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5095dd1514so895053166b.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796043985; x=1796648785; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5fpOnf4yz0HUoal1xfKDWPyqjJwSU7K3gxIymIGyejA=;
        b=BVaHYuEz20u4dU0OH5oIJrd8Tps0tMJ/28qF7Nh4wJS5iOWFMYD2yAs7mrynjHk9zf
         8vtys+EA4iyHptk0Mr5tKlSTZLpZOHIaSdBPKBX0A2IteAzy6kihdIoov1TkB5MHhWSv
         LBvEQoShU5sHytlcOVWx8J6+pQQEttJjy7Xy07/kRooclDs2AIZIVv7R2kxW63tQ9+V/
         PEid6oa7d37OzXOdZMHfUVXKO7lpJpVXXiq+kSt/dv0dG5NEKUcWHbr3ukAUfc+rwpC0
         NK6VWE/Ci9GmTJsh4mXtK5skgxAP9E9fS1QTzPrWYBo5u2rKfnGCWAcUiLDTidUe7SUG
         /24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043985; x=1796648785;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fpOnf4yz0HUoal1xfKDWPyqjJwSU7K3gxIymIGyejA=;
        b=OYK+EgXiG3KwbY/mudXkF2vINQ+dKk2uYz5IlUbMjWP89dU475IIUWvbFJve14/+cC
         hnzBaPKr7JrGef88tI1KC/SnGTlLGJGN780J6oD9M3Ruky2Uv+ORd8NFZawbRk2fkR0u
         p5UMLb2KEY/5QHR12qu8LZEnpq8WGdtWRQTlINVcdTyhhXDpCy/iHfni7JWnDiGZchjT
         z/oe1s3RA8S+RRQQE0Wl8atbZ0+oHXrJzLwJomn8J7E+uSvZz359YGp+n1pbY/CAdlZO
         2p+c719c0P3bRjOdaSjJbpVwuVx7gHWqnaqur1PWta1724yl/fwxXiD2rAiRJSrFkIXI
         0G5Q==
X-Forwarded-Encrypted: i=1; AL+hErHZo++XqTN9J/rRL0G4YmQcNLRsWUDSZgTP0JIlhOECffZn2pr8UMs8T8fgYb6CRCF1/S14vCzbr/GzwwE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bm8E3kFDcaIXXBx6NAysz8H+uC1NMXkr0RUBswLCKW6QGW4f4
	2ydUSS2JWpRTYF7aA5lOOj0lRibQWAmR1tt3gKYcAwTDm6ydJf1joURPzlRjqk4agwqNmvUmYWy
	g+8DEb0Lrw96yyA==
X-Received: from ejfv12.prod.google.com ([2002:a17:906:3bcc:b0:c2e:1582:b113])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:2c10:b0:c4c:b545:f29d with SMTP id a640c23a62f3a-c513a9ab757mr2019929766b.36.1796043961185;
 Mon, 30 Nov 2026 05:06:01 -0800 (PST)
Date: Mon, 30 Nov 2026 13:05:57 +0000
In-Reply-To: <20261130130447.2225810-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130130447.2225810-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130130447.2225810-2-jpiecuch@google.com>
Subject: [PATCH v3 1/2] sched/core: Preserve WF_RQ_SELECTED across queued wakeups
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, Peter Zijlstra <peterz@infradead.org>
Cc: Kuba Piecuch <jpiecuch@google.com>, Ingo Molnar <mingo@redhat.com>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

ENQUEUE_RQ_SELECTED tells a sched_class that ->select_task_rq() was
called for a task wakeup. sched_ext exposes this flag to BPF schedulers
as SCX_ENQ_CPU_SELECTED.

When a BPF scheduler sets SCX_OPS_ALLOW_QUEUED_WAKEUP, a wakeup can be
delivered through the ttwu wakelist in two ways:

 1) from the p->on_cpu path, before ->select_task_rq() is called. In this
    case WF_RQ_SELECTED is not set and SCX_ENQ_CPU_SELECTED is correctly
    clear;

 2) from ttwu_queue(), after ->select_task_rq() has been called. In this
    case WF_RQ_SELECTED is set in wake_flags, but sched_ttwu_pending()
    only carries WF_MIGRATED across the wakelist, so the flag is dropped
    and ops.enqueue() is wrongly told that ops.select_cpu() was skipped.
    This also results in undercounting SCX_EV_SELECT_CPU_FALLBACK events.

Fix case 2 by preserving WF_RQ_SELECTED across the wakelist in the same
way WF_MIGRATED is, so that ttwu_do_activate() passes
ENQUEUE_RQ_SELECTED to activate_task(). Case 1 is unaffected.

Fixes: 3539c6411a7c ("sched_ext: Implement SCX_OPS_ALLOW_QUEUED_WAKEUP")
Cc: stable@vger.kernel.org # v6.15+
Acked-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 include/linux/sched.h |  6 ++++--
 kernel/sched/core.c   | 10 +++++++++-
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 1c93da75226e..2770cd507034 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1006,7 +1006,7 @@ struct task_struct {
 	/* Unserialized, strictly 'current' */
 
 	/*
-	 * This field must not be in the scheduler word above due to wakelist
+	 * These fields must not be in the scheduler word above due to wakelist
 	 * queueing no longer being serialized by p->on_cpu. However:
 	 *
 	 * p->XXX = X;			ttwu()
@@ -1016,9 +1016,11 @@ struct task_struct {
 	 *     p->on_rq = 0;			p->sched_remote_wakeup = Y;
 	 *
 	 * guarantees all stores of 'current' are visible before
-	 * ->sched_remote_wakeup gets used, so it can be in this word.
+	 * ->sched_remote_wakeup and ->sched_rq_selected get used, so they can
+	 * be in this word.
 	 */
 	unsigned			sched_remote_wakeup:1;
+	unsigned			sched_rq_selected:1;
 #ifdef CONFIG_RT_MUTEXES
 	unsigned			sched_rt_mutex:1;
 #endif
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index f7a452123ef5..c0c8c8580d09 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3975,13 +3975,20 @@ void sched_ttwu_pending(void *arg)
 	update_rq_clock(rq);
 
 	llist_for_each_entry_safe(p, t, llist, wake_entry.llist) {
+		int wake_flags = 0;
+
 		if (WARN_ON_ONCE(p->on_cpu))
 			smp_cond_load_acquire(&p->on_cpu, !VAL);
 
 		if (WARN_ON_ONCE(task_cpu(p) != cpu_of(rq)))
 			set_task_cpu(p, cpu_of(rq));
 
-		ttwu_do_activate(rq, p, p->sched_remote_wakeup ? WF_MIGRATED : 0, &rf);
+		if (p->sched_remote_wakeup)
+			wake_flags |= WF_MIGRATED;
+		if (p->sched_rq_selected)
+			wake_flags |= WF_RQ_SELECTED;
+
+		ttwu_do_activate(rq, p, wake_flags, &rf);
 	}
 
 	/*
@@ -4025,6 +4032,7 @@ static void __ttwu_queue_wakelist(struct task_struct *p, int cpu, int wake_flags
 	struct rq *rq = cpu_rq(cpu);
 
 	p->sched_remote_wakeup = !!(wake_flags & WF_MIGRATED);
+	p->sched_rq_selected = !!(wake_flags & WF_RQ_SELECTED);
 
 	WRITE_ONCE(rq->ttwu_pending, 1);
 #ifdef CONFIG_SMP
-- 
2.56.1.839.g22a8290db9-goog

