Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310850;
	b=xKk27yithgPaxWKU1joKJKaUGZ1TXBwflI8CFvICsPbMVkVb2DMpqrg/XEKySEkl8u+q
	 akYZLirCNav47Cjvv5EN8HUZ5wu0tbP86pgx7ZoITXQtMxsYVs2VKZk7kKFZi0Knzg/oX
	 /V1WI68L5x6IuD0sUxTyExXBZwVQEA4NjTWAhQRmn+sFXJRbmH7m26o9iwMA77gRJdPaA
	 o5zZzQLxpxcOaraTawjNIJ6ai7F38f4xPLKxYLETLx13e2XA4C0H3JgJkUQ65SDbIDpMG
	 m4mFrKy+Qp+QnuBjMjTQSsCRsYUJJI6NAulYGI3bcB2a+L6Opan0CKwVzzO2Ag7JA0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEpx+ziGN5XnAjyMbafLEz+BItSXaFXAuCBklKML4XY=;
	b=Zl0yK+8R9sjBFcSeCLCUI889MPWN6gogEsB5KvlMhTJKTTZwnJbYN4fEUWgB1S8FL1Za
	 avjlu4wgkqdzbN/r4u4J8a+eJc/C+wGLyMtSkeYoPKaqNB7NuVfRFo/zvbcC10JaReKBj
	 n0mvPGxDsLGozz1MrYfhCq2qBuecEl7tVNazgJKBXClNeUjvNheSRhpHJjOpW7neZpHsY
	 REYn7gG9/iD0IAPWb3HAT7UCXmoz4Z7qijwHpk2ljR+naz225gaC45XoNVYPERQ+lBHJS
	 HbHD+bGAgLNR4T4jt/eywC/HlNf/9aRrKCln5n/ayB3uDxUZGDhxsqZfDbU2CMToAlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Aq8wUm/Z";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E9B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E9B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aq8wUm/Z
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b586179dso129333a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310848; x=1797915648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEpx+ziGN5XnAjyMbafLEz+BItSXaFXAuCBklKML4XY=;
        b=Aq8wUm/ZSflCoCtj9RYc2KsTfGpF0UIxh0iMDkkECw/vFYxL3HjqEAp27BnBHbgQNK
         iw9VeRC1+FMKKmMCAcvcf6JP9lzldF8X5Kn0Bx8sFlMK7DkiTwNY3HO7LyNLQ4c+MNlo
         gwyETF1D/24ZuvaSgRVZpPIWAxhuEku+JolTZV4O6fpfoeWOkIgis1965lnOp/xfETol
         huu8x9op07XNcYM+oTgyhogGg1EC0Y4ZxsagXDINkio4DHdVK677FNRm6SwHExKMfIM1
         K5Ayrz3HbmLqrXW7bJi0lXYZS71vsCIHVwVsa+61kXpxse2pgyL7dRzz0aOVJv9jkqCP
         b4XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310848; x=1797915648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEpx+ziGN5XnAjyMbafLEz+BItSXaFXAuCBklKML4XY=;
        b=hgG978djWQ1n3cPrvIpeuHsSEXRmAj9Dd6djUgjoIca2tHENolj+Jh28Z8pEMlU1rC
         tWqjYi3oJv0D3KxCwklZ4JOOtcnvjZXJQGuSVp+u7krpIyAsyADlfARpfnIQXNeMxZaF
         qbjLpQESKnyQIsMefakcEA+fy+0SKzqnKaK0Z1rEEbSw+aRkqIyeaEPgsduhcm6ZZZKX
         j5QnPnpUTkUO24bXFyI4I18Rsu31dop64H2sT41gUmNwFAlNItHzYXLxymhJD9rtOik8
         fg5dcF61oVl68K4BtyKZAf3pW6r9Dz0HlsJbGxL+2gadSd96ExNbwxtlQTS9bMtMJ8qu
         EZnQ==
X-Forwarded-Encrypted: i=1; AL+hErHk9c73UT1nxLVDcOn8jg5BI0s25IIkvjjq/JWml0dbhHAHMMeWBx51sfnlz1/7gZFCBUJc5KFW8kyRZCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHD9JMrg3UjwYcbyiAcdgGy9FS2zYrrg1UhEq0woiVjmvyN3yN
	ZepwMm7qG2FBofTBvlhMA1jSHAb9OO02UozhIsHvrUNcDv5ibEYL6+cc
X-Gm-Gg: AZFdTZf1PY2xWfkKMfQOmHpBF7tfNysKmxkNMt+j9eIiYdsym7zNlK40RyZixI3DOTW
	5qQ1YIGRTRZUCST282Uv9cYfFORVi/lrq6DfdOlXmKDGrYZEv2TF6V6APumJpSFo1HO1GgUmhY1
	MeIx/hsUP2MFtHFlAxDMyEFEu1Y/H/YgNvDGT2noF+pjuKtoiP7tgJMhLwiXnkzd5uoxCldSiOi
	/Ipm2sm0MleIEcaKCaP0gP57qE2Y8PoWxPnIgr8U3H8HCeFpqgqHkrHIhw97wU0cJeRYY2gbCh+
	jZIaxLzv4Ba0INJZ82t4xl5ReHtz83pW1qgTvOhxyrkEbd5WVkG7LM0nYVQ7vyOJpzwl8EYH8uk
	W/2GhlpcnPa5ai0rKtzeZNlu2lj/9mpkz54a6ynKwFpQJMyUzX6ZLHTkshD+s37St8LSPLCSa5Q
	/DcxiOfIScdPVzaxqaIhm6ebx1bHYZorT1uyd6/MrItwY+qu5ubzPNkECcm2XSZs1JF0+CQQjGG
	kMF9r7DSMpU78OOJaUoZD22YUg56vKHmeNmP0fiTzUNeyqPUqCyu0uQtw8NOPJ03DMwiuD16SiF
	FqjhazA8oG6/Iteh5V+TojFBCtazttNv7GKev691onO8wHubG0KeESL3gm0vSx7ybUfyHfu16nL
	WKzJCl0vSwRHt/j7yZ9upv9C2s50374gZD7rmhf7SF6YE3a6h4cMiFs3ViKdYiHpiS4kh38Zhdy
	TqIFxxI3k87nA9Ew==
X-Received: by 2002:a17:90b:33c1:b0:3b0:99f8:72f4 with SMTP id 98e67ed59e1d1-3b9319acdb7mr809084a91.23.1797310848063;
        Mon, 14 Dec 2026 21:00:48 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:47 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v4 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 13:00:29 +0800
Message-Id: <20261215050030.1809001-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215050030.1809001-1-shunsheng1218@gmail.com>
References: <20261215050030.1809001-1-shunsheng1218@gmail.com>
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

When the interface is down, fec_enet_clk_enable() gates clk_ptp before
runtime PM gates clk_ipg and clk_ahb.  Accessing ENET/PTP registers while
these clocks are off can hang i.MX6SX and i.MX8MQ systems, as noted in
commit 91c0d987a978 ("net: fec: ptp: avoid register access when ipg clock
is disabled") and commit 6a4d7234ae9a ("net: fec: ptp: avoid register
access when ipg clock is disabled").

Five paths still access PTP registers without checking fep->ptp_clk_on:
fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_perout(),
fec_ptp_pps_disable(), and fec_pps_interrupt().

In addition, fec_stop() re-arms FEC_TCSR via fec_ptp_restore_state()
when PPS is enabled, and writing 0 to FEC_ECNTRL on
FEC_QUIRK_HAS_MULTI_QUEUES parts does not reset FEC_TCSR.  On dual-FEC
SoCs sharing clk_ptp (such as i.MX6SX), closing one interface while the
other stays up leaves the shared PTP counter running, so an armed
FEC_TCSR can keep asserting the level-triggered PPS IRQ while
fec_pps_interrupt() returns IRQ_NONE.

Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
before disabling clk_ptp:
- Track whether local driver PTP state is initialized and eligible for
  channel use and clock-off/stop cleanup via fep->ptp_present under
  fep->tmreg_lock (set in fec_ptp_init() before ptp_clock_register(),
  and cleared on registration failure or in fec_ptp_stop()).  This keeps
  fec_probe()'s failed_clk_ipg unwind MMIO-free after clk_ipg is disabled
  without clearing fep->ptp_clock.
- Disarm FEC_TCSR by writing FEC_T_TF_MASK and reading back until TF,
  TIE, and TMODE clear across the 1588 clock domain, clear
  fep->perout_enable and fep->ptp_clk_on (preserving fep->pps_enable for
  reopen/resume), and cancel fep->perout_timer outside fep->tmreg_lock.
- Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() and,
  in fec_ptp_stop(), cancel fep->perout_timer and disarm FEC_TCSR after
  ptp_clock_unregister() drains POSIX clock callers so active or
  in-flight PEROUT requests are cleaned up on driver removal.

Guard all five PTP paths under fep->tmreg_lock when !fep->ptp_clk_on:
- fec_ptp_adjfine(): return -EINVAL.
- fec_ptp_enable_pps(): return -EOPNOTSUPP on enable (or after
  fec_ptp_stop() clears fep->ptp_present); on disable while clock-off,
  clear fep->pps_enable and fep->ptp_saved_state.pps_enable without MMIO
  and return 0.
- fec_ptp_pps_perout(): clear fep->perout_enable and return -EOPNOTSUPP.
- fec_ptp_pps_disable(): cancel perout_timer, and if fep->perout_enable
  was set, clear it and write FEC_TCSR only when fep->ptp_clk_on is set.
- fec_pps_interrupt(): return IRQ_NONE when !fep->ptp_clk_on and call
  ptp_clock_event() after dropping fep->tmreg_lock.

This commit depends on the preceding tmreg_lock conversion ("net: fec:
ptp: replace ptp_clk_mutex with tmreg_lock"), which is also tagged for
stable backporting.

The initial fec_ptp_adjfine(), fec_ptp_enable_pps(), and
fec_ptp_pps_disable() issues were found by source inspection with
AI-assisted analysis.  Wei Fang pointed out fec_pps_interrupt() and
fec_ptp_pps_perout() and clarified the i.MX WoL stop-mode and FEC_TCSR
behavior, and Sashiko flagged the shared-clk_ptp level-IRQ, delayed
perout_timer, clock-off PPS disable, removal PEROUT cleanup, and TCSR
readback cases.

Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware clock")
Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock")
Fixes: 4ad1ceec05e4 ("net: fec: Let fec_ptp have its own interrupt routine")
Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Reported-by: Wei Fang <wei.fang@nxp.com>
Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/sashiko-outbox-256326@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB93388C602C9956393B26A6BB88552@AS4PR04MB9338.eurprd04.prod.outlook.com/
Link: https://lore.kernel.org/all/179684288104.3148.2757972105626924328@kernel.org/
Link: https://lore.kernel.org/all/179723042794.3136.11401010496797351553@kernel.org/
Link: https://lore.kernel.org/all/AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v4:
- Keep fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) with no
  fec_suspend() changes.
- Keep fep->ptp_clock non-NULL in fec_ptp_stop() and track local PTP
  cleanup eligibility with fep->ptp_present under tmreg_lock.
- Follow the existing FEC_TCSR readback convention until TF, TIE, and
  TMODE clear on clock-off and teardown, leaving normal PPS/PEROUT
  disable writes unchanged.
- Cancel perout_timer and disarm FEC_TCSR after ptp_clock_unregister()
  in fec_ptp_stop(), and note the patch 1/3 prerequisite above "---".

Testing: x86_64 and arm64 W=1 build-tested.  fec_ptp.c was tested in
QEMU x86_64 (KASAN + PROVE_LOCKING) with a simulated MMIO, clock-gating,
shared-clk_ptp, and level-IRQ harness; fec_main.c was compile-tested and
reviewed by inspection only, not tested on i.MX hardware.  Broader
PHC/IRQ teardown synchronization in fec_drv_remove() remains separate.
Assisted by AI; reviewed by the author.
 drivers/net/ethernet/freescale/fec.h      |   3 +
 drivers/net/ethernet/freescale/fec_main.c |   5 +-
 drivers/net/ethernet/freescale/fec_ptp.c  | 124 ++++++++++++++++++----
 3 files changed, 108 insertions(+), 24 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 23b2b0ccd6034..3942a5bad5d6a 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,6 +600,8 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
+	/* Local PTP state ready for channel use and clock-off/stop cleanup */
+	bool ptp_present;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
@@ -694,6 +696,7 @@ struct fec_enet_private {
 int fec_ptp_init(struct platform_device *pdev, int irq_idx);
 void fec_ptp_restore_state(struct fec_enet_private *fep);
 void fec_ptp_save_state(struct fec_enet_private *fep);
+void fec_ptp_clock_off(struct fec_enet_private *fep);
 void fec_ptp_stop(struct platform_device *pdev);
 void fec_ptp_start_cyclecounter(struct net_device *ndev);
 int fec_ptp_set(struct net_device *ndev, struct kernel_hwtstamp_config *config,
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index 64814d9a0fde4..bae057d8f7d8b 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2923,10 +2923,7 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		fec_enet_phy_reset_after_clk_enable(ndev);
 	} else {
 		if (fep->clk_ptp) {
-			spin_lock_irqsave(&fep->tmreg_lock, flags);
-			fep->ptp_clk_on = false;
-			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-
+			fec_ptp_clock_off(fep);
 			clk_disable_unprepare(fep->clk_ptp);
 		}
 		clk_disable_unprepare(fep->clk_enet_out);
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 2e634d3effddb..cadc4dc087939 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -112,6 +112,16 @@ static u64 fec_ptp_read(struct cyclecounter *cc)
 	return readl(fep->hwp + FEC_ATIME);
 }
 
+static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
+{
+	u32 val;
+
+	do {
+		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
+		val = readl(fep->hwp + FEC_TCSR(channel));
+	} while (val & (FEC_T_TF_MASK | FEC_T_TIE_MASK | FEC_T_TMODE_MASK));
+}
+
 /**
  * fec_ptp_enable_pps
  * @fep: the fec_enet_private structure handle
@@ -128,6 +138,15 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on || (enable && !fep->ptp_present)) {
+		if (!enable) {
+			fep->pps_enable = 0;
+			fep->ptp_saved_state.pps_enable = 0;
+		}
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return enable ? -EOPNOTSUPP : 0;
+	}
+
 	if (fep->perout_enable) {
 		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		dev_err(&fep->pdev->dev, "PEROUT is running");
@@ -235,6 +254,12 @@ static int fec_ptp_pps_perout(struct fec_enet_private *fep)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on || !fep->perout_enable) {
+		fep->perout_enable = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	/* Update time counter */
 	timecounter_read(&fep->tc);
 
@@ -396,6 +421,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 		corr_ns = fep->ptp_inc + corr_inc;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
 	tmp |= corr_ns << FEC_T_INC_CORR_OFFSET;
@@ -502,8 +531,11 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
 	hrtimer_cancel(&fep->perout_timer);
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
-	fep->perout_enable = false;
-	writel(0, fep->hwp + FEC_TCSR(channel));
+	if (fep->perout_enable) {
+		fep->perout_enable = false;
+		if (fep->ptp_clk_on)
+			writel(0, fep->hwp + FEC_TCSR(channel));
+	}
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
 	return 0;
@@ -562,7 +594,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			perout_stime = timespec64_to_ns(&start_time);
 
 			spin_lock_irqsave(&fep->tmreg_lock, flags);
-			if (!fep->ptp_clk_on) {
+			if (!fep->ptp_clk_on || !fep->ptp_present) {
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
 				ret = -EOPNOTSUPP;
 				goto unlock;
@@ -596,12 +628,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			fep->perout_stime = perout_stime;
 			fep->perout_enable = true;
 
-unlock:
-			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-
-			if (ret)
-				return ret;
-
 			/* Because the timer counter of FEC only has 31-bits, correspondingly,
 			 * the time comparison register FEC_TCCR also only low 31 bits can be
 			 * set. If the start time of pps signal exceeds current time more than
@@ -611,9 +637,16 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			if (delta > FEC_PTP_MAX_NSEC_COUNTER) {
 				timeout = ns_to_ktime(delta - NSEC_PER_SEC);
 				hrtimer_start(&fep->perout_timer, timeout, HRTIMER_MODE_REL);
-			} else {
-				return fec_ptp_pps_perout(fep);
 			}
+
+unlock:
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+			if (ret)
+				return ret;
+
+			if (delta <= FEC_PTP_MAX_NSEC_COUNTER)
+				return fec_ptp_pps_perout(fep);
 		} else {
 			fec_ptp_pps_disable(fep, fep->pps_channel);
 		}
@@ -687,9 +720,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
 {
 	struct net_device *ndev = dev_id;
 	struct fec_enet_private *fep = netdev_priv(ndev);
-	u32 val;
 	u8 channel = fep->pps_channel;
 	struct ptp_clock_event event;
+	irqreturn_t ret = IRQ_NONE;
+	bool pps_enable = false;
+	u32 val;
+
+	spin_lock(&fep->tmreg_lock);
+	if (!fep->ptp_clk_on)
+		goto unlock;
 
 	val = readl(fep->hwp + FEC_TCSR(channel));
 	if (val & FEC_T_TF_MASK) {
@@ -704,16 +743,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
 		/* Update the counter; */
 		fep->next_counter = (fep->next_counter + fep->reload_period) &
 				fep->cc.mask;
+		pps_enable = fep->pps_enable;
+		ret = IRQ_HANDLED;
+	}
 
-		if (fep->pps_enable) {
-			event.type = PTP_CLOCK_PPS;
-			ptp_clock_event(fep->ptp_clock, &event);
-		}
+unlock:
+	spin_unlock(&fep->tmreg_lock);
 
-		return IRQ_HANDLED;
+	if (pps_enable) {
+		event.type = PTP_CLOCK_PPS;
+		ptp_clock_event(fep->ptp_clock, &event);
 	}
 
-	return IRQ_NONE;
+	return ret;
 }
 
 /**
@@ -733,6 +775,7 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 	struct net_device *ndev = platform_get_drvdata(pdev);
 	struct fec_enet_private *fep = netdev_priv(ndev);
 	struct device_node *np = fep->pdev->dev.of_node;
+	unsigned long flags;
 	int irq;
 	int ret;
 
@@ -784,10 +827,17 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 			return ret;
 	}
 
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	fep->ptp_present = true;
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
 	fep->ptp_clock = ptp_clock_register(&fep->ptp_caps, &pdev->dev);
 	if (IS_ERR(fep->ptp_clock)) {
 		ret = PTR_ERR(fep->ptp_clock);
 		fep->ptp_clock = NULL;
+		spin_lock_irqsave(&fep->tmreg_lock, flags);
+		fep->ptp_present = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		dev_err(&pdev->dev, "ptp_clock_register failed\n");
 		return ret;
 	}
@@ -847,16 +897,50 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
 	}
 }
 
+void fec_ptp_clock_off(struct fec_enet_private *fep)
+{
+	bool cancel_timer = false;
+	unsigned long flags;
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on && fep->ptp_present) {
+		/* Disarm compare output and clear pending TF before gating
+		 * clk_ptp.  Keep pps_enable intact for reopen/resume, while
+		 * clearing perout_enable below.
+		 */
+		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
+		cancel_timer = true;
+	}
+	fep->perout_enable = false;
+	fep->ptp_clk_on = false;
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+	if (cancel_timer)
+		hrtimer_cancel(&fep->perout_timer);
+}
+
 void fec_ptp_stop(struct platform_device *pdev)
 {
 	struct net_device *ndev = platform_get_drvdata(pdev);
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 
+	cancel_delayed_work_sync(&fep->time_keep);
+	fec_ptp_pps_disable(fep, fep->pps_channel);
 	if (fep->pps_enable)
 		fec_ptp_enable_pps(fep, 0);
 
-	cancel_delayed_work_sync(&fep->time_keep);
-	hrtimer_cancel(&fep->perout_timer);
 	if (fep->ptp_clock)
 		ptp_clock_unregister(fep->ptp_clock);
+
+	hrtimer_cancel(&fep->perout_timer);
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	fep->ptp_present = false;
+	fep->perout_enable = false;
+	fep->pps_enable = 0;
+	fep->ptp_saved_state.pps_enable = 0;
+	if (fep->ptp_clk_on)
+		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 }
-- 
2.34.1

