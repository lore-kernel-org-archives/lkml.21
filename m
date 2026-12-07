Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602246;
	b=qKMUPwkMtCNlY7PlZwzFEu0Dv/8JShD/6e8F0rjlsS2Hn5T7jdlbSEi+oYvV62QOSuny
	 FROLfDKGSKi7NVz52Pf3vQYrB+rkN+zd0SkjcoZDOXdt8chzn7eWqlJhPWyHi0KfkjJ6K
	 wGeBOXIrBb3AGanXNyHrzobpy/nJs80Cz974S0qvPPvtucazZW1fs8zOKBJJjeqOUYzAm
	 CuhDhiyy0q+fzYwjqR8MJVsrRyqQFVSsx7gxd9IMO/sLQxSaK/hSuOCRFtRwRLOWF4Zpe
	 rdYLVPXMb3vDT+6Vzr5XFg2WKiVYFifm08beqODvewntqCTKvnoDc4chLH/dpvHlKFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cbWaRyJ15xabFyJoazjOZwLBbOWGtd5ftZmF9Z9BfjE=;
	b=TPMh0Tw2hVWo1YcAncGzZ2B1nPi3YGAkvugbvJaZA4qsD1pclLbGsoZaI1oqJ+8zRqCt
	 FRD+CKYEqA6Tz/EQLQTaqLN/CfxJvQZefRIgLm1u7mEu2Nu2fP+ufNBr820xjsHS6DdIg
	 LR6rNW9bE/WvrmRMYNw6wqfDH+ynshfTw/qCwiu3wFd/Ry//a0XrQ3O+1cd94fXg928jD
	 RtxXgGjkfU60Dl/XfANrHaltMl0jteApK/RyJ706cmwjOaRJfOq2vsMAapBntyCXvTvNz
	 Bicoi/lcAjV6fWAmjCqy/uF+OjafS18POwzQ6a5Jv9z3k6z+9n6fVI/cbkIa5k6/rCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdjMLUmX;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211F0606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 00:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NdjMLUmX
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so21826051fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 16:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796602244; x=1797207044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cbWaRyJ15xabFyJoazjOZwLBbOWGtd5ftZmF9Z9BfjE=;
        b=NdjMLUmXBml8BVRbatJKDnBhChA2eIazBD60jHtMoomFE6h3dXDkqpnkkp+iiPW79C
         K2XiaIEQGDpOJ75LAkqt2iXDl7bituIa2qrlJVUNhcZl0kOVtgY8EiWUP8qPRddA5w9y
         jHUYKeba4fH2Ahke1pYbpRxg/oXQpFJHoG68G+6Wf2cARD85P1jSCAOLhj5RMUdBbibE
         XVYL9LkhcxE9y0caIsRFJs1LAgtg2o/n1MuaHvjEdUyKxe6R37SDPQcVg6axE92xWjEn
         PHZZ8kgMCEtIuEkFyS/E5VAerCwuCp1ZacXmB2QOlRzVNNkyGmGpsMIriUyrQSk+IaC/
         XO+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796602244; x=1797207044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cbWaRyJ15xabFyJoazjOZwLBbOWGtd5ftZmF9Z9BfjE=;
        b=tXk0tXVU1eWfVuGREKiBkXiwdpVHFPDfJqJKGNzz9GQhY548qT8IksEqlMx5G3nBDI
         GGR4Fp9Fkgo8Kxg2JP+vlZHJ/Uf6BzL3ktBhGrl+SZU0rzd9E5Ii93LXN1d55GdoJSla
         6/Y0OjMjCkbZEz+ldaqb3xdh3jmazYbXR9XXUSIE3sTRLEFL5yNRIPY5nmW2MHd/RhhU
         kRDZr2G4vS4TZFlRHSKQ6ZK8iOGY8Jg1FIjwI6FWEy73WIUO8jdNmq6mtxqQpRrLa4GL
         Sig2J4FaO3Eqcks4uKlbMfguhefKTsB6Q9nMJBXcy7v1MxKNya0+wC4U3Y+GkIB8Zd4S
         l/Nw==
X-Forwarded-Encrypted: i=1; AL+hErHs8L9ziDG4z8x73gCAflNU4nMIqn6SmCBF8GQNdQ+deRNPERFl9FoWGavKWu3qg7qShUvgwXHI9tG+3ao=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfEj+hy64A7LXr21qd4tHWn9b/9i+YeXcT1RAS0cobjbDtiW8U
	C6dWKPfWPoqCTyUvTpF9vYNMOuAccdwxEsH+u3uLx6Nm8kFwZ6Zg7leq
X-Gm-Gg: AZFdTZcUaD620bfOzWpEljyVO0xoIMWpOhrtsDPckA4CpU/f1hSa0TW69YrJTAwIpwi
	FGYXwRUSYnu0mFmf+zsTuJX8PKBoE3rgntAxb6gDN17+12zdiMbilFEPUpthQn0M47jauBaeFu8
	hugNrtcr0HL7Og/nt2Dqb77YyEaCLrInYS0CT83aXg8no+oGf/wOEBOrbsaDS0a/IdLTwOzUH9q
	VP9N2/rC7XQ0/9kUeJw1nAwjjZeIFvzb4pAdXmuL9G4lHi97fSmmNZrPdNQclhuLcbrk6qJkWVX
	UnXNpdcfkqZpISfaE9A4T6F4Xl8EX/w5KjGsPO446CbYIL35eGvPSESkTUWw/cp7vQNU7dwDUHD
	3p2MMoY6P2zJ5vO83j9X1epn3rJWy104y/P414TOl/tSDI2vdT63Rhj8H0PLUwOtwV8shvG9/9Q
	nvL4rWHcWhTV5dkoTHy204lgXdYKbmyQqY5mZgoc2ZZOk8bKzo6alTouDkpKTG70E9ts8ihkKXJ
	JKuQxWyHfAfPbHNso54LDhlRs5FUHROFQKCH7qWvPzZgA+MuOm9bWfQkEA5OAiNO8UGHx45Dvmm
	vKZGMBRf8K3qYCuO2eZAKgsZjTzs1PUlgFHnB+2jSV1EUdM=
X-Received: by 2002:a2e:9a0b:0:b0:3ae:890b:8f7b with SMTP id 38308e7fff4ca-3b0040bd103mr22870591fa.2.1796602244224;
        Sun, 06 Dec 2026 16:10:44 -0800 (PST)
Received: from pc ([91.223.70.239])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02cd48256sm803701fa.17.2026.12.06.16.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:10:43 -0800 (PST)
From: Egor Shalashnov <shalasheg@gmail.com>
To: linux-mm@kvack.org
Cc: akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org
Subject: [PATCH] percpu_ref: replace the global switch waitqueue with hashed waitqueues
Date: Mon,  7 Dec 2026 03:10:28 +0300
Message-ID: <20261207001028.523644-1-shalasheg@gmail.com>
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
Based on mm-nonmm-unstable commit 906858fe031c
("percpu_ref: replace the global switch lock with hashed locks").

 lib/percpu-refcount.c | 47 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 5 deletions(-)

diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
index 58089913fda7..d4dde853a02c 100644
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
@@ -57,19 +59,54 @@ static struct {
 	},
 };
 
+/*
+ * Each queue needs an initializer referencing its own list head.
+ */
+#define WQ(n) \
+	{ \
+		.waitq = __WAIT_QUEUE_HEAD_INITIALIZER( \
+			percpu_switch_waitq[n].waitq), \
+	}
+
+static struct {
+	wait_queue_head_t waitq;
+} ____cacheline_aligned_in_smp percpu_switch_waitq[] = {
+	WQ(0),
+#ifdef CONFIG_SMP
+	WQ(1), WQ(2), WQ(3), WQ(4), WQ(5), WQ(6), WQ(7),
+	WQ(8), WQ(9), WQ(10), WQ(11), WQ(12), WQ(13), WQ(14), WQ(15),
+	WQ(16), WQ(17), WQ(18), WQ(19), WQ(20), WQ(21), WQ(22), WQ(23),
+	WQ(24), WQ(25), WQ(26), WQ(27), WQ(28), WQ(29), WQ(30), WQ(31),
+	WQ(32), WQ(33), WQ(34), WQ(35), WQ(36), WQ(37), WQ(38), WQ(39),
+	WQ(40), WQ(41), WQ(42), WQ(43), WQ(44), WQ(45), WQ(46), WQ(47),
+	WQ(48), WQ(49), WQ(50), WQ(51), WQ(52), WQ(53), WQ(54), WQ(55),
+	WQ(56), WQ(57), WQ(58), WQ(59), WQ(60), WQ(61), WQ(62), WQ(63),
+#endif
+};
+
+#undef WQ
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
@@ -188,7 +225,7 @@ static void percpu_ref_call_confirm_rcu(struct rcu_head *rcu)
 
 	data->confirm_switch(ref);
 	data->confirm_switch = NULL;
-	wake_up_all(&percpu_ref_switch_waitq);
+	wake_up_all(waitq_addr(ref));
 
 	if (!data->allow_reinit)
 		__percpu_ref_exit(ref);
@@ -308,7 +345,7 @@ static void __percpu_ref_switch_mode(struct percpu_ref *ref,
 	 * its completion.  If the caller ensures that ATOMIC switching
 	 * isn't in progress, this function can be called from any context.
 	 */
-	wait_event_lock_irq(percpu_ref_switch_waitq, !data->confirm_switch,
+	wait_event_lock_irq(*waitq_addr(ref), !data->confirm_switch,
 			    *lock);
 
 	if (data->force_atomic || percpu_ref_is_dying(ref))
@@ -363,7 +400,7 @@ EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic);
 void percpu_ref_switch_to_atomic_sync(struct percpu_ref *ref)
 {
 	percpu_ref_switch_to_atomic(ref, NULL);
-	wait_event(percpu_ref_switch_waitq, !ref->data->confirm_switch);
+	wait_event(*waitq_addr(ref), !ref->data->confirm_switch);
 }
 EXPORT_SYMBOL_GPL(percpu_ref_switch_to_atomic_sync);
 
-- 
2.54.0

