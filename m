Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183580;
	b=h/ulRj9+Ws/foTCnt/z8FGGaPrfnaSIOkT7J9isEn3URPFWJYM0G9UVn4UkAhwFeErvR
	 xda40kKMmrTJqLOFaIZPoEK7bDes7KQYjU2K5+eMgF5i6tqnxFg8VVU8KnHzWFfL7eAXu
	 yuacCZJRWTk1Sg24M7vXI9v2F3sQC4iPISoiUsgvKN+L7OhFFTX9EI1nHJA74TKB/hhBr
	 LXqnOBZFyjafRxypLJwxXFVjkfFM+rKxXm5XEy02vUIWaZB/rF499Hv174M+HEubQqaP1
	 LsU5qo2QvbFYDh9AwMwuM03cYCpMFeyVk8aC7t//c+dPnxPkXcr0qDGrC19Ybd+VXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4POsbxb8q5Vps/ldkjIiSnO2/HxorhYeBnuKJaMdDwE=;
	b=aVZKl3e93tapcGHDMqVSyvMuWLlXNecTSSstu68S1yfGTfI85yum+u3vtLuX7x2AaQNU
	 9rvE6BbbDIUfcxCK4+BGiD0eUEGF234KHVDdsiPkY5VMjNkbzG3tY6vr39mOaGKlRniEk
	 BSMAb4luxIFbJdmk/ozy5KHyyrTtg72rDBGAk+hbm1A7XWIDI0fxWLhRXn93JfsSXKDrB
	 KMhCy4F2p2H8BRFFneP2e7DoGkX0lb/ZeHjW7dyW2J8PE9t/vVLAblH7UsNbg0fn3KdyN
	 g3NmnKEKhiHXiYMCOzs/ES5s9K4u1RSAHiZf6Sw7cWkl04fUmdqfGbWvRdu9IOMAE2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y6PhMXkr;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B37606A690
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B37606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y6PhMXkr
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so7449229a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183579; x=1796788379; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4POsbxb8q5Vps/ldkjIiSnO2/HxorhYeBnuKJaMdDwE=;
        b=Y6PhMXkrzxEK8nh8+4f7eCPzPFIB3myZs+klPq6C6P4AzFIeAM8W6+cBC3jOnJKNu/
         irgzL3kCdfPu7JvYPSYRQfoxsAUy4h8W/T5IhLsvAaWLNP/gchwMpvgVVcS/A5wbINMP
         EwznTX1lANPTlth+cP2oICQh1CR477fYJLLbZghVsFcKLDhXXyQJHPD56L1u7WSXCwbo
         l2gSQR/bHu96ja7+pwFdY+fp9M0qNcozQTc/j2QKZpj1L+Lg7TauHK7jTf1YXXbRL/5M
         z0PXCTi2AkCfHJl+Lapt5j08+tuLgz8alnan3tMnNvSkgRptEUke2iGd5nm0cg1sQ5xz
         tYcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183579; x=1796788379;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4POsbxb8q5Vps/ldkjIiSnO2/HxorhYeBnuKJaMdDwE=;
        b=ZnO86pJw/EZ9C2NF7DDmtYwnowByR7rQ8hUnCKu2pyJQtKP9TkMniYDk4Qm1lpEK6b
         43/gBrXng8bcaMpxmGE3NwHryGBI08T/RmgkfLi9CqbhmdYos3c7IB3+0jCO+V83CbEj
         wfT0sVbt65ZpRAXaH4HbyDH0hIlEL/zvPDlAqdocck44oAm5C9A8J3smmNL5WT9iU78N
         eZuowlIQWoqOQVNzWBHc+I0WNE0MI8lq5NBgvcCr5VmDdXvm54hrnktudjY+oQx6+yYW
         JXSd83PinxM0a/lsiF9qMR9V1ZMozcQ3UZv1EpDo53F3nLxCG7kb7xsOety2K97TXVqb
         C9UQ==
X-Gm-Message-State: APuU4Z8D4GMtAG3aGedvJG7Rh7GGcqioLsaEa2kb4KSNUr5K0mgNNSTW
	0Dfg9FRMN4aKITSTgXWhbYH8zDE0/gCN4ZF27/mufH99nHSD93h55M84Pt+joPrzIqXvKgj1zd2
	JWB5jTV9iTWHqnTScmV7QtZwNewZTdo3tbdu5bZxGrUIo/AynRSJ697WnoHVUp76AZccspbrR/5
	GFSk8QzvSTlem8vRGhzPGfhekqp9zfdeeywBdgEnHaP1JnpALw
X-Received: from pfbbk22.prod.google.com ([2002:aa7:8316:0:b0:8a2:1bc3:8884])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a21:e083:b0:3dd:a196:ffcf
 with SMTP id adf61e73a8af0-4014e25b74dmr31498884637.31.1796183579156; Tue, 01
 Dec 2026 19:52:59 -0800 (PST)
Date: Wed,  2 Dec 2026 03:52:40 +0000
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
Message-ID: <20261202035248.1210026-13-jstultz@google.com>
Subject: [PATCH v34 12/14] sched/deadline: Try to handle dl bandwidth properly
 with proxy blocked-waiter activations
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Andrea Righi <arighi@nvidia.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

Andrea raised an interesting point that with the proxy-exec
sleeping owner enqueuing logic (added later in this series)
we could confuse the deadline bandwidth calculations.

The case is when a task blocked on a lock owned by a sleeping
owner is enqueued on that sleeping owner and off the runqueue,
then when the owner wakes up, we enqueue all the waiters onto
the same rq as the owner.

With earlier fixes in this series, we do now call
migrate_task_rq() when this occurs, but the migrate_task_rq_dl()
implementation will bail when task->__state != TASK_WAKING.

So following K Prateek and Juri's suggestion[1] soften this a
bit so that we catch the case where a is_blocked task which is
also !task_on_rq_migrating() is changing cpus. Fixing it before
we add the sleeping owner handling.

[1] https://lore.kernel.org/lkml/faec8c94-0837-430b-ba60-00fa4a8a5eb4@amd.com/

Reported-by: Andrea Righi <arighi@nvidia.com>
Suggested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Suggested-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: John Stultz <jstultz@google.com>
---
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
 kernel/sched/deadline.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index dfae08625342e..f444cf31089eb 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2656,8 +2656,20 @@ static void migrate_task_rq_dl(struct task_struct *p, int new_cpu __maybe_unused
 {
 	struct rq_flags rf;
 	struct rq *rq;
+	bool proxy_blocked = false;
 
-	if (READ_ONCE(p->__state) != TASK_WAKING)
+	/*
+	 * With proxy-exec we may have woken a sleeping lock owner, and are
+	 * activating the blocked waiters that were enqueued upon the owner.
+	 * These tasks' are still blocked, and not TASK_WAKING, but we still
+	 * need to handle the migration logic to keep the bw sane.
+	 * So make sure we don't bail out early if we are is_blocked and
+	 * !task_on_rq_migrating()
+	 */
+	if (sched_proxy_exec() && READ_ONCE(p->is_blocked) && !task_on_rq_migrating(p))
+		proxy_blocked = true;
+
+	if (READ_ONCE(p->__state) != TASK_WAKING && !proxy_blocked)
 		return;
 
 	rq = task_rq(p);
-- 
2.56.1.911.g883d8bcb20-goog

