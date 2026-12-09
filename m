Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818797;
	b=EFXwfCnHqmxcVYeMl5j99QsiC/Ryg1E/8URHPh6R+t1UCut3Xo91B9c0++qazpwYvvM1
	 xFfnUBKim8AX/NrwT8f/N0AgynPai5c0WIyqiDl+Y6U9lxCaeZN9Yruu0TkNblJCpdS3N
	 L/mFc04iTCTYSFccYMB5kfUkzgU+5HAAuxPsYiyJ5koADK10Ai3FJF+HVd5+K0HWoF88l
	 IpdR4X2UgLVgqHHVuCzof4qcCDwNmVKxIVoVb/5oXOLH0aDqufcSFWWhdxCcHNRd6Alyn
	 ZbCV77OnBe5QO/rxVRSysIr6EhU9GcDJcKtNbho6g887wgtgZReSeavw8d+bcF8EHWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=;
	b=NIUqg5RuorMIH7+3a6i22BhDOF8bAzVtDgfUWIiCkaX/J3D/C2Ir2jvEnTqg0QlbIT7u
	 q+376rPwqc8dzYiYFN792QEpLNhzQoky4Matr1ThDRzyc0UQRXBPNuAUBUSiPI9cBiyxX
	 H5v5Ih+9UQScT8rNiivHu5nIGHeFYFkznFaxZ4EuPU3jRTvjvJP2snSThL/YqnwXv83QQ
	 zCh4rEyevpqsfVlibDYv8Edb/+EdnrK3Yrv706K14LHi2iWMs6RSPc0UIKu7i2bGuMj3K
	 /V/3XUUZMFxAejpLxTke+rPyWG927ugodhy7hSNGH9rqqOAqTut9bs1tcluBjlTvWzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5nCW8Mdt;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A5D60A3821
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A5D60A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=5nCW8Mdt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so7129895e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818795; x=1797423595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=;
        b=5nCW8MdtV8GZpKOR5XvzNcor83ZwhskAzqCHIG2xUJiOO+y4PgO1c2SYbR2iRmomX9
         33IAShLioux8b6retGNmjwMunoXoSz96f6XLT+L17X+pTicpE1FfVmIQi73cgdM1e6TJ
         /ZAdyoRHQAsE+ZyKCb1VqK9RcMiMZc0/XVQTrNq88PhOi5bjWnBxWC9cPdVMQlnWerOO
         g59xZllNUQE9kCPlJi1aQpzd/VUjbarq/tGzApoyfIOpvTEBKhNFZfLGx3BCKsm8HPBe
         mOTqsoj9CyhXd91wDyqKUMz5CpB14VjiVhpW83necbnOvfQn+dML2i/M6TnoGekEhu82
         80FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818795; x=1797423595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XJsvac/ZyNZlWadthQBsHJ2f8zj2MIpfjP6RcBrQGDA=;
        b=JIRGTdQ6q4uU9OhbUUOOy3yqxhzws2713qqsbOioR6ueNDhD9XDQGVHcVg5njPCtmG
         sQWSpwsnGL5QAA50iK1mEIKXI88aVaMGJeyDdqwV33MQyrMV21IYtacRHIo9HV+G/dmL
         VIokS0+Z9kQirfxTNBw2Dinpu0ruAmlUFrvwrifETGTEmtF0LMxRZjYgsdhbWrDj/AvO
         EcgnomFIW4ehSYUg332bthxeJ4X1hdRbQ7mgiZ4jvMnKx/xw9rw4Dp3AXzch4kROU0B9
         PAMHau4/Vdl3BxLDCFmJQPXtnpZkkvRkkMnXypbr0oNpRxmL7L2mjIzmhg6LTi3JOeU+
         23Bg==
X-Forwarded-Encrypted: i=1; AL+hErFUoC0nrl/P1sJ7g6b/fyqRiYQ/PbMZcfQHzmuQJPzmM6sy76v0Q9RRgKyIe1rLvSjJn8n8phWSauTlBk0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PcaU9p+zB0vSioBrUbld+iSIp8krRIg27QYUbh068TLUlik70
	wy6n3aQ+kfmxzsSyo9och9Cli7j0CHUVsvxsijBCmQ3XKwkVR7/fV+MspbrYf3Idvm8=
X-Gm-Gg: AZFdTZefSVBfV/WLlRUI0mV89Q+sw7AXhrjy4PJ2MdZjG9HzUBxSObeAeS29FxfuBCa
	XBAn2YtOuCAXq4OmIDOOIQ+EjbxFPdNd/Ml506wqQF+Dzwq7LMQ5KqA3Blq7XxbfBTB7picd/Fo
	TquIoqc5k9v8IAsCpGgKMtPm3ze/NB0PUCb+02LHt6GFIbMtIOk1gW7hlTk4J5SHGyXPSEOXLpY
	+A+DVNjcLczJLiOgJc9001s9ur9ngtrK1SfhqED1eplP5u1aA0Avix84puRhM7UR/ZlRfGpFt3s
	Jzb2Y5ykVgc/NS8JBuhYXJdHSFWDvxhV6XZ7TISoDl1JZoQksgPLX5/FugCd+ONwUrpyWO8rx1t
	6o7JqsQmM1TUdvu2tMTBgMNHmoN1JKaMzGetX6KLBm1HfOOBo5i/0ZJHudgAl+dNQilcml1HmRV
	QdSaG8ApBlhODHSZVg5MSIboPOwFIX8X7G934SfCWzvgaoMR0Sxco3M1jAtH3trqIQgPDX4yKCr
	JvN/glUFQVbziMEEStHh+YCC+K2nNfFxLw8YL+embzkCKQHAohpPrHAVoq0Qkh13GKidbsdSoG6
	GQ9dh2sHURrsNyZqiTSoJGR8iQftvF17hrf17Ve5FcBq17UZGcIqJMo70lcqDniiw3IlBWgHNzV
	dB2qb/Pq+Pn9T5ZxEQT2qyHr9g5GjgY2z7ueWcsouBg++srZu9PGPkLm9APjSsVfiwinm6trUAO
	NR8hAOFPD0q7bBjQ==
X-Received: by 2002:a05:600c:a118:b0:4bb:d8f0:20a4 with SMTP id 5b1f17b1804b1-4bc0ed42ff7mr39036295e9.26.1796818795374;
        Wed, 09 Dec 2026 04:19:55 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:54 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:13 +0000
Subject: [PATCH net-next 8/8] net: stmmac: add PFC per-priority counter
 reporting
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-8-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6168; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=RVPHbJ3VrHqeC4Yej3ImanHskfNPrPKG5qWFnSnpru8=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUdVvFDc3rguTliJGk/rBqCaH+neA3ptRdUpy
 IBcicmKPROJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHVQAKCRB84yVdOfeI
 oaA5D/0YIoxDmE5KuOjVDVQEVMIFKqFXziSW/S0wlvt+SonW853X1hYSnijmLU9zHNz6aEzhDeI
 /z0bsvZk+bWCwxpG+RzVuiazIdrfXJ5WumibGYlDIMqG0INzoMYPUkSFYEpQwRCUJhqSAL1l8CC
 utaNj+HcYPyG066dfzobyBr5FSDhlm9jYhuDOnKnfk+AIQGjn8A0VOQV5WZAfPF4YgN5e/BqgVy
 7FIYJltLDiBN1AYxuXwy7M7Br4jcvFdVTIZNGzXLfO5bQWJEkBrpXftEqUkSZEyNwsp4Do061Oa
 HnykmADHh7r2SjCfnrDpjhyAFT41eE18fV5yRYvM9wKUBs/ilimOGY9yssFZByLSs0p3du0zsJM
 vhzKI0QWNqW40+40nx8xNFb8CQ3UGtIKKr4IuB0UsR6n9eSIQYFJHT7UgfZbvN6hSRt88SA3iRy
 CtH+4IT0IuBHR7FPBEY4VUpdb7JmP41o4vmQKrldyvEPzsPKB7kNdl8ntM/d9et/vSJN2jt8bMV
 enK/Ymyujf+eoF1hWH/BcFdMNm5Qq5qu+qEBVICvpiQp7lniWc4cLs/65XyVldkPUmbvc9aGqGK
 yewuDlnIAjf/o0TCCWUfRfB+At2trBltST0DXDxMsiRhRTvchGFd3cjGNEZX3okh6UeE7dDwopd
 zr+YXNA3PTblSIA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currently we have PFC support but cannot easily test it because there is
not per-priority pause packet counting. Let's add support for that.

hwif does all the heavy lifting to add PFC per-priority counter reporting.
The counter registers are banked making accessing them more complex than
some of the other XGMAC counters. Nevertheless there's little in this patch
that you couldn't figure out directly from the hardware manual!

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/hwif.h       |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/mmc.h        | 11 ++++++++++
 drivers/net/ethernet/stmicro/stmmac/mmc_core.c   | 27 ++++++++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c |  9 ++++++++
 4 files changed, 51 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 88075430db8830ba9c1ac4c6430df2a954564e78..8dd627e680876a04e955f053ec94c63eb6a88979 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -625,6 +625,8 @@ struct stmmac_mmc_ops {
 	void (*ctrl)(void __iomem *ioaddr, unsigned int mode);
 	void (*intr_all_mask)(void __iomem *ioaddr);
 	void (*read)(void __iomem *ioaddr, struct stmmac_counters *mmc);
+	void (*read_pfc_counters)(void __iomem *ioaddr,
+				  struct stmmac_counters *mmc);
 };
 
 #define stmmac_mmc_ctrl(__priv, __args...) \
@@ -633,6 +635,8 @@ struct stmmac_mmc_ops {
 	stmmac_do_void_callback(__priv, mmc, intr_all_mask, __args)
 #define stmmac_mmc_read(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mmc, read, __args)
+#define stmmac_mmc_read_pfc_counters(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mmc, read_pfc_counters, __args)
 
 struct stmmac_est_ops {
 	int (*configure)(struct stmmac_priv *priv, struct stmmac_est *cfg,
diff --git a/drivers/net/ethernet/stmicro/stmmac/mmc.h b/drivers/net/ethernet/stmicro/stmmac/mmc.h
index 1cba39fb2c44ccce9a1ebd7d893fed112bb5e76f..05840e254aecec3f041cc31aac8855193d95794e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/mmc.h
+++ b/drivers/net/ethernet/stmicro/stmmac/mmc.h
@@ -11,6 +11,8 @@
 #ifndef __MMC_H__
 #define __MMC_H__
 
+#include <linux/dcbnl.h>
+
 /* MMC control register */
 /* When set, all counter are reset */
 #define MMC_CNTRL_COUNTER_RESET		0x1
@@ -22,6 +24,12 @@
 #define MMC_CNTRL_PRESET		0x10
 #define MMC_CNTRL_FULL_HALF_PRESET	0x20
 
+/* PRMMCSEL[18:16]: pages the per-priority counter window onto one of
+ * the eight banks
+ */
+#define MMC_CNTRL_PRMMCSEL_SHIFT	16
+#define MMC_CNTRL_PRMMCSEL		(0x7 << MMC_CNTRL_PRMMCSEL_SHIFT)
+
 #define MMC_GMAC4_OFFSET		0x700
 #define MMC_GMAC3_X_OFFSET		0x100
 #define MMC_XGMAC_OFFSET		0x800
@@ -137,6 +145,9 @@ struct stmmac_counters {
 	unsigned int mmc_rx_packet_smd_err_cntr;
 	unsigned int mmc_rx_packet_assembly_ok_cntr;
 	unsigned int mmc_rx_fpe_fragment_cntr;
+
+	unsigned int mmc_tx_pfc_prio[IEEE_8021QAZ_MAX_TCS];
+	unsigned int mmc_rx_pfc_prio[IEEE_8021QAZ_MAX_TCS];
 };
 
 extern const struct stmmac_mmc_ops dwmac_mmc_ops;
diff --git a/drivers/net/ethernet/stmicro/stmmac/mmc_core.c b/drivers/net/ethernet/stmicro/stmmac/mmc_core.c
index d81581dfa1a7e594bf97167ee00f36032eaa412b..ab723ad469f50e4cac2d9a9e1e298711a8d2eae1 100644
--- a/drivers/net/ethernet/stmicro/stmmac/mmc_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/mmc_core.c
@@ -156,6 +156,8 @@
 #define MMC_XGMAC_TX_LPI_USEC		0xa4
 #define MMC_XGMAC_TX_LPI_TRAN		0xa8
 
+#define MMC_XGMAC_TX_PER_PRIO_PFC	0xd8
+
 #define MMC_XGMAC_RX_PKT_GB		0x100
 #define MMC_XGMAC_RX_OCTET_GB		0x108
 #define MMC_XGMAC_RX_OCTET_G		0x110
@@ -185,6 +187,8 @@
 #define MMC_XGMAC_RX_DISCARD_OCT_GB	0x1b4
 #define MMC_XGMAC_RX_ALIGN_ERR_PKT	0x1bc
 
+#define MMC_XGMAC_RX_PER_PRIO_PFC	0x1dc
+
 #define MMC_XGMAC_SGF_PASS_PKT		0x1f0
 #define MMC_XGMAC_SGF_FAIL_PKT		0x1f4
 #define MMC_XGMAC_TX_FPE_INTR_MASK	0x204
@@ -597,8 +601,31 @@ static void dwxgmac_mmc_read(void __iomem *mmcaddr, struct stmmac_counters *mmc)
 			     &mmc->mmc_rx_icmp_err_octets);
 }
 
+static void dwxgmac_mmc_read_pfc_counters(void __iomem *mmcaddr,
+					  struct stmmac_counters *mmc)
+{
+	u32 value = readl(mmcaddr + MMC_CNTRL);
+	int prio;
+
+	for (prio = 0; prio < IEEE_8021QAZ_MAX_TCS; prio++) {
+		/* The counter registers are banked based on PRMMCSEL. We
+		 * rely on holding the RTNL mutex to avoid interference
+		 * when reading the stats.
+		 */
+		value &= ~MMC_CNTRL_PRMMCSEL;
+		value |= prio << MMC_CNTRL_PRMMCSEL_SHIFT;
+		writel(value, mmcaddr + MMC_CNTRL);
+
+		mmc->mmc_tx_pfc_prio[prio] +=
+			readl(mmcaddr + MMC_XGMAC_TX_PER_PRIO_PFC);
+		mmc->mmc_rx_pfc_prio[prio] +=
+			readl(mmcaddr + MMC_XGMAC_RX_PER_PRIO_PFC);
+	}
+}
+
 const struct stmmac_mmc_ops dwxgmac_mmc_ops = {
 	.ctrl = dwxgmac_mmc_ctrl,
 	.intr_all_mask = dwxgmac_mmc_intr_all_mask,
 	.read = dwxgmac_mmc_read,
+	.read_pfc_counters = dwxgmac_mmc_read_pfc_counters,
 };
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index b9d3d54311ca2769681a81879bb8edba8a504769..46188aaccfd3660e643640ef7e3c116a6f8befa3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -262,12 +262,21 @@ static int stmmac_ieee_setpfc(struct net_device *ndev, struct ieee_pfc *pfc)
 static int stmmac_ieee_getpfc(struct net_device *ndev, struct ieee_pfc *pfc)
 {
 	struct stmmac_priv *priv = netdev_priv(ndev);
+	int i;
 
 	/* The capacity is the constant TC capacity, not state */
 	pfc->pfc_cap = min_t(u8, priv->plat->tx_queues_to_use,
 			     priv->plat->rx_queues_to_use);
 	pfc->pfc_en = priv->pause.pfc_en;
 
+	if (priv->dma_cap.rmon && priv->hw->mmc->read_pfc_counters)
+		stmmac_mmc_read_pfc_counters(priv, priv->mmcaddr, &priv->mmc);
+
+	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++) {
+		pfc->requests[i] = priv->mmc.mmc_tx_pfc_prio[i];
+		pfc->indications[i] = priv->mmc.mmc_rx_pfc_prio[i];
+	}
+
 	return 0;
 }
 

-- 
2.47.3

