Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849740;
	b=KbYLBCyCOK2XPeCCFlaBVNpbaXFHqNe6DGLPxxTROqU2r2oeCf/OTD75/NzGhWCUy8cr
	 wLoTcIBoZ6A4Mhld99i+MFANJNzl2B5J3U1yR71CCxQzrxMgiKB5XehGOO5HRP91WgzSo
	 M4D4Lgab8guyGK8+rpIRlEC+yBYPaLASqklde8Y3RJhVLAfET605qL/TTZf544ERHTgUV
	 D4+UZUlU1DEYLTKM1mz5KG2Fr2kaOs/0OZc+ZLW2HoinGPG1Lexls6xUARdJFL/4uUiQU
	 GYvEELTj5KLYvKBh0AEZlW/lZlvOBIC+oeIAIW2R2Bd41WRfjAF7BNzqXWROgKZTvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849740;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wuJaTZkG2thJOXe+0hLoxjPzO4tJAM37L9ODrQsrOYo=;
	b=X06B269tEKrddFIU8vUMkKKs4AXsX058VLzzoSzZKRdLLVXW2iGCrH5YY5BdIlVauE72
	 eUk47vS0hV5SM5+KQFMkmE5Y355QxjUTVm/qHNIvUzn9fI2YTcg5cCivZEmCPJgS5BrvZ
	 VDTTKk4LWd5XjJyLh+miNX/XchxbBwZKDL1Pu/5pfYjhAhrewPmMOGuyJ0gD1xcXGOIYF
	 RhYd3eMJSO5i3sbAnPUYpTEsRxNwz0nFICd8RWlgW4Pd5UxJq7NlHtzLENrea94oA6R11
	 QP4kIfYJEtkwukx+xzcOyt80Yfcwhw5zn+/MGaXjDX7z2pIRugIaCTL+GCUxhPMY7aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rWc4Sv7M;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3F3606A31D;
	Wed,  9 Dec 2026 20:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rWc4Sv7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=wuJaTZkG2thJOXe+0hLoxjPzO4tJAM37L9ODrQsrOYo=; t=1796849739; x=1798059339; 
	b=rWc4Sv7MDN7kqeIv6GEEdbytCPF0PxFYQTnKMqenFjSdI9TunV/H/lEmT1ZfKk25egFP9ayXRdR
	ipwyyz3O7ulyp2VJzOJBOnWAIhu6rBEiF5mvsZXait3NTMROnHhLYl89zvSal5ynsWoZfjBnCtEhE
	NycaEcADq46x4RQ44pFtaHGGnac8zkSv3+LcKKsgCjEQrjovag0waBJEiK5rVBOpoo2NpPDjbbql4
	SypPLsyJzM0BN3raM2epK63qjKHE3yNONB8XISpamUuEDsOQfdObIrj6DlmSrrz2Q5uJ++Yl8pv4q
	k9JQi8/fph6gZZ50qX7SgbdT4XQS8ubD+nNg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:48 +0100
Subject: [PATCH v3 2/5] ARM: imx: enable STOP-ON mode in idle if wakeup
 requirements permit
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
Message-Id: <20261209-imx6-idlestop-v3-2-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5454; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=Z+2HgXigQxo3AH9xuIQ6yvkCZcDUvcgeC2uN+7YK+m8=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAtgaTSLh17g9kR5yCjKhQ2MR6NEcGzYdxfz
 sh23z/D4XeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnALQAKCRCEYUX6QCjc
 8eG6EACArYj/tA+DN6nuFivhRPZHLVPUVhsvn+0qVNR/AkBcyuJjmy82+ypKOsHEaGo8l3aykbq
 7DaJK1zHRtI6jV2exNtGHqY0mhMd5dVuCjUt2yLhiCaHBmz2cR+OrRPLjU41uDY/f5ReTyaZd2G
 ZKuWTxtk1j+DKrvZftlUTm9dxh/cJJBXB88+J5hjQPE3Asg1L8iX1NyRkU8cpLOlhj8Opz0lxqT
 toYB8/x70ydO/BrA9z/fM+ZH9tmUKPgzgZwGBDi9arwkqDDVXlieSg5SLnJ0koVBDvblyMSJKtQ
 s84oG8xpJLZI2EC1UgVVUJi76wyehbjc8bVOWcz4EbMoQhCPXpltbpWrsXBPeZrgxNyKTEUvZ5n
 A9HDJftAvmmvAWzh4t0QtYGsrBlnAjp+qaVmDLqNw6pKRQDe7fqY1wwJhv2+nGSHZVBaBXxw8P6
 EFHUy4H6uUoOkJvYswcZAOsECBCjCvFg+V+karMJfXwgZT3UBmN/uCX2OZ5NKU4AYupotfOhkLS
 rQYKnhfNWQFPh62mKAOzWaV1GFniFwCazi62Dk3ctUT0T0yzwerAE4tg/V2v8Jg47Vbxvx7wchk
 19axdVs9JUMm7NwV3F1WoxtbqAhZdfFOJ8UT5xtumXNzptFBzOH/FfeEUxoQh0lEKnYDsxFPWdc
 sJ9y+MvJ11kJwVA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Since there are situations when only wakeup from some GPIO IRQs is
required (besides the timekeeping infrastructure which can be fed by
an always on 32K clock), add another idle state to allow power-hungry
PLLs to be turned off in that condition.
Since some clocks are not turned off by RPM and
implementing it seems not feasible, keep a list of clocks to be ignored.
This includes clocks marked as CLK_IS_CRITICAL (romclk, aips_tzX clocks).

Collecting references to every clock feels a bit too much, so just list
the bits with comments.

To avoid spurios thermal misreadings, disable the new state when thermal
might be on, until these misreadings are sorted out.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-imx/common.h         |  1 +
 arch/arm/mach-imx/cpuidle-imx6sx.c | 48 ++++++++++++++++++++++++++++++++++++--
 arch/arm/mach-imx/pm-imx6.c        | 31 ++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-imx/common.h b/arch/arm/mach-imx/common.h
index d7ecaa822adbd..7804cf5d83922 100644
--- a/arch/arm/mach-imx/common.h
+++ b/arch/arm/mach-imx/common.h
@@ -35,6 +35,7 @@ void imx_gpc_set_arm_power_down_timing(u32 sw2iso, u32 sw);
 void imx25_pm_init(void);
 void imx27_pm_init(void);
 void imx5_pmu_init(void);
+bool imx6sll_check_pll_are_used(void);
 
 enum mxc_cpu_pwr_mode {
 	WAIT_CLOCKED,		/* wfi only */
diff --git a/arch/arm/mach-imx/cpuidle-imx6sx.c b/arch/arm/mach-imx/cpuidle-imx6sx.c
index 83c5cbd3748e1..ce09452c2ca56 100644
--- a/arch/arm/mach-imx/cpuidle-imx6sx.c
+++ b/arch/arm/mach-imx/cpuidle-imx6sx.c
@@ -33,13 +33,38 @@ static int imx6sx_idle_finish(unsigned long val)
 static __cpuidle int imx6sx_enter_wait(struct cpuidle_device *dev,
 				       struct cpuidle_driver *drv, int index)
 {
-	imx6_set_lpm(WAIT_UNCLOCKED);
+	int ret;
+
+	if (index == 3) {
+		if (imx6sll_check_pll_are_used()) {
+			for (index--; index >= 0; index--)
+				if (!dev->states_usage[index].disable) {
+					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
+						ct_cpuidle_enter();
+
+					ret = drv->states[index].enter(dev, drv, index);
+
+					if (!(drv->states[index].flags & CPUIDLE_FLAG_RCU_IDLE))
+						ct_cpuidle_exit();
+
+					return ret;
+			}
+
+			return -EBUSY;
+		}
+
+		imx6_set_lpm(STOP_POWER_ON);
+	} else {
+		imx6_set_lpm(WAIT_UNCLOCKED);
+	}
 
 	switch (index) {
 	case 1:
 		cpu_do_idle();
 		break;
 	case 2:
+		fallthrough;
+	case 3:
 		imx6_enable_rbc(true);
 		imx_gpc_set_arm_power_in_lpm(true);
 		imx_set_cpu_jump(0, v7_cpu_resume);
@@ -95,8 +120,20 @@ static struct cpuidle_driver imx6sx_cpuidle_driver = {
 			.name = "LOW-POWER-IDLE",
 			.desc = "ARM power off",
 		},
+		/* STOP ON */
+		{
+			/* times not measured, just hopefully safe values */
+			.exit_latency = 500,
+			.target_residency = 800,
+			.flags = CPUIDLE_FLAG_TIMER_STOP |
+				 CPUIDLE_FLAG_RCU_IDLE |
+				 CPUIDLE_FLAG_OFF,
+			.enter = imx6sx_enter_wait,
+			.name = "STOP ON",
+			.desc = "ARM power off + PLL off",
+		},
 	},
-	.state_count = 3,
+	.state_count = 4,
 	.safe_state_index = 0,
 };
 
@@ -114,5 +151,12 @@ int __init imx6sx_cpuidle_init(void)
 	imx_gpc_set_arm_power_up_timing(cpu_is_imx6sx() ? 0xf : 0x2, 1);
 	imx_gpc_set_arm_power_down_timing(1, 1);
 
+	/*
+	 * play safe for now and try to avoid spurios false thermal readouts
+	 * and unexpected actions on that
+	 */
+	if (!cpu_is_imx6sll() || IS_ENABLED(CONFIG_IMX_THERMAL))
+		imx6sx_cpuidle_driver.state_count--;
+
 	return cpuidle_register(&imx6sx_cpuidle_driver, NULL);
 }
diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb8ceb..d00c4c21eb229 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -64,6 +64,14 @@
 #define MX6Q_SUSPEND_OCRAM_SIZE		0x1000
 #define MX6_MAX_MMDC_IO_NUM		33
 
+#define CCGR0 0x68
+#define CCGR1 0x6c
+#define CCGR2 0x70
+#define CCGR3 0x74
+#define CCGR4 0x78
+#define CCGR5 0x7c
+#define CCGR6 0x80
+
 static void __iomem *ccm_base __ro_after_init;
 static void __iomem *suspend_ocram_base __ro_after_init;
 static void (*imx6_suspend_in_ocram_fn)(void __iomem *ocram_vbase) __ro_after_init;
@@ -287,6 +295,29 @@ void imx6_enable_rbc(bool enable)
 	imx_gpc_restore_all();
 }
 
+bool imx6sll_check_pll_are_used(void)
+{
+	/* check for any clock active which provides more than register access */
+
+				/* uart2 | dcp */
+	return readl_relaxed(ccm_base + CCGR0) & (BIT(29) | BIT(11)) ||
+				/* uart | gpt_serial | epit | ecspi */
+		readl_relaxed(ccm_base + CCGR1) & (BIT(25) | BIT(23) | BIT(15) | BIT(13) |
+						   BIT(11) | BIT(7) | BIT(5) | BIT(3) | BIT(1)) ||
+				/* pxp | lcd | i2c | csi */
+		readl_relaxed(ccm_base + CCGR2) & (BIT(31) | BIT(29) | BIT(11) | BIT(9) |
+						   BIT(7) | BIT(3)) ||
+				/* lcdif | epdc | uart5 */
+		readl_relaxed(ccm_base + CCGR3) & (BIT(11) | BIT(5) | BIT(3)) ||
+				/* pwm */
+		readl_relaxed(ccm_base + CCGR4) & (BIT(23) | BIT(21) | BIT(19) | BIT(17)) ||
+				/* uart1 | ssi | spdif | sdma */
+		readl_relaxed(ccm_base + CCGR5) & (BIT(25) | BIT(23) | BIT(21) |
+						   BIT(19) | BIT(15) | BIT(7)) ||
+				/* usdhc | usboh3 */
+		readl_relaxed(ccm_base + CCGR6) & (BIT(7) | BIT(5) | BIT(3) | BIT(1));
+}
+
 static void imx6q_enable_wb(bool enable)
 {
 	u32 val;

-- 
2.47.3

