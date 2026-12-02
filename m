Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183572;
	b=0CBHuxo0kzx6HKzfT2pagUNCqWfnSbNsKK70YCOMnqoXDC0KPQFDlBQKzeHxA+n6Y74H
	 7fYnYUaQSkVC7wamwNO6RKOR5ooY6zErOdOj5Zzzt7mkYBpCESehULua5OX3z+I5QZ2rY
	 cmX8fPYxydpujZ+8QpJ39Hdi2B5ATZ6xa6pWfgxaQslWqX3VOQhbNezFFTZS/HpEyKgUC
	 nHEZydXMrgblCCPqFOkipwIP4uET5hG5FQzAVyIKoMzyr+6zJzYD3x5ZhCDzrYnvoA/S/
	 C16GJ5znhTKcc/wtH3PzGIREAM+hYXiq2BRj39gaXtC/8rUlSE4wr/XSz07+U7s/1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jmiYai3ZgH+7dG/vgCAyT+DtQ8T973fENoPU60rZAR0=;
	b=xQukub2v8/BGPQ6FdufBSLtaO+BcFxR4gfccivSEabZssz0UGs5UFbY0uXHl6cRHH193
	 YGEPc5hVF+iKf7JqhRMSdqGIOhBgiVxNMEa7Lz06RPIeZKKKuuPnL+xBxJvF2KIkQPjc5
	 7oBhFrSfVR6KIO1GP557Fs7zMs+KyszseB/wfO0BgehOdCLsGFoyrdHZDADIYsstQ9NDL
	 A7lCiiCg98D4q2yQtIeQ9EpHUPwwmSR3VexX6MTAtR4RaxBk30XfTWdNMTprsYjolGTdc
	 OBZlofkXSF/uaim6GpzqqtcBAoazJ9wrMM/8zuy5RYjSCShY8TCoww2tpcvLsrOC1AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S2+oCPgl;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF62606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF62606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S2+oCPgl
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdea3a64d1bso6666059a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183571; x=1796788371; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jmiYai3ZgH+7dG/vgCAyT+DtQ8T973fENoPU60rZAR0=;
        b=S2+oCPglowqCshMu/g7UUwxC2OY2f2A/PwbFOWgYqgAM6k6nR0wW30AwyG5QLrAKj+
         vXrC3uMC2dvOiLpcdyHN5El64OKO/n9dhfQFgvqtKmc5Ol+GFxlUCtaHv10ZMmIFMWGh
         cMHAncHyyBCNWFFmEN9nGXZblI0A7Zz+1lXEWLl5aAB7omqosdN6zWWnzdF/LykEMM/U
         vZm+zRj1objRNn/o8R+WAtkkzXqVcXSxfc7YAhT4mE5674z0em49Dv4pdTyP9IsOgD0n
         lFpLpfPJtuNbbPt5nsGj3AGizIclNeK0Kr4V0ZDaDPnfmLy0oz6HodB2NYqBsso5QLCp
         F+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183571; x=1796788371;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jmiYai3ZgH+7dG/vgCAyT+DtQ8T973fENoPU60rZAR0=;
        b=wV3Hk+VpZP+C/lqUhDm9kIySRp2+6tiLEv1vQKElJvIFkdC9tPuWVthaZXf7Gim+pW
         UmPjGY5AeZuo7hKNipQciwoe3rRt+qFT9jeA+nN0ZHDHwAjSRmvl98gzP//FO+Cxxg1O
         Slkg+dXiePXnnKQqXFhKfoLOKy39iHqGt+F8+YtwfYU3TP8bdy3PTeyty/lht7O9zmD1
         EoxheREXjdvwRIhIaBczZAllHWsgrmaKLfacK6orxm0kMJF+ObTJ973SlmAn/YWgwIjT
         Uw/1WLKeZZqL/v1XjNHTb96hL31Fkjl+Bph+67qhFVgCVyPoQzeTprgl/RUks9DdIlbT
         8wGg==
X-Gm-Message-State: APuU4Z8vZBFfWHvZl4kJRh09bRo8KWJkTyzleWuKs3Now/pqc0WxThjT
	4/bN/o/U1c+7ijwWEEBGWEAwyVRmVx/qsoGNZBWeNWo3SFsvzV5/ZLpXIqZMrWIXDPilIte/giN
	V+Hc7OtGeeGkIAUbW53+mLu9MN4Jy2eBeJ1Hw/VwjmRJltcGWngXNjQYOJN9TvZKzH72gjzISqU
	4+NP0fMj/EBruuKPSAa5McJ5VCYZu+NXFwcowPg3gxO5n/sB/T
X-Received: from pgba5-n1.prod.google.com ([2002:a05:6a02:6445:10b0:cdb:5c5f:9897])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:e10a:b0:3e2:21c0:3dfa
 with SMTP id adf61e73a8af0-4014d256cedmr43567285637.66.1796183570799; Tue, 01
 Dec 2026 19:52:50 -0800 (PST)
Date: Wed,  2 Dec 2026 03:52:29 +0000
In-Reply-To: <20261202035248.1210026-1-jstultz@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202035248.1210026-2-jstultz@google.com>
Subject: [PATCH v34 01/14] sched/psi: Preserve sleep-persistent PSI flags on
 off-CPU sleeping dequeues
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, David Stevens <stevensd@google.com>, Tejun Heo <tj@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

Normally, when a task goes to sleep (DEQUEUE_SLEEP),
psi_dequeue() does nothing because psi_sched_switch() ->
psi_task_switch() immediately follows and handles the
runnable-to-sleeping PSI transition (clearing TSK_ONCPU,
TSK_RUNNING, and TSK_MEMSTALL_RUNNING, setting TSK_IOWAIT, and
leaving sleep-persistent TSK_MEMSTALL set).

With Proxy Execution, mutex-blocked tasks stay on the runqueue
across context switches, so psi_sched_switch() runs with
sleep=false and only clears TSK_ONCPU. If the blocked donor task
is later deactivated via block_task(), psi_dequeue() is called
with DEQUEUE_SLEEP while TSK_ONCPU is already cleared.

Commit c2ae8b0df2d1 ("sched/core: Fix psi_dequeue() for Proxy
Execution") checked for (flags & DEQUEUE_SLEEP) && (p->psi_flags
& TSK_ONCPU), falling through to
psi_task_change(p, p->psi_flags, 0) when TSK_ONCPU was not set.
However, clearing all of p->psi_flags treats the sleeping
dequeue as a migration and wipes sleep-persistent flags like
TSK_MEMSTALL (and fails to set TSK_IOWAIT).

When the task later wakes up on the same cpu without
ENQUEUE_MIGRATED, psi_enqueue() assumes TSK_MEMSTALL is still
set from when the task went to sleep and only sets TSK_RUNNING |
TSK_MEMSTALL_RUNNING. This leaves things in an inconsistent
state (TSK_MEMSTALL_RUNNING set without TSK_MEMSTALL), causing
psi.mem.full to exceed psi.mem.some, delta underflows in
get_recent_times(), and spurious psi.mem.full events.

So fix psi_dequeue() such that when DEQUEUE_SLEEP is set and
TSK_ONCPU is not set, we do the same runnable-to-sleeping flag
transition as psi_task_switch() (clearing TSK_RUNNING and
TSK_MEMSTALL_RUNNING, setting TSK_IOWAIT, and preserving
TSK_MEMSTALL).

Tejun also noted this issue could be reproduced without
CONFIG_SCHED_PROXY_EXEC:
  https://lore.kernel.org/lkml/cc76808cadf384b5ce9441f21b65a9e9@kernel.org/

Fixes: c2ae8b0df2d1 ("sched/core: Fix psi_dequeue() for Proxy Execution")
Reported-by: David Stevens <stevensd@google.com>
Tested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: John Stultz <jstultz@google.com>
---
v34:
* Uses K Prateek's suggestion to reorder logic and preserve
  single psi_task_change call
* Also use K Prateek's suggestion to use DEQUEUE_DELAYED check
  instead of p->se.sched_delayed which Peter objected to.

Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Thomas Gleixner <tglx@linutronix.de>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: Suleiman Souhlal <suleiman@google.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Metin Kaya <Metin.Kaya@arm.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Zimuzo Ezeozue <zezeozue@google.com>
Cc: Waiman Long <longman@redhat.com>
Cc: Boqun Feng <boqun.feng@gmail.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Joel Fernandes <joelagnelf@nvidia.com>
Cc: Qais Yousef <qyousef@layalina.io>
Cc: Xuewen Yan <xuewen.yan94@gmail.com>
Cc: kuyo chang <kuyo.chang@mediatek.com>
Cc: hupu <hupu.gm@gmail.com>
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
Cc: zhidao su (Xiaomi) <soolaugust@gmail.com>
Cc: Hui Su <sh_def@163.com>
Cc: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Cc: kernel-team@android.com
---
 kernel/sched/stats.h | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/stats.h b/kernel/sched/stats.h
index ebe0a7765f98e..8e320e0b620d8 100644
--- a/kernel/sched/stats.h
+++ b/kernel/sched/stats.h
@@ -161,6 +161,9 @@ static inline void psi_enqueue(struct task_struct *p, int flags)
 
 static inline void psi_dequeue(struct task_struct *p, int flags)
 {
+	int clear = p->psi_flags;
+	int set = 0;
+
 	if (static_branch_likely(&psi_disabled))
 		return;
 
@@ -175,18 +178,31 @@ static inline void psi_dequeue(struct task_struct *p, int flags)
 	 * Do nothing here.
 	 *
 	 * In the SCHED_PROXY_EXECUTION case we may do sleeping
-	 * dequeues that are not followed by a task switch, so check
-	 * TSK_ONCPU is set to ensure the task switch is imminent.
-	 * Otherwise clear the flags as usual.
+	 * dequeues that are not followed by a task switch. If TSK_ONCPU
+	 * is not set (meaning we already switched away while the task
+	 * stayed on the rq as a blocked donor), handle the sleeping
+	 * state transition here so sleep-persistent states (TSK_MEMSTALL,
+	 * TSK_IOWAIT) are preserved.
 	 */
-	if ((flags & DEQUEUE_SLEEP) && (p->psi_flags & TSK_ONCPU))
-		return;
+	if (flags & DEQUEUE_SLEEP) {
+		clear = TSK_RUNNING;
+
+		if (p->psi_flags & TSK_ONCPU)
+			return;
+		if (flags & DEQUEUE_DELAYED)
+			return;
+
+		if (p->in_memstall)
+			clear |= TSK_MEMSTALL_RUNNING;
+		if (p->in_iowait)
+			set |= TSK_IOWAIT;
+	}
 
 	/*
 	 * When migrating a task to another CPU, clear all psi
 	 * state. The enqueue callback above will work it out.
 	 */
-	psi_task_change(p, p->psi_flags, 0);
+	psi_task_change(p, clear, set);
 }
 
 static inline void psi_ttwu_dequeue(struct task_struct *p)
-- 
2.56.1.911.g883d8bcb20-goog

