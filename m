Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904601;
	b=uCtWSPCj2NZCLvnVPolVPjJU1xbkDaZjHQBRQuMTQviw2zbc6rmYSIvN1MX+XHHWNcev
	 FLu5DY/K8XqdhuquDo3ovhNMxNAl44mg0mT+EGd+8MzYZWSFMw6szZ/zAcifTOS+tdsJO
	 aq0AQsCqtvfFxUG4InNbGlrKXKWYwFrT7vPXUXGaIGVTPcs2JqB1CjmDd/cnTE93ciVEG
	 SNdWMqlU66LNcP9uWchHPWZowwbVpBKge2z5ybbJUA3/vFc+8cy65N7juVSob8G43iczS
	 yGRXpt5NU9LbfyWuXmHWJKM2/QinOgcwAbQtvEkMfbPBLf+Iw9aXKPvWhXNeBgM/1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F4vBVRB2Yp+Pp734JofcH+zokWbgdQ9dHtH4MCWdfMc=;
	b=ZKe7pW/sKwNKbk7Pr3MVB9P0ew0xU7OyLDVvqyTQmhWUOFz4vhLNP1MPbhIrfIsKK+wA
	 2MCZY/GOsj+qMCIgSBBIZaRQ6nN6gDx0DGZUi7aPFgSSdbjO0//4EJPmYb5kNwuuZ4ETB
	 ZAwBkKpeAnTFbweEzcALfat0h43qcNGzjcAZNDdwe2/erRkxVm9OCqQBL/j3q9Zewy5Hp
	 O9hPHNQiiccdNfYk1GH2Lg1g1UrrBNO9YnMpFHWyt4P/VdHqMOs4nMfcEmB8p7/uXvTeV
	 EOJ/TdVjEq6z8x04/0Zh5rsPeu5EgwiimfywRbubClVFyTWMgiuOHMrGBKIFtpcI81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HocYtw6z;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC6B606A33F
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC6B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HocYtw6z
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso609120eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904600; x=1798509400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F4vBVRB2Yp+Pp734JofcH+zokWbgdQ9dHtH4MCWdfMc=;
        b=HocYtw6zmtx1oHlboFa/a1q9zU6B+IxchZf16hPIbMrgNj+T0hH16Rza+IYqBmuRC5
         kNbYBV+YUmBatCajWVczHgUkMx1xYzvGjm923YHUtPyzBurnpBF6gBghtMKEGpxSzfyW
         m2S5bWaRRbfrFpzPOC72u+TuCGu2SXn4D2X3pqFFqsbVWIutfZZ607QgbSXMziYB0AbO
         mTteAW1BhO0inmuh/MtsGGzQG9uH9BXKFlV08O6OlvmcHPmzF06CSoJbWx8jI/Mu3OkM
         kEPtSXS3odyQCO+lxiq3aZcNaucL0pJEc1w788rKyq8ncVpL7d0b6n6VopKts98338FH
         6cjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904600; x=1798509400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F4vBVRB2Yp+Pp734JofcH+zokWbgdQ9dHtH4MCWdfMc=;
        b=caJGKpIHt6bmAwQtm9rqwdpmIhQOTtcpGiSG48q4hk2YRShOBFRh/9B0X+HEt9UolD
         1Qk2nuEQqJQIh+h1jCqamBSvrNQFecXW8TxV7kiCmRdewiJW+WJrxZ5UJCjCr89nlHiQ
         BcvQTKoYZeFkW0Woz6cQFym9r78dGqIdhoYnCk9ql2wIKbURB7IkslpUhdYBDAmNoG0q
         zZ3idu7Pk/fdA/8CTjvqDQFrw//y4p3hcKVMgt098t86XHmPthx94BR1piCM+eB3RqvJ
         FOlvceAuk09GiRB1wc3F5omswd0gxTqaK+63beusSHzNfzUVwIn+nGoCGKIyjgGBCCpL
         CnMQ==
X-Forwarded-Encrypted: i=1; AL+hErFzWpkEJWi4nGd6QCHjnUVsq38a1wcHJ0DinkEqogGBiRugIIcjxn0q8Tdyu3KdY0JKL3Alm4R8PW/Iep4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHezdGypOyQW3iV7F218Ph6locL8nuQIldE0Txacu9AUaPBY/43
	7lYn0HrNKy+Kbd6KvV+MLELtoNs6mptB2/rUrTK+WTHwfthzG9gJ4ogN
X-Gm-Gg: AZFdTZd57wtlNJ0Fg43hhFxpnYXD+lF+Zmbud9n3vL0zglHogoPhrtK5k6d7pNSal0d
	1wkOkIH8fD3aYWLauYL5rryMP/go+hx0W4jf03rvSjlNcricbZKNEpcmFko9jrmo1/joOJjX01d
	WjGM1Af6USRHsTD34CnclxWWegrvOrUhmXqUbqVS+xZyQqpyT/mKgqA8xi18NkL5PnKar9dXBH2
	0+6cQdFh210uwZ4+sZEcpzib9yhAx/K+3VaEFCVxMwz26S+pFnDRXwzjSCy5/7fdf5FQ+rfFijW
	+8kaTiGKwc75EtpPsgpXv71/0DkAwwzt6oC5d+J++VS/WCxVTB69quv1P73JSBOvK32yhdiCpZD
	1kdwoH3xUe5STzeLioVKzifXnLUtiDwQkRBZQhFOKwCZklnqW4EBcJzjEzTuz6RCPawbuAki0hZ
	R1rWRsG76lZfSR/mRnnZe8AJR9AKFLk3UvN8DUYY2KL2+yTqcltufhIC5mu5BZjwNqNJLqLHvXu
	Ud/do0MLIc7wDbDS1iEfZYcYwkc/ftLnyT60wrCZnB3j4Hww7pKm+578UChgvgy/NjGuclUxITl
	jR2VWJYMxwsCDercL0elEGfyF65UMdO2B9tvbSMx+3jUFnjMENnD7P2rq1UWHQn0RhijmuVq1qc
	+pU05XYk5inaBbtcAFWBmJ8T3bNzgOgadhUBYI2aq95anveeMN+x4BgPc9vTXxdGAlFRc
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr688182eec.7.1797904599333;
        Mon, 21 Dec 2026 17:56:39 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:38 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>,
	Frank Li <frank.li@nxp.com>,
	Shenwei Wang <shenwei.wang@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v5 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 22 Dec 2026 09:56:23 +0800
Message-Id: <20261222015624.1526804-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222015624.1526804-1-shunsheng1218@gmail.com>
References: <20261222015624.1526804-1-shunsheng1218@gmail.com>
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
- Track local channel/cleanup state with fep->ptp_present.  Initialize it
  before PHC publication, keep registration-error and stop transitions
  synchronized, and reject new PPS/PEROUT enables after stop.  The flag
  also keeps probe unwind MMIO-free after clk_ipg is disabled and prevents
  fec_ptp_restore_state() from re-enabling PPS after fec_ptp_stop().
- Write FEC_T_TF_MASK and poll only FEC_T_TMODE_MASK to verify channel
  disable across the 1588 clock domain (TIE updates immediately), clear
  perout_enable and ptp_clk_on before gating clk_ptp while preserving the
  requested PPS state for reopen/resume, and cancel perout_timer outside
  the spinlock.
- Start perout_timer under tmreg_lock.  In both fec_ptp_stop() and the
  ptp_clock_register() error path, call fec_ptp_stop_outputs() to close
  channel admission, clear PPS/PEROUT state, and disarm FEC_TCSR under
  tmreg_lock, then cancel perout_timer before unregistering the PHC (or
  unwinding probe).  Keep ptp_clock pointer handling unchanged; broader
  PHC/IRQ object lifetime remains separate.

Guard all five PTP paths under fep->tmreg_lock when !fep->ptp_clk_on:
- fec_ptp_adjfine(): return -EINVAL.
- fec_ptp_enable_pps(): reject PPS enable requests with -EOPNOTSUPP when
  the PTP clock is disabled or the local PTP output state is inactive;
  on disable while clock-off, clear fep->pps_enable and
  fep->ptp_saved_state.pps_enable without MMIO and return 0, preserving
  the existing PPS disable semantics.
- fec_ptp_pps_perout(): clear fep->perout_enable and return -EOPNOTSUPP
  when !fep->ptp_clk_on or !fep->perout_enable (a concurrent disable can
  clear perout_enable while pps_enable is also 0).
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
Link: https://lore.kernel.org/all/AS4PR04MB9338186FE9722C04EA90955088592@AS4PR04MB9338.eurprd04.prod.outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v5:
- Poll only FEC_T_TMODE_MASK in fec_ptp_disarm_tcsr() (per Wei Fang).
- Add a comment explaining the !fep->perout_enable cancellation check
  in fec_ptp_pps_perout().
- Drop the unnecessary lock around the pre-publication
  fep->ptp_present = true assignment in fec_ptp_init(), and clarify
  fep->ptp_present as local channel/cleanup state.
- Extract fec_ptp_stop_outputs() to perform single-stage admission
  closing, state clearing, TCSR disarm, and hrtimer_cancel() before
  ptp_clock_unregister() in fec_ptp_stop() and on ptp_clock_register()
  failure in fec_ptp_init(), eliminating duplicate cleanup stages.

Testing: x86_64 and arm64 W=1 KCFLAGS="-Werror" build-tested; fec_ptp.c
verified in QEMU x86_64 (KASAN + PROVE_LOCKING) across 32 simulated
MMIO/clock/IRQ/teardown scenarios (0 KASAN/lockdep/WARN); fec_main.c
was compile-tested and reviewed by inspection; not tested on physical
i.MX hardware.
 drivers/net/ethernet/freescale/fec.h      |   3 +
 drivers/net/ethernet/freescale/fec_main.c |   5 +-
 drivers/net/ethernet/freescale/fec_ptp.c  | 128 ++++++++++++++++++----
 3 files changed, 110 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 23b2b0ccd6..3942a5bad5 100644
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
index 804bad7fb1..6568954534 100644
--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -2928,10 +2928,7 @@ static int fec_enet_clk_enable(struct net_device *ndev, bool enable)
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
index 2e634d3eff..268715f764 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -112,6 +112,34 @@ static u64 fec_ptp_read(struct cyclecounter *cc)
 	return readl(fep->hwp + FEC_ATIME);
 }
 
+static void fec_ptp_disarm_tcsr(struct fec_enet_private *fep, uint channel)
+{
+	u32 val;
+
+	/* TMODE updates are synchronized to the 1588 clock domain. */
+	do {
+		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(channel));
+		val = readl(fep->hwp + FEC_TCSR(channel));
+	} while (val & FEC_T_TMODE_MASK);
+}
+
+static void fec_ptp_stop_outputs(struct fec_enet_private *fep)
+{
+	unsigned long flags;
+
+	/* Block new PPS/PEROUT enables before draining the timer. */
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	fep->ptp_present = false;
+	fep->perout_enable = false;
+	fep->pps_enable = 0;
+	fep->ptp_saved_state.pps_enable = 0;
+	if (fep->ptp_clk_on)
+		fec_ptp_disarm_tcsr(fep, fep->pps_channel);
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
+	hrtimer_cancel(&fep->perout_timer);
+}
+
 /**
  * fec_ptp_enable_pps
  * @fep: the fec_enet_private structure handle
@@ -128,6 +156,15 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 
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
@@ -235,6 +272,13 @@ static int fec_ptp_pps_perout(struct fec_enet_private *fep)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	/* A cancelled PEROUT request must not re-arm the shared channel. */
+	if (!fep->ptp_clk_on || !fep->perout_enable) {
+		fep->perout_enable = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	/* Update time counter */
 	timecounter_read(&fep->tc);
 
@@ -396,6 +440,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 		corr_ns = fep->ptp_inc + corr_inc;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
 	tmp |= corr_ns << FEC_T_INC_CORR_OFFSET;
@@ -502,8 +550,11 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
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
@@ -562,7 +613,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 			perout_stime = timespec64_to_ns(&start_time);
 
 			spin_lock_irqsave(&fep->tmreg_lock, flags);
-			if (!fep->ptp_clk_on) {
+			if (!fep->ptp_clk_on || !fep->ptp_present) {
 				dev_err(&fep->pdev->dev, "Error: PTP clock is closed!\n");
 				ret = -EOPNOTSUPP;
 				goto unlock;
@@ -596,12 +647,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
@@ -611,9 +656,16 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
@@ -687,9 +739,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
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
@@ -704,16 +762,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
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
@@ -784,10 +845,14 @@ int fec_ptp_init(struct platform_device *pdev, int irq_idx)
 			return ret;
 	}
 
+	/* Initialize admission state before publishing the PHC callbacks. */
+	fep->ptp_present = true;
+
 	fep->ptp_clock = ptp_clock_register(&fep->ptp_caps, &pdev->dev);
 	if (IS_ERR(fep->ptp_clock)) {
 		ret = PTR_ERR(fep->ptp_clock);
 		fep->ptp_clock = NULL;
+		fec_ptp_stop_outputs(fep);
 		dev_err(&pdev->dev, "ptp_clock_register failed\n");
 		return ret;
 	}
@@ -847,16 +912,35 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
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
 
-	if (fep->pps_enable)
-		fec_ptp_enable_pps(fep, 0);
-
 	cancel_delayed_work_sync(&fep->time_keep);
-	hrtimer_cancel(&fep->perout_timer);
+	fec_ptp_stop_outputs(fep);
 	if (fep->ptp_clock)
 		ptp_clock_unregister(fep->ptp_clock);
 }
-- 
2.43.0

