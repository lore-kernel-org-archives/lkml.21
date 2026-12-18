Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611361;
	b=eIOFtfkG6RMC+sMQ5NVxPFTmzyfaV/bjoiTvLvc3t3L/hKAUqgvFwEqeHdEnTyK98uP9
	 zy5V6m0O3BQz4+vd/Q2EKp1pJSnhmlhZyPDaIhaO3nKFiycK1NSfK+xBlOB4bgkcBPezZ
	 NX0JZi09N2coUXVtNmS7GDIo+f/WLhw8rgqRhgP6nBD3AoxZxsMkAZ/qfdd6V4WWqbrSY
	 uxmceFEku95zF5JSMEEvQBN07hJluOc28ilgv4ro3jbZNJcwK+WAy3IKt1UNRGVCLJZa5
	 b82ezH9rg5l2q/qnOQXMHNkOtk2Wn4UmogHoPNwYpXMaIjsPzryUXHmO5hYn4yg7kyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611361;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FI6ahp/RtyKAltyWAZtdUBGlyWmAH5CNyWNOfnXmmRE=;
	b=e4yNuh2o09aGKwhQgQMb89eAjA8/Zg7Qi0IDR0MMZfIYPIhd0iFLRkj74jhkUqnwyBab
	 rvl/qogHOH/bZPtsLaNEVg//oMIBcYn1M8gm4988r11pbJOnKVLsnD662x6DrYfkPfNyi
	 sOCUl3HyBa/j2TIZGCXv0WdE+565XNzTGJiFAke3fAHtV7zh/uTOutCGwz+1B8F1DJ+VA
	 MvAkykPKN0QssYfpx7QCljOFbeemHWTzKcfrFLqw5E9j9MvGkQ7CnGuFQkKEMj1ggUzbZ
	 h1xivGXM+5AMILOA5m4oGJZUzCjAmUlNMSZT0JMfjQViAXK6yj53PQjUy6ZWBMZU8ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=oTB4ejHc;
	arc=none smtp.remote-ip=51.250.124.99
Received: from forward103a.mail.yandex.net (forward103a.mail.yandex.net [51.250.124.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A19E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A19E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=oTB4ejHc
Received: from mail-nwsmtp-smtp-production-main-63 (mail-nwsmtp-smtp-production-main-63.yp-c.yandex.net)
	by forward103a.mail.yandex.net (postfix) with ESMTPS id 691E3806E2;
	Fri, 18 Dec 2026 19:29:11 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-63 with ESMTPSA id vSeTXMFeBmI0-ntW0LZSF;
	Fri, 18 Dec 2026 19:29:10 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797611350; bh=FI6ahp/RtyKAltyWAZtdUBGlyWmAH5CNyWNOfnXmmRE=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=oTB4ejHcgJ0ivV97oieJNF6Mh9NBRSnWv0tsd93QovqgyxbcFqVMAlneVYkkXMqPG
	 lobd17TlGtLY0e9KCLifXe6YVVJOxhR4TJqmWvZSYRKuI9V92TfdgOgyvZTbKvmKKD
	 o5ExkcyzLXEp/3YCm2egTNAxo4G3Cu/WLqxvMQuA=
Authentication-Results: mail-nwsmtp-smtp-production-main-63; dkim=pass header.i=@yandex.ru
From: Egor Kogotkov <egor.cogotkov@yandex.ru>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Egor Kogotkov <egor.cogotkov@yandex.ru>,
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Waiman Long <longman@redhat.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] locking/mutex: Fix for ww mutex in a deadlock situation
Date: Fri, 18 Dec 2026 19:27:18 +0300
Message-ID: <20261218162724.12181-1-egor.cogotkov@yandex.ru>
X-Mailer: git-send-email 2.53.0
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

The problem may occur in test_cycle when testing the ww mutex (where
is_wait_die is set to 0). When a deadlock is detected, the thread releases
its own mutex. It then attempts to acquire another thread's mutex and
subsequently tries to acquire its own mutex again. A situation may
arise in which the test returns the error code EDEADLK when attempting to
acquire its own mutex. The cause is related to the failure to reset the
ctx->wounded variable. This can happen as follows:
1) Our thread detects a potential deadlock. It becomes wounded and
releases its mutex. While waiting, the senior thread acquires our mutex.
2) The junior thread (relative to ours) in the test has already released
its mutex, and we managed to acquire it quickly. The ctx->acquired
variable in our context is now set to 1.
3) The senior thread has not yet released our mutex. Consequently, we
take the slow path and enter the wait loop. Since we previously acquired
another thread's mutex via the fast path, the ctx->wounded variable was
not reset in our context. As a result, our thread, while in a wait loop
on its own mutex, will consider itself wounded, since in our context
ctx->wounded is equal to 1. Our thread also holds another thread's mutex
(from step 2), so in our context ctx->acquired is equal to 1. These
conditions are sufficient for __ww_mutex_check_kill to return EDEADLK
while in the loop. If the acquisition of another thread's mutex had
occurred via the slow path, the ctx->wounded variable would have been
reset in the __mutex_lock_common function.

If the thread has already released all of its mutexes, then the
ctx->wounded variable must be reset before subsequent locks are acquired
via any of the paths.

It is worth noting that when building with the CONFIG_DEBUG_LOCK_ALLOC
flag enabled, the problem disappears. This is because enabling
CONFIG_DEBUG_LOCK_ALLOC causes a different version of the ww_mutex_lock
function to be defined. In this version, the __mutex_lock_common function
is called in every scenario, and ctx->wounded is reset within it.

Signed-off-by: Egor Kogotkov <egor.cogotkov@yandex.ru>
---
 kernel/locking/mutex.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee95..5b474353c629 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -1241,8 +1241,11 @@ ww_mutex_lock(struct ww_mutex *lock, struct ww_acquire_ctx *ctx)
 	might_sleep();
 
 	if (__mutex_trylock_fast(&lock->base)) {
-		if (ctx)
+		if (ctx) {
+			if (ctx->acquired == 0)
+				ctx->wounded = 0;
 			ww_mutex_set_context_fastpath(lock, ctx);
+		}
 		return 0;
 	}
 
-- 
2.53.0

