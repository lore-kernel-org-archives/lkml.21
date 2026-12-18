Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561532;
	b=Ho2PyOQV069ASm7irCqF/uVXsTm2rIUqMWiZOgPVucLeNeIWBlkKxiGeygqET812hXqL
	 96mZL1J0WMHVjAneMDhDWSs9Ve8gW2gINiIl1iYWfOOtkT+A7RNqZujybVOwPjbC6cFv6
	 q6ulL0ZseHFoPdKlyEsfSyGMSD0NXPjCXF19xolD0p+cIHFwZf5PcwaaxhRU+UojHixvH
	 kZg98vo7usRPqoT58XBqpHBZK52wCfXzGo3F503P0I3xDrM0oPF/Ej/EIKQmmyXPV8JAT
	 4pKXyG2jWzxfIcQevy1j3doMBP1ubKC2GBEK0ql1q6tay0aj7BMIBof+gfUNpq7jK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
	b=mZkkwFkHY7ZLAS5S6GkBa1iPD4oJ0Me8vNe/9pG5Vqz3e+HHqxdXSR9KOj3qSI6wloFW
	 XZXA+ZlQUxvVniNca6YuXKlKGcRQd+HlaaRDEgO4Epu576ZNEkI4XRRbYcRU3A8E+S+FL
	 Y50ipD2dOuoZoEo/lnjCTlPTOKLnPLFJXOCBP4fDciG6/fi7upazrweWGnnDZ0d/o6SE/
	 lxFYDVBKkK/4b/9TcpBdWlWiZdzmG4EJ2qS/xJToJo8f3QuoX3zxnsW9iilKiWwnaWV61
	 qEJ9sgHZob4sJPgYvjWnW5EUm7rEK3DwnGAbAbp5xK47xnA5iibliPcTbhsZjNwYfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BQejy/DD";
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CEC606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CEC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQejy/DD
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso832314a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797561531; x=1798166331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
        b=BQejy/DDXlACL+yKnGXaVCS9HBuaEYrUyUaq10+pscUJsYcXVKrJ/Q4kDAuczoDBku
         jexRLAbHbAyakj7PW1eaBnPISQ5/dRRc1A93myeBDiPMTUEXnic1wcJVEb0KxEwAq0T9
         YtuhMtO1wgrxqVYucg3KOrd4a9atZTPHPFsCRCAQc4rcwQu16tSMx4uwR2OXAIv9O2az
         uOvS7taEbGlVG8+/PtGaXlVwBfEvEkLQpIgUp1UUveiOYkNb12J91V4QYIHALwNVOeVU
         g6Y3JzIjLW0wvxGZYX8DC6nrq3VpNVLSQi2WAV3FDFp0ho+KHuUxyDb8xQrRtnd29pfZ
         ZVzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797561531; x=1798166331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2cJbUuIss6WBPIvSbiRJk+ONq1iXl861/VEJEW4N7E=;
        b=F/PCqWEE/t+oiPAefS/nCo4zhhvev4Pcn4IzjlgKapjIsgubnrTDBmaUPQ5C52yt1+
         KUMF5cZCmp196edz51VggDF7Uk4U8m6X7HibyeQopLzZFdJvYYOYHG4OKRRH7uikv4bO
         yqxFqVq05MrR69fIbGITw84SeIz2BxjNG/uGGWlbfWY/QIaslSb/hIjm9CW+x8oigmoz
         zfcFPDNuQGlYcVtx5+3ElSwI23yShAeKVA8O413NPDFWKQVZOnfhs3ijmRdFGLgIWNR1
         r3GW/MykQ57g4uxRwIA7atLDYwhubt1X4RcreOPYbgtJU/drWWkVaWpPraveES4S0SmZ
         FbYw==
X-Forwarded-Encrypted: i=1; AL+hErHYcZfghFRVZW98Hffkb9//YPDyqU3wq8LMF13SkOXxS5cWRCLMCJZz2OyVhSiQnUirdH20yhUPrf30uI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5dSdSTl/hVXpVKvEWhKNY/hJAEnExcdDBqeWsxTnBGJccVRp6
	rMUEI7aIMc0n6la01kdj0f93gcx2QkWWYALdp+y0JpHoBdhylbhG7fnEL5AbNAAR
X-Gm-Gg: AZFdTZfD3dygMrDSze6hyW8Scwrz3mRkpD2LcUFR2Y1Hmfwhfy03WWTU3vzzvyOic4z
	uwKTKy00dPdDjQUgNlPHxrS5f9i3gwtH/C0Tc6dDXP4BzyL/oEginooPKjubT8F9fc/xs9E+w4x
	lcFRh121l+myO6Q9uLDVfqSi0NC5g+I337FFY9ollXjL45Bpq5K4jt0QFuqeLH43pNAdPMGWR28
	pSoUVBRuX+Gi1ZDKb2VIdz+JumauxqfYwhQBQgtlUP70fzEuovCF2nPO9c0QJ/nkLiMnKeYcFya
	V/A0DIeNKYyEnY1lSucqustgRAB/sdsxAF6TTeLLmFJVkAU1tKxT5fp9Z+Wnk1WgW7f98oz2rfQ
	R59vKJQXrDRNu5w+H9C3iSX/6Mp+QKOgZ4pxZcZqokzvK82YG+zPV1j44MibTTZQclA1AxEsrna
	1znUg8maQ/uNIf0hG01RszbE8PQjzPZHINQ3+pkyn42iPRm/endFXj1DjNkmysBm1XjbD9Xi7FI
	n5eLiVXkWYsWtdSeHQAKa+nBm2wSJXA/BaRcwet/lTgGmQdkAevCMlUY975GVFfSe5LiKyA5QcK
	l4E5KL6T+GDH92SHS7cQevwC2e3c0I1P1CoMDZ1UW3KiqmePFtlWXzs=
X-Received: by 2002:a05:6a21:e082:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-429e7fb4a07mr3851362637.29.1797561531311;
        Thu, 17 Dec 2026 18:38:51 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm1001495a12.8.2026.12.17.18.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:38:50 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: andersson@kernel.org,
	baolin.wang@linux.alibaba.com
Cc: linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de,
	junan76@163.com,
	tglx@linutronix.de,
	linux-rt-devel@lists.linux.dev,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH] hwspinlock: Convert the per-hwlock spinlock to raw_spinlock_t
Date: Fri, 18 Dec 2026 10:38:46 +0800
Message-Id: <20261218023846.2013939-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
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

__hwspin_trylock() serializes every attempt on the hardware lock with
hwlock->lock in three of the four API modes (HWLOCK_IRQSTATE,
HWLOCK_IRQ and the default mode) and promises, on a successful return,
that "preemption (and possibly interrupts) is disabled" and the caller
"must not sleep".  The hold time matters: while the local CPU holds
the hwspinlock, a remote processor may be polling on the
interconnect.

On PREEMPT_RT, spinlock_t becomes an rtmutex-backed lock whose _irq
and _irqsave variants lose their interrupt handling:
spin_trylock_irq() and spin_trylock_irqsave() call plain
rt_spin_trylock() (the latter also clobbers *flags to zero),
spin_unlock_irq() and spin_unlock_irqrestore() never restore
interrupt state, and acquiring the lock disables migration but not
preemption.  All three purposes this lock is documented to serve are
therefore defeated: the critical section is no longer protected
against interrupts or preemption, so the hardware lock can be held
while its owner gets preempted for an unbounded time while the remote
side keeps polling, and the in_atomic/might_sleep detection the
comment above the switch promises no longer works either.

Convert hwlock->lock to raw_spinlock_t to restore the documented
behaviour on PREEMPT_RT.  The raw lock is only held across the single
hardware trylock attempt, never across the retry loop, and the
HWLOCK_RAW and HWLOCK_IN_ATOMIC modes never take it, so no
busy-wait critical section is introduced.  On non-PREEMPT_RT kernels
spinlock_t maps to raw_spinlock_t and nothing changes.

This conversion has been in use on PREEMPT_RT systems since early
2024.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/hwspinlock/hwspinlock_core.c     | 22 +++++++++++-----------
 drivers/hwspinlock/hwspinlock_internal.h |  2 +-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/hwspinlock/hwspinlock_core.c b/drivers/hwspinlock/hwspinlock_core.c
index a509b73da190d..39fe82ae535dc 100644
--- a/drivers/hwspinlock/hwspinlock_core.c
+++ b/drivers/hwspinlock/hwspinlock_core.c
@@ -97,7 +97,7 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 		return -EINVAL;
 
 	/*
-	 * This spin_lock{_irq, _irqsave} serves three purposes:
+	 * This raw_spin_lock{_irq, _irqsave} serves three purposes:
 	 *
 	 * 1. Disable preemption, in order to minimize the period of time
 	 *    in which the hwspinlock is taken. This is important in order
@@ -111,17 +111,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	 */
 	switch (mode) {
 	case HWLOCK_IRQSTATE:
-		ret = spin_trylock_irqsave(&hwlock->lock, *flags);
+		ret = raw_spin_trylock_irqsave(&hwlock->lock, *flags);
 		break;
 	case HWLOCK_IRQ:
-		ret = spin_trylock_irq(&hwlock->lock);
+		ret = raw_spin_trylock_irq(&hwlock->lock);
 		break;
 	case HWLOCK_RAW:
 	case HWLOCK_IN_ATOMIC:
 		ret = 1;
 		break;
 	default:
-		ret = spin_trylock(&hwlock->lock);
+		ret = raw_spin_trylock(&hwlock->lock);
 		break;
 	}
 
@@ -136,17 +136,17 @@ int __hwspin_trylock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	if (!ret) {
 		switch (mode) {
 		case HWLOCK_IRQSTATE:
-			spin_unlock_irqrestore(&hwlock->lock, *flags);
+			raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
 			break;
 		case HWLOCK_IRQ:
-			spin_unlock_irq(&hwlock->lock);
+			raw_spin_unlock_irq(&hwlock->lock);
 			break;
 		case HWLOCK_RAW:
 		case HWLOCK_IN_ATOMIC:
 			/* Nothing to do */
 			break;
 		default:
-			spin_unlock(&hwlock->lock);
+			raw_spin_unlock(&hwlock->lock);
 			break;
 		}
 
@@ -289,17 +289,17 @@ void __hwspin_unlock(struct hwspinlock *hwlock, int mode, unsigned long *flags)
 	/* Undo the spin_trylock{_irq, _irqsave} called while locking */
 	switch (mode) {
 	case HWLOCK_IRQSTATE:
-		spin_unlock_irqrestore(&hwlock->lock, *flags);
+		raw_spin_unlock_irqrestore(&hwlock->lock, *flags);
 		break;
 	case HWLOCK_IRQ:
-		spin_unlock_irq(&hwlock->lock);
+		raw_spin_unlock_irq(&hwlock->lock);
 		break;
 	case HWLOCK_RAW:
 	case HWLOCK_IN_ATOMIC:
 		/* Nothing to do */
 		break;
 	default:
-		spin_unlock(&hwlock->lock);
+		raw_spin_unlock(&hwlock->lock);
 		break;
 	}
 }
@@ -535,7 +535,7 @@ int hwspin_lock_register(struct hwspinlock_device *bank, struct device *dev,
 	for (i = 0; i < num_locks; i++) {
 		hwlock = &bank->lock[i];
 
-		spin_lock_init(&hwlock->lock);
+		raw_spin_lock_init(&hwlock->lock);
 		hwlock->bank = bank;
 
 		ret = hwspin_lock_register_single(hwlock, base_id + i);
diff --git a/drivers/hwspinlock/hwspinlock_internal.h b/drivers/hwspinlock/hwspinlock_internal.h
index f298fc0ee5adb..9fbd66e8a82f2 100644
--- a/drivers/hwspinlock/hwspinlock_internal.h
+++ b/drivers/hwspinlock/hwspinlock_internal.h
@@ -42,7 +42,7 @@ struct hwspinlock_ops {
  */
 struct hwspinlock {
 	struct hwspinlock_device *bank;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	void *priv;
 };
 

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1

