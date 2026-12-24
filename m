Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095212;
	b=Kj8lg6RsA2syNUxdVZWW3SI/IHrrwAwLfGKvHXr90mGW1a8SWQCFMKuak/I407ew1b1D
	 wVuuiZqJ/6lUlVmrde6sOb+tic3CFq/+MSvoUmwdpDJHhn0C4G98s+xvo1F+Kk+RWkjnG
	 NS6yolhcQASDPVAopw6bbLd2+/rHB/2BcRZa//4an3Kurhqo8Xwk8oQoWySN9F65OVedI
	 TL4kUQd1aU5GPfZQXgQ4yPEFjdg8rTdd3QLLJyot4hNseyg2zTQOS1VchBV0hfJwjeATC
	 Ujh4/buDXBnUsD24m/SygXEFHpyPFQ3pNa3m26h8lqcqzl4me05qD73/+Z7YxHSZ4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095212;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=/ty8S5MsEPEs1w436g1z4tMZiLWiuH+m5J9VN6dvXEs=;
	b=S+vWD2nB3wYp0MEpN7egw0YET3yMr9SDh0uUCccP3V2kPAFeQ1CgyhUkzkm5qnh7wiTn
	 F2v9ZyTBJ0pnBEDzWRpLKJY/IlFZTq7S3q/w/eC7GBu2M4bYy9eNo/L/E0pUeYfEqr2bP
	 ToRG0u+4+tLX9zhIYWYlg21S1ErYx46zIeoGoUwMV42ptUfvsxF475rF8TunSJXS4DdBZ
	 IowsX4pC2XpRCyRJ7rNUGY/skJ2zDuMG7lNT5ELP7cvPbdaU+7NXEaUp+6i4KSYbmZATk
	 0Z734HFJYRe7+bka/rKeiyPJSLx8Y5UXkZFw0jdjXpE1NXkoqUNaDi6C7tAkK1b3fyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvPLIjZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8CB606A6AC;
	Thu, 24 Dec 2026 06:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvPLIjZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1731E1F000E4;
	Thu, 24 Dec 2026 06:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095212;
	bh=/ty8S5MsEPEs1w436g1z4tMZiLWiuH+m5J9VN6dvXEs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nvPLIjZRyqBcNX/6Qb0yufKfLyNK65Njy9v5fZswD7pxlIdFP6Qc6Gao9jfzACP34
	 xkxuy6FUgQbDwTRWYXo5OxNukYlxWeMl25Dgnsy3YGwDoQ+yVGJdjeVySVRbQLFqjB
	 omwK1JjjTvAvbhYdNJJaq3HAFtwfK1NnP4MKsFVCkaamr6vWZFzOuJ9b1HS5iqwyPg
	 WxBNHlZeg28mNf0tiP+7s8Kt9lGiHRJFtGS81P3vY4rCCmd5EscKCcTjd+MlrRkYxQ
	 1DBOkQVDEwdxAOR7kDUVDSXioXrlwZCSy5saii2Astf25S9Uzs6fR7l7nIk18XFyUE
	 ODWfpPwlUh7ig==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 24 Dec 2026 07:53:15 +0100
Subject: [PATCH v2 2/3] clocksource/drivers/sh_tmu: Start TMU0 early on
 R-Car M1A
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
Message-Id: <20261224-arm-lazy-preempt-v2-2-7bb3620396e0@kernel.org>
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

Bock-W relies on TMU0 for the tick. The CPU frequency in the DT
lets shmobile_init_delay() preset loops_per_jiffy, so boot can
reach the core initcalls before the TMU driver probes.

With PROVE_LOCKING enabled, the new ARM preemption default enables
the RCU Tasks wait API self-test. A grace period waiting to recheck
runnable tasks can then sleep indefinitely without a timer interrupt.
The TMU platform driver only registers at subsys_initcall() time.

Use the early CPG and MSTP clocks to start channel 0 from timer_probe()
on R-Car M1A. Request its IRQ before publishing the clock event and
unmask it once the event handler is ready. Only the event channel
needs an IRQ.

Let the platform driver attach the running timer to its power domain
and register channel 1 as the clocksource. Keep the early hook specific
to R-Car M1A as other TMUs may need their power domains enabled first.

Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/clocksource/sh_tmu.c | 151 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 119 insertions(+), 32 deletions(-)

diff --git a/drivers/clocksource/sh_tmu.c b/drivers/clocksource/sh_tmu.c
index 38bfbe8d899d..f0cb16338b87 100644
--- a/drivers/clocksource/sh_tmu.c
+++ b/drivers/clocksource/sh_tmu.c
@@ -17,6 +17,7 @@
 #include <linux/irq.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
@@ -24,6 +25,8 @@
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 
+#include "timer-of.h"
+
 #ifdef CONFIG_SUPERH
 #include <asm/platform_early.h>
 #endif
@@ -51,6 +54,7 @@ struct sh_tmu_channel {
 
 struct sh_tmu_device {
 	struct platform_device *pdev;
+	struct device_node *np;
 
 	void __iomem *mapbase;
 	struct clk *clk;
@@ -164,7 +168,8 @@ static int sh_tmu_enable(struct sh_tmu_channel *ch)
 	if (ch->enable_count++ > 0)
 		return 0;
 
-	dev_pm_syscore_device(&ch->tmu->pdev->dev, true);
+	if (ch->tmu->pdev)
+		dev_pm_syscore_device(&ch->tmu->pdev->dev, true);
 
 	return __sh_tmu_enable(ch);
 }
@@ -188,7 +193,8 @@ static void sh_tmu_disable(struct sh_tmu_channel *ch)
 
 	__sh_tmu_disable(ch);
 
-	dev_pm_syscore_device(&ch->tmu->pdev->dev, false);
+	if (ch->tmu->pdev)
+		dev_pm_syscore_device(&ch->tmu->pdev->dev, false);
 }
 
 static void sh_tmu_set_next(struct sh_tmu_channel *ch, unsigned long delta,
@@ -349,8 +355,8 @@ static int sh_tmu_clock_event_set_state(struct clock_event_device *ced,
 	if (clockevent_state_oneshot(ced) || clockevent_state_periodic(ced))
 		sh_tmu_disable(ch);
 
-	dev_info(&ch->tmu->pdev->dev, "ch%u: used for %s clock events\n",
-		 ch->index, periodic ? "periodic" : "oneshot");
+	pr_info("%s: ch%u: used for %s clock events\n", ced->name,
+		ch->index, periodic ? "periodic" : "oneshot");
 	sh_tmu_clock_event_start(ch, periodic);
 	return 0;
 }
@@ -379,16 +385,22 @@ static int sh_tmu_clock_event_next(unsigned long delta,
 
 static void sh_tmu_clock_event_suspend(struct clock_event_device *ced)
 {
-	dev_pm_genpd_suspend(&ced_to_sh_tmu(ced)->tmu->pdev->dev);
+	struct platform_device *pdev = ced_to_sh_tmu(ced)->tmu->pdev;
+
+	if (pdev)
+		dev_pm_genpd_suspend(&pdev->dev);
 }
 
 static void sh_tmu_clock_event_resume(struct clock_event_device *ced)
 {
-	dev_pm_genpd_resume(&ced_to_sh_tmu(ced)->tmu->pdev->dev);
+	struct platform_device *pdev = ced_to_sh_tmu(ced)->tmu->pdev;
+
+	if (pdev)
+		dev_pm_genpd_resume(&pdev->dev);
 }
 
-static void sh_tmu_register_clockevent(struct sh_tmu_channel *ch,
-				       const char *name)
+static int sh_tmu_register_clockevent(struct sh_tmu_channel *ch,
+				      const char *name)
 {
 	struct clock_event_device *ced = &ch->ced;
 	int ret;
@@ -405,19 +417,15 @@ static void sh_tmu_register_clockevent(struct sh_tmu_channel *ch,
 	ced->suspend = sh_tmu_clock_event_suspend;
 	ced->resume = sh_tmu_clock_event_resume;
 
-	dev_info(&ch->tmu->pdev->dev, "ch%u: used for clock events\n",
-		 ch->index);
+	ret = request_irq(ch->irq, sh_tmu_interrupt,
+			  IRQF_TIMER | IRQF_IRQPOLL | IRQF_NOBALANCING |
+			  IRQF_NO_AUTOEN, name, ch);
+	if (ret)
+		return ret;
 
 	clockevents_config_and_register(ced, ch->tmu->rate, 0x300, 0xffffffff);
-
-	ret = request_irq(ch->irq, sh_tmu_interrupt,
-			  IRQF_TIMER | IRQF_IRQPOLL | IRQF_NOBALANCING,
-			  dev_name(&ch->tmu->pdev->dev), ch);
-	if (ret) {
-		dev_err(&ch->tmu->pdev->dev, "ch%u: failed to request irq %d\n",
-			ch->index, ch->irq);
-		return;
-	}
+	enable_irq(ch->irq);
+	return 0;
 }
 
 static int sh_tmu_register(struct sh_tmu_channel *ch, const char *name,
@@ -425,7 +433,7 @@ static int sh_tmu_register(struct sh_tmu_channel *ch, const char *name,
 {
 	if (clockevent) {
 		ch->tmu->has_clockevent = true;
-		sh_tmu_register_clockevent(ch, name);
+		return sh_tmu_register_clockevent(ch, name);
 	} else if (clocksource) {
 		ch->tmu->has_clocksource = true;
 		sh_tmu_register_clocksource(ch, name);
@@ -450,15 +458,17 @@ static int sh_tmu_channel_setup(struct sh_tmu_channel *ch, unsigned int index,
 	else
 		ch->base = tmu->mapbase + 8 + ch->index * 12;
 
-	ch->irq = platform_get_irq(tmu->pdev, index);
-	if (ch->irq < 0)
-		return ch->irq;
-
-	ch->cs_enabled = false;
-	ch->enable_count = 0;
+	if (clockevent) {
+		if (tmu->pdev)
+			ch->irq = platform_get_irq(tmu->pdev, index);
+		else
+			ch->irq = of_irq_get(tmu->np, index);
+		if (ch->irq <= 0)
+			return ch->irq ?: -ENXIO;
+	}
 
-	return sh_tmu_register(ch, dev_name(&tmu->pdev->dev),
-			       clockevent, clocksource);
+	return sh_tmu_register(ch, tmu->pdev ? dev_name(&tmu->pdev->dev) :
+			       of_node_full_name(tmu->np), clockevent, clocksource);
 }
 
 static int sh_tmu_map_memory(struct sh_tmu_device *tmu)
@@ -480,7 +490,7 @@ static int sh_tmu_map_memory(struct sh_tmu_device *tmu)
 
 static int sh_tmu_parse_dt(struct sh_tmu_device *tmu)
 {
-	struct device_node *np = tmu->pdev->dev.of_node;
+	struct device_node *np = tmu->np;
 
 	tmu->model = SH_TMU;
 	tmu->num_channels = 3;
@@ -488,8 +498,7 @@ static int sh_tmu_parse_dt(struct sh_tmu_device *tmu)
 	of_property_read_u32(np, "#renesas,channels", &tmu->num_channels);
 
 	if (tmu->num_channels != 2 && tmu->num_channels != 3) {
-		dev_err(&tmu->pdev->dev, "invalid number of channels %u\n",
-			tmu->num_channels);
+		pr_err("%pOF: invalid number of channels %u\n", np, tmu->num_channels);
 		return -EINVAL;
 	}
 
@@ -506,6 +515,7 @@ static int sh_tmu_setup(struct sh_tmu_device *tmu, struct platform_device *pdev)
 	raw_spin_lock_init(&tmu->lock);
 
 	if (IS_ENABLED(CONFIG_OF) && pdev->dev.of_node) {
+		tmu->np = pdev->dev.of_node;
 		ret = sh_tmu_parse_dt(tmu);
 		if (ret < 0)
 			return ret;
@@ -542,7 +552,7 @@ static int sh_tmu_setup(struct sh_tmu_device *tmu, struct platform_device *pdev)
 	ret = sh_tmu_map_memory(tmu);
 	if (ret < 0) {
 		dev_err(&tmu->pdev->dev, "failed to remap I/O memory\n");
-		goto err_clk_unprepare;
+		goto err_clk_disable;
 	}
 
 	/* Allocate and setup the channels. */
@@ -570,6 +580,8 @@ static int sh_tmu_setup(struct sh_tmu_device *tmu, struct platform_device *pdev)
 err_unmap:
 	kfree(tmu->channels);
 	iounmap(tmu->mapbase);
+err_clk_disable:
+	clk_disable(tmu->clk);
 err_clk_unprepare:
 	clk_unprepare(tmu->clk);
 err_clk_put:
@@ -577,6 +589,70 @@ static int sh_tmu_setup(struct sh_tmu_device *tmu, struct platform_device *pdev)
 	return ret;
 }
 
+static struct sh_tmu_device *early_tmu __ro_after_init;
+
+#ifdef CONFIG_ARCH_R8A7778
+/* On R-Car M1A the TMU provides the only clock event. */
+static int __init sh_tmu_early_init(struct device_node *np)
+{
+	struct timer_of to = {
+		.flags = TIMER_OF_BASE | TIMER_OF_CLOCK,
+		.of_clk.name = "fck",
+	};
+	struct sh_tmu_device *tmu;
+	int ret;
+
+	if (early_tmu)
+		return -EBUSY;
+
+	tmu = kzalloc_obj(*tmu);
+	if (!tmu)
+		return -ENOMEM;
+
+	tmu->np = np;
+	ret = sh_tmu_parse_dt(tmu);
+	if (ret)
+		goto err_free;
+
+	tmu->channels = kzalloc_objs(*tmu->channels, tmu->num_channels);
+	if (!tmu->channels) {
+		ret = -ENOMEM;
+		goto err_free;
+	}
+
+	ret = timer_of_init(np, &to);
+	if (ret)
+		goto err_free;
+
+	raw_spin_lock_init(&tmu->lock);
+	tmu->mapbase = timer_of_base(&to);
+	tmu->clk = to.of_clk.clk;
+	tmu->rate = timer_of_rate(&to) / 4;
+
+	if (!tmu->rate) {
+		ret = -EINVAL;
+		goto err_cleanup;
+	}
+
+	ret = sh_tmu_channel_setup(&tmu->channels[0], 0, true, false, tmu);
+	if (ret)
+		goto err_cleanup;
+
+	of_node_get(np);
+	early_tmu = tmu;
+	return 0;
+
+err_cleanup:
+	timer_of_cleanup(&to);
+err_free:
+	kfree(tmu->channels);
+	kfree(tmu);
+	return ret;
+}
+
+TIMER_OF_DECLARE(sh_tmu, "renesas,tmu-r8a7778", sh_tmu_early_init);
+#endif
+
 static int sh_tmu_probe(struct platform_device *pdev)
 {
 	struct sh_tmu_device *tmu = platform_get_drvdata(pdev);
@@ -587,6 +663,17 @@ static int sh_tmu_probe(struct platform_device *pdev)
 		pm_runtime_enable(&pdev->dev);
 	}
 
+	/* Keep channel 0 running while attaching the TMU to its PM domain. */
+	if (early_tmu && early_tmu->np == pdev->dev.of_node) {
+		tmu = early_tmu;
+		platform_set_drvdata(pdev, tmu);
+		scoped_guard(irqsave) {
+			tmu->pdev = pdev;
+			dev_pm_syscore_device(&pdev->dev, tmu->channels[0].enable_count);
+		}
+		sh_tmu_channel_setup(&tmu->channels[1], 1, false, true, tmu);
+	}
+
 	if (tmu) {
 		dev_info(&pdev->dev, "kept as earlytimer\n");
 		goto out;

-- 
2.56.1

