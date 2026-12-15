Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310844;
	b=UzxxEUN6gGmIHFrfUvtMEdzr2PU3Lf1eXHVyUpH6hjEmI95ymUSmfr65TBn6yESC/Ek6
	 jhxp0pyoRTsmOt0e5EoSIlYHXxK/Xd5tGleqgpIOFh0mld1T8hvMXrShYLHi9MVpkUriC
	 KcwvP9jOm5ICtKzhdEN8Hvzh8OnvL4qi9UwaJYnl2xhwgNjKk9QFEVfy+v9WUyqz3yo4R
	 8n3/zF5zEWSR9j8uq9Xl92b0rCl3V93mrtACw2w4TVs98ZVB/kr6CWJ23HLenJ14Q4+Dd
	 qMp/tjeOD+4Qmo3StDJc+qnSEcIX6LD+nRSRg6vlUnGe0vgTjfO3BIcuMTT9DpZlrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LlpcLMf2mqdoVHTzenez1BUKbRlo9eGarxjBP3jcguk=;
	b=vZC1N4urpirxZXMG3Z09NDOjr7XO/D7DJHX3bQn+oaW/VYeQ5A4kJpkQNIyCN5MESlqc
	 FDD4V7E9cSBgIKYvldxqinq7LI0wQypkFDvEnP43l7LvoFwL4BOJtHvLER8E+7aYuw7eb
	 YVqDbrEJ8YsqzN/xb8avTrnb1XQSOt40eDwWelM0s+Tf2TABgbxjOoSHCLno6bAopN3hp
	 7wSLGgQwKMeWvS6z3W0gUJIXun1ncw+7fSKPbjXOxjixIRwfvgeUaJhvDi2kaPMc4xRCo
	 B3xeNfADIV0I9i0FnbEuKdWK+g6AkOovApuYjrB0ceFWCGrHcvMJU0ivo03Z7InIepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxsvXm+u;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE76606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:00:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE76606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxsvXm+u
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e62bd929acso148815b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310843; x=1797915643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlpcLMf2mqdoVHTzenez1BUKbRlo9eGarxjBP3jcguk=;
        b=bxsvXm+u9psYugoeBi2gmPqNJhhay4Cnq6sxLntiYAXC9Jv6s44ckh7sZPwQPG/gxP
         htJquOoR7XetRp9mjQLFI9fd4oo3ZW50q0bL6c4iZcUb9SUnewTtcNv12zj9XvrgFXJo
         Y7mQbDDA6WgzciBwI3kKjFskqbJ6lo99CytMnkIiuxFbHm1VWQeXEB6ygRcReokUDCaD
         oW7ae5Pz7Oatk7tYU3OsD9JY2FOf+zjGhpW8c3UfsHNJhlR3Uun1m743EoX9b6G3xKaF
         tA97qRQhc6v4JllEekPmX0WGkC8RgPS67ZhHmlnBTF8T6duNS1UoII+2EkWTpjayl4Qy
         y8oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310843; x=1797915643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlpcLMf2mqdoVHTzenez1BUKbRlo9eGarxjBP3jcguk=;
        b=eDwd5RyNxuOYCl28rpvaKPIby8NSHYBV8bWQm3J1g1NyZTuRiqrwcBbfh4r2hjzqbj
         BXoDIWAX6RAq8sWxEPWMVrrXBJJDGmGE/eYKMwJ1CVOZKQtPhaMh//xtM1yyOG51ZCnN
         NkenfYrhtuHUr/HEVMDF4CQw3tqB5EP9B50aCqK1nkbAoQ2AoAdzSFrlEdidNXDPd8mr
         c9EzCfYTgJ8HMmB1Hxv/H8CT3aHT1Ea9iFhyOiiN4AewYrzhYdIDGV0+ubCehJJx60Ez
         7cy8at0y8uGjFGCihrULgeE5mYzflqUMO1TQh3GlftNxWdWU3jWnXCCO/Henb2ICYbVu
         z0RQ==
X-Forwarded-Encrypted: i=1; AL+hErGIZlUCCSUi5PFSdpIYCrTZte/PD486TXDSpO+G5OAQGXhhHPaqZu3dhmMd0S5lIvM7CrGSIiebNL5YOhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ4mcO9shP4sPkLh+Yh83eXeNeOh92C89AablR8S7VfwXlGO3p
	P/7FuyEi3fmOhvov7EBmFSqply5QNpilgzI3xKm3mSlxa9GiHl1TqwSs
X-Gm-Gg: AZFdTZem+GMV2S2u91U25YoFDBmw5GzAg1xhlK9ttxtdY1sBTsZliSJCXCqbrf5kS49
	eItFqMeY0rfhu0Rv9OATz999+YD86sqgpa6GY+Zr9w/2TgKAxaahlrlPgpE7sq8QcWqYHmPBZ3b
	PvF+AWv6vokV1GEBqeRCxS1h6Cf3xEzZWMesaUKKkVQC0fZ0AqtV8FBPA8FL4Qma2k803NMdtoW
	NE1LjQhnulkWs6ITon2i2vrOnHx+XFxAH117RoIxSqELkAHP4ndZXx1a89cg8uvyMwRn9252JjF
	QN1c43ndKT3fAhBM8DLbw3sprMbHePjRHk+7iCHQZt5Y63JX6FcV1nBI9fLElWYpx5BgnbSXWCw
	4ixgxK4qsC+nC5bhSo7QEoUmBcv+rJhnJ7ahciXsdj7eAVjVZhbo+5xWgGH9Ib5RJ1AxCtTQt4s
	QKZ1WbTYjpocZ/XqQqZCEr0x52zUj9iSNfds5gB0xUY8i0GPTFHLN4DGYtoEAXTUhXBiKdj0Yfm
	+tvI9ncovpOanzNvkRybFEMKtrEFnn5TR1Ql9s/Fy89czxMuiw4qzZe4dGEPk2ppeFpWyuXv5Ff
	iIS0RCit+HwlOJEeQyln9X9DNG1+iHCLiv0yucV5ZY+qLwq5tp3TmcVMcslf0indmMm9ht4ILRu
	N9G6T7URB/N6pyspegF/zJrMZHrsUlp2SdVzsRMNx7tmZVY6gR4shboPoAFk05ALdkHRn
X-Received: by 2002:a05:6a00:b43:b0:8e2:9858:6e88 with SMTP id d2e1a72fcca58-8e9ea9bb277mr6349410b3a.43.1797310842864;
        Mon, 14 Dec 2026 21:00:42 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:42 -0800 (PST)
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
Subject: [PATCH net v4 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Tue, 15 Dec 2026 13:00:28 +0800
Message-Id: <20261215050030.1809001-2-shunsheng1218@gmail.com>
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

Guarding PTP register accesses in atomic contexts such as
fec_pps_interrupt() and fec_ptp_pps_perout() cannot use the sleeping
fep->ptp_clk_mutex.

Remove fep->ptp_clk_mutex and protect fep->ptp_clk_on with
fep->tmreg_lock instead, initializing fep->tmreg_lock in fec_probe()
before fec_enet_clk_enable() runs.

Keep clk_prepare_enable(fep->clk_ptp) and
clk_disable_unprepare(fep->clk_ptp) outside fep->tmreg_lock so sleeping
clock calls are never made in atomic context: set ptp_clk_on only after
all clocks in fec_enet_clk_enable(ndev, true) succeed, and clear it
before disabling clk_ptp and the other clocks in
fec_enet_clk_enable(ndev, false).  Clock enable/disable calls are
already serialized by single-threaded fec_probe() and the RTNL lock in
open/close and suspend/resume.

Tag this conversion for stable backporting as the prerequisite for the
following atomic PTP clock-gating fix.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v4:
- Add Cc: stable@vger.kernel.org so stable trees pick up this
  prerequisite before patch 2/3 (no Fixes: tag).
 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 32 +++++++++----------
 drivers/net/ethernet/freescale/fec_ptp.c  | 38 ++++++++---------------
 3 files changed, 28 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 8831da37326b2..23b2b0ccd6034 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -600,7 +600,6 @@ struct fec_enet_private {
 	struct clk *clk_2x_txclk;
 
 	bool ptp_clk_on;
-	struct mutex ptp_clk_mutex;
 	unsigned int num_tx_queues;
 	unsigned int num_rx_queues;
 
diff --git a/drivers/net/ethernet/freescale/fec_main.c b/drivers/net/ethernet/freescale/fec_main.c
index f7636f23d1ebb..64814d9a0fde4 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2892,6 +2892,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2900,15 +2901,9 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 			return ret;
 
 		if (fep->clk_ptp) {
-			mutex_lock(&fep->ptp_clk_mutex);
 			ret = clk_prepare_enable(fep->clk_ptp);
-			if (ret) {
-				mutex_unlock(&fep->ptp_clk_mutex);
+			if (ret)
 				goto failed_clk_ptp;
-			} else {
-				fep->ptp_clk_on = true;
-			}
-			mutex_unlock(&fep->ptp_clk_mutex);
 		}
 
 		ret = clk_prepare_enable(fep->clk_ref);
@@ -2919,15 +2914,22 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		if (ret)
 			goto failed_clk_2x_txclk;
 
+		if (fep->clk_ptp) {
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
+			fep->ptp_clk_on = true;
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		}
+
 		fec_enet_phy_reset_after_clk_enable(ndev);
 	} else {
-		clk_disable_unprepare(fep->clk_enet_out);
 		if (fep->clk_ptp) {
-			mutex_lock(&fep->ptp_clk_mutex);
-			clk_disable_unprepare(fep->clk_ptp);
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
 			fep->ptp_clk_on = false;
-			mutex_unlock(&fep->ptp_clk_mutex);
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+			clk_disable_unprepare(fep->clk_ptp);
 		}
+		clk_disable_unprepare(fep->clk_enet_out);
 		clk_disable_unprepare(fep->clk_ref);
 		clk_disable_unprepare(fep->clk_2x_txclk);
 	}
@@ -2938,12 +2940,8 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 	if (fep->clk_ref)
 		clk_disable_unprepare(fep->clk_ref);
 failed_clk_ref:
-	if (fep->clk_ptp) {
-		mutex_lock(&fep->ptp_clk_mutex);
+	if (fep->clk_ptp)
 		clk_disable_unprepare(fep->clk_ptp);
-		fep->ptp_clk_on = false;
-		mutex_unlock(&fep->ptp_clk_mutex);
-	}
 failed_clk_ptp:
 	clk_disable_unprepare(fep->clk_enet_out);
 
@@ -5322,7 +5320,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..2e634d3effddb 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -445,16 +445,14 @@ static int fec_ptp_gettime(struct ptp_clock_info *ptp, struct timespec64 *ts)
 	u64 ns;
 	unsigned long flags;
 
-	mutex_lock(&fep->ptp_clk_mutex);
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
 	/* Check the ptp clock */
 	if (!fep->ptp_clk_on) {
-		mutex_unlock(&fep->ptp_clk_mutex);
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		return -EINVAL;
 	}
-	spin_lock_irqsave(&fep->tmreg_lock, flags);
 	ns = timecounter_read(&fep->tc);
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	mutex_unlock(&fep->ptp_clk_mutex);
 
 	*ts = ns_to_timespec64(ns);
 
@@ -479,13 +477,6 @@ static int fec_ptp_settime(struct ptp_clock_info *ptp,
 	unsigned long flags;
 	u32 counter;
 
-	mutex_lock(&fep->ptp_clk_mutex);
-	/* Check the ptp clock */
-	if (!fep->ptp_clk_on) {
-		mutex_unlock(&fep->ptp_clk_mutex);
-		return -EINVAL;
-	}
-
 	ns = timespec64_to_ns(ts);
 	/* Get the timer value based on timestamp.
 	 * Update the counter with the masked value.
@@ -493,10 +484,14 @@ static int fec_ptp_settime(struct ptp_clock_info *ptp,
 	counter = ns & fep->cc.mask;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	/* Check the ptp clock */
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 	writel(counter, fep->hwp + FEC_ATIME);
 	timecounter_init(&fep->tc, &fep->cc, ns);
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	mutex_unlock(&fep->ptp_clk_mutex);
 	return 0;
 }
 
@@ -566,13 +561,12 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			start_time.tv_nsec = rq->perout.start.nsec;
 			perout_stime = timespec64_to_ns(&start_time);
 
-			mutex_lock(&fep->ptp_clk_mutex);
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
 			if (!fep->ptp_clk_on) {
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
-				mutex_unlock(&fep->ptp_clk_mutex);
-				return -EOPNOTSUPP;
+				ret = -EOPNOTSUPP;
+				goto unlock;
 			}
-			spin_lock_irqsave(&fep->tmreg_lock, flags);
 
 			if (fep->pps_enable) {
 				dev_err(&fep->pdev->dev, "PPS is running");
@@ -604,7 +598,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 
 unlock:
 			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-			mutex_unlock(&fep->ptp_clk_mutex);
 
 			if (ret)
 				return ret;
@@ -681,13 +674,10 @@ static void fec_time_keep(struct work_struct *work)
 	struct fec_enet_private *fep = container_of(dwork, struct fec_enet_private, time_keep);
 	unsigned long flags;
 
-	mutex_lock(&fep->ptp_clk_mutex);
-	if (fep->ptp_clk_on) {
-		spin_lock_irqsave(&fep->tmreg_lock, flags);
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on)
 		timecounter_read(&fep->tc);
-		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
-	}
-	mutex_unlock(&fep->ptp_clk_mutex);
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
 	schedule_delayed_work(&fep->time_keep, HZ);
 }
@@ -771,8 +761,6 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 	}
 	fep->ptp_inc = NSEC_PER_SEC / fep->cycle_speed;
 
-	spin_lock_init(&fep->tmreg_lock);
-
 	fec_ptp_start_cyclecounter(ndev);
 
 	INIT_DELAYED_WORK(&fep->time_keep, fec_time_keep);
-- 
2.34.1

