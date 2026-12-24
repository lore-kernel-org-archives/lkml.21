Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137997;
	b=byO+Yg+Fa5CCVXYhUBjLzZ1uv/1MfVcFqFu+cGe1/UwIqtPrPNulqsq+m9flRY3Pf5Ud
	 WsJbnv2QBjlJIQgjWboB0zoccqnD8zZbfQJwuFIygKG9U6jrTxnIOERYs4NqnQ+3W/qVm
	 4MeGbNHTDU50bvqN+i4Q7Ff3nMYvyzi3vVyZINp3TF3pNQkvxc1WZA0pi4PwgEyUFuIo/
	 ICkUGl01QrKV2IZdN7iIkIR44U747MtRZw9GmV8ZaTjrxlhUC/7seRiaQPXLofQPcyqG7
	 dbjjFZsaFSIWx5pvt29Uc5Otj7iNFumkf1HRdLJBVkwOPkSvwFpTT/lVuOlNccXQ1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137997;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=KetSiDTbYw4WeS+wNiDBFm7Bhu0/mv+NYfHx38Cdf48=;
	b=AUtTixRMODHWFAw3xKdKxH0hVgJG3O+qf2iYto3nOmaNGkEeZqemmTEsvCAKgkrsZlzO
	 LU8aN+2bK2Xe9qaVtYAZAIh1Lr39miweepUAn8l2xMe0AahIMFOVuQTIhuUymYtsh8Nbc
	 SsAeF9g3ojjss7nipRuP/qLI9sOR1JUzJJ976LQpSjYWzl7Ot+1O9V98YRjvpVOkgBXWy
	 ncz4c+PHocAmXioUTA7cGahqbXiOUT8yppLH1OwSalsuuavJpNYSusl8DvULmQM1zA4k4
	 gg4alE9puV8dmcGrr9jlc9T6NKaRQBVuSoby8wJJUGpciy3Z4tm6IQVTU4uaOGRn+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b97ki11q;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DEF606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b97ki11q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AFAEB1A1BEF;
	Thu, 24 Dec 2026 18:46:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B531608A0;
	Thu, 24 Dec 2026 18:46:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2ECA11550168;
	Thu, 24 Dec 2026 19:46:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137989; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KetSiDTbYw4WeS+wNiDBFm7Bhu0/mv+NYfHx38Cdf48=;
	b=b97ki11q9Q71OvUUQUO6RqUKDnXtFTO39SlnypJRNTNdvQWtOI+WjGy5pWJjjKcLScRi0M
	jZJjGaen0E0sFOhDVNKLH49KfsGAIh0ZwHG+NqFs5Yx1wQEcxsmD1glv6qK3IhrJ5DHKAi
	tv168KSCk9as6QH8/cg18VDv1rc/VC1UBcmJM3Bw/GBL1s/Wh+FXz9/hmhR+qcw8qDz5Bn
	UmPY9y2vuMJRxjI2DacfBbN72/P/Qcw8jZ+0V2sqk8eF02zduAXu3jfJ/cVnKByPLh3QcS
	wxnWHovZKt4u59BjexwhIxKXwUYNLU21ggZVZ6TSnZIoT3c4lJ4uUuOpunxI4g==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:35 +0100
Subject: [PATCH v2 05/33] MIPS: BMIPS: make ipi_lock a raw spinlock
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261224-rt-mips-preempt-rt-v2-5-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Kevin Cernekee <cernekee@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ipi_lock serialises IPI sending and acknowledgment on BMIPS43xx, shared
between:
 - bmips43xx_send_ipi_single(), potentially called with irqs off,
 - bmips43xx_ipi_interrupt(), in hard interrupt context.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. Critical sections are tiny, they touch
a CP0 register and a per-CPU mask.

Cc: Kevin Cernekee <cernekee@gmail.com>
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/smp-bmips.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/mips/kernel/smp-bmips.c b/arch/mips/kernel/smp-bmips.c
index 35b8d810833c..ce247b14b5a1 100644
--- a/arch/mips/kernel/smp-bmips.c
+++ b/arch/mips/kernel/smp-bmips.c
@@ -324,18 +324,18 @@ static void bmips5000_send_ipi_mask(const struct cpumask *mask,
  * same spinlock is used to protect the action masks.
  */
 
-static DEFINE_SPINLOCK(ipi_lock);
+static DEFINE_RAW_SPINLOCK(ipi_lock);
 static DEFINE_PER_CPU(int, ipi_action_mask);
 
 static void bmips43xx_send_ipi_single(int cpu, unsigned int action)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&ipi_lock, flags);
+	raw_spin_lock_irqsave(&ipi_lock, flags);
 	set_c0_cause(cpu ? C_SW1 : C_SW0);
 	per_cpu(ipi_action_mask, cpu) |= action;
 	irq_enable_hazard();
-	spin_unlock_irqrestore(&ipi_lock, flags);
+	raw_spin_unlock_irqrestore(&ipi_lock, flags);
 }
 
 static irqreturn_t bmips43xx_ipi_interrupt(int irq, void *dev_id)
@@ -343,11 +343,11 @@ static irqreturn_t bmips43xx_ipi_interrupt(int irq, void *dev_id)
 	unsigned long flags;
 	int action, cpu = irq - IPI0_IRQ;
 
-	spin_lock_irqsave(&ipi_lock, flags);
+	raw_spin_lock_irqsave(&ipi_lock, flags);
 	action = __this_cpu_read(ipi_action_mask);
 	per_cpu(ipi_action_mask, cpu) = 0;
 	clear_c0_cause(cpu ? C_SW1 : C_SW0);
-	spin_unlock_irqrestore(&ipi_lock, flags);
+	raw_spin_unlock_irqrestore(&ipi_lock, flags);
 
 	if (action & SMP_RESCHEDULE_YOURSELF)
 		scheduler_ipi();

-- 
2.56.1

