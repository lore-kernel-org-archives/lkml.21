Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212150;
	b=KDxjJzTWv0XOBp+PnfoR4WkZxZBtnZgXb+JKf63dkouvmKc7Vg3OYGPkbR/MgjCwivFX
	 /0WqvQKttLGNx03L6s+Hpqr3P3d0CXTsPXvuAV+RT++vK2nqIwyb9Hs9jqjPm+m1kTDmy
	 k2eYJYEXTmCOTq80LE++O3E3gSIZbJvNk6KKiXNTnvuCQk2rZvd5PVUmMkB9FUF5Dtx7T
	 SM+t3ZoidBapXSQEnxGDryWTJZZtqqkoxsqTDgr+ePN/a0IXHj50QpY0JHOEE+3CqxwdD
	 QtBIIt2Pp9881/WjxJvZ8dtyho2bNlX0LMeV4uLtem2G5B82iIq6NY6WwcHUlfX21gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T7MEz4kB9x7OQmLmNFGxNKW0vFPxc+QMOoq/waZoaJY=;
	b=rXAJmk5RpMjHGXgrVHVyTL49llqYdUgcV/PBSRvu5JJKASwF5eeaA/9JYx92El9hJ6m7
	 YWeVOlWTGwkMGn3Wbj/7ad28iaLvLC/+fQV7YElhtPHxesJz0N8QXWKOwci5iGN++3Pkz
	 7/7duqKMsyFlfREi98Z03+EUrZaBZYUBZf4rpf82Y4zgtaqMPfS4GLU6vuwV4hhaygOjk
	 AXcNnw2kRs9OMqpE5McyhVj6M0tq7BO+1k7nT4VzkmgYPvx0+gyKJUNKua+3I9HNZH369
	 J94+aWUgyAOB1btmD0i+Ov6m/o7MGLHAHPb8hVdQ2rDy3jVi7tIwd9qE8L3/SaIt/sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr55jEJs;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB14606A32A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BB14606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vr55jEJs
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8209285eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212149; x=1798816949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T7MEz4kB9x7OQmLmNFGxNKW0vFPxc+QMOoq/waZoaJY=;
        b=Vr55jEJsOVMX2T51LBYr4ER4V5F2quT9ihWAQw/Wg81WQTIYd9upo0VOIJtkQoVdF7
         joRAfRNUCYJqfOroA1SyJDXFfZ+NKC+pfCQyBmHwcIMTVBgjoTDyS2DIUfaaoxOqD6RT
         50uRf/4s7b2xvBQEH5/ocNrEm2fOhMmctVRsGQ9UsFr0jm48wkr3t7iJG8rUfPHRCXcU
         C1EfkIZGJaqPW9beqNbTjncWVL+DrePE0cj4aA2uEs5q9240Ht3ZiLKxrf7ppSNqiTxS
         +AMfhe9qwdlEVHdkbyzpU8khGjU1iXkzOQF0S5BP1tqAK1RaW20lUulP3gihNcTMPURM
         0o9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212149; x=1798816949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T7MEz4kB9x7OQmLmNFGxNKW0vFPxc+QMOoq/waZoaJY=;
        b=De3JeHCbyfZLCqFos+JIDNk6k8pUarbXFjGCJc0ifMxQeBy8AYJ9LskREKo2Qgyv84
         /aQK2M9o/YSinJ+MSZRvNILdISzfD5gYJhbltzmdicuSJJ0oSdXE50+JtOyvD3uybJW7
         hIA6HSUxjFd4Jzof4ezXR2WttUToL8Ofltx1wWax/X6aPoB04XFsTzlrM5o4320zdLjj
         rUKXMNCP0feePGyyIiC9Ly/vEYkXA+P2GJ0pTy0E1xE061n0tusrVVtNg2mauh3C11Iq
         6vAgKgENt68BOtbPCUB7/hcljihXBg07kNu3s8BsUEtOXqAT6zQ3L+qe5GXWtB3zMEJW
         DjbQ==
X-Forwarded-Encrypted: i=1; AL+hErHWPRVbdgW3lKdoRsvwPb7NFA/VgpCpnKqY2LouewhAxwXSFlx99z2r45SCYnnMs2diure5lMPS7lDzr/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVBqRKr/v9N1FzkiJjZ6rdAGAIvPGTvGQulSaVYWH5yJTHu4bv
	xom2e+iD54V9T9yKIB+GX3gX0aKP5ptW5sTTDNWFAWP+KCBnqfFpJeeT
X-Gm-Gg: AZFdTZfkDCJLATqqqAtnihd+biTavkUToxBk+S+ZwCOgSoJreG1dJ2v5xrdUR7XnN0O
	uoahhLxey8sbu5UiIO1VQa2jJcL0SLaY8gvPByt5J0tLcNKbi/OAb6h/JWxjaLIuvGX+7CVASWT
	DQ+3SiPEdr+gQ3lUWe1dWOog982jyIEOIMYhEQw1nmTB00vEblehmkV4pjmErqTANH2Pw8TOYik
	mIpjiUGjA8sSpvJJoDAfDbJlu8+qETEvKhX+n2xo3z9ucEJayVnyJWTNUUZ664PnSufM1ONm6UP
	gNnrtFRpBz/BI1MhTHrIotUFzJhTo+kHtRDgXRMNAIzssfiqJyY+sIfyc4Sf3FF6iXKzqS0SIga
	D7cEuLnqKlP7jXvJfes65ZonIXMPkj1GAn2ZUmKm9PhzBkHPzmny+9qdhsd/hqWCS+gdZJX57Ar
	jM0JlpUPkuBO/swtrs/HaEMTgKg5UkxKjKHjua4Ta+9FoZagZ6enz5FzyAlSFm0uqRR07G3tJoC
	feRfztwDv2fNwKt3CjA4V9P91bkSn/S5gYCUMtVy9zaakg+hTl00M/pBgX2gp+sITAJugVA93kR
	2eQAWwjqVMSJ5juN6Npo0uHteJ4eK0Zw4X9F9uzkCi3rQH/QVhyNhe5XQU/6dPL877Esky3TFji
	Rc/tOQ8zqY9i3V9vFKOZD7rguqfz9LPQ2kA==
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr14881320eec.19.1798212149169;
        Fri, 25 Dec 2026 07:22:29 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58918010eec.4.2026.12.25.07.22.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:28 -0800 (PST)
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
Subject: [PATCH v2 2/3] locking/rwbase: Wake the writer without taking wait_lock
Date: Fri, 25 Dec 2026 23:22:17 +0800
Message-Id: <20261225152218.98595-3-jiangshanlai@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261225152218.98595-1-jiangshanlai@gmail.com>
References: <20261225152218.98595-1-jiangshanlai@gmail.com>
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
   an RCU grace period, which cannot elapse while the last reader has
   preemption disabled. The worst case is a spurious wakeup, which was
   possible before as well.

Commit 9321f8152d9a ("rtmutex: Wake up the waiters lockless while
dropping the read lock.") added a wake queue to move the wakeup out of
the wait_lock held section. That is pointless without the lock, so wake
the owner directly again.

The wakeup was issued with preemption disabled before. Keep that and
extend it over the lookup rather than using rcu_read_lock(), so that a
woken up writer with a higher priority preempts a rwsem reader in
preempt_enable() and not inside of an RCU read side critical section.
rwlock readers are inside of one anyway.

rwbase_write_trylock() is left alone. It never sleeps waiting for the
readers to leave, so the last reader does not have to find it.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rwbase_rt.c | 46 ++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/kernel/locking/rwbase_rt.c b/kernel/locking/rwbase_rt.c
index 2835c9ef9b3f..9723957c5ed0 100644
--- a/kernel/locking/rwbase_rt.c
+++ b/kernel/locking/rwbase_rt.c
@@ -152,23 +152,37 @@ static void __sched __rwbase_read_unlock(struct rwbase_rt *rwb,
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
+	 * task_struct cannot be freed before an RCU grace period, which the
+	 * disabled preemption prevents. The worst case which can happen is a
+	 * spurious wakeup.
+	 *
+	 * Disabling preemption rather than using rcu_read_lock() lets a woken
+	 * up writer with a higher priority preempt a rwsem reader in
+	 * preempt_enable() and not inside of an RCU read side critical
+	 * section. rwlock readers are inside of one anyway.
 	 */
+	preempt_disable();
 	owner = rt_mutex_owner(rtm);
 	if (owner)
-		rt_mutex_wake_q_add_task(&wqh, owner, state);
-
-	/* Pairs with the preempt_enable in rt_mutex_wake_up_q() */
-	preempt_disable();
-	raw_spin_unlock_irq(&rtm->wait_lock);
-	rt_mutex_wake_up_q(&wqh);
+		wake_up_state(owner, state);
+	preempt_enable();
 }
 
 static __always_inline void rwbase_read_unlock(struct rwbase_rt *rwb,
@@ -251,8 +265,12 @@ static int __sched rwbase_write_lock(struct rwbase_rt *rwb,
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
 
-- 
2.56.1

