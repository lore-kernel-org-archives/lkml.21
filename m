Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445421;
	b=MjT4HXU0h8gUcSO+IHcYS8sTxnAJiFHg7FA8im6tkghjrj4Z2jCBrXXBI07YGoiLUW6i
	 9h6/w2fuBLfqMhVE9gFEMUqO0ZywS4PM72QMHW4cVJ1GNvYJ+a/348o9/6pJfD/F/9dxN
	 /VJRan6gi7Jtkk+TiQa5QFP/tpTx5zBPpJjoSLdnIAiJ/5YaNT3HJTSrWjg0/DhDYb/m6
	 B8X8d3AacWByifl6F79u3rSC7e8DALQIYrZBd1Y5dh+lPkYI+cLT0i8b2YvAfeb+N3ifR
	 vCwgjTbPghwidLLAph79tv5ZtiiYbz7RtENSKWWVR1NKu/zeUbtmi4TZHg/EU7t1GjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=yTj7ejgLsOlZOpwQc30KaEk8JQGW3ZPGj9TTtYeiBN0=;
	b=sP4oQQ0UD1xkgFoalennE/FUyZjGh5FocREvb5Ej1FRcxdhLmWPf16dqbUnyTjWUMxG3
	 gOEzWhSXMi+BZ/ZVUbsAwX7MT6k87Wx0RexQYOebnuZ3tQ58E5BM/ASg0KPY4m/gyEOVj
	 S4+gYdlX/aSWLUhwpHVgkaYlyXUuYS9u/jPoHODYm3JvRU01r6sp8fdNlmpsD8XQPRiIF
	 25F+RhgP5/KzeU2I3On/ozTHSLCWU+kYG4mJ+3+SRNdfG4QQ2HciB6mjJF/jVbm9HK4Kv
	 oqV+CiON98MQqjcnFiIV91zJOLGbbfutnH8t3DUFJvATz3rQUjLLdkQprANUBx3Z8iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QSW/DFcZ";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB09606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB09606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QSW/DFcZ
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5727b04b81eso1422627b6e.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445419; x=1798050219; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yTj7ejgLsOlZOpwQc30KaEk8JQGW3ZPGj9TTtYeiBN0=;
        b=QSW/DFcZuZ7ES64V6HSVhwDESQmEesO3/BRfbuEm6xqXklczEv435iPcONhKtG2S7F
         1RPEnuNWne2S7M7Jrz9RWUcCBulaq2fW7Vu85lPSQs+dL4b1SZkmlcz30gbwuaqDi21O
         zlVmIB883ThOI+AuCO24Y+v3eVcouSaKuX4aAgdf1IAmctv35/MU9grqIeu8oW2xl84y
         xJktxCDh6IxtkEng8EuqOxwhF7hOTwRcHAkKmPkl5+B3IRVzE/R1AgiSNeQN1CMeEGn8
         lkMIVnL9tAeWgB1Da+c1EhG7fCUwRZSlO8SVYNb7OmQnfLCKfVmaxhNXK0yUOssAxxff
         DI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445419; x=1798050219;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yTj7ejgLsOlZOpwQc30KaEk8JQGW3ZPGj9TTtYeiBN0=;
        b=XCDDdTo53KOuWyiSad4Yb/FIL3CQdHXVwPQmMYW8sIF1uOZm+ge/CHWi4aOePeCgOf
         ThfqJOLS7R1QbOPdwJKKUe5nq26uVcoG2vKvSxHAdNOiNwMegMjEvDZUM/JLs18tjBmw
         uk9Zvaq0mhtV/QnzDbAVpcMD4M4QHObPDMPQwo5UEGv6sv8WxmuCUSQuoB/Xp/8z0zFJ
         Urdjc+rhx0LpPyc6/Wv3HPz/Ohk1a62e+BhZp8m7oFAnttchlwsC8TWpxkLmE+bvMm/5
         aBEwP6HSIFen1v2ykpBfucyqOFBl1UtLJYy/LFQ8zT/ntPK7W55Z3KgOoSIuPYcwOMHC
         jWoA==
X-Forwarded-Encrypted: i=1; AL+hErGOFpktFApzMeKyIoL6k4L/tLwT8lYVmYQNsiDfE+wut3EUpn4PtNuwTcaX598wdsyTO1tY98dDwjVNIKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKhjDzxTi2xHO5SJO6Wp0GSK3Haf5GRG8BEHXkTT4Gnrbu3hi
	2eATIRVfR8x7k4SN1KUs4y3PWtQrkbXD9qmksN7k/+emIfx3M116FcCpHyZOHVi9jj03xAy2p0Q
	h5UjAdY+jPw==
X-Received: from oicw25.prod.google.com ([2002:a05:6808:199:b0:57f:f725:b8ed])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:670c:b0:571:de49:991
 with SMTP id 5614622812f47-58242668bb5mr2421159b6e.43.1797445419274; Wed, 16
 Dec 2026 10:23:39 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:33 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-2-mrungta@google.com>
Subject: [PATCH v5 1/5] irqchip/gic-v3: Make NMI EOI safe against concurrent
 affinity updates
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for allowing global SPIs to be requested as NMIs without
requiring IRQF_PERCPU or forcing IRQF_NOBALANCING, GICv3 NMI EOI needs
to be safe against concurrent affinity updates on another CPU while
handle_fasteoi_nmi() runs without desc->lock.

AI-assisted patch review (Sashiko) flagged two theoretical races by
code inspection that would only be exposed if a global SPI NMI is
moved across CPUs:

- On GIC-700 silicon affected by erratum 2941627, reading
  effective_affinity locklessly in gic_arm64_erratum_2941627_needed()
  could race with gic_set_affinity() and skip the required
  GICD_ICACTIVER deactivation.
- Reading immutable flags in state_use_accessors (irqd_is_per_cpu(),
  irqd_is_forwarded_to_vcpu()) during NMI EOI could race under KCSAN
  with concurrent updates to sibling bits (such as IRQD_AFFINITY_SET)
  under desc->lock.

To address these, unconditionally take the erratum 2941627 deactivation
path for non-per-CPU SPI/ESPI interrupts in NMI context, and wrap the
immutable flag reads in NMI EOI with data_race().

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
Note that this issue was found solely by AI-assisted code inspection
and has not been observed in practice. I do not have GIC-700 hardware
to test erratum 2941627, could not reproduce the KCSAN warning under
stress testing on SC7180/GICv3, and have not seen any problems running
the qcom-wdt driver without this patch.

I am not deeply familiar with the GIC-700 erratum internals, so I am
including this out of caution and deferring to the irqchip maintainers'
expertise on whether it is actually needed. Please let me know if it
would be better to drop this patch.

 drivers/irqchip/irq-gic-v3.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
index 94873646d46..ab7c7a6e384 100644
--- a/drivers/irqchip/irq-gic-v3.c
+++ b/drivers/irqchip/irq-gic-v3.c
@@ -660,13 +660,17 @@ static bool gic_arm64_erratum_2941627_needed(struct irq_data *d)
 	range = get_intid_range(d);
 
 	/*
-	 * The workaround is needed if the IRQ is an SPI and
-	 * the target cpu is different from the one we are
-	 * executing on.
+	 * The workaround is needed if the IRQ is an SPI and the target CPU is
+	 * different from the one we are executing on. Because handle_fasteoi_nmi()
+	 * invokes EOI without desc->lock, a migratable (non-per-CPU) SPI NMI can
+	 * race with gic_set_affinity(); always apply the workaround in that case
+	 * to avoid reading effective_affinity locklessly (IRQD_PER_CPU is
+	 * immutable while active).
 	 */
 	return (range == SPI_RANGE || range == ESPI_RANGE) &&
-		!cpumask_test_cpu(raw_smp_processor_id(),
-				  irq_data_get_effective_affinity_mask(d));
+		((in_nmi() && !data_race(irqd_is_per_cpu(d))) ||
+		 !cpumask_test_cpu(raw_smp_processor_id(),
+				   irq_data_get_effective_affinity_mask(d)));
 }
 
 static void gic_eoi_irq(struct irq_data *d)
@@ -688,10 +692,12 @@ static void gic_eoi_irq(struct irq_data *d)
 static void gic_eoimode1_eoi_irq(struct irq_data *d)
 {
 	/*
-	 * No need to deactivate an LPI, or an interrupt that
-	 * is getting forwarded to a vcpu.
+	 * No need to deactivate an LPI, or an interrupt that is getting
+	 * forwarded to a vcpu. Use data_race() because handle_fasteoi_nmi()
+	 * runs EOI without desc->lock while sibling state bits may update
+	 * concurrently (e.g. during affinity migration).
 	 */
-	if (irqd_to_hwirq(d) >= 8192 || irqd_is_forwarded_to_vcpu(d))
+	if (irqd_to_hwirq(d) >= 8192 || data_race(irqd_is_forwarded_to_vcpu(d)))
 		return;
 
 	if (!gic_arm64_erratum_2941627_needed(d))
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

