Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095216;
	b=tY5HxWXCfIdsZiWotrc/ykpshwKnN1UJZYgCcHFHGkQ1A4EDk6D5lOooyiawQuuNf/eO
	 xajUDP5bAqGdLLBsxE/Ug3mFWvbhh3hC6Cxx7v6PIS1yrzSNfYTLUFy83MW5j4zwOa7s1
	 yAzSXGcXs6yFKYRRyabuTih6UyDZVLSc41bH55KIEhSdZRVy//chbVvsaHeWjPR/wXFdD
	 t7eD7uARHc6/3e4T97kDzgEF1AzMerW4qcF2xydwv9F09h4cQohJPgRyBBFh6ejX25FQK
	 ogzkoXgycHTPVK9BODncnosg5RCtwRiPw8wv8ro7Z9q1n3OZpdsAbRrOdPlyvN4K4xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095216;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=9e/n2+RteETF+l86TGgCG4b8ewoG3NqP/EJDV55uAdE=;
	b=PTjaWM5/fw7FysALj/tls5/jVs3LYtYIWUrseCk6hgyASDCjq8gS0u7jgwdzfLY9yodA
	 JPJVcNyaWwUAZTMQecTTWdQyMsG4Rv+jd/lyXxOw/Crt4z98S8ISzcm0ku2rSlh12eVwN
	 EdQJsS02IqcycZvv2s/35DOt6+X8DclYigBBnt4RUIkrjtZDRf4mn4xJOsXgxv+lKOXCz
	 OULRltbPZaskR2eVKe/HteN6a/t1BiGQT1UGffVRCmRZHYwgP7cHFjmXdh83amwU6KusI
	 hSer9MX5kNQflo1re4WjSN/jKfjgwPiUJdEidB/kVTmQTBT62sBusev68u76xYwqpsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9A+Ax4K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5EF606A6A3;
	Thu, 24 Dec 2026 06:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9A+Ax4K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E0941F00AF6;
	Thu, 24 Dec 2026 06:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095215;
	bh=9e/n2+RteETF+l86TGgCG4b8ewoG3NqP/EJDV55uAdE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=e9A+Ax4KC2WG6+i6XIyjD3QZTJquP3MqXN9BRns7kYrABzlcYRC4IvSXr0y0cQ/kD
	 BNbFsyxmFvP4O332GP1m4HEydHaRnefFntiyd77MGH8kwpNJqfILvw3lIKHwdXXt4g
	 Wu3KQC1HhsOF6aS6nOLYHgAyZ64J7gdMdcTauHG/oRvs0cfh79AbvqqXe8an1xu/XF
	 pJXMTmTqtTThiJ6VMI/Mjk+0ezi1IOQ38I2u/phJWo4xmTUmPcofGdYZmuo5tLGMwS
	 aueoFWT8VJ1U3EvpqCd1aKNoACNBACwJ6OaZ6ErCTAc5jF0i6g0n4QBAE8+Ioy552G
	 Sju7ozOsBXxPw==
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 24 Dec 2026 07:53:16 +0100
Subject: [PATCH v2 3/3] clocksource/drivers/em_sti: Start the system timer
 early on EMMA Mobile EV2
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
Message-Id: <20261224-arm-lazy-preempt-v2-3-7bb3620396e0@kernel.org>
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

On KZM9D the STI is the only source of timer interrupts. The platform
driver registers at subsys_initcall() time, after the RCU Tasks wait
API self-test. With PROVE_LOCKING and the new ARM preemption default,
the test can sleep waiting for a tick and prevent the driver from
ever registering.

The EMMA Mobile SMU clock driver already selects the 32 kHz input
and releases the STI from reset during early clock initialization.
Use timer_probe() to set up the STI clocksource and clock event at
that point. The STI has no power domain to attach to later, so
replace the platform driver with a single timer-of initialization
path. Keep the IRQ masked until the clock event is ready.

EMMA Mobile EV2 is the only in-tree user of the STI driver and
already requires CONFIG_OF. The new dependency therefore excludes
no in-tree boards.

Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/clocksource/Kconfig  |   3 +-
 drivers/clocksource/em_sti.c | 140 +++++++++++++++----------------------------
 2 files changed, 51 insertions(+), 92 deletions(-)

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index da83483296d5..def6ea72a87b 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -579,8 +579,9 @@ config SH_TIMER_TMU
 
 config EM_TIMER_STI
 	bool "Renesas STI timer driver" if COMPILE_TEST
-	depends on HAS_IOMEM
+	depends on HAS_IOMEM && OF
 	default SYS_SUPPORTS_EM_STI
+	select TIMER_OF
 	help
 	  This enables build of a clocksource and clockevent driver for
 	  the 48-bit System Timer (STI) hardware available on a SoCs
diff --git a/drivers/clocksource/em_sti.c b/drivers/clocksource/em_sti.c
index 5cf19d9287dd..b9129a1a9561 100644
--- a/drivers/clocksource/em_sti.c
+++ b/drivers/clocksource/em_sti.c
@@ -6,30 +6,25 @@
  */
 
 #include <linux/init.h>
-#include <linux/platform_device.h>
+#include <linux/of.h>
 #include <linux/spinlock.h>
 #include <linux/interrupt.h>
-#include <linux/ioport.h>
 #include <linux/io.h>
 #include <linux/clk.h>
-#include <linux/irq.h>
 #include <linux/err.h>
-#include <linux/delay.h>
 #include <linux/clocksource.h>
 #include <linux/clockchips.h>
 #include <linux/slab.h>
 #include <linux/module.h>
 
+#include "timer-of.h"
+
 enum { USER_CLOCKSOURCE, USER_CLOCKEVENT, USER_NR };
 
 struct em_sti_priv {
-	void __iomem *base;
-	struct clk *clk;
-	struct platform_device *pdev;
+	struct timer_of to;
 	unsigned int active[USER_NR];
-	unsigned long rate;
 	raw_spinlock_t lock;
-	struct clock_event_device ced;
 	struct clocksource cs;
 };
 
@@ -52,13 +47,13 @@ struct em_sti_priv {
 
 static inline unsigned long em_sti_read(struct em_sti_priv *p, int offs)
 {
-	return ioread32(p->base + offs);
+	return ioread32(timer_of_base(&p->to) + offs);
 }
 
 static inline void em_sti_write(struct em_sti_priv *p, int offs,
 				unsigned long value)
 {
-	iowrite32(value, p->base + offs);
+	iowrite32(value, timer_of_base(&p->to) + offs);
 }
 
 static int em_sti_enable(struct em_sti_priv *p)
@@ -66,9 +61,9 @@ static int em_sti_enable(struct em_sti_priv *p)
 	int ret;
 
 	/* enable clock */
-	ret = clk_enable(p->clk);
+	ret = clk_enable(p->to.of_clk.clk);
 	if (ret) {
-		dev_err(&p->pdev->dev, "cannot enable clock\n");
+		pr_err("%pOF: cannot enable clock\n", p->to.np);
 		return ret;
 	}
 
@@ -92,7 +87,7 @@ static void em_sti_disable(struct em_sti_priv *p)
 	em_sti_write(p, STI_INTENCLR, 3);
 
 	/* stop clock */
-	clk_disable(p->clk);
+	clk_disable(p->to.of_clk.clk);
 }
 
 static u64 em_sti_count(struct em_sti_priv *p)
@@ -139,9 +134,9 @@ static u64 em_sti_set_next(struct em_sti_priv *p, u64 next)
 
 static irqreturn_t em_sti_interrupt(int irq, void *dev_id)
 {
-	struct em_sti_priv *p = dev_id;
+	struct clock_event_device *ced = dev_id;
 
-	p->ced.event_handler(&p->ced);
+	ced->event_handler(ced);
 	return IRQ_HANDLED;
 }
 
@@ -205,11 +200,11 @@ static void em_sti_clocksource_resume(struct clocksource *cs)
 	em_sti_clocksource_enable(cs);
 }
 
-static int em_sti_register_clocksource(struct em_sti_priv *p)
+static int __init em_sti_register_clocksource(struct em_sti_priv *p)
 {
 	struct clocksource *cs = &p->cs;
 
-	cs->name = dev_name(&p->pdev->dev);
+	cs->name = p->to.clkevt.name;
 	cs->rating = 200;
 	cs->read = em_sti_clocksource_read;
 	cs->enable = em_sti_clocksource_enable;
@@ -219,15 +214,12 @@ static int em_sti_register_clocksource(struct em_sti_priv *p)
 	cs->mask = CLOCKSOURCE_MASK(48);
 	cs->flags = CLOCK_SOURCE_IS_CONTINUOUS;
 
-	dev_info(&p->pdev->dev, "used as clock source\n");
-
-	clocksource_register_hz(cs, p->rate);
-	return 0;
+	return clocksource_register_hz(cs, timer_of_rate(&p->to));
 }
 
 static struct em_sti_priv *ced_to_em_sti(struct clock_event_device *ced)
 {
-	return container_of(ced, struct em_sti_priv, ced);
+	return container_of(to_timer_of(ced), struct em_sti_priv, to);
 }
 
 static int em_sti_clock_event_shutdown(struct clock_event_device *ced)
@@ -241,9 +233,7 @@ static int em_sti_clock_event_set_oneshot(struct clock_event_device *ced)
 {
 	struct em_sti_priv *p = ced_to_em_sti(ced);
 
-	dev_info(&p->pdev->dev, "used for oneshot clock events\n");
-	em_sti_start(p, USER_CLOCKEVENT);
-	return 0;
+	return em_sti_start(p, USER_CLOCKEVENT);
 }
 
 static int em_sti_clock_event_next(unsigned long delta,
@@ -259,11 +249,10 @@ static int em_sti_clock_event_next(unsigned long delta,
 	return !safe;
 }
 
-static void em_sti_register_clockevent(struct em_sti_priv *p)
+static void __init em_sti_register_clockevent(struct em_sti_priv *p)
 {
-	struct clock_event_device *ced = &p->ced;
+	struct clock_event_device *ced = &p->to.clkevt;
 
-	ced->name = dev_name(&p->pdev->dev);
 	ced->features = CLOCK_EVT_FEAT_ONESHOT;
 	ced->rating = 200;
 	ced->cpumask = cpu_possible_mask;
@@ -271,82 +260,51 @@ static void em_sti_register_clockevent(struct em_sti_priv *p)
 	ced->set_state_shutdown = em_sti_clock_event_shutdown;
 	ced->set_state_oneshot = em_sti_clock_event_set_oneshot;
 
-	dev_info(&p->pdev->dev, "used for clock events\n");
-
-	clockevents_config_and_register(ced, p->rate, 2, 0xffffffff);
+	clockevents_config_and_register(ced, timer_of_rate(&p->to), 2, 0xffffffff);
 }
 
-static int em_sti_probe(struct platform_device *pdev)
+static int __init em_sti_init(struct device_node *np)
 {
 	struct em_sti_priv *p;
-	int irq, ret;
+	struct timer_of *to;
+	int ret;
 
-	p = devm_kzalloc_obj(&pdev->dev, *p);
-	if (p == NULL)
+	p = kzalloc_obj(*p);
+	if (!p)
 		return -ENOMEM;
 
-	p->pdev = pdev;
-	platform_set_drvdata(pdev, p);
-
-	irq = platform_get_irq(pdev, 0);
-	if (irq < 0)
-		return irq;
-
-	/* map memory, let base point to the STI instance */
-	p->base = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(p->base))
-		return PTR_ERR(p->base);
-
-	ret = devm_request_irq(&pdev->dev, irq, em_sti_interrupt,
-			       IRQF_TIMER | IRQF_IRQPOLL | IRQF_NOBALANCING,
-			       dev_name(&pdev->dev), p);
+	raw_spin_lock_init(&p->lock);
+	to = &p->to;
+	to->flags = TIMER_OF_BASE | TIMER_OF_CLOCK | TIMER_OF_IRQ;
+	to->of_clk.name = "sclk";
+	to->of_irq.handler = em_sti_interrupt;
+	to->of_irq.flags = IRQF_TIMER | IRQF_IRQPOLL | IRQF_NOBALANCING |
+			   IRQF_NO_AUTOEN;
+
+	ret = timer_of_init(np, to);
 	if (ret)
-		return ret;
+		goto err_free;
 
-	/* get hold of clock */
-	p->clk = devm_clk_get(&pdev->dev, "sclk");
-	if (IS_ERR(p->clk)) {
-		dev_err(&pdev->dev, "cannot get clock\n");
-		return PTR_ERR(p->clk);
-	}
-
-	ret = clk_prepare(p->clk);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "cannot prepare clock\n");
-		return ret;
-	}
-
-	ret = clk_enable(p->clk);
-	if (ret < 0) {
-		dev_err(&p->pdev->dev, "cannot enable clock\n");
-		clk_unprepare(p->clk);
-		return ret;
-	}
-	p->rate = clk_get_rate(p->clk);
-	clk_disable(p->clk);
+	ret = em_sti_register_clocksource(p);
+	if (ret)
+		goto err_cleanup;
 
-	raw_spin_lock_init(&p->lock);
 	em_sti_register_clockevent(p);
-	em_sti_register_clocksource(p);
+	enable_irq(timer_of_irq(to));
+
+	/* The clocksource and clock event now gate the prepared clock. */
+	clk_disable(to->of_clk.clk);
+	of_node_set_flag(np, OF_POPULATED);
 	return 0;
-}
 
-static const struct of_device_id em_sti_dt_ids[] = {
-	{ .compatible = "renesas,em-sti", },
-	{},
-};
-MODULE_DEVICE_TABLE(of, em_sti_dt_ids);
-
-static struct platform_driver em_sti_device_driver = {
-	.probe		= em_sti_probe,
-	.driver		= {
-		.name	= "em_sti",
-		.of_match_table = em_sti_dt_ids,
-		.suppress_bind_attrs = true,
-	}
-};
+err_cleanup:
+	timer_of_cleanup(to);
+err_free:
+	kfree(p);
+	return ret;
+}
 
-subsys_platform_driver(em_sti_device_driver);
+TIMER_OF_DECLARE(em_sti, "renesas,em-sti", em_sti_init);
 
 MODULE_AUTHOR("Magnus Damm");
 MODULE_DESCRIPTION("Renesas Emma Mobile STI Timer Driver");

-- 
2.56.1

