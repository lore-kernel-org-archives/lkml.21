Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851995;
	b=ouAwS2kXc0VGcAuczZyjYeHZRCdIod/nQ/fC3qr0RROZdnz8oFCg6H4HCWHsS4bongyP
	 qmU447YwxCKSuP8+L4/Tek9aLKpnJMjj/qhqZzNz7PEZye1eGI1pU4QraCPPV1joI0Zw0
	 nZMwY+88FZ2vdWs4Rj788I77FLhufcL8kxhGuC6lnZb4vRu8mB0ax0NfGrk52E8x/Ve/2
	 oBHzlCMeGcOIdkfLhwRCtGw9B7a3JIyEUfZm/80yn4Ek5a9BeTsVMqdsIND7wZlVnOCKG
	 E4D6Lm4L3iLF+3bHbEO/vZLeU6Iv7qfmKRyN/olgpjsXyL3iOIIslcsFbj1xBXwLxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dU/1kwN6SJpo35gm6xSiP2ESsFJLV59+djiGMbGpAKA=;
	b=d5evIp3dHiHpkrRtfKzZggvkBXHa+gcxB4wtb4LRhmyU1jrG/bkgY/7u0Usde3xtALYc
	 5l6GtmtZ84f/GXMY/1hFGzUrgaFG905mgSYDwDm90Ds1KnpHjv9/9v0D2HpGNPMrCpa6U
	 zEZ3+BpyZrgh4e4k4pDSCVWunCDo/pP3cRxfp0EkD1XxA9dTECA6ZCqT1iku89V8RGXtf
	 j1+87oPCA8zjH0kWIuTMeaqaJ0reJL/AKjCJ/BFSrmHAOV71Q2eP4QJ2eeFL0Y4Ix9zVq
	 4zrmjQmuYsSPg34WKtF9sG6Dk+G8JLLo64XwTfTMplyRu8sSOo2Z6e0KpP2rVNwKoUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPxIBHvQ;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69E8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPxIBHvQ
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1243292e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851993; x=1797456793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dU/1kwN6SJpo35gm6xSiP2ESsFJLV59+djiGMbGpAKA=;
        b=vPxIBHvQ5ymO0oA95vbayK45CyhlYSHTZr2L+scJC2LySU3A9XkcEEwz89Wxr9e1pL
         nIXHGR0BjOvO81jJYKDGglBinBsGubrZL43nA+SwlDJ+H1SCIJL3phUmd/is66sEZdLs
         R5+p7KDeKreLD3UyT4TrblIQmpfcmYf6SWw5cjR8oS/iBMeCoZ+eOSdklZdT0J7aBYw2
         lDOWXi59snlkYWFhgrF6wAO8ZouMW43+pjVlGewc7kQuvrJz45/FpNw4so2ZKyYw2Yl4
         sodLN+8G1lIWQCbAcYMhGpUOhDESVzbYhl4e/f3K4cPyBYhfrVrzLpq5xn+BmZmORc51
         6XVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851993; x=1797456793;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU/1kwN6SJpo35gm6xSiP2ESsFJLV59+djiGMbGpAKA=;
        b=LTVFxPmuPGgeeMJy8foKyHHu2fAkcx+NPQmSua/Wt4bGzUi4ZhExRBOQM+DtDqa5uf
         JWPGuhmhNifTWkBKRaXkInYcB2fYgHVp/lwVdz6d5bCG4JOe8M3JSNM66tH2eWHuBgGR
         XbmmoAN46ssQIpo35U3sv2BJ9guGpe7xG025kZpyg9vUUZUVJd2AqKsJ4ieKXbq0y5cm
         X04rPT3KIzjb6r+G60IOgp4HsJsnf65ChFv6Vz9+szU43kx3AkBgnW2Uum9gjajbz+4s
         J9yHdOyXKVQLD41KeZLWRVrKN4ykPH/L7tUclD0/Yedu8itSwlBtPAfxJ7ncdEoatHee
         lm0Q==
X-Forwarded-Encrypted: i=1; AL+hErE62/jEGAWEg/fV44/o1Hvo6Z+qB0Mz5tWdH3T2yz1KMaMe/fGWKjv4Y6z8pi87INwE89rr9Z2dCbP7twc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNCoF0gEyuKogft8oTD8qw9+cWraELZpORLPizoKXGleHM5fgI
	7ukLLjl9yfh0FNwB67Jr2yevy/+wCvH7nrHAyO64JiybMBjKI4xymF6Hu/ajV1mCn5YLsxkq
X-Gm-Gg: AZFdTZdQ6AXJBtPqHap3BLQGyu2ULnJxhVinyLu6tj2G/gD8Kr60UHk5Kghda38ha9S
	M+85FS3+WQ1r+MQ82HW8UAjY7BqR7a3tghto+1YnSomGfJoCnzrBZTEy4AVjNNEf2DE6cLiiWy+
	ncslgw03vCwS6bUU2BO1tH9AVejio/gvcvda14HMEIXajRftM5rmyfxxBMjBlmEQRUzs83Kdj9Y
	YWAiqJhO9zUlT/w2Y78oqynblDimuZXrVrOn/y/rpR5hoQYmv5ON748zvj3WgFr5VljLnBagPLb
	wsZCR0TIYqh/FcX4ZpW+VZoMVeQnENXX+/CnmKtB3QYm70zfmChbqS6M/gxne4Pqw923XAO1Mz0
	94jwTNSaGelCWxjhErvaLRR2QsKGnFyhGKYptYxjWjWPD/z3Fn7/lWhlnMkt0g91kt6uPhUaAkn
	OkjltqBUSMpnIwW5+GXf4clORe3JtQcBA2ZKQ1EqhL5zPkJ85aJ+Mbd4vJdDaVH16Q8kmq83tDa
	Q8eJ+ITe15gD6TzMCqXvV5sIx+yba2Rs5MqX+kDGDv1lWktiSJENGkrOc5W2GAEWOw6vn7J3jgm
	Fxdt68FSPnEfSIcFcKJm5V3fN3PSb9saiYibR5+XPXxu0pc=
X-Received: by 2002:a05:6512:220b:b0:5bf:aee8:7b4f with SMTP id 2adb3069b0e04-5c3b4b5c8e1mr1088445e87.27.1796851992587;
        Wed, 09 Dec 2026 13:33:12 -0800 (PST)
Received: from pc ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b461863fsm778317e87.62.2026.12.09.13.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:33:10 -0800 (PST)
From: Egor Shalashnov <shalasheg@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org
Subject: [PATCH v2] percpu_ref: replace the global switch waitqueue with hashed waitqueues
Date: Thu, 10 Dec 2026 00:30:08 +0300
Message-ID: <20261209213008.695939-1-shalasheg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Currently, percpu_ref uses the global percpu_ref_switch_waitq to
wait for mode-switch completion. Concurrent transitions of
independent references contend on the waitqueue's internal
spinlock. Completing one transition also wakes tasks waiting for
unrelated transitions, causing them to recheck their conditions
and go back to sleep.

This patch introduces a separate hashed array of 64 cacheline-separated
waitqueues to reduce both lock contention and unrelated wakeups
without introducing a separate waitqueue for each percpu_ref.

Initialize the waitqueues before cgroup_init_early() from a single
init_waitqueue_head() call site so their locks share a lockdep class.
Use wq_has_sleeper() to avoid locking empty waitqueues.
Publish the confirmation callback's updates with release/acquire ordering.

The issue was noticed while investigating full-volume discard
performance in a thin-provisioning implementation in an out-of-tree
module. Logical regions are processed concurrently, each requiring
its reference to be killed, drained, and reinitialized after
processing discard. Each percpu-to-atomic transition completes with
an RCU callback that calls wake_up_all() on the shared waitqueue,
even when no task is waiting for that reference.

In module-local fio discard benchmarks with 128 jobs, one pinned
to each logical CPU, the earlier 64-lock results and the new
64-lock/64-waitqueue results gave the following completion times
in seconds:

Volume (TB)    Locks64    Locks64+WQ64    Speedup
          1      0.722           0.116      6.24x
          2      1.399           0.207      6.77x
          4      1.471           0.390      3.77x
          8      2.834           0.668      4.24x
         16      4.997           1.312      3.81x
         32      9.467           2.354      4.02x
         64     20.311           4.946      4.11x
        128     40.135           9.532      4.21x
        256     83.590          19.501      4.29x

Signed-off-by: Egor Shalashnov <shalasheg@gmail.com>
---
Changes in v2:
- Replace static waitqueue initialization with early boot
  initialization using init_waitqueue_head() from one call site,
  giving equivalent waitqueue locks a shared lockdep class.
- Initialize the array before cgroup_init_early(), and thus before
  cgroup_init().
- Avoid acquiring the waitqueue lock when the queue is empty using
  wq_has_sleeper().
- Use smp_store_release()/smp_load_acquire() for the switch completion
  condition.

v1:
https://lore.kernel.org/linux-mm/20261207001028.523644-1-shalasheg@gmail.com/

Based on the hashed-lock patch in mm-nonmm-unstable commit 906858fe031c
("percpu_ref: replace the global switch lock with hashed locks").

 include/linux/percpu-refcount.h |  2 ++
 init/main.c                     |  2 ++
 lib/percpu-refcount.c           | 39 ++++++++++++++++++++++++++++-----
 3 files changed, 37 insertions(+), 6 deletions(-)

diff --git a/include/linux/percpu-refcount.h b/include/linux/percpu-refcount.h
index 1e3212e2c827..bff67527c7a2 100644
--- a/include/linux/percpu-refcount.h
+++ b/include/linux/percpu-refcount.h
@@ -51,6 +51,7 @@
 #define _LINUX_PERCPU_REFCOUNT_H
 
 #include <linux/atomic.h>
+#include <linux/init.h>
 #include <linux/percpu.h>
 #include <linux/rcupdate.h>
 #include <linux/types.h>
@@ -118,6 +119,7 @@ struct percpu_ref {
 	struct percpu_ref_data  *data;
 };
 
+void __init percpu_ref_initialize(void);
 int __must_check percpu_ref_init(struct percpu_ref *ref,
 				 percpu_ref_func_t *release, unsigned int flags,
 				 gfp_t gfp);
diff --git a/init/main.c b/init/main.c
index f14780345051..08330274e561 100644
--- a/init/main.c
+++ b/init/main.c
@@ -33,6 +33,7 @@
 #include <linux/console.h>
 #include <linux/nmi.h>
 #include <linux/percpu.h>
+#include <linux/percpu-refcount.h>
 #include <linux/kmod.h>
 #include <linux/kprobes.h>
 #include <linux/kmsan.h>
@@ -1064,6 +1065,7 @@ void start_kernel(void)
 	debug_objects_early_init();
 	init_vmlinux_build_id();
 
+	percpu_ref_initialize();
 	cgroup_init_early();
 
 	local_irq_disable();
diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index 58089913fda7..1fca0740accb 100644
--- a/lib/percpu-refcount.c
+++ b/lib/percpu-refcount.c
@@ -41,8 +41,10 @@
 
 #ifdef CONFIG_SMP
 #define NR_LOCKS	64
+#define NR_WAITQS	64
 #else
 #define NR_LOCKS	1
+#define NR_WAITQS	1
 #endif
 
 /*
@@ -57,19 +59,39 @@ static struct {
 	},
 };
 
+static struct {
+	wait_queue_head_t waitq;
+} ____cacheline_aligned_in_smp percpu_switch_waitq[NR_WAITQS];
+
+void __init percpu_ref_initialize(void)
+{
+	int i;
+
+	for (i = 0; i < NR_WAITQS; i++)
+		init_waitqueue_head(&percpu_switch_waitq[i].waitq);
+}
+
 #ifdef CONFIG_SMP
 static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
 {
 	return &percpu_switch_lock[hash_ptr(ref, ilog2(NR_LOCKS))].lock;
 }
+
+static inline wait_queue_head_t *waitq_addr(const struct percpu_ref *ref)
+{
+	return &percpu_switch_waitq[hash_ptr(ref, ilog2(NR_WAITQS))].waitq;
+}
 #else
 static inline spinlock_t *lock_addr(const struct percpu_ref *ref)
 {
 	return &percpu_switch_lock[0].lock;
 }
-#endif /* CONFIG_SMP */
 
-static DECLARE_WAIT_QUEUE_HEAD(percpu_ref_switch_waitq);
+static inline wait_queue_head_t *waitq_addr(const struct percpu_ref *ref)
+{
+	return &percpu_switch_waitq[0].waitq;
+}
+#endif /* CONFIG_SMP */
 
 static unsigned long __percpu *percpu_count_ptr(struct percpu_ref *ref)
 {
@@ -185,10 +207,13 @@ static void percpu_ref_call_confirm_rcu(struct rcu_head *rcu)
 	struct percpu_ref_data *data = container_of(rcu,
 			struct percpu_ref_data, rcu);
 	struct percpu_ref *ref = data->ref;
+	wait_queue_head_t *wq = waitq_addr(ref);
 
 	data->confirm_switch(ref);
-	data->confirm_switch = NULL;
-	wake_up_all(&percpu_ref_switch_waitq);
+	/* Publish the confirmation callback's updates to both waiting paths. */
+	smp_store_release(&data->confirm_switch, NULL);
+	if (wq_has_sleeper(wq))
+		wake_up_all(wq);
 
 	if (!data->allow_reinit)
 		__percpu_ref_exit(ref);
@@ -308,7 +333,8 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 	 * its completion.  If the caller ensures that ATOMIC switching
 	 * isn't in progress, this function can be called from any context.
 	 */
-	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
+	/* Pairs with the release in percpu_ref_call_confirm_rcu(). */
+	wait_event_lock_irq(*waitq_addr(ref), !smp_load_acquire(&data->confirm_switch),
 			    *lock);
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
@@ -363,7 +389,8 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic);
 void percpu_ref_switch_to_atomic_sync(struct percpu_ref *ref)
 {
 	percpu_ref_switch_to_atomic(ref, NULL);
-	wait_event(percpu_ref_switch_waitq, !ref->data->confirm_switch);
+	/* Pairs with the release in percpu_ref_call_confirm_rcu(). */
+	wait_event(*waitq_addr(ref), !smp_load_acquire(&ref->data->confirm_switch));
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
 

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
prerequisite-patch-id: 91acb1631a06aa1593751d3423448a8eadf1c10e
-- 
2.54.0

