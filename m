Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067642;
	b=LjQ+wwnWqKNvNJSinCKI6yCj+pBPNzPhU0l7hq8g6HkixuMQRAHRFJAPleAT8ldtb98u
	 wk1Rt2jw06Qh1jCh53/eZWQly5r4bMnHeRw5UdbGJx4H1UKs82LqU6EYWJytls0C84DFI
	 MfZ6PeJ7LImuGYKPAHr1+CpvGLj6YTtTR9dVh0Bd67DdHWhkpCSjuqydvC8mDVXU4rt0f
	 3VP885r2rIdTrZtz+qy0y2/1UusQC9T5isoYx3NUoQ8rDw9Y0uNxjE0C3DO5uMkSHRc0v
	 cmtt7XMEk/1TEg5fKn8KZqKiSgaEf59zHwCdJviyt4rbBbEkILrpSGKFJ1oV7pq4ckQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067642;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:References:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fXu56pWcDfcy9GffBrGNa3BVKBa45T7lz9zlbrxqRvY=;
	b=vRemLCZMHssrtHcegup7zdkCsEjpcnv3IHB3bahV54VH5u6+k3dlE01HMa2hHS4Nkr+V
	 qusEH8mmDjju2u3K4ZgHCFNb87i2TaFUe8grYqaioQKfrYzYH4BIDs3Zl1xx76CacqT12
	 zgaWmfbkvdTNoasKZ7QM8tFK9/+vNDbTXurQP5uylSc0lfxfLIB2xk4RlJqqEDK9kKTZW
	 ka9cY3Mq7oXGqnTigNDoxaZAy7epmKK7gnb5VIzcl3xOrg4cKeOG+GF6qjltSPt2JudYb
	 wfeioVZXXRx24uB41t3EFLCmpVgnRWcSNY09d9hjfwcLr71BW9ChHBMiyUJbGK5jBPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0JaEnDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DADF9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0JaEnDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C807F1F000DA;
	Wed, 23 Dec 2026 23:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067642;
	bh=fXu56pWcDfcy9GffBrGNa3BVKBa45T7lz9zlbrxqRvY=;
	h=Date:From:To:Cc:Subject:References;
	b=A0JaEnDHcICuMxgqAJPwfOmjshVbnvNjbdxNOaNshJq1WcCOwxtIDNCIjNAOfZG+f
	 V8SBh+P85hLZnEAimE5Hjw/x9tO2/7UIUxP8XNP2G1qCeOc2X1yjVF2vefrD+K+fYk
	 sAO/rLgF6qu2iAoQKQd37bvGCjqpHmNgrjOzGpPKnqxXQStBGk9Gphw34iI38XEjjq
	 fLuICZmisxmq/KZeA8BJ42zO6CVSi3f+pfbjFAAOOWcDJBlryubsBiociMyNSjcW8D
	 F2jEzrIT6isTXAZboORt1pcUgCSX0T1jHmPq42s8tryqXuDrYd69Pio7xRksDakyUD
	 fJhQ38T/+EiGQ==
Date: Thu, 24 Dec 2026 00:13:59 +0100
From: Thomas Gleixner <tglx@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, x86@kernel.org
Subject: [GIT pull] timers/clocksource for v7.5-rc1
References: <179806758089.2122741.8623621352650262847.tglx@fw13>
Message-ID: <179806758696.2122741.4633516424561292189.tglx@fw13>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Linus,

please pull the latest timers/clocksource branch from:

   git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-clocksour=
ce-2026-12-23

up to:  df64519af175: Merge tag 'timers-v7.5-rc1' of git://git.kernel.org/pub=
/scm/linux/kernel/git/daniel.lezcano/linux into timers/clocksource


Updates for clocksource/clockevent drivers:

  Small fixes, functional updates and cleanups all over the place. Boring
  as it should be.

Thanks,

	tglx

------------------>
Alexander A. Klimov (1):
      clocksource/drivers/clps711x: Fix clk refcount leak

Artem Novak (1):
      dt-bindings: timer: renesas,tmu: Add SH7305 support

Brian Masney (1):
      clocksource/drivers: Convert to subsys_platform_driver() sh_cmt, sh_tmu=
, sh_mtu2 and em_sti

Chen-Yu Tsai (1):
      clocksource/drivers/timer-mediatek: Don't override the arch timer sched=
_clock

Enric Balletbo i Serra (3):
      clocksource/drivers/nxp-stm: Fix max_delta overflow on 64-bit platforms
      clocksource/drivers/nxp-stm: Fix overshoot detection in set_next_event
      clocksource/drivers/nxp-stm: Arm the compare channel from the state cal=
lbacks

Juhee Kang (1):
      clocksource/drivers/nxp-stm: Register sched_clock once

Linus Walleij (1):
      dt-bindings: timer: arm,twd-timer: Allow power domains

Luca Leonardo Scorcia (1):
      clocksource/drivers/timer-mediatek: Fix "no-cfi indirect call" warning

Pohsun Su (1):
      clocksource/drivers/timer-tegra186: Use NOIRQ suspend/resume

Ryan Brue (1):
      clocksource/drivers/timer-mediatek: Enable the GPT irq before registeri=
ng

Thomas Wei=C3=9Fschuh (1):
      clocksource/drivers/mips-gic-timer: Remove remaining CONFIG_GENERIC_GET=
TIMEOFDAY ifdeffery

William A. Kennington III (2):
      clocksource/drivers/timer-npcm7xx: Fix spurious timer1 clock warning
      clocksource/drivers/timer-npcm7xx: Register timer1 as sched_clock

Zhiqi Zhang (1):
      clocksource/drivers/exynos_mct: Reject malformed local-timers property

xujiahao (1):
      clocksource/drivers/sh_mtu2: Fix the size for the irq name buffer


 .../devicetree/bindings/timer/arm,twd-timer.yaml   |   3 +
 .../devicetree/bindings/timer/renesas,tmu.yaml     |   2 +
 drivers/clocksource/clps711x-timer.c               |   5 +-
 drivers/clocksource/em_sti.c                       |  13 +--
 drivers/clocksource/exynos_mct.c                   |  11 +-
 drivers/clocksource/mips-gic-timer.c               |   3 -
 drivers/clocksource/sh_cmt.c                       |  13 +--
 drivers/clocksource/sh_mtu2.c                      |  15 +--
 drivers/clocksource/sh_tmu.c                       |  13 +--
 drivers/clocksource/timer-mediatek.c               |  24 ++++-
 drivers/clocksource/timer-npcm7xx.c                |  23 ++++-
 drivers/clocksource/timer-nxp-stm.c                | 114 +++++++++++++------=
--
 drivers/clocksource/timer-tegra186.c               |   5 +-
 13 files changed, 137 insertions(+), 107 deletions(-)

diff --git a/Documentation/devicetree/bindings/timer/arm,twd-timer.yaml b/Doc=
umentation/devicetree/bindings/timer/arm,twd-timer.yaml
index eb1127352c7b..716d5f2d4eac 100644
--- a/Documentation/devicetree/bindings/timer/arm,twd-timer.yaml
+++ b/Documentation/devicetree/bindings/timer/arm,twd-timer.yaml
@@ -33,6 +33,9 @@ properties:
   clocks:
     maxItems: 1
=20
+  power-domains:
+    maxItems: 1
+
   always-on:
     description:
       If present, the timer is powered through an always-on power domain,
diff --git a/Documentation/devicetree/bindings/timer/renesas,tmu.yaml b/Docum=
entation/devicetree/bindings/timer/renesas,tmu.yaml
index b1229595acfb..263f60b950df 100644
--- a/Documentation/devicetree/bindings/timer/renesas,tmu.yaml
+++ b/Documentation/devicetree/bindings/timer/renesas,tmu.yaml
@@ -51,6 +51,7 @@ properties:
           - renesas,tmu-r8a779f0 # R-Car S4-8
           - renesas,tmu-r8a779g0 # R-Car V4H
           - renesas,tmu-r8a779h0 # R-Car V4M
+          - renesas,tmu-sh7305   # SH7305
       - const: renesas,tmu
=20
   reg:
@@ -110,6 +111,7 @@ if:
             - renesas,tmu-r8a7740
             - renesas,tmu-r8a7778
             - renesas,tmu-r8a7779
+            - renesas,tmu-sh7305
 then:
   required:
     - resets
diff --git a/drivers/clocksource/clps711x-timer.c b/drivers/clocksource/clps7=
11x-timer.c
index 63ae3a691b14..2fa7ce05b2c1 100644
--- a/drivers/clocksource/clps711x-timer.c
+++ b/drivers/clocksource/clps711x-timer.c
@@ -76,7 +76,7 @@ static int __init _clps711x_clkevt_init(struct clk *clock, =
void __iomem *base,
 static int __init clps711x_timer_init(struct device_node *np)
 {
 	unsigned int irq =3D irq_of_parse_and_map(np, 0);
-	struct clk *clock =3D of_clk_get(np, 0);
+	struct clk *clock;
 	void __iomem *base =3D of_iomap(np, 0);
 	int ret =3D 0;
=20
@@ -86,6 +86,8 @@ static int __init clps711x_timer_init(struct device_node *n=
p)
 		ret =3D -EINVAL;
 		goto unmap_io;
 	}
+
+	clock =3D of_clk_get(np, 0);
 	if (IS_ERR(clock)) {
 		ret =3D PTR_ERR(clock);
 		goto unmap_io;
@@ -103,6 +105,7 @@ static int __init clps711x_timer_init(struct device_node =
*np)
 		break;
 	}
=20
+	clk_put(clock);
 unmap_io:
 	iounmap(base);
 	return ret;
diff --git a/drivers/clocksource/em_sti.c b/drivers/clocksource/em_sti.c
index 1d62ed67fdd7..5cf19d9287dd 100644
--- a/drivers/clocksource/em_sti.c
+++ b/drivers/clocksource/em_sti.c
@@ -346,18 +346,7 @@ static struct platform_driver em_sti_device_driver =3D {
 	}
 };
=20
-static int __init em_sti_init(void)
-{
-	return platform_driver_register(&em_sti_device_driver);
-}
-
-static void __exit em_sti_exit(void)
-{
-	platform_driver_unregister(&em_sti_device_driver);
-}
-
-subsys_initcall(em_sti_init);
-module_exit(em_sti_exit);
+subsys_platform_driver(em_sti_device_driver);
=20
 MODULE_AUTHOR("Magnus Damm");
 MODULE_DESCRIPTION("Renesas Emma Mobile STI Timer Driver");
diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mc=
t.c
index da09f467a6bb..aee3d88ad338 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -645,10 +645,13 @@ static int __init mct_init_dt(struct device_node *np, u=
nsigned int int_type)
 	int nr_local;
 	int ret;
=20
-	nr_local =3D of_property_count_u32_elems(np, "samsung,local-timers");
-	if (nr_local =3D=3D 0)
-		return -EINVAL;
-	if (nr_local > 0) {
+	if (of_property_present(np, "samsung,local-timers")) {
+		nr_local =3D of_property_count_u32_elems(np, "samsung,local-timers");
+		if (nr_local < 0)
+			return nr_local;
+		if (!nr_local)
+			return -EINVAL;
+
 		if (nr_local > ARRAY_SIZE(local_idx))
 			return -EINVAL;
=20
diff --git a/drivers/clocksource/mips-gic-timer.c b/drivers/clocksource/mips-=
gic-timer.c
index fc97b31f0adb..f3e9f55effff 100644
--- a/drivers/clocksource/mips-gic-timer.c
+++ b/drivers/clocksource/mips-gic-timer.c
@@ -283,10 +283,7 @@ static void gic_clocksource_promote(struct work_struct *=
work)
 		return;
=20
 	WRITE_ONCE(gic_use_local_counter, true);
-
-#ifdef CONFIG_GENERIC_GETTIMEOFDAY
 	gic_clocksource.vdso_clock_mode =3D VDSO_CLOCKMODE_GIC;
-#endif
=20
 	if (mips_cm_revision() >=3D CM_REV_CM3 || !IS_ENABLED(CONFIG_CPU_FREQ)) {
 		sched_clock_register(mips_cm_is64 ?
diff --git a/drivers/clocksource/sh_cmt.c b/drivers/clocksource/sh_cmt.c
index 7977507f6ce3..0bca806f8405 100644
--- a/drivers/clocksource/sh_cmt.c
+++ b/drivers/clocksource/sh_cmt.c
@@ -1168,22 +1168,11 @@ static struct platform_driver sh_cmt_device_driver =
=3D {
 	.id_table	=3D sh_cmt_id_table,
 };
=20
-static int __init sh_cmt_init(void)
-{
-	return platform_driver_register(&sh_cmt_device_driver);
-}
-
-static void __exit sh_cmt_exit(void)
-{
-	platform_driver_unregister(&sh_cmt_device_driver);
-}
+subsys_platform_driver(sh_cmt_device_driver);
=20
 #ifdef CONFIG_SUPERH
 sh_early_platform_init("earlytimer", &sh_cmt_device_driver);
 #endif
=20
-subsys_initcall(sh_cmt_init);
-module_exit(sh_cmt_exit);
-
 MODULE_AUTHOR("Magnus Damm");
 MODULE_DESCRIPTION("SuperH CMT Timer Driver");
diff --git a/drivers/clocksource/sh_mtu2.c b/drivers/clocksource/sh_mtu2.c
index 3aca86d6a2d4..5d1ce87aa901 100644
--- a/drivers/clocksource/sh_mtu2.c
+++ b/drivers/clocksource/sh_mtu2.c
@@ -339,7 +339,7 @@ static const unsigned int sh_mtu2_channel_offsets[] =3D {
 static int sh_mtu2_setup_channel(struct sh_mtu2_channel *ch, unsigned int in=
dex,
 				 struct sh_mtu2_device *mtu)
 {
-	char name[6];
+	char name[16];
 	int irq;
 	int ret;
=20
@@ -505,22 +505,11 @@ static struct platform_driver sh_mtu2_device_driver =3D=
 {
 	.id_table	=3D sh_mtu2_id_table,
 };
=20
-static int __init sh_mtu2_init(void)
-{
-	return platform_driver_register(&sh_mtu2_device_driver);
-}
-
-static void __exit sh_mtu2_exit(void)
-{
-	platform_driver_unregister(&sh_mtu2_device_driver);
-}
+subsys_platform_driver(sh_mtu2_device_driver);
=20
 #ifdef CONFIG_SUPERH
 sh_early_platform_init("earlytimer", &sh_mtu2_device_driver);
 #endif
=20
-subsys_initcall(sh_mtu2_init);
-module_exit(sh_mtu2_exit);
-
 MODULE_AUTHOR("Magnus Damm");
 MODULE_DESCRIPTION("SuperH MTU2 Timer Driver");
diff --git a/drivers/clocksource/sh_tmu.c b/drivers/clocksource/sh_tmu.c
index 8b3cfa6727bd..38bfbe8d899d 100644
--- a/drivers/clocksource/sh_tmu.c
+++ b/drivers/clocksource/sh_tmu.c
@@ -636,22 +636,11 @@ static struct platform_driver sh_tmu_device_driver =3D {
 	.id_table	=3D sh_tmu_id_table,
 };
=20
-static int __init sh_tmu_init(void)
-{
-	return platform_driver_register(&sh_tmu_device_driver);
-}
-
-static void __exit sh_tmu_exit(void)
-{
-	platform_driver_unregister(&sh_tmu_device_driver);
-}
+subsys_platform_driver(sh_tmu_device_driver);
=20
 #ifdef CONFIG_SUPERH
 sh_early_platform_init("earlytimer", &sh_tmu_device_driver);
 #endif
=20
-subsys_initcall(sh_tmu_init);
-module_exit(sh_tmu_exit);
-
 MODULE_AUTHOR("Magnus Damm");
 MODULE_DESCRIPTION("SuperH TMU Timer Driver");
diff --git a/drivers/clocksource/timer-mediatek.c b/drivers/clocksource/timer=
-mediatek.c
index 842d6ee4259e..48a9ebf0f05e 100644
--- a/drivers/clocksource/timer-mediatek.c
+++ b/drivers/clocksource/timer-mediatek.c
@@ -15,6 +15,7 @@
 #include <linux/interrupt.h>
 #include <linux/irqreturn.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/of_device.h>
 #include <linux/platform_device.h>
 #include <linux/sched_clock.h>
@@ -334,15 +335,29 @@ static int mtk_gpt_init(struct platform_device *pdev)
 	clocksource_mmio_init(timer_of_base(&to) + GPT_CNT_REG(TIMER_CLK_SRC),
 			      node->name, timer_of_rate(&to), 300, 32,
 			      clocksource_mmio_readl_up);
-	gpt_sched_reg =3D timer_of_base(&to) + GPT_CNT_REG(TIMER_CLK_SRC);
-	sched_clock_register(mtk_gpt_read_sched_clock, 32, timer_of_rate(&to));
+
+	/*
+	 * sched_clock has no priorities; a counter with the same rate
+	 * replaces the current one. Only these SoCs lack the ARM architected
+	 * timer, which is otherwise the better sched_clock.
+	 */
+	if (of_machine_is_compatible("mediatek,mt6572") ||
+	    of_machine_is_compatible("mediatek,mt6580") ||
+	    of_machine_is_compatible("mediatek,mt6582") ||
+	    of_machine_is_compatible("mediatek,mt6592")) {
+		gpt_sched_reg =3D timer_of_base(&to) + GPT_CNT_REG(TIMER_CLK_SRC);
+		sched_clock_register(mtk_gpt_read_sched_clock, 32,
+				     timer_of_rate(&to));
+	}
=20
 	/* Configure clock event */
 	mtk_gpt_setup(&to, TIMER_CLK_EVT, GPT_CTRL_OP_REPEAT);
+	/* Stop it so that nothing is pending when its irq is enabled */
+	mtk_gpt_clkevt_time_stop(&to, TIMER_CLK_EVT);
+	mtk_gpt_enable_irq(&to, TIMER_CLK_EVT);
 	clockevents_config_and_register(&to.clkevt, timer_of_rate(&to),
 					TIMER_SYNC_TICKS, 0xffffffff);
=20
-	mtk_gpt_enable_irq(&to, TIMER_CLK_EVT);
 	enable_irq(timer_of_irq(&to));
=20
 	return 0;
@@ -353,6 +368,9 @@ static int mtk_timer_probe(struct platform_device *pdev)
 	int (*timer_init)(struct platform_device *pdev);
=20
 	timer_init =3D of_device_get_match_data(&pdev->dev);
+	if (!timer_init)
+		return -ENODEV;
+
 	return timer_init(pdev);
 }
=20
diff --git a/drivers/clocksource/timer-npcm7xx.c b/drivers/clocksource/timer-=
npcm7xx.c
index 9af30af5f989..f4b828d7c183 100644
--- a/drivers/clocksource/timer-npcm7xx.c
+++ b/drivers/clocksource/timer-npcm7xx.c
@@ -14,6 +14,7 @@
 #include <linux/clk.h>
 #include <linux/io.h>
 #include <linux/clockchips.h>
+#include <linux/sched_clock.h>
 #include <linux/of_irq.h>
 #include <linux/of_address.h>
 #include "timer-of.h"
@@ -166,6 +167,11 @@ static void __init npcm7xx_clockevents_init(void)
 					0x1, NPCM7XX_Tx_MAX_CNT);
 }
=20
+static u64 notrace npcm7xx_read_sched_clock(void)
+{
+	return ~(u64)readl_relaxed(npcm7xx_to.of_base.base + NPCM7XX_REG_TDR1);
+}
+
 static void __init npcm7xx_clocksource_init(void)
 {
 	u32 val;
@@ -184,6 +190,9 @@ static void __init npcm7xx_clocksource_init(void)
 				"npcm7xx-timer1", timer_of_rate(&npcm7xx_to),
 				200, (unsigned int)NPCM7XX_Tx_TDR_MASK_BITS,
 				clocksource_mmio_readl_down);
+	sched_clock_register(npcm7xx_read_sched_clock,
+			     NPCM7XX_Tx_TDR_MASK_BITS,
+			     timer_of_rate(&npcm7xx_to));
 }
=20
 static int __init npcm7xx_timer_init(struct device_node *np)
@@ -202,11 +211,15 @@ static int __init npcm7xx_timer_init(struct device_node=
 *np)
=20
 	/* Enable the clock for timer1, if it exists */
 	clk =3D of_clk_get(np, 1);
-	if (clk) {
-		if (!IS_ERR(clk))
-			clk_prepare_enable(clk);
-		else
-			pr_warn("%pOF: Failed to get clock for timer1: %pe", np, clk);
+	if (!IS_ERR(clk)) {
+		ret =3D clk_prepare_enable(clk);
+		if (ret) {
+			pr_warn("%pOF: Failed to enable clock for timer1: %d\n",
+				np, ret);
+			clk_put(clk);
+		}
+	} else if (PTR_ERR(clk) !=3D -ENOENT) {
+		pr_warn("%pOF: Failed to get clock for timer1: %pe\n", np, clk);
 	}
=20
 	npcm7xx_clocksource_init();
diff --git a/drivers/clocksource/timer-nxp-stm.c b/drivers/clocksource/timer-=
nxp-stm.c
index ca6c0df0e548..dee2623349e7 100644
--- a/drivers/clocksource/timer-nxp-stm.c
+++ b/drivers/clocksource/timer-nxp-stm.c
@@ -20,7 +20,6 @@
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/sched_clock.h>
-#include <linux/units.h>
=20
 #define STM_CR(__base)		(__base)
=20
@@ -52,6 +51,17 @@
=20
 #define STM_ENABLE_MASK	(STM_CR_FRZ | STM_CR_TEN)
=20
+/*
+ * The comparator fires only on an exact match with the counter.
+ * STM_MIN_CYCLES is the post-write overshoot margin used by
+ * nxp_stm_clockevent_set_next_event(), following the same approach
+ * as hpet_clkevt_set_next_event(). STM_MIN_PROG_DELTA is the
+ * minimum programming delta derived from it. Both values are
+ * empirically sized from measurements on S32G.
+ */
+#define STM_MIN_CYCLES		512
+#define STM_MIN_PROG_DELTA	(STM_MIN_CYCLES * 3)
+
 struct stm_timer {
 	void __iomem *base;
 	unsigned long rate;
@@ -211,10 +221,6 @@ static int nxp_stm_clocksource_init(struct device *dev, =
struct stm_timer *stm_ti
 	if (ret)
 		return ret;
=20
-	stm_sched_clock =3D stm_timer;
-
-	sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer->rate);
-
 	dev_dbg(dev, "Registered clocksource %s\n", name);
=20
 	return 0;
@@ -244,12 +250,26 @@ static int nxp_stm_clockevent_shutdown(struct clock_eve=
nt_device *ced)
 	return 0;
 }
=20
+static int nxp_stm_clockevent_set_oneshot(struct clock_event_device *ced)
+{
+	struct stm_timer *stm_timer =3D ced_to_stm(ced);
+
+	/*
+	 * Clear a stale interrupt flag so that enabling the channel
+	 * cannot fire an event from a previous match.
+	 */
+	writel(STM_CIR_CIF, STM_CIR0(stm_timer->base));
+
+	nxp_stm_clockevent_enable(stm_timer);
+
+	return 0;
+}
+
 static int nxp_stm_clockevent_set_next_event(unsigned long delta, struct clo=
ck_event_device *ced)
 {
 	struct stm_timer *stm_timer =3D ced_to_stm(ced);
 	u32 val;
-
-	nxp_stm_clockevent_disable(stm_timer);
+	s32 res;
=20
 	stm_timer->delta =3D delta;
=20
@@ -258,27 +278,35 @@ static int nxp_stm_clockevent_set_next_event(unsigned l=
ong delta, struct clock_e
 	writel(val, STM_CMP0(stm_timer->base));
=20
 	/*
-	 * The counter is shared across the channels and can not be
-	 * stopped while we are setting the next event. If the delta
-	 * is very small it is possible the counter increases above
-	 * the computed 'val'. The min_delta value specified when
-	 * registering the clockevent will prevent that. The second
-	 * case is if the counter wraps while we compute the 'val' and
-	 * before writing the comparator register. We read the counter,
-	 * check if we are back in time and abort the timer with -ETIME.
+	 * The comparator generates an interrupt only on an exact match
+	 * with the counter. If the counter reaches the programmed value
+	 * before the write to the comparator takes effect, the match is
+	 * missed and the next interrupt only fires after a full 32-bit
+	 * counter wraparound (~32.2s at 133 MHz).
+	 *
+	 * The counter read below targets the same module as the
+	 * comparator write, so it can only complete once the write has
+	 * reached the device, and the signed difference between the
+	 * programmed value and the counter reflects the hardware state at
+	 * that point. If less than STM_MIN_CYCLES remain to the match, the
+	 * write might not have made it into the comparator in time;
+	 * return -ETIME so the clockevents core retries with a larger
+	 * delta.
+	 *
+	 * This is the same approach as hpet_clkevt_set_next_event().
 	 */
-	if (val > nxp_stm_clockevent_read_counter(stm_timer) + delta)
-		return -ETIME;
+	res =3D (s32)(val - nxp_stm_clockevent_read_counter(stm_timer));
=20
-	nxp_stm_clockevent_enable(stm_timer);
-
-	return 0;
+	return res < STM_MIN_CYCLES ? -ETIME : 0;
 }
=20
 static int nxp_stm_clockevent_set_periodic(struct clock_event_device *ced)
 {
 	struct stm_timer *stm_timer =3D ced_to_stm(ced);
=20
+	writel(STM_CIR_CIF, STM_CIR0(stm_timer->base));
+	nxp_stm_clockevent_enable(stm_timer);
+
 	return nxp_stm_clockevent_set_next_event(stm_timer->rate, ced);
 }
=20
@@ -306,6 +334,8 @@ static int nxp_stm_clockevent_per_cpu_init(struct device =
*dev, struct stm_timer
 	stm_timer->ced.name =3D name;
 	stm_timer->ced.features =3D CLOCK_EVT_FEAT_PERIODIC | CLOCK_EVT_FEAT_ONESHO=
T;
 	stm_timer->ced.set_state_shutdown =3D nxp_stm_clockevent_shutdown;
+	stm_timer->ced.set_state_oneshot =3D nxp_stm_clockevent_set_oneshot;
+	stm_timer->ced.set_state_oneshot_stopped =3D nxp_stm_clockevent_shutdown;
 	stm_timer->ced.set_state_periodic =3D nxp_stm_clockevent_set_periodic;
 	stm_timer->ced.set_next_event =3D nxp_stm_clockevent_set_next_event;
 	stm_timer->ced.suspend =3D nxp_stm_clockevent_suspend;
@@ -337,16 +367,12 @@ static int nxp_stm_clockevent_starting_cpu(unsigned int=
 cpu)
 		return ret;
=20
 	/*
-	 * The timings measurement show reading the counter register
-	 * and writing to the comparator register takes as a maximum
-	 * value 1100 ns at 133MHz rate frequency. The timer must be
-	 * set above this value and to be secure we set the minimum
-	 * value equal to 2000ns, so 2us.
-	 *
-	 * minimum ticks =3D (rate / MICRO) * 2
+	 * The minimum programming delta absorbs the measured worst case
+	 * read/write/read round trip and the overshoot margin, see the
+	 * comment on STM_MIN_CYCLES.
 	 */
 	clockevents_config_and_register(&stm_timer->ced, stm_timer->rate,
-					(stm_timer->rate / MICRO) * 2, ULONG_MAX);
+					STM_MIN_PROG_DELTA, 0x7FFFFFFFU);
=20
 	return 0;
 }
@@ -367,19 +393,18 @@ static irqreturn_t nxp_stm_module_interrupt(int irq, vo=
id *dev_id)
 	writel(STM_CIR_CIF, STM_CIR0(stm_timer->base));
=20
 	/*
-	 * Update STM_CMP value using the counter value
+	 * The STM hardware has no periodic mode: the comparator stays
+	 * armed after a match, so periodic mode is emulated by
+	 * reprogramming the comparator here. In ONESHOT mode the stale
+	 * comparator value stays armed instead; the clockevents core
+	 * either programs a new event or stops the channel long before
+	 * the counter can wrap around to the stale value (~32.2s at
+	 * 133 MHz).
 	 */
-	val =3D nxp_stm_clockevent_read_counter(stm_timer) + stm_timer->delta;
-
-	writel(val, STM_CMP0(stm_timer->base));
-
-	/*
-	 * stm hardware doesn't support oneshot, it will generate an
-	 * interrupt and start the counter again so software needs to
-	 * disable the timer to stop the counter loop in ONESHOT mode.
-	 */
-	if (likely(clockevent_state_oneshot(ced)))
-		nxp_stm_clockevent_disable(stm_timer);
+	if (clockevent_state_periodic(ced)) {
+		val =3D nxp_stm_clockevent_read_counter(stm_timer) + stm_timer->delta;
+		writel(val, STM_CMP0(stm_timer->base));
+	}
=20
 	ced->event_handler(ced);
=20
@@ -473,6 +498,15 @@ static int nxp_stm_timer_probe(struct platform_device *p=
dev)
 			return ret;
 	}
=20
+	/*
+	 * STM counters run independently at the same rate. Use the first
+	 * probed instance for sched_clock to avoid timestamp jumps.
+	 */
+	if (!stm_sched_clock) {
+		stm_sched_clock =3D stm_timer;
+		sched_clock_register(nxp_stm_read_sched_clock, 32, stm_timer->rate);
+	}
+
 	return 0;
 }
=20
diff --git a/drivers/clocksource/timer-tegra186.c b/drivers/clocksource/timer=
-tegra186.c
index 7938fc4eb1a8..5ac724b83159 100644
--- a/drivers/clocksource/timer-tegra186.c
+++ b/drivers/clocksource/timer-tegra186.c
@@ -589,8 +589,9 @@ static int __maybe_unused tegra186_timer_resume(struct de=
vice *dev)
 	return 0;
 }
=20
-static SIMPLE_DEV_PM_OPS(tegra186_timer_pm_ops, tegra186_timer_suspend,
-			 tegra186_timer_resume);
+static const struct dev_pm_ops tegra186_timer_pm_ops =3D {
+	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(tegra186_timer_suspend, tegra186_timer_resume)
+};
=20
 static const struct tegra186_timer_soc tegra186_timer =3D {
 	.num_timers =3D 10,

