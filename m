Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644161;
	b=ST1tQoI2aPK/46SMABDmIup0bNpQYc1G2xbsfiLsbCjMR3F5C8VXBzIPPJKZY3oj7XoP
	 A07nwp/8c6oOBhg+CkslGAFUWWywji1Up0dCAt4et9B+zZ5M9O7SoX4sqsz2cZAY8VIbc
	 VaZBt8Z0X6KBSkMwH4MXGa0B7RZAkVY9mTpioqouDG4LMSj+ApytX1RhQjt6KFi1O4vyL
	 iXQcyLQ6S6zouVik2J802hKuXiGoI9w1x1452DnuNijmUp0okSErZEgJoooj9RhK+fngR
	 ywpQPfd4dqqK7Gu9rVU8srz9vM+9CYP/W5ALqj/9bLsuF5uW7mi+p7HbjaLFq/xAViw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
	b=4EGXf8oQdwoulmzzEBVSxVEpRkv4Uly7ft/2HmAFaTC6SeX8+XLUPn1IEJ09+YQDeSTY
	 IGqFGcHGCJI01u9V8bonj1UlQmJ2cdlB3PmoBOkCf9MAFfFqmCfzg5F70v5m7EuGUwqfg
	 0jin9w6XOIaH/9wt3OPFKi37nksFzTCyGb0InABdAkDyvlxNenRF2itlHpNLTVQoIH/bd
	 wycx9iniSa8kCTwHxIETzkQividdSpNwUmZaSl4amLI5uxXcjqBSvTiwkJ+dv04B0WCVA
	 JtzHq/I+skF4KMESSVjqlC4XoDME7xvzRSwOxMkGjTWdWF4/FWl35SK2kGmE5VjPiCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+GyjViP;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E451606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E451606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+GyjViP
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so320826b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644160; x=1797248960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
        b=s+GyjViP7s3Z4LryI1dVf5Lzf9zqdNzO7AfqAaYtUygsrMnHYgPVbWkRcITj8ITiwJ
         ya+zTNOfFUEuvtBSrZMDAuRo/VRZwzV1K0qOK++r+Ais3wH95aPGtAzOxbMcz4E/kuLL
         v/5i6Kh2em2uTCmVIwF968tmXPUA8l401PgDOHTlDw9fVOMDjffwOIXqN76qmyvee21F
         l8yM7L1mJr4oacw58zZcHKF973C2aJJ3akBM0R4gV4JG3/C7cabhI1FlxzYk3HpoHDer
         ddOU2Pkl2hpcnVqR51RvEq0XlXMsbigaF96GjrrrCkAWianr7Zp9uLBa8GcidYruAgND
         2LrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644160; x=1797248960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLuaaQetuh8AsVVbL2meHYHRDtcK4Yepbwyfu9c8nGo=;
        b=aPe/COR5w4qya/N2W3pgbF+LFq1w0YmzX4N3288mPWGLhj76DoiNiyvASFInw4UFIF
         Wq86XpbMPA4ItyrTXSEpyWqLNLyp6quMUB/3JPugjDFLDRTGPuOFsPzRw4ukeihN2efc
         6WUeJDQYPdLS11P1xX6f7+y4diGwHEb2j/pu1hqXmaLZDvn1G/W3JS8RL5uaIck3T43D
         hE6x/zRcbSA+SchP6y6WEXLdwIX/67zloC/qDcl3zyBk0L5obf/myLQwkCKHrEoTN4y1
         fiS/qJoOlU1HUDR0UZNeLtsN5FA2niQwxl1rUOstdzkZsr2qg1dPnjKj4Fhiju+Uqunb
         IDrQ==
X-Forwarded-Encrypted: i=1; AL+hErGH+fM1sPQYxpeKv2UIj5ixnZ5TTXtyn1bFUjCWn7EKFdZ2ptl5SjgG+VXKycAfCilGn4yJwHEPCZDlr+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CJsEOhyWdXln2h8qJUwlbsx6xi4GHkDLJM+ZZJncaDCZGiCr/
	TkCK0958ZJEEAqxKtZ3D/ld+Fp9XW46y2Qad/dsi8aXpIhoQ19Fac8KO
X-Gm-Gg: AZFdTZe09ZVS7pL0JMb+Rct5ShYY5taaP1eY/aMZfEBkUqdqrNtYtUkyrGIbeKT2Fsi
	M7TpCo3Dj03GVhxblqIC2X4Fh7TLghrjcYmH0Br30xXCrSZy2NpSUc5icX8CebnQt/n0g3DvnyJ
	pBgOxGOCN8laykGeddwcz9e6MJjOzzzJtVASlHe+eb+QBjo6amJ3LO5zQpjXsKgdeeOHBXhm81A
	Mie3g+rhvTY1hu+UcGpmArH/L5XzZCyEmgg2NwF8/Y/gY5TJ6ZvQ4D91409cc8Ps5BRKVP0Ywkh
	IbEVVjkRnj5XiNjcXwDPt2GmV8Dd2SDfPztY1sXubWYo667P/8Fe46JaoPpaCREa5QgIMFSCBpz
	bBCze+BLCBOEKlDarRCB5d39RL8t3m4XNoBIL/quM87VR9L9wTmYaJoUfHqlpbuHFWUc6qSUf1Y
	IeimU0c2TmCF+AEHPs38sehNzfo9w//0QWv6EvlKi5PgcdBp+KlSJKr2/JkfHY42cDyRFprfRvX
	oXcoOefLBBBdcQkLqLB0ell0g6s8V+5nug8jBcHJBemAh6hpOjgGgjA6eRmLFZVuY4+Cg8rEvo5
	7+fNXqVvV0QtjBI667hpmrJeqJidtTKu9fCajU54SI6haqs31+yoA8U4VyyfRpxm29ltrDu9Qb/
	IrtyDzUl4lIy+NIDnKDnoe1wwcp+g5FlsPmWnLNFIktvIOWw=
X-Received: by 2002:a05:6a00:2d21:b0:89e:ba55:119a with SMTP id d2e1a72fcca58-8de2e5ccef8mr10135513b3a.47.1796644159573;
        Mon, 07 Dec 2026 03:49:19 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:19 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/3] net: fec: ptp: replace ptp_clk_mutex with tmreg_lock
Date: Mon,  7 Dec 2026 19:49:04 +0800
Message-Id: <20261207114906.2893788-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207114906.2893788-1-shunsheng1218@gmail.com>
References: <20261207114906.2893788-1-shunsheng1218@gmail.com>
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
clock calls are never made in atomic context: set ptp_clk_on after
enabling the clock, and clear it before disabling.  Clock
enable/disable calls are already serialized by single-threaded
fec_probe() and the RTNL lock in open/close and suspend/resume.

Suggested-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c under concurrent
hardirq, hrtimer, and /dev/ptp0 clock-gating stress (0 warnings).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec.h      |  1 -
 drivers/net/ethernet/freescale/fec_main.c | 29 +++++++++---------
 drivers/net/ethernet/freescale/fec_ptp.c  | 36 ++++++++---------------
 3 files changed, 27 insertions(+), 39 deletions(-)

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
index f7636f23d1ebb..f4152a94cea41 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2892,6 +2892,7 @@ static void fec_enet_phy_reset_after_clk_enable(struct net_device *ndev)
 static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 {
 	struct fec_enet_private *fep = netdev_priv(ndev);
+	unsigned long flags;
 	int ret;
 
 	if (enable) {
@@ -2900,15 +2901,13 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
+
+			spin_lock_irqsave(&fep->tmreg_lock, flags);
+			fep->ptp_clk_on = true;
+			spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		}
 
 		ret = clk_prepare_enable(fep->clk_ref);
@@ -2923,10 +2922,11 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 	} else {
 		clk_disable_unprepare(fep->clk_enet_out);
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
 		clk_disable_unprepare(fep->clk_ref);
 		clk_disable_unprepare(fep->clk_2x_txclk);
@@ -2939,10 +2939,11 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
 		clk_disable_unprepare(fep->clk_ref);
 failed_clk_ref:
 	if (fep->clk_ptp) {
-		mutex_lock(&fep->ptp_clk_mutex);
-		clk_disable_unprepare(fep->clk_ptp);
+		spin_lock_irqsave(&fep->tmreg_lock, flags);
 		fep->ptp_clk_on = false;
-		mutex_unlock(&fep->ptp_clk_mutex);
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+		clk_disable_unprepare(fep->clk_ptp);
 	}
 failed_clk_ptp:
 	clk_disable_unprepare(fep->clk_enet_out);
@@ -5322,7 +5323,7 @@ fec_probe(struct platform_device *pdev)
 	}
 
 	fep->ptp_clk_on = false;
-	mutex_init(&fep->ptp_clk_mutex);
+	spin_lock_init(&fep->tmreg_lock);
 
 	/* clk_ref is optional, depends on board */
 	fep->clk_ref = devm_clk_get_optional(&pdev->dev, "enet_clk_ref");
diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..860f4b6955229 100644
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
+				spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
-				mutex_unlock(&fep->ptp_clk_mutex);
 				return -EOPNOTSUPP;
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

