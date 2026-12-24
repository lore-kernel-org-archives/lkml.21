Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113565;
	b=dE6SNNiBVtteuRPSkiafNeu7j/ND79MS/4+GNVIQI9MrgJnBxD2v1vRgL/8dWxdhb24h
	 VleqyGRMm2/xpHtw9RoyMRDAhUdZ4B0vlxHWJBbAPNPfDjHEy3RGr4HGtbllR4IRANMx7
	 vehhivvuXaKnHxaNTYlOarjo3yK6irN8/EZuVzPSTmyH+cKM+4NzCovIvDkx4mnEgRSvf
	 AAKtPY9wUeDCjakdIJQRJ+jTTj13RgaLaloLAUaTb9+o6A795LwhE3Op1ybpHE0xovtst
	 mLnrReqsjVKROPDkiTURzzrREhDV4ZWfvF/rU/0YBdch9Y4ywCG0mjim0kOVDnFLeBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaiFzxHHzOviQcIs91g6wX6absiynzl6ADDSa66H69U=;
	b=ekNnrmjOUXyIMveWImovCcRBiJy9k+dmHuqUdqUc3tJvoipT3SToYyXXn7JTZwPX8vsS
	 YRfiDJD8MKD8vBDFqaqplr+KfgZmPypOMOMhDfcESfS+PU9tDK2pI/2/X+HkxYl3Qvgim
	 rMY3wVOhXzrozfA4rQDiMYt6G0+CUBWY63CrWCQgrpIvA87xI/hSOduzgV9RHyZEhQa6J
	 anyY4Kq7a0DbXPBxpHlmyydw+o+QOIXz+VynCABSa2lyCHJOYYrU5+b3y3iDbZSP1G6wY
	 KLVGUyO4wg+Nq82ZXmUz3fApurbeLu/c4UKky0pKHlsuwHvdjXcPCzXSqp9Rzi4NIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpwKzeI1;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1217606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1217606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpwKzeI1
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so2179049eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113564; x=1798718364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaiFzxHHzOviQcIs91g6wX6absiynzl6ADDSa66H69U=;
        b=HpwKzeI1Lx7DK7F8BGyNOx9dctsaGzh1ZmCNpebipfcgugbSwPNaxQGSOwaAQzMWVW
         1eqMJC5A4I/JTPz625e9ciQIaJJ3K0RRmZoyhpXco/QykOHtDE7KfuVqcdPQq+ysL3Ar
         utb0yisTx9XhNF13UkLX09NbZjhH3kv3ZJlU0rsXkM4zjnNnvpKPm5ZYnJXQ5lKWxW/8
         ZTXPITFDbdudonk0A8qYu6oBCKAQwcJmmUSdJzaxufQ0a2NV8e9c1Rockr1pDnlbUhiX
         n6O6lU1sPKa6K839ffUli3PQDThIMPCntR8MQhukw1d/hPMrLC8FhDD22/EB7Gt7wx8Y
         fx6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113564; x=1798718364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaiFzxHHzOviQcIs91g6wX6absiynzl6ADDSa66H69U=;
        b=xLqyh2e2PY42zdrE2bVciffiZqhc4JGwAS3veIQiqBwpS9Tm5IbAmsmewLuX3KcYv1
         btkod9cvpVouZfmb4ROTxlxCewzT1GPFVrGIklJW41YDGxGUxxeumnScXBCfMnFFu1WT
         J7/2ETkwIsGJbm96nfh/j5u4RK0z0Eu3MGBk6RIxG5wjinraTkwk+BB+w4AL2K9eLx1t
         zr+CV4a2YE2eGs8nk8oZ6sg6zEAWOwZdYSFAVMla0uKFZtRN29WhhO00t2ScIp9xBAxQ
         e/ofxqOB2RJbDKqCVGzjkhKP40o51DpKNxjTWK37KIpDhp26fHkZHowgmSDWN2v4ueZO
         iK9g==
X-Forwarded-Encrypted: i=1; AL+hErFpqn41WrhqPtsFKgbH9OYqWrDlAAH0JLmK/+7iZPDOCCFs0vDDRKAh/S/Kw62YRdIrnPP6vLFrTqky/8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGd+JbZm4D8SBCuPEgP12TvSa5F+DK105gzg1fwiFEeUr+/qjUK
	kaIp4fFINXqxkKow7M/keyFGSAtYZcZ3m0ACJXOeFYflQhbXBfKOpLq7
X-Gm-Gg: AZFdTZde4LnZTWqczGvnDHuyErC7T19UYBXvJzAQ218ke6b7ptv1gaR6Owx9xVZCWBP
	Ug0Nj46Dfm73rM8EhW/r/R/kNC4Z/uVvunLFP/VEF29ES9rJJui0EJC9YmP9He9um1VMhihRz9/
	SalFlgukrviZF7H879t4zivVeftaD9ADEOI00VYYWsRcuwz7YfdAicg/PiNjogFL16V8W2A+gk+
	gGNGqwoTr/n+Z9sF/ShtNRsm5JzIN027m09TQlg+2kNlzDQRf6zSMkIdUjzlWV/exuhU1urficG
	0hmoJyaU2VpdUlsCUBekAc5nMML9ub0PdVrdznzOV4iw+J/pxAqNmlhIxJIgGqP0ZRT0bNNl8wL
	2VW4OF9V5f8Q/u9NOxxOmjU3zH+bdFULL/Po1V8PU6sqMXkckbsQv1f2inc02V7kgKcpw1ZLlp4
	IiD8GK/pk9ge0Z9a7J3Bz3lGVgORLiThyrNwhty3/U735nMeDQB6GREArjdKjDfKXSk1EhexISv
	3HsY9S9EwAM4LnkfTm72E8yiMiOa+4g9PgWFNv3peTKAQpugYwJX78vi9CYC5K9y/d76tlITaD/
	YPdQo4EM9aG9qjt5dCRuBxeTtN418BY1X1KzRRx8M6Oh1jqR8kM3Rr35R9GB2aAedQcP3yGkAVj
	pfe2oePNDKKXGvrCggcDGRbPRT0ym0IiEog==
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr11869973eec.12.1798113563592;
        Thu, 24 Dec 2026 03:59:23 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm2066461eec.22.2026.12.24.03.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:59:23 -0800 (PST)
From: Lai Jiangshan <jiangshanlai@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Cc: Waiman Long <longman@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Lai Jiangshan <jiangshan.ljs@antgroup.com>
Subject: [PATCH 1/2] locking/rwbase: Wake the writer without taking wait_lock
Date: Thu, 24 Dec 2026 19:58:58 +0800
Message-Id: <20261224115859.64364-1-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lai Jiangshan <jiangshan.ljs@antgroup.com>

When the last reader leaves, __rwbase_read_unlock() takes
rtm->wait_lock only to look up the rtmutex owner, which is the writer
waiting for the readers to leave. That contends on wait_lock with the
writers and the readers in the slow path.

The lock is not required:

 - Visibility: The writer acquires the rtmutex before it removes
   READER_BIAS, but atomic_sub() provides no ordering, so a reader
   which observes the subtraction might not observe the owner. Remove
   READER_BIAS with release semantics, which pairs with the fully
   ordered atomic_dec_and_test() of the last reader, so the lockless
   lookup observes the writer.

 - Wakeup: The writer sets its task state before it rechecks
   rwb->readers, and the last reader decrements rwb->readers before it
   issues the wakeup. set_current_state() provides the full barrier
   for rwsems. For rwlocks the state is set under pi_lock, which
   try_to_wake_up() acquires. So the wakeup cannot be lost without
   wait_lock either.

 - Lifetime: The writer can give up due to a signal, release the
   rtmutex and exit. The owner can then also be an unrelated task which
   acquired the rtmutex afterwards. A task_struct is only freed after
   an RCU grace period, so do the lookup and the wakeup in an RCU read
   side critical section. The worst case is a spurious wakeup, which
   was possible before as well.

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") added a wake queue to move the wakeup out of
the wait_lock held section. That is pointless without the lock, so wake
the owner directly again.

The plain stores to the owner field under wait_lock only store NULL or
the unchanged task pointer, with or without the waiters bit, which
rt_mutex_owner() masks out.

rwbase_write_trylock() is left alone. It never sleeps waiting for the
readers to leave, so the last reader does not have to find it.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rwbase_rt.c | 40 +++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/kernel/locking/rwbase_rt.c b/kernel/locking/rwbase_rt.c
index 2835c9ef9b3f..c2efe1a054b2 100644
--- a/kernel/locking/rwbase_rt.c
+++ b/kernel/locking/rwbase_rt.c
@@ -152,23 +152,31 @@ static void __sched __rwbase_read_unlock(struct rwbase_rt *rwb,
 {
 	struct rt_mutex_base *rtm = &rwb->rtmutex;
 	struct task_struct *owner;
-	DEFINE_RT_WAKE_Q(wqh);
 
-	raw_spin_lock_irq(&rtm->wait_lock);
 	/*
-	 * Wake the writer, i.e. the rtmutex owner. It might release the
-	 * rtmutex concurrently in the fast path (due to a signal), but to
-	 * clean up rwb->readers it needs to acquire rtm->wait_lock. The
-	 * worst case which can happen is a spurious wakeup.
+	 * Wake the writer which waits for the readers to leave, i.e. the
+	 * rtmutex owner. rtm->wait_lock is not required for that:
+	 *
+	 *  - The writer became the rtmutex owner before it removed
+	 *    READER_BIAS with release semantics, which pairs with the fully
+	 *    ordered atomic_dec_and_test() of the last reader. So the owner
+	 *    is visible here.
+	 *
+	 *  - The writer sets its task state before it rechecks rwb->readers,
+	 *    either with a full barrier (rwsem) or under its pi_lock, which
+	 *    the wakeup acquires (rwlock). So the wakeup cannot be lost.
+	 *
+	 * The writer might give up due to a signal and release the rtmutex
+	 * concurrently. The owner can then be NULL or an unrelated task which
+	 * acquired the rtmutex afterwards, and that task might even exit. Its
+	 * task_struct cannot be freed before an RCU grace period, so RCU
+	 * protects it across the lookup and the wakeup. The worst case which
+	 * can happen is a spurious wakeup.
 	 */
+	guard(rcu)();
 	owner = rt_mutex_owner(rtm);
 	if (owner)
-		rt_mutex_wake_q_add_task(&wqh, owner, state);
-
-	/* Pairs with the preempt_enable in rt_mutex_wake_up_q() */
-	preempt_disable();
-	raw_spin_unlock_irq(&rtm->wait_lock);
-	rt_mutex_wake_up_q(&wqh);
+		wake_up_state(owner, state);
 }
 
 static __always_inline void rwbase_read_unlock(struct rwbase_rt *rwb,
@@ -251,8 +259,12 @@ static int __sched rwbase_write_lock(struct rwbase_rt *rwb,
 	if (rwbase_rtmutex_lock_state(rtm, state))
 		return -EINTR;
 
-	/* Force readers into slow path */
-	atomic_sub(READER_BIAS, &rwb->readers);
+	/*
+	 * Force readers into slow path. _release() orders the store of the
+	 * rtmutex owner before the subtraction, so the last reader can look
+	 * up the owner locklessly in __rwbase_read_unlock().
+	 */
+	(void)atomic_fetch_sub_release(READER_BIAS, &rwb->readers);
 
 	rwbase_pre_schedule();
 

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.56.1

