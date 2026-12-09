Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796873;
	b=y1GXcDXMX9CAZ9uH34lGUDki920s0OH7fRpE57tpSk8uNymR++ui6SdL6aWr2Ku7aCue
	 AGJv6Po+rFuJA0hARA1chw7Gsj9/MI9i0HGE0kvFD6E3BXyi7qsl6ednfroiVEJm1wXjM
	 nySVDLbLet84NBh9U5A+4bKPHCsSBxMtSeEqZH7wSA7vDcDZ6hIYFGmv0DK/k+9i5AXxG
	 AvrceUUDRMXeWzM0m7fM/zZWP6lFYKEnT777St3+7A9C9OB6/rydloBGWrHvgqpnsXr6N
	 CX4LLwnR+OIzU6RCip69YSbbG9mEUMoc4fdFWswDqGOQkmZcdvc0YuquFc/eULEu3Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796873;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=8+R5xYI4+QOjQL+pcVHgRnSA9IY723ZyehOgn4A3M68=;
	b=WCZs4BgLmfGG2prVOTrrNoRKl2WP9OXnPTA+dM6e3MVOvEZuagDVPuLBWf/f7PtJXHkq
	 c9EGY5I1RxWmsJGoS9hZuQXDYwoPQHVBWxkJEuc8LEAJeJVxjG9xAjVzHdzrR0O7wJL+2
	 0aym/hZuXwgTDbVpq8C+7SR2CNvCDZpBF56KAUL21gap005Nz9efS0iz4pCdIooXFB6HJ
	 vESGmxaz8QD+T87e+FWrhn+Cy7oLrBFYx0gaZlvMtG+EI67ww0e8grlFm5qc2xDQY+XZ3
	 VmywoF9xce0yn+wXm8ZkZD+yfTklm1mPM3Qx7JO/3esV0ubfLdd8zrL/E4ewp8Krviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=yjPCvyPG;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04997606A680;
	Wed,  9 Dec 2026 06:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04997606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=yjPCvyPG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796790;
	bh=8+R5xYI4+QOjQL+pcVHgRnSA9IY723ZyehOgn4A3M68=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=yjPCvyPGcEcLFJUsRro01s2/kNTJ2Tm2e+sD49QQ8hRhD5I7RATpJ1rw6+JUYlf5s
	 BhH4D/UYMry4iAiSv58RhVdoy4bc3DsMIujmM/C0NW6BNFffABoKNL5jwMeEWObJwz
	 ojEZX/KLT4WE5Ny8nQl4q1Fv0FdEQg1ako8I7tUg=
X-QQ-mid: esmtpgz15t1796796779t588de352
X-QQ-Originating-IP: IWAuxZAbPQq2xFYcrw2pZx8A4zahIfDSQK4ZiIugbYc=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:12:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10227829994036710892
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Date: Wed, 09 Dec 2026 06:12:46 +0000
Subject: [PATCH v6 2/5] clocksource/drivers/spacemit: Add K1 timer support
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
Message-Id: <20261209-spacemit-soc-timer-v6-2-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=13147;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=aM2Fy+WvycUwSjXAlefEnhkBGOhkQ/w5i/Ds8fyoVP8=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH2Oj39vt91SYI666OekR0826jcmK57ub1omuMzy38
 fuyvLtXOkpZGMS4GGTFFFm6H/BsK/CJsi0QKPSFmcPKBDKEgYtTACby7iXDP8tqSy27mldPQ9n3
 B1/b6PIxX7FQbdpXr63VX8UlFGqjFRkZZpcH3d6rz67163hl9oeGQ0YLpJd/3B988K+Q24To2h1
 RvAA=
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NxXOwrf201y0OBiXT8b+6Ws/Zw1JW7ZMzfxZSRqhER+qP8AO87szR431
	3BF8W51ceD54L18x4equsF2p996SorJP/cFta+gKXlciKLAvUcVcwZ8+rsdF0MZfWTAYWo6
	Qnsr/P7mJFZ7aktt4serl2A5AIuxAU2jsEw2EgVHWMnWkWRQayz9rPIi/DLoBtzW7SGwLWo
	KelFr/XiOYdBcL8Ymf2gqepj8GRh7upRaX+pePCDa96Wq+migc08qs9Pbrq+rG95TzWWYk5
	m55/lt6+/NFDRBdrVyLEsUSw6guNZk5ADySBfsQIjCTcQx044x7AMYfv5u4fM4qv1XzHFbl
	3ie/cdaSXRZh7nQuxH1GM2mOymmO4gUT0ekMvSCXgLw1m5vnIGvTIcX+j6bLVaMCwanXWB9
	/WW3ljZrRL7aui8Hf5cdHT09xKKrG5KRsrJx2Jff8V9z4sk+uD4tAZ0Bf/B7a9lCp/skHDP
	B1GgVgE9rySQGKiTR9vv34KTLc+3emKAfXuwGeISgyFG8j46/zqQEPqXVzXfcZ8ewZk+SqY
	y+AatdEZfUl4/fXyhxCE8GqTMp8VjSw8Cv1OSqiX6BDLAAe7VhaRBndL6wHk7pc/R9e2TjC
	L6f1vFC5krXEveg2AXynuF5wB7y+GxD+c6y4QsK7aTr9n4od5fKWFHjh83dc28lpPfVpkDP
	DmYA3E9E/07HRUaIvk89pCFeys72Gwg3csLbclM6joHkYd5LRkldwuFesTgjNXHPAjMbavL
	3IDvLa3Mrz0eTatTrcg69sIwMw4Wa+MG1v67QLu7T22wRmnM2K7NsduWQ2rZaJknGcZmo+B
	oxh221ucUZYgVWAaFT2gNN2jNYD5Bmt9uhohCW3X1om3SOb08orAbYI7uGsbAxoG41xGV4p
	MiMiIND1tieE+JnBa7s4lfTxDeohFxLthaNT+R3rbffZ+RKFQ4xnlCHDXCty0ZINiIjwfE2
	4JW3Nu5GxGFKGp/XK38wdRzHkWBerSaCoROYQARUk8p0mv9nHnAZps5lJgrb7Jw9e140cEt
	RHUHNvKyiay+Eb90wfHTnQZgpf5SJn28NdhuEdFQblqoq7QyjPvjKsYiM+vOqIdcJlRK+qR
	EdE6glSzFVtgZyB/WMsdV2lcQ6zYcUxL/NnZIVhvJAr
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

SpacemiT K1 and K3 have APB timers that can provide a shared clockevent
alongside the per-CPU RISC-V timer. Use the counter selected by
spacemit,counter and its first match comparator as a oneshot device
available to the tick broadcast framework.

Counter enable changes cross clock domains. Wait for the synchronized
counter value to stop changing before reprogramming the match register,
and check interrupt acknowledgment through the status register rather
than reading the write-only clear register. Bound all synchronization
waits and propagate programming failures to the clockevent core.

Obtain the counter rate from the functional clock and protect it against
rate changes. Keep the clocks enabled for the clockevent lifetime and
restore counter configuration through the tick resume callback without
sleeping clock operations. Use a platform driver so clock and reset
providers can probe before the timer is registered.

Tested-by: Frédéric Mahé <frederic.mahe@cirad.fr> # BPI-F3
Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
Reviewed-by: Anand Moon <linux.amoon@gmail.com>
Tested-by: Anand Moon <linux.amoon@gmail.com>
Signed-off-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>
---
 drivers/clocksource/Kconfig          |  11 ++
 drivers/clocksource/Makefile         |   1 +
 drivers/clocksource/timer-spacemit.c | 341 +++++++++++++++++++++++++++++++++++
 3 files changed, 353 insertions(+)

diff --git a/drivers/clocksource/Kconfig b/drivers/clocksource/Kconfig
index da83483296d5..e14bb40f9a31 100644
--- a/drivers/clocksource/Kconfig
+++ b/drivers/clocksource/Kconfig
@@ -163,6 +163,17 @@ config RZN1_TIMER
 	    - 2 32-bit timers
 	  Two timers blocks are available in RZ/N1 SoCs.
 
+config SPACEMIT_TIMER
+	bool "SpacemiT K1/K3 timer"
+	depends on ARCH_SPACEMIT || COMPILE_TEST
+	depends on OF && COMMON_CLK && HAS_IOMEM
+	default y if ARCH_SPACEMIT
+	help
+	  Enable the SoC timer clockevent device on SpacemiT K1 and K3.
+	  It provides a shared oneshot timer for tick broadcast, alongside
+	  the per-CPU RISC-V timer. The RISC-V clocksource continues to
+	  provide timekeeping.
+
 config SUN4I_TIMER
 	bool "Sun4i timer driver" if COMPILE_TEST
 	depends on HAS_IOMEM
diff --git a/drivers/clocksource/Makefile b/drivers/clocksource/Makefile
index 464ec6690ab6..dadf9bc77dee 100644
--- a/drivers/clocksource/Makefile
+++ b/drivers/clocksource/Makefile
@@ -33,6 +33,7 @@ obj-$(CONFIG_BCM2835_TIMER)	+= bcm2835_timer.o
 obj-$(CONFIG_CLPS711X_TIMER)	+= clps711x-timer.o
 obj-$(CONFIG_MXS_TIMER)		+= mxs_timer.o
 obj-$(CONFIG_CLKSRC_PXA)	+= timer-pxa.o
+obj-$(CONFIG_SPACEMIT_TIMER)	+= timer-spacemit.o
 obj-$(CONFIG_SUN4I_TIMER)	+= timer-sun4i.o
 obj-$(CONFIG_SUN5I_HSTIMER)	+= timer-sun5i.o
 obj-$(CONFIG_MESON6_TIMER)	+= timer-meson6.o
diff --git a/drivers/clocksource/timer-spacemit.c b/drivers/clocksource/timer-spacemit.c
new file mode 100644
index 000000000000..1bddd2f3b664
--- /dev/null
+++ b/drivers/clocksource/timer-spacemit.c
@@ -0,0 +1,341 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SpacemiT K1/K3 timer clockevent driver
+ *
+ * Copyright (C) 2026 SpacemiT
+ */
+
+#include <linux/bitops.h>
+#include <linux/clk.h>
+#include <linux/clockchips.h>
+#include <linux/delay.h>
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/limits.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+
+/*
+ * Use the counter selected by spacemit,counter and its first match
+ * comparator.
+ */
+#define TMR_CER			0x00
+#define TMR_CMR			0x04
+#define TMR_CCR			0x0c
+#define TMR_MATCH(n)		(0x10 + ((n) << 4))
+#define TMR_PRELOAD(n)		(0x40 + ((n) << 2))
+#define TMR_PRELOAD_CTRL(n)	(0x50 + ((n) << 2))
+#define TMR_IER(n)		(0x60 + ((n) << 2))
+#define TMR_ICR(n)		(0x70 + ((n) << 2))
+#define TMR_SR(n)		(0x80 + ((n) << 2))
+#define TMR_COUNT(n)		(0x90 + ((n) << 2))
+
+#define TMR_COUNTER(n)		BIT(n)
+#define TMR_MATCH0		BIT(0)
+#define TMR_MATCH_MASK		GENMASK(2, 0)
+/* Leave room for match and enable synchronization. */
+#define TMR_MIN_DELTA		16
+/* COUNT reaches the APB domain up to three counter clocks late. */
+#define TMR_SYNC_CYCLES		3
+/* The slowest counter clock is the 32.768 kHz clock. */
+#define TMR_MIN_RATE		32768
+
+struct spacemit_timer {
+	void __iomem *base;
+	unsigned int cid;
+	struct device *dev;
+	struct clock_event_device clkevt;
+	raw_spinlock_t lock;
+	unsigned int sync_us;
+};
+
+/* The counter clock select field is two bits wide; counter 2 is at bit 5. */
+static inline u32 spacemit_ccr_cs(unsigned int cid)
+{
+	return GENMASK(1, 0) << (cid == 2 ? 5 : cid * 2);
+}
+
+static struct spacemit_timer *to_spacemit_timer(struct clock_event_device *evt)
+{
+	return container_of(evt, struct spacemit_timer, clkevt);
+}
+
+static int spacemit_timer_write(struct spacemit_timer *timer, u32 reg, u32 val,
+				u32 mask)
+{
+	u32 tmp;
+
+	writel(val, timer->base + reg);
+	return readl_poll_timeout_atomic(timer->base + reg, tmp,
+					(tmp & mask) == (val & mask), 1,
+					10 * timer->sync_us);
+}
+
+static int spacemit_timer_stop(struct spacemit_timer *timer)
+{
+	u32 val, prev;
+	int ret, i;
+
+	val = readl(timer->base + TMR_CER) & ~TMR_COUNTER(timer->cid);
+	ret = spacemit_timer_write(timer, TMR_CER, val,
+				   TMR_COUNTER(timer->cid));
+	if (ret)
+		return ret;
+
+	/*
+	 * CER crosses into the counter clock domain. Its readback alone does
+	 * not show that counting has stopped. COUNT is synchronized back to
+	 * APB with a latency of TMR_SYNC_CYCLES. Wait for a stable count
+	 * before changing the match or preload registers.
+	 */
+	prev = readl(timer->base + TMR_COUNT(timer->cid));
+	for (i = 0; i < 10; i++) {
+		udelay(timer->sync_us);
+		val = readl(timer->base + TMR_COUNT(timer->cid));
+		if (val == prev)
+			return 0;
+		prev = val;
+	}
+
+	return -ETIMEDOUT;
+}
+
+static int spacemit_timer_clear(struct spacemit_timer *timer)
+{
+	u32 val;
+
+	/* ICR is write-only; completion is observed through SR. */
+	writel(TMR_MATCH_MASK, timer->base + TMR_ICR(timer->cid));
+	return readl_poll_timeout_atomic(timer->base + TMR_SR(timer->cid), val,
+					 !(val & TMR_MATCH_MASK), 1,
+					 10 * timer->sync_us);
+}
+
+static int spacemit_timer_quiesce(struct spacemit_timer *timer)
+{
+	int ret, err;
+
+	ret = spacemit_timer_write(timer, TMR_IER(timer->cid), 0,
+				   TMR_MATCH_MASK);
+	/* Still try to stop and acknowledge the timer after a failed write. */
+	err = spacemit_timer_stop(timer);
+	if (!ret)
+		ret = err;
+	err = spacemit_timer_clear(timer);
+
+	return ret ?: err;
+}
+
+static int spacemit_timer_shutdown(struct clock_event_device *evt)
+{
+	struct spacemit_timer *timer = to_spacemit_timer(evt);
+	unsigned long flags;
+	int ret;
+
+	raw_spin_lock_irqsave(&timer->lock, flags);
+	ret = spacemit_timer_quiesce(timer);
+	raw_spin_unlock_irqrestore(&timer->lock, flags);
+
+	return ret;
+}
+
+static int spacemit_timer_next_event(unsigned long delta,
+				     struct clock_event_device *evt)
+{
+	struct spacemit_timer *timer = to_spacemit_timer(evt);
+	unsigned long flags;
+	u32 val;
+	int ret;
+
+	raw_spin_lock_irqsave(&timer->lock, flags);
+
+	ret = spacemit_timer_quiesce(timer);
+	if (ret)
+		goto out;
+
+	ret = spacemit_timer_write(timer, TMR_MATCH(timer->cid), delta - 1,
+				   U32_MAX);
+	if (ret)
+		goto out;
+
+	ret = spacemit_timer_write(timer, TMR_IER(timer->cid), TMR_MATCH0,
+				   TMR_MATCH_MASK);
+	if (ret)
+		goto out;
+
+	/* Enabling the counter reloads the zero preload value. */
+	val = readl(timer->base + TMR_CER) | TMR_COUNTER(timer->cid);
+	ret = spacemit_timer_write(timer, TMR_CER, val,
+				   TMR_COUNTER(timer->cid));
+out:
+	if (ret) {
+		/* Leave a failed programming attempt with interrupts masked. */
+		writel(0, timer->base + TMR_IER(timer->cid));
+		val = readl(timer->base + TMR_CER) & ~TMR_COUNTER(timer->cid);
+		writel(val, timer->base + TMR_CER);
+	}
+	raw_spin_unlock_irqrestore(&timer->lock, flags);
+
+	return ret;
+}
+
+static irqreturn_t spacemit_timer_interrupt(int irq, void *data)
+{
+	struct spacemit_timer *timer = data;
+	unsigned long flags;
+	int ret;
+
+	raw_spin_lock_irqsave(&timer->lock, flags);
+	if (!(readl(timer->base + TMR_SR(timer->cid)) & TMR_MATCH0)) {
+		raw_spin_unlock_irqrestore(&timer->lock, flags);
+		return IRQ_NONE;
+	}
+
+	ret = spacemit_timer_quiesce(timer);
+	raw_spin_unlock_irqrestore(&timer->lock, flags);
+	if (ret)
+		dev_err_ratelimited(timer->dev, "Failed to acknowledge timer: %d\n", ret);
+
+	timer->clkevt.event_handler(&timer->clkevt);
+	return IRQ_HANDLED;
+}
+
+static int spacemit_timer_resume(struct clock_event_device *evt)
+{
+	struct spacemit_timer *timer = to_spacemit_timer(evt);
+	unsigned long flags;
+	u32 val;
+	int ret;
+
+	raw_spin_lock_irqsave(&timer->lock, flags);
+	ret = spacemit_timer_quiesce(timer);
+	if (ret)
+		goto out;
+
+	/* Select the functional clock and disable automatic match reload. */
+	val = readl(timer->base + TMR_CCR) & ~spacemit_ccr_cs(timer->cid);
+	ret = spacemit_timer_write(timer, TMR_CCR, val,
+				   spacemit_ccr_cs(timer->cid));
+	if (ret)
+		goto out;
+
+	val = readl(timer->base + TMR_CMR) | TMR_COUNTER(timer->cid);
+	ret = spacemit_timer_write(timer, TMR_CMR, val,
+				   TMR_COUNTER(timer->cid));
+	if (ret)
+		goto out;
+
+	ret = spacemit_timer_write(timer, TMR_PRELOAD_CTRL(timer->cid), 0,
+				   GENMASK(2, 0));
+	if (ret)
+		goto out;
+
+	ret = spacemit_timer_write(timer, TMR_PRELOAD(timer->cid), 0, U32_MAX);
+out:
+	raw_spin_unlock_irqrestore(&timer->lock, flags);
+	return ret;
+}
+
+static int spacemit_timer_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct reset_control *reset;
+	struct spacemit_timer *timer;
+	struct clk *func, *bus;
+	unsigned long rate;
+	int irq, ret;
+
+	timer = devm_kzalloc(dev, sizeof(*timer), GFP_KERNEL);
+	if (!timer)
+		return -ENOMEM;
+
+	timer->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(timer->base))
+		return PTR_ERR(timer->base);
+
+	ret = of_property_read_u32(dev->of_node, "spacemit,counter",
+				   &timer->cid);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read counter\n");
+	if (timer->cid > 2)
+		return dev_err_probe(dev, -EINVAL, "Invalid counter: %u\n",
+				     timer->cid);
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	/* Keep both clocks enabled for the lifetime of the clockevent. */
+	bus = devm_clk_get_enabled(dev, "bus");
+	if (IS_ERR(bus))
+		return dev_err_probe(dev, PTR_ERR(bus), "Failed to enable bus clock\n");
+
+	func = devm_clk_get_enabled(dev, "func");
+	if (IS_ERR(func))
+		return dev_err_probe(dev, PTR_ERR(func), "Failed to enable functional clock\n");
+
+	ret = devm_clk_rate_exclusive_get(dev, func);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to protect timer rate\n");
+
+	/* The clockevent core takes the rate as a u32. */
+	rate = clk_get_rate(func);
+	if (rate < TMR_MIN_RATE || rate > U32_MAX)
+		return dev_err_probe(dev, -EINVAL, "Invalid timer rate: %lu\n", rate);
+
+	reset = devm_reset_control_get_exclusive(dev, NULL);
+	if (IS_ERR(reset))
+		return dev_err_probe(dev, PTR_ERR(reset), "Failed to get reset\n");
+
+	ret = reset_control_assert(reset);
+	if (ret)
+		return ret;
+	ret = reset_control_deassert(reset);
+	if (ret)
+		return ret;
+
+	timer->dev = dev;
+	timer->sync_us = DIV_ROUND_UP(TMR_SYNC_CYCLES * USEC_PER_SEC, rate);
+	raw_spin_lock_init(&timer->lock);
+	timer->clkevt.name = dev_name(dev);
+	timer->clkevt.rating = 200;
+	timer->clkevt.features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
+	timer->clkevt.cpumask = cpu_possible_mask;
+	timer->clkevt.irq = irq;
+	timer->clkevt.set_next_event = spacemit_timer_next_event;
+	timer->clkevt.set_state_shutdown = spacemit_timer_shutdown;
+	timer->clkevt.set_state_oneshot = spacemit_timer_shutdown;
+	timer->clkevt.tick_resume = spacemit_timer_resume;
+
+	ret = spacemit_timer_resume(&timer->clkevt);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to initialize timer\n");
+
+	ret = devm_request_irq(dev, irq, spacemit_timer_interrupt, IRQF_TIMER,
+			       dev_name(dev), timer);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to request timer interrupt\n");
+
+	clockevents_config_and_register(&timer->clkevt, rate, TMR_MIN_DELTA,
+					U32_MAX - 1);
+	return 0;
+}
+
+static const struct of_device_id spacemit_timer_match[] = {
+	{ .compatible = "spacemit,k1-timer" },
+	{ }
+};
+
+static struct platform_driver spacemit_timer_driver = {
+	.probe = spacemit_timer_probe,
+	.driver = {
+		.name = "spacemit-timer",
+		.of_match_table = spacemit_timer_match,
+		.suppress_bind_attrs = true,
+	},
+};
+builtin_platform_driver(spacemit_timer_driver);

-- 
2.56.0

