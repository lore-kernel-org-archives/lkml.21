Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212147;
	b=KLbQzJwoqLXHJ+iZwPCD0Qt3SOgmcyw2StVgCm6V9Z64lcUB4h1w7H071HoIscDj1uX2
	 dBuMq21yJKODEjiNkzb4AmqSgy4XaD8UiqSxvJhHEDk2vusdY3//tXnnNljnuekA6oOut
	 Qf/NbUt6wzPL0jaswA38AylUsAzMSSSgQ4Ni0gTrtsClzSq7Jfl4UXf1jCMA87MaVu4FH
	 lVD6px5cq9IvScoLW0CzT1QKDBPf9SGoTBFGwVRVWHEISTO7PO/R8LjoUXHh72PSZPrbs
	 QYInOIDZOwen2gxSK6imHEkBPfzMC1A5a4wQwcv+Wz0zhiShM0qQpTV1gLy7KUSQCaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EfvnxsDKdpHIj0hfi13AlChHL5+GjnrjNguFrYckyBk=;
	b=JGzDfaytM9oWVvgmmIqZDWfs2QE9EEuCBTfgcclnOWTLR5oJuC+KzCMATBvb85CGKqRT
	 OWBQw0bzQFWYc5u5J7qTkswseYzWjGrw1VkwOn0dcQcXhvqEcuSwNByq3L0cuozforXx+
	 96bBVLlTimgBQm3FTFqEiHGyPrsBLA32Pq5tADPAMQQWiS3OQ4JVRikLSIlSo5J6/4Eqt
	 jUlK/RjPoWo1+G5b7/8hxKPi3c29IBge31Rkjz9nHxV2mDUYCVAhNoSANTh2NSHv48MSP
	 Plnn660IPq273zF74zOyWDyrXe9h6P9XpGlpyjjt/J2jAnp8rgARQRz8VBxw3Lkq8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed4iB2yX;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25511606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25511606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ed4iB2yX
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3336101c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212146; x=1798816946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EfvnxsDKdpHIj0hfi13AlChHL5+GjnrjNguFrYckyBk=;
        b=Ed4iB2yXdc3HCI4b9TlZ6ieDYsSN+nr1rgilG+tWecy6WG4BypMdq5wDtPlYVPHcbK
         QJSjke7FO89llXhSm6vriXQq12ggEJc88B4RlvwTBaM7x5E7p6CihWfpjkgnsGTcqDz8
         UrjhxGFps0O76eF4Dm89qh/qxiUZDdb7eS7iT75EgTX/r4VThQUVb4U/3MmSL7nPvnue
         Ku0Vv16hrDVrQn+MQmjIrM37bj11MM+eqgNddpil68aph64X1ow4py0VFEDxfylQ1wJ2
         sevEa223F51nrYnevssP7rprkdNX2Tj2jWicdgXKRPPD8q/zl5vqIuz60as3j+cRaQPp
         m/BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212146; x=1798816946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EfvnxsDKdpHIj0hfi13AlChHL5+GjnrjNguFrYckyBk=;
        b=cS6NegawTWy23OQscbl0kQahyzptoaq3deiJdz2BMccK81rTbHoOLao78FXQ3f1eLK
         rSbPerAEsg5PfPwtwICOndgDyPz0vmY2KwkNwYqfV6oAff5vxrJMz+HJ/O9ttvBrcf3J
         IXQvyiONB02ds1B+l2guch+Heb11SEwlVI9qFJHuHVFas/Knov5HPZdq4uAaL6Z1Wq/L
         /v6hP2wS93Anz+yrFMCrsHqw4o5cnz/ti3xt2o7x1BFrLJp1kRsW1Dqah5RRqDAtrWzU
         X1Vw3UVCDUneEm4PpHzmVucwSYGO99U8EW8AC48Ku02cdr/tLnuaHpdtjfOIlcTXJSdh
         TRSw==
X-Forwarded-Encrypted: i=1; AL+hErH6URY3wqw3NiV2KQ6SYEkH72SDMZtV+sOxPFJ7Cy6A33e0EUFv5IB/1TRnn8BdHEyFSRXPoKQbavjSX5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGC0iERtajbmdykUvbwBa/AnAHdp6GpVwFPL7MGXQ4+9uMGGbQG
	PaKfzN7cM1hArQtYHiiCKsgWw4hw6PmsTm0BXQySgICivLJOuKAylHh7
X-Gm-Gg: AZFdTZfrLeecnQRdgYgb9TZYYcigAkohrsEy2KaUo6GtW9UotiGwpfAe+K4SjLK58h6
	d0QaKysd9aL2WgJjaAkm8oc/LWuf//pan26ei5jTf75yIi0UdtttNXh37LdKjUz7Ze1Trcp93No
	nJww0YJ7yvBOTaN0rn6XKyvgCuWnGiKUjtktRbIpJZrPrP7GeF9AI/tcN6uH95R1VdPIKDv7oou
	eze2/8+qteN+fcM5h26knlUvmgczwOML6e3NCpcNSHLpiiX2ngZLgN1h6UBpEqObzc9Yw79kdUb
	ZpY1AqvbhTEhKbCaPT0f+xAX+2uMSTOXTxb1ArkZi1EBQhLNnj4RhlqiQt6yHlrVZyJzqKRMmmO
	wIVbiBAudV65Wzo0cWzOQuiFpWc+cUd5LhM79kFCF+lVkdYsgpSYfwZYGsAp2B/kCyogN4VE6Gp
	qZc4OH4bYJnsVy17krNlod1X42sdEGp8e7hJ1tXJsZzDAcmI4++lYS9q+TiFa/gGgEX1PiD+EcQ
	MCTulovWoHHkSpFlUOI0vSoHTd53wNWPcuZn/Hs6RGt1CntImKSbgnqBrD2csCHrXtLI56fSgXn
	69/X8uAlQ4iZa5uqlaYWhwNAsQBzU7eVOcCpj4QoTCXs+FeaAUZXfKIkHdAOlOr5VxsCYp1tVt5
	boyoyYVcTjNNsEWMqS/aa91x0SZNRPo+p7w==
X-Received: by 2002:a05:701a:cbc1:20b0:1b7:81c7:6200 with SMTP id a92af1059eb24-1c8b6996d06mr12708011c88.10.1798212146094;
        Fri, 25 Dec 2026 07:22:26 -0800 (PST)
Received: from localhost (144.34.225.111.16clouds.com. [144.34.225.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm48969474c88.4.2026.12.25.07.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:22:25 -0800 (PST)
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
Subject: [PATCH v2 1/3] locking/rtmutex: Use WRITE_ONCE() for the plain stores to lock->owner
Date: Fri, 25 Dec 2026 23:22:16 +0800
Message-Id: <20261225152218.98595-2-jiangshanlai@gmail.com>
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

rt_mutex_owner() uses READ_ONCE() because lock->owner is also read
without holding lock->wait_lock. Most updates of the field are atomic
or use WRITE_ONCE(), but a few are still plain stores:

  - clear_rt_mutex_waiters()
  - mark_wakeup_next_waiter()
  - __rt_mutex_futex_unlock()
  - the CONFIG_DEBUG_RT_MUTEXES variants of mark_rt_mutex_waiters() and
    unlock_rt_mutex_safe()

So far the lockless users of rt_mutex_owner() only compare the result
or check it for NULL. A lockless user which dereferences the result
has to rely on observing either NULL or a valid task pointer, which a
plain store does not guarantee, because the compiler is allowed to tear
it.

Use WRITE_ONCE() for these stores as well. All of them are done with
lock->wait_lock held, so there is no functional change.

Signed-off-by: Lai Jiangshan <jiangshan.ljs@antgroup.com>
---
 kernel/locking/rtmutex.c     | 12 ++++++------
 kernel/locking/rtmutex_api.c |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/locking/rtmutex.c b/kernel/locking/rtmutex.c
index 5a9534c715b8..a74b2704dccd 100644
--- a/kernel/locking/rtmutex.c
+++ b/kernel/locking/rtmutex.c
@@ -125,8 +125,8 @@ static __always_inline void rt_mutex_clear_owner(struct rt_mutex_base *lock)
 static __always_inline void clear_rt_mutex_waiters(struct rt_mutex_base *lock)
 	__must_hold(&lock->wait_lock)
 {
-	lock->owner = (struct task_struct *)
-			((unsigned long)lock->owner & ~RT_MUTEX_HAS_WAITERS);
+	WRITE_ONCE(lock->owner, (struct task_struct *)
+		   ((unsigned long)lock->owner & ~RT_MUTEX_HAS_WAITERS));
 }
 
 static __always_inline void
@@ -335,8 +335,8 @@ static __always_inline bool rt_mutex_cmpxchg_release(struct rt_mutex_base *lock,
 static __always_inline void mark_rt_mutex_waiters(struct rt_mutex_base *lock)
 	__must_hold(&lock->wait_lock)
 {
-	lock->owner = (struct task_struct *)
-			((unsigned long)lock->owner | RT_MUTEX_HAS_WAITERS);
+	WRITE_ONCE(lock->owner, (struct task_struct *)
+		   ((unsigned long)lock->owner | RT_MUTEX_HAS_WAITERS));
 }
 
 /*
@@ -346,7 +346,7 @@ static __always_inline bool unlock_rt_mutex_safe(struct rt_mutex_base *lock,
 						 unsigned long flags)
 	__releases(lock->wait_lock)
 {
-	lock->owner = NULL;
+	WRITE_ONCE(lock->owner, NULL);
 	raw_spin_unlock_irqrestore(&lock->wait_lock, flags);
 	return true;
 }
@@ -1350,7 +1350,7 @@ static void __sched mark_wakeup_next_waiter(struct rt_wake_q_head *wqh,
 	 * slow path making sure no task of lower priority than
 	 * the top waiter can steal this lock.
 	 */
-	lock->owner = (void *) RT_MUTEX_HAS_WAITERS;
+	WRITE_ONCE(lock->owner, (void *)RT_MUTEX_HAS_WAITERS);
 
 	/*
 	 * We deboosted before waking the top waiter task such that we don't
diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
index eb18b094473c..6f53a9e12ac1 100644
--- a/kernel/locking/rtmutex_api.c
+++ b/kernel/locking/rtmutex_api.c
@@ -212,7 +212,7 @@ bool __sched __rt_mutex_futex_unlock(struct rt_mutex_base *lock,
 	debug_rt_mutex_unlock(lock);
 
 	if (!rt_mutex_has_waiters(lock)) {
-		lock->owner = NULL;
+		WRITE_ONCE(lock->owner, NULL);
 		return false; /* done */
 	}
 
-- 
2.56.1

