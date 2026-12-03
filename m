Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301140;
	b=e86IagMhg8G0pFdVhn/UuqNLktvpvZZ1WW+Rah319/nsNeZLTHCP5D2tm7iGI1IjFlXo
	 KBw7+DPmbW+JIBfm3+s653HiD5Zkdc3MwRci9pqEQw5P6w3IANUlemSZeMq/WULvzTkYk
	 NnQnxGSjZHPwKyLDGtCS22BizAmiEi5yrJhYCJDw7N2mAHfdLSIrWWgbTcgz0byKRfzld
	 crolM3FNJlh1itrL1WlLoCzWYFtIc7Pp983YEvNQAWijbPp8c4lBxt8JwTytUCfdJSGl4
	 jbCDyrAQHfQEXLw5w/tjyOPnZxnPBLPhEKv4sUbrZSri6nOJWcobwMOFkcNEgmbeWBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WMn9MlZjY2+5XAlYixyLZBtpzikfX5NtRNgT2i8q7E4=;
	b=ebKDanBw70KpZtz6wduRhXu7X7pb3pJF2PBXE9INcjQouiKwG3BjmjdeBYxSpBwCHTGK
	 S8DDBAGJqUq1zYILWT2LSevI8/o+N6NUJqsOdtA47z+Nx9dBE1+wnh7YbOOyUdLYUeTc9
	 KgtBoA0vsb6zqmWRwDngyOES9bnIQWYQotA9648DtlwJH0WKfC5HdXKEk7agUi7vnHIbI
	 7qak3mzncXPL59VW70iMRFpXdjRKZR1S8l1GshzA2s0xMWUQOknJ+UNViDQzB5Fn7L2H/
	 4vE3dSY/M1D2ke//3w5KUVdMohCjyuV3G7AKqp0KUbGg/iuulTatyyM1l2k86EVIJEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KBz1W0l1;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8F8606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D8F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KBz1W0l1
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04f61282dso69321845ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301140; x=1796905940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMn9MlZjY2+5XAlYixyLZBtpzikfX5NtRNgT2i8q7E4=;
        b=KBz1W0l1Qt0gcZcAn1R+PWWwgGGnfCA7D7vg9b4Csp671juaFc6gAnQfhzSx6BCLxK
         I/w2bkh0WMu61PejT/XU7v7GbvJtfwK+ft1kg5Nz0oy+H9RoOgxLerfllqrfVdZI1MpP
         Igb4rpGpD7ZX2aESVvhT8GqB+t0JeOsnP6VKF2DDN1prSblzZ2zqqkX5+x6yKVyhDgpZ
         YZzPVXJbZ1ZEzV09jUU1xDBEPuQ3W/EkyMM+spdoobFMGDXTt4QWzHr6+FonfzeVN0e9
         eA5ePdzDUWp7FxZPyx9RmmiMx8GMaSDN70V491mPThklVKduRbCN/Xlo8kq6vQIBwnW6
         zmnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301140; x=1796905940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WMn9MlZjY2+5XAlYixyLZBtpzikfX5NtRNgT2i8q7E4=;
        b=u+Ew39B0JkAdKbvA26PKOj8ERQvW/sSJnPU+L/2KZfLzBNQYINdI9tUGzCQwTZvCLb
         gw/e/BCdS175OJS4U89BYWUHgwFnq1r7c2rfm8FbP+3eeQgIzx46HiIMC4O+b0Voi75I
         HMt/1AMYBzY09mdXK+RRv5Quq317EAVgjriEmbW8cLIl+Bgc3GNh5ItXmojyCzJObJxa
         yFLVz0G1KTWr0BoXSaBMdXvDsf1EA9W03a7BR3jPKlYqHB8siVtbIHTS6sPgtPjbWFE6
         uz5qbcdQpy0BIHK1w8jAuSdpFj/xnLcB8zXiGKsvVzekiZZFMy8ds6jyZmlsFphccM3z
         OZvg==
X-Forwarded-Encrypted: i=1; AL+hErHAOeFGqfS0pZhDYhnl/Mr+OY0Fj4URWC95vrMbANiobZLFWHjk4ZO0GFP2rrKn2/qvVL0KYGvLnG8MSTA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DYrp7NA9+GhL7QGeQfTBbWNK2PZ7WFBHk6D6oxTp60q1ycBhL
	KwGCF/5ZJIb7McHMt9erNXK/Gf2uEXM0oNFXCIlYgkY08dT8I+aa+TVgKNph1dxAhmk=
X-Gm-Gg: AZFdTZdXC7xEgyXgsdCBOFKIUxnCtZemlZ4wiRoiL5kJzrxTqQGGmN/fWCgWDc1ChRx
	c+kOi98cq++TK+m0w0ssh9xD4+JNfOGdngJeAC8HCtdcCnS7iMT+2FgNHwMRKKh0Ec9IIdiOyH8
	2Jr7kcKkdOVAOhCPtPtHiNE+q4243SqYepdFnyZTa1wnG0U0bRqsWpiMsGcTPM2vPNgHnG/4VBj
	QcJehTBheI3qo0pRM6XHYug1opNEl7GA6zwIyiBJZmyYYXYL0LNXEOc1nOQRP2lDUK0ILBKuelp
	QRXPAXcO1wA/wLPuDo+ye4PmRRLOvnPx17KJpQ/SEX9hZnvzNEfZADJVqf2jlGS6/Rj+bEhWBxx
	c0H6Yh559i92A3pHmW0EABHVGaiooSmciPOtg81MDawDpgNfc8lJ5UBRlvzSuX1CZaJTSC5ZV/U
	aAmAhGj9gh99GaaCAmjuTGLFmnB/8KCVMn8WQssqWkBpWhtGG3nm92HZBBIJuKV59C8tihQFKXx
	IhE4XFxlB9F0/YuV1zwGK574gVE9DAapt+RD7POcb9lk3MYOtqfedxdoHpBY0vbKEi6Wv/lgsLJ
	RwFeUeXvl4wQAF3X5uWxWNQRYMa1RCas+kKBtAGzFXi+AnQPEcdpTsakfxOitbPEGi+Jy3ffJBh
	2Bqlk2g==
X-Received: by 2002:a17:903:22c8:b0:2e9:84f2:3738 with SMTP id d9443c01a7336-2f03ef597e3mr438637805ad.6.1796301139445;
        Thu, 03 Dec 2026 04:32:19 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([63.216.146.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f138ca45a6sm81745605ad.30.2026.12.03.04.32.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 04:32:18 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org,
	tglx@kernel.org
Cc: radu@rendec.net,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Subject: [PATCH v2 4/5] irqchip/riscv-imsic: Finish vector retirement before IRQ reuse
Date: Thu,  3 Dec 2026 20:31:46 +0800
Message-ID: <20261203123147.32183-5-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
References: <20261203123147.32183-1-zhangzhanpeng.jasper@bytedance.com>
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

The IMSIC chained handler can read a Linux IRQ number before teardown
and look up its descriptor after the IRQ core has reused that number.
synchronize_irq() waits for the child's interrupt handler, but it does
not cover the IMSIC handler between the load and the lookup.

Clear the IRQ mapping and retire both vectors of a cancelled move on
their owning CPUs. Wait for the local sync callback on each online
owner, with no vector locks held, before returning from IRQ-domain
free. The callback runs with interrupts disabled, so the owner has
either finished dispatching the old number or will read the cleared
mapping. Return each vector ID only after clearing its hardware state.

An offline CPU flushes dirty vectors at startup. If it has already
flushed them but is not yet online for IPIs, let its local timer pick
up the retirement.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/irqchip/irq-riscv-imsic-state.c | 79 +++++++++++++++++++++++--
 drivers/irqchip/irq-riscv-imsic-state.h |  1 +
 2 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-state.c b/drivers/irqchip/irq-riscv-imsic-state.c
index cc27fd624..840e83fde 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.c
+++ b/drivers/irqchip/irq-riscv-imsic-state.c
@@ -531,26 +531,83 @@ static void imsic_vector_free(struct imsic_vector *vec)
 	raw_spin_unlock_irqrestore(&imsic->matrix_lock, flags);
 }
 
+static void imsic_vector_retire(struct imsic_local_priv *lpriv, struct imsic_vector *vec)
+{
+	lockdep_assert_held(&lpriv->lock);
+
+	WRITE_ONCE(vec->irq, 0);
+	WRITE_ONCE(vec->enable, false);
+	WRITE_ONCE(vec->move_prev, NULL);
+	vec->retiring = true;
+	/* Publish cancellation to the destination's local sync. */
+	smp_store_release(&vec->move_next, NULL);
+	bitmap_set(lpriv->dirty_bitmap, vec->local_id, 1);
+}
+
+static void imsic_vector_sync_local(void *unused)
+{
+	imsic_local_sync_all(false);
+}
+
+static void imsic_vector_sync_cpu(unsigned int cpu)
+{
+#ifdef CONFIG_SMP
+	struct imsic_local_priv *lpriv = per_cpu_ptr(imsic->lpriv, cpu);
+	unsigned long flags;
+
+	/*
+	 * Complete retirement and wait for any IMSIC interrupt already
+	 * dispatching the old IRQ number before the IRQ core can reuse it.
+	 * The chained handler and this callback run with interrupts disabled.
+	 */
+	if (!smp_call_function_single(cpu, imsic_vector_sync_local, NULL, true))
+		return;
+
+	/*
+	 * An offline CPU flushes its vectors on startup. If IMSIC startup
+	 * has already run but the CPU is not yet online for IPIs, use the
+	 * local timer to pick up changes made after the startup flush.
+	 */
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	if (lpriv->started)
+		__imsic_local_timer_start(lpriv, cpu);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+#else
+	imsic_vector_sync_local(NULL);
+#endif
+}
+
 void imsic_vector_free_irq(struct imsic_vector *vec)
 {
 	struct imsic_vector *prev = READ_ONCE(vec->move_prev);
 	struct imsic_local_priv *lpriv;
 	unsigned long flags;
+	unsigned int cpu = vec->cpu;
+	int prev_cpu = -1;
 
+	/*
+	 * Stop the old vector from forwarding to this one before retiring
+	 * it. Check the link under the old CPU's lock: the old slot may
+	 * already have completed its move and been reused.
+	 */
 	if (prev) {
 		lpriv = per_cpu_ptr(imsic->lpriv, prev->cpu);
 		raw_spin_lock_irqsave(&lpriv->lock, flags);
-		/* The previous slot may have been reused after completion. */
 		if (prev->move_next == vec) {
-			prev->retiring = true;
-			WRITE_ONCE(prev->irq, 0);
-			WRITE_ONCE(prev->move_next, NULL);
-			__imsic_remote_sync(lpriv, prev->cpu);
+			imsic_vector_retire(lpriv, prev);
+			prev_cpu = prev->cpu;
 		}
 		raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 	}
 
-	imsic_vector_free(vec);
+	lpriv = per_cpu_ptr(imsic->lpriv, cpu);
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	imsic_vector_retire(lpriv, vec);
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+
+	if (prev_cpu >= 0)
+		imsic_vector_sync_cpu(prev_cpu);
+	imsic_vector_sync_cpu(cpu);
 }
 
 static void __init imsic_local_cleanup(void)
@@ -620,8 +677,17 @@ fail_local_cleanup:
 
 void imsic_state_online(void)
 {
+#ifdef CONFIG_SMP
+	struct imsic_local_priv *lpriv = this_cpu_ptr(imsic->lpriv);
+#endif
 	unsigned long flags;
 
+#ifdef CONFIG_SMP
+	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	lpriv->started = true;
+	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
+#endif
+
 	raw_spin_lock_irqsave(&imsic->matrix_lock, flags);
 	irq_matrix_online(imsic->matrix);
 	raw_spin_unlock_irqrestore(&imsic->matrix_lock, flags);
@@ -639,6 +705,7 @@ void imsic_state_offline(void)
 	struct imsic_local_priv *lpriv = this_cpu_ptr(imsic->lpriv);
 
 	raw_spin_lock_irqsave(&lpriv->lock, flags);
+	lpriv->started = false;
 	WARN_ON_ONCE(timer_delete_sync_try(&lpriv->timer) < 0);
 	raw_spin_unlock_irqrestore(&lpriv->lock, flags);
 #endif
diff --git a/drivers/irqchip/irq-riscv-imsic-state.h b/drivers/irqchip/irq-riscv-imsic-state.h
index cc0766b77..171268dc7 100644
--- a/drivers/irqchip/irq-riscv-imsic-state.h
+++ b/drivers/irqchip/irq-riscv-imsic-state.h
@@ -38,6 +38,7 @@ struct imsic_local_priv {
 #ifdef CONFIG_SMP
 	/* Local timer for synchronization */
 	struct timer_list			timer;
+	bool					started;
 #endif
 
 	/* Local vector table */
