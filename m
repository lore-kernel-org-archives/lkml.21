Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095210;
	b=kxY225ougetZgpyAupenzSTlE3BD+QE1aDICeqKw8jMZfkQjFZxIxmRD1Yy+8xWh59m4
	 kJT9xP4UMSDPdxaGCsGf1qdtknYuS+FjJhsIKUHiDBncquFdhNdwawHGjasoUplkHFRJM
	 j+zv6+T7VqAUkuQw8kmKDA98rOjOkJ33QjvOn76L2RHpplXT90BiFhFph541ddVpjIJHX
	 AxnAsIZJho/98WYUs/84uhSRUxeWG9BW31wzSXqSsLI/jL9A5+1aG1kKkGW35wVzFbzg1
	 1VNX0eUe7WNuz2qcNvvO5DjvzWULI/66YGU/LOD/lMGAmeQkpjs+zot0XXlKJNfvONw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095210;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=7f4WF/hRfrFvIoszJ0B+Dr+I4XywRxPP1iilLgV1f3A=;
	b=UiR78xNSlg2LKeN3sUfcA5EWqNCgpgTD6TaTVn9g5XgKKlhPVSoDbAIoMH7muRgTrNbI
	 KGarlpiH5at5iWBOJSyziPzUkuy/KAi+RNpfMO12KwHZOvFVGGtypvpcPECuEwRZoI1iW
	 Y7BIZbL0pY1r3mEgnBGxHFE8CvOKCRV2p2Q3qNsmkK+M9Z/mmiWnElHim74dlVa04Ew84
	 h8qdrSe8wPaOgDJ8lecV1xfAQjdiKDBe40YUcrkZ326X+Pbhhqa7c12pFXnGQoUT0QVIM
	 IHbqXiA+YYZOZMuSFgDbvogVlFYfwWB8I654NS8jkWzQLyIdhbeL6mwE1LQEtmIjx4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfQhnbmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D74606A334;
	Thu, 24 Dec 2026 06:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfQhnbmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD061F000E7;
	Thu, 24 Dec 2026 06:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095209;
	bh=7f4WF/hRfrFvIoszJ0B+Dr+I4XywRxPP1iilLgV1f3A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hfQhnbmAjn0z7+SZjgIYOnAhZe9Q2C32DpyX7ktTy73p8le6y70NEonkrZumxd5O9
	 MkXFLgh1Hakv1XE8zsFrYVH6kD4550lWhaYJtr8xzb0+9syQsPsUoh8vHd8Uwb2QL6
	 RWLpIUqdUruEun+rulA+/hJNrl/CVoM4oy8hqHH0gIorwFbpS9mS3EItucoifYXrfF
	 0Z2MJBgdhePDbC4GR+Yiidoy8u187OVoXqIUwFNgDL5N5OwXIXlL4n2vW+omIIpXzq
	 9wBCMSEYl1NPXK7kgEz/ZYkPVX/1yjF4egVlJE79ANoat4uN4EzewlRP6SjIrgtdrL
	 9CxEYGVA8ZJMA==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 24 Dec 2026 07:53:14 +0100
Subject: [PATCH v2 1/3] clocksource/drivers/sh_cmt: Start CMT1 early on
 R-Mobile A1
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-arm-lazy-preempt-v2-1-7bb3620396e0@kernel.org>
References: <20261224-arm-lazy-preempt-v2-0-7bb3620396e0@kernel.org>
In-Reply-To: <20261224-arm-lazy-preempt-v2-0-7bb3620396e0@kernel.org>
To: Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, 
 linux-renesas-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

On R-Mobile A1 both the CMT and TMU drivers register at subsys_initcall()
time. With PROVE_LOCKING enabled, boot hangs in the RCU Tasks self-test
at core_initcall() time. The first grace period can sleep for HZ / 10
ticks to recheck runnable tasks, but no timer interrupt can wake it up.

Enabling lazy preemption on ARM exposes this with the default preemption
model. Full preemption already triggered the same hang.

Set up CMT1 in the always-on C5 domain from timer_probe(). Register
the clock event at early_initcall() time so that the delays between
register writes use the calibrated delay loop. Reuse the running timer
when the platform driver probes and attaches to the power domain.

Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
Reported-by: Geert Uytterhoeven <geert@linux-m68k.org>
Closes: https://lore.kernel.org/CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42rP4izMTwddA@mail.gmail.com/
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/clocksource/sh_cmt.c | 157 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 118 insertions(+), 39 deletions(-)

diff --git a/drivers/clocksource/sh_cmt.c b/drivers/clocksource/sh_cmt.c
index 0bca806f8405..24abbd2bca8e 100644
--- a/drivers/clocksource/sh_cmt.c
+++ b/drivers/clocksource/sh_cmt.c
@@ -18,6 +18,8 @@
 #include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
+#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -109,7 +111,9 @@ struct sh_cmt_channel {
 };
 
 struct sh_cmt_device {
-	struct platform_device *pdev;
+	struct platform_device *pdev;	/* NULL until platform probe */
+	struct device_node *np;
+	const char *name;
 
 	const struct sh_cmt_info *info;
 
@@ -353,7 +357,8 @@ static int sh_cmt_enable(struct sh_cmt_channel *ch)
 {
 	int ret;
 
-	dev_pm_syscore_device(&ch->cmt->pdev->dev, true);
+	if (ch->cmt->pdev)
+		dev_pm_syscore_device(&ch->cmt->pdev->dev, true);
 
 	/* make sure channel is disabled */
 	sh_cmt_start_stop_ch(ch, 0);
@@ -374,8 +379,7 @@ static int sh_cmt_enable(struct sh_cmt_channel *ch)
 	ret = sh_cmt_write_cmcnt(ch, 0);
 
 	if (ret || sh_cmt_read_cmcnt(ch)) {
-		dev_err(&ch->cmt->pdev->dev, "ch%u: cannot clear CMCNT\n",
-			ch->index);
+		pr_err("%s ch%u: cannot clear CMCNT\n", ch->cmt->name, ch->index);
 		return -ETIMEDOUT;
 	}
 
@@ -392,7 +396,8 @@ static void sh_cmt_disable(struct sh_cmt_channel *ch)
 	/* disable interrupts in CMT block */
 	sh_cmt_write_cmcsr(ch, 0);
 
-	dev_pm_syscore_device(&ch->cmt->pdev->dev, false);
+	if (ch->cmt->pdev)
+		dev_pm_syscore_device(&ch->cmt->pdev->dev, false);
 }
 
 /* private flags */
@@ -482,8 +487,8 @@ static void sh_cmt_clock_event_program_verify(struct sh_cmt_channel *ch,
 			delay = 1;
 
 		if (!delay)
-			dev_warn(&ch->cmt->pdev->dev, "ch%u: too long delay\n",
-				 ch->index);
+			pr_warn("%s ch%u: too long delay\n",
+				ch->cmt->name, ch->index);
 
 	} while (delay);
 }
@@ -491,8 +496,8 @@ static void sh_cmt_clock_event_program_verify(struct sh_cmt_channel *ch,
 static void __sh_cmt_set_next(struct sh_cmt_channel *ch, unsigned long delta)
 {
 	if (delta > ch->max_match_value)
-		dev_warn(&ch->cmt->pdev->dev, "ch%u: delta out of range\n",
-			 ch->index);
+		pr_warn("%s ch%u: delta out of range\n",
+			ch->cmt->name, ch->index);
 
 	ch->next_match_value = delta;
 	sh_cmt_clock_event_program_verify(ch, 0);
@@ -705,7 +710,8 @@ static void sh_cmt_clocksource_suspend(struct clocksource *cs)
 		return;
 
 	sh_cmt_stop_clocksource(ch);
-	dev_pm_genpd_suspend(&ch->cmt->pdev->dev);
+	if (ch->cmt->pdev)
+		dev_pm_genpd_suspend(&ch->cmt->pdev->dev);
 }
 
 static void sh_cmt_clocksource_resume(struct clocksource *cs)
@@ -715,7 +721,8 @@ static void sh_cmt_clocksource_resume(struct clocksource *cs)
 	if (!ch->cs_enabled)
 		return;
 
-	dev_pm_genpd_resume(&ch->cmt->pdev->dev);
+	if (ch->cmt->pdev)
+		dev_pm_genpd_resume(&ch->cmt->pdev->dev);
 	sh_cmt_start_clocksource(ch);
 }
 
@@ -734,8 +741,7 @@ static int sh_cmt_register_clocksource(struct sh_cmt_channel *ch,
 	cs->mask = CLOCKSOURCE_MASK(ch->cmt->info->width);
 	cs->flags = CLOCK_SOURCE_IS_CONTINUOUS;
 
-	dev_info(&ch->cmt->pdev->dev, "ch%u: used as clock source\n",
-		 ch->index);
+	pr_info("%s ch%u: used as clock source\n", name, ch->index);
 
 	clocksource_register_hz(cs, ch->cmt->rate);
 	return 0;
@@ -773,8 +779,8 @@ static int sh_cmt_clock_event_set_state(struct clock_event_device *ced,
 	if (clockevent_state_oneshot(ced) || clockevent_state_periodic(ced))
 		sh_cmt_stop_clockevent(ch);
 
-	dev_info(&ch->cmt->pdev->dev, "ch%u: used for %s clock events\n",
-		 ch->index, periodic ? "periodic" : "oneshot");
+	pr_info("%s ch%u: used for %s clock events\n", ced->name, ch->index,
+		periodic ? "periodic" : "oneshot");
 	sh_cmt_clock_event_start(ch, periodic);
 	return 0;
 }
@@ -813,7 +819,8 @@ static void sh_cmt_clock_event_suspend(struct clock_event_device *ced)
 {
 	struct sh_cmt_channel *ch = ced_to_sh_cmt(ced);
 
-	dev_pm_genpd_suspend(&ch->cmt->pdev->dev);
+	if (ch->cmt->pdev)
+		dev_pm_genpd_suspend(&ch->cmt->pdev->dev);
 	clk_unprepare(ch->cmt->clk);
 }
 
@@ -822,7 +829,8 @@ static void sh_cmt_clock_event_resume(struct clock_event_device *ced)
 	struct sh_cmt_channel *ch = ced_to_sh_cmt(ced);
 
 	clk_prepare(ch->cmt->clk);
-	dev_pm_genpd_resume(&ch->cmt->pdev->dev);
+	if (ch->cmt->pdev)
+		dev_pm_genpd_resume(&ch->cmt->pdev->dev);
 }
 
 static int sh_cmt_register_clockevent(struct sh_cmt_channel *ch,
@@ -832,16 +840,18 @@ static int sh_cmt_register_clockevent(struct sh_cmt_channel *ch,
 	int irq;
 	int ret;
 
-	irq = platform_get_irq(ch->cmt->pdev, ch->index);
-	if (irq < 0)
-		return irq;
+	if (ch->cmt->pdev)
+		irq = platform_get_irq(ch->cmt->pdev, ch->index);
+	else
+		irq = of_irq_get(ch->cmt->np, ch->index);
+	if (irq <= 0)
+		return irq ?: -ENXIO;
 
 	ret = request_irq(irq, sh_cmt_interrupt,
 			  IRQF_TIMER | IRQF_IRQPOLL | IRQF_NOBALANCING,
-			  dev_name(&ch->cmt->pdev->dev), ch);
+			  name, ch);
 	if (ret) {
-		dev_err(&ch->cmt->pdev->dev, "ch%u: failed to request irq %d\n",
-			ch->index, irq);
+		pr_err("%s ch%u: failed to request irq %d\n", name, ch->index, irq);
 		return ret;
 	}
 
@@ -865,9 +875,10 @@ static int sh_cmt_register_clockevent(struct sh_cmt_channel *ch,
 	ced->min_delta_ns = clockevent_delta2ns(0x1f, ced);
 	ced->min_delta_ticks = 0x1f;
 
-	dev_info(&ch->cmt->pdev->dev, "ch%u: used for clock events\n",
-		 ch->index);
-	clockevents_register_device(ced);
+	pr_info("%s ch%u: used for clock events\n", name, ch->index);
+	/* Early CMT1 registration is completed by sh_cmt_early_clockevent(). */
+	if (ch->cmt->pdev)
+		clockevents_register_device(ced);
 
 	return 0;
 }
@@ -942,11 +953,9 @@ static int sh_cmt_setup_channel(struct sh_cmt_channel *ch, unsigned int index,
 	ch->match_value = ch->max_match_value;
 	raw_spin_lock_init(&ch->lock);
 
-	ret = sh_cmt_register(ch, dev_name(&cmt->pdev->dev),
-			      clockevent, clocksource);
+	ret = sh_cmt_register(ch, cmt->name, clockevent, clocksource);
 	if (ret) {
-		dev_err(&cmt->pdev->dev, "ch%u: registration failed\n",
-			ch->index);
+		pr_err("%s ch%u: registration failed\n", cmt->name, ch->index);
 		return ret;
 	}
 	ch->cs_enabled = false;
@@ -958,6 +967,11 @@ static int sh_cmt_map_memory(struct sh_cmt_device *cmt)
 {
 	struct resource *mem;
 
+	if (!cmt->pdev) {
+		cmt->mapbase = of_iomap(cmt->np, 0);
+		return cmt->mapbase ? 0 : -ENXIO;
+	}
+
 	mem = platform_get_resource(cmt->pdev, IORESOURCE_MEM, 0);
 	if (!mem) {
 		dev_err(&cmt->pdev->dev, "failed to get I/O memory\n");
@@ -1027,17 +1041,21 @@ static const struct of_device_id sh_cmt_of_table[] __maybe_unused = {
 };
 MODULE_DEVICE_TABLE(of, sh_cmt_of_table);
 
-static int sh_cmt_setup(struct sh_cmt_device *cmt, struct platform_device *pdev)
+static int sh_cmt_setup(struct sh_cmt_device *cmt)
 {
+	struct platform_device *pdev = cmt->pdev;
 	unsigned int mask, i;
 	unsigned long rate;
 	int ret;
 
-	cmt->pdev = pdev;
 	raw_spin_lock_init(&cmt->lock);
 
-	if (IS_ENABLED(CONFIG_OF) && pdev->dev.of_node) {
-		cmt->info = of_device_get_match_data(&pdev->dev);
+	if (cmt->np) {
+		const struct of_device_id *match = of_match_node(sh_cmt_of_table, cmt->np);
+
+		if (!match)
+			return -ENODEV;
+		cmt->info = match->data;
 		cmt->hw_channels = cmt->info->channels_mask;
 	} else if (pdev->dev.platform_data) {
 		struct sh_timer_config *cfg = pdev->dev.platform_data;
@@ -1051,9 +1069,12 @@ static int sh_cmt_setup(struct sh_cmt_device *cmt, struct platform_device *pdev)
 	}
 
 	/* Get hold of clock. */
-	cmt->clk = clk_get(&cmt->pdev->dev, "fck");
+	if (pdev)
+		cmt->clk = clk_get(&pdev->dev, "fck");
+	else
+		cmt->clk = of_clk_get_by_name(cmt->np, "fck");
 	if (IS_ERR(cmt->clk)) {
-		dev_err(&cmt->pdev->dev, "cannot get clock\n");
+		pr_err("%s: cannot get clock\n", cmt->name);
 		return PTR_ERR(cmt->clk);
 	}
 
@@ -1107,8 +1128,6 @@ static int sh_cmt_setup(struct sh_cmt_device *cmt, struct platform_device *pdev)
 		mask &= ~(1 << hwidx);
 	}
 
-	platform_set_drvdata(pdev, cmt);
-
 	return 0;
 
 err_unmap:
@@ -1123,6 +1142,51 @@ static int sh_cmt_setup(struct sh_cmt_device *cmt, struct platform_device *pdev)
 	return ret;
 }
 
+static struct sh_cmt_device *early_cmt __ro_after_init;
+
+#ifdef CONFIG_ARCH_R8A7740
+/* CMT1 is in the always-on C5 domain on R-Mobile A1. */
+static int __init sh_cmt_early_init(struct device_node *np)
+{
+	struct sh_cmt_device *cmt;
+	int ret;
+
+	if (early_cmt)
+		return -EBUSY;
+
+	cmt = kzalloc_obj(*cmt);
+	if (!cmt)
+		return -ENOMEM;
+
+	cmt->np = of_node_get(np);
+	cmt->name = of_node_full_name(np);
+	ret = sh_cmt_setup(cmt);
+	if (ret) {
+		of_node_put(cmt->np);
+		kfree(cmt);
+		return ret;
+	}
+
+	early_cmt = cmt;
+	return 0;
+}
+
+TIMER_OF_DECLARE(sh_cmt, "renesas,r8a7740-cmt1", sh_cmt_early_init);
+
+/*
+ * Starting the clock event requires calibrated delays between CMT writes.
+ * Wait until after calibrate_delay(), but before the RCU Tasks self-tests.
+ */
+static int __init sh_cmt_early_clockevent(void)
+{
+	if (early_cmt)
+		clockevents_register_device(&early_cmt->channels[0].ced);
+
+	return 0;
+}
+early_initcall(sh_cmt_early_clockevent);
+#endif
+
 static int sh_cmt_probe(struct platform_device *pdev)
 {
 	struct sh_cmt_device *cmt = platform_get_drvdata(pdev);
@@ -1133,6 +1197,17 @@ static int sh_cmt_probe(struct platform_device *pdev)
 		pm_runtime_enable(&pdev->dev);
 	}
 
+	/* Let the platform device take over PM for the running timer. */
+	if (early_cmt && early_cmt->np == pdev->dev.of_node) {
+		struct sh_cmt_channel *ch = &early_cmt->channels[0];
+
+		cmt = early_cmt;
+		platform_set_drvdata(pdev, cmt);
+		guard(raw_spinlock_irqsave)(&ch->lock);
+		cmt->pdev = pdev;
+		dev_pm_syscore_device(&pdev->dev, ch->flags & FLAG_CLOCKEVENT);
+	}
+
 	if (cmt) {
 		dev_info(&pdev->dev, "kept as earlytimer\n");
 		goto out;
@@ -1142,12 +1217,16 @@ static int sh_cmt_probe(struct platform_device *pdev)
 	if (cmt == NULL)
 		return -ENOMEM;
 
-	ret = sh_cmt_setup(cmt, pdev);
+	cmt->pdev = pdev;
+	cmt->np = pdev->dev.of_node;
+	cmt->name = dev_name(&pdev->dev);
+	ret = sh_cmt_setup(cmt);
 	if (ret) {
 		kfree(cmt);
 		pm_runtime_idle(&pdev->dev);
 		return ret;
 	}
+	platform_set_drvdata(pdev, cmt);
 	if (is_sh_early_platform_device(pdev))
 		return 0;
 

-- 
2.56.1

