Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882994;
	b=UKhKoDqF0XgDY8wgH0iCjyjuQNXdZue/zWGmyQAcg7CApnS5rRTkBUqesYROtR4yN0Up
	 ZM/HDROzubgbvRGAiymRnrOGxKZZFRqUf6TFz/SJIbfcseZDXjdHlYD/R5q6fZUwBplAV
	 oh+VjSpskrY7thHL8Fnb9j5pkyhRoLgasGlYjD5HjrRT0fTOvVvT07pk/JDg/LONAJlXA
	 XBVR55UEZMyz9nl5fdTOHjAcEw7Yb+2DbncpxkQDNH8fRd1O1G+xbaWrw2totIeK4DJYw
	 wKmENH477Y1PyBwLfpqXzQufN+95eDdgUJlgeZ1ibviiUdTn4se2cus63nfdH99wQZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXthlpKHYn59DMYK25Q5v2R4SIdS6VLh4foSRDolA+c=;
	b=4zu3fHgqrd15UL5OgUPsIxrz9ODY3iyLGJLokyPQECn10biI/qv5dv+u9jpor5+wlkJd
	 zbwXan4swKDpGqdCMWyzIpha+nW2O1x0R0nY1sGCCaZhq4VoQIbTcuAy4ASQRPVgkuBkK
	 ADltGh+dtUUpgF0xSX2a5FSfxFN5YpExiL+UH+WD1Eh3BWQbDncitNNWQOI0ynIfvm5RG
	 cspj00wRon4wS8pwtCjwBcbsajhydcZyD0EIXVIPZrmsCs1HmJLWxRRG7u15Hn2o+pco+
	 f/DzGwYr9FANlhTy7Jpl5q1ZMigM+wmXgcF16iNfziy7GM2feOotX1Kt5ledPNITZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="asp/y3WF";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D69606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asp/y3WF
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1000138b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882993; x=1797487793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXthlpKHYn59DMYK25Q5v2R4SIdS6VLh4foSRDolA+c=;
        b=asp/y3WFZ+9fmwy+CkTYLeOSPuxXGjjyxAOBBxKtMltHsc+qOv8rMYbhzuKfLtrDHb
         DznfKhxdOx9tbdBuch6KFe0jVHnxbCt+jHnplAjlbrPu5KdXAneMZ+E9BfBVu0gv1EAX
         reHlbt8CAhfJD8+xFj2nAEkrvvIpnBZgP+z4tYgwwX2bqlGMAW0EZkMv+eAqzVjVy2+h
         5J4GDHmt18Mwcog48I+/lPIBot09G2g3f4jG+tvwOQ5621yR9eaq9mOCPDxMqhfTX1CG
         uGE0V/gaoKIJCN0vZUsq6azYl92iKcdlVFaQgIJ5iIpHCwxta0D86TdCwJxhrnkvtXJk
         ASyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882993; x=1797487793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXthlpKHYn59DMYK25Q5v2R4SIdS6VLh4foSRDolA+c=;
        b=UTVjRQi68i7ddOK1+vuYERbeKu6C8xZaVwkJJidvGENIsV9Y42VAFVkabBgaX1KvwY
         svvsZUXPhvpcB4Kr8Ek/IIGC9mOrFAumzbt/bWOSu/C7Q2vE97oD6NZZzUFoK4Uygh1c
         EXwjTj/5IDousiqkbV53Py7mnyrGShzCzTHhYVl8QNBH5z6sEpYqF2mBrJEop2DB7uFb
         zZbCzyYGt0NB2kISvUKp3H+kruUCgUQOg/tDmhvsQq+ivkrFBWRGxagBgOlvflkTG4ce
         lg/OhekrFBw2uefMsw5gCfDpKiHyQmDJ0IKcm+E7kx+zrkDkOM6yLU3tNysInzRuiHIV
         yUzA==
X-Forwarded-Encrypted: i=1; AL+hErH+Da+AbYL6Hudyu6XfwO5xCh/aG3yT/r1YAhsZH2Nop4ZO/G4B5yeE7m0KFAr5OL+p38lDrvr1xFuv3c8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOkCZ03JS+EMGidxsx8f4hSFKjgUccdsXC5xmXCWFv9HGo3sIt
	ClhXnPPXVR1XfGzZqQopYzX5L34WJG6Dipak/XDnx24NKBzqcZiQ5xVB
X-Gm-Gg: AZFdTZehhLnAfa89z/nQVkL5LIM+xNqpVmcCfjwO5n+ziZKdXlq6PS6R2yjzXCahMDg
	S7C1Rr9CHpY8f+Dvr2v1qc94mMKGAZrBUvXKmUgaVJy4Zy02rWzaO4DN6+j0dA4NvOo9hbZsadA
	26lokcjwNFPxpHz4LBzK+01sNAd2w9OqyFJkjN0zs5c7OPza9OLtTrf7Ec1zItWt/OTt0guzT0S
	lTlpAWM3gyS6LziVF6fq+Mq/j6Scp3sAyYJOqLmIKt2ByYuwyET1Gs4xJJOpmXUufd+kgCKTMFM
	t/wwT7uINDt/RljLhzeRpeg8FFrmpNB53ZR4CTjt+xqHIimQbRw2531glQjdANlfTyjletVV0tL
	HxonEBSre2MhMCjAKOiHxZI6MuQTQ+VtGUrQSzq+VjPGOnbS/NnW1Ey9j6Urq/fy/z2l9TRN1iL
	BM5p/6S+pR+jiZWfY9Hv+V+oUFgez3cU+sp4VBRLPMvGgc+v3oqqY3HrNgFpNwQWRJhT752gqkw
	Ojm60HKiGmRzxkF91BPIqhEtKHq61tVXqwyBenng966t/NRRX1iBSp/NP+n453QN5mLuESULAeF
	+XKNsjjnU4BbVLGw1EA0i7X32GF1Ei8U7fT34MLBgzxGqbZHu886r0kWFr25VRdaArB3DRZKHiq
	h7qVU8fmha5eT3Wd13ttEN8deosO85tWn2gXjmlZ19jkmaQo=
X-Received: by 2002:a05:6a00:806:b0:8dc:bcd5:73a5 with SMTP id d2e1a72fcca58-8e4fc864345mr4953481b3a.52.1796882993048;
        Wed, 09 Dec 2026 22:09:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm3035705b3a.0.2026.12.09.22.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:09:52 -0800 (PST)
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
Subject: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Thu, 10 Dec 2026 14:09:35 +0800
Message-Id: <20261210060936.3482778-3-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210060936.3482778-1-shunsheng1218@gmail.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com>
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

When the interface is down, fec_enet_clk_enable() clears fep->ptp_clk_on
and gates the PTP clock before runtime PM gates the IPG and AHB clocks.
Accessing ENET/PTP registers while these clocks are off can hang i.MX6SX
and i.MX8MQ systems, as noted in commit 91c0d987a978 ("net: fec: ptp:
avoid register access when ipg clock is disabled") and
commit 6a4d7234ae9a ("net: fec: ptp: avoid register access when ipg clock
is disabled").

Five paths still access PTP registers without checking fep->ptp_clk_on:
fec_ptp_adjfine(), fec_ptp_enable_pps(), fec_ptp_pps_perout() (from
either fec_ptp_enable() after releasing tmreg_lock or the perout_timer
hrtimer callback), fec_ptp_pps_disable(), and fec_pps_interrupt().

In addition, fec_stop() re-arms FEC_TCSR via fec_ptp_restore_state()
when PPS is enabled, and writing 0 to FEC_ECNTRL on
FEC_QUIRK_HAS_MULTI_QUEUES parts does not reset FEC_TCSR.  On dual-FEC
SoCs sharing clk_ptp (such as i.MX6SX), closing one interface while the
other remains up leaves the shared PTP clock running, so an armed
FEC_TCSR can keep asserting the level-triggered PPS IRQ while
fec_pps_interrupt() returns IRQ_NONE.

Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
before disabling clk_ptp (and before disabling clk_enet_out/clk_ref):
under fep->tmreg_lock, when fep->ptp_clk_on and fep->ptp_clock are set,
write FEC_T_TF_MASK to FEC_TCSR(fep->pps_channel) (W1C-clearing any
pending TF while clearing TIE/TMODE/TDRE) and flush with a readback
before clearing fep->perout_enable and fep->ptp_clk_on, then cancel any
pending fep->perout_timer outside fep->tmreg_lock.  Preserving
fep->pps_enable allows fec_ptp_restore_state() to re-arm PPS on
reopen/resume, while clearing fep->perout_enable keeps software state
consistent with the disarmed hardware channel since PEROUT is not
restored across close/reopen.  Also start fep->perout_timer under
fep->tmreg_lock in fec_ptp_enable() when setting fep->perout_enable so
fec_ptp_clock_off() cannot miss a concurrent delayed PEROUT arming, and
clear fep->ptp_clock in fec_ptp_stop() so fec_probe() error unwind after
clk_ipg is disabled never touches MMIO.

Check fep->ptp_clk_on under fep->tmreg_lock across all five paths:
- fec_ptp_adjfine(): return -EINVAL when clock is off.
- fec_ptp_enable_pps(): return -EOPNOTSUPP when enabling with clock off;
  when disabling with clock off, clear fep->pps_enable and
  fep->ptp_saved_state.pps_enable without touching MMIO and return 0 so
  PPS is not unexpectedly re-enabled on the next open/resume.
- fec_ptp_pps_perout(): check !fep->ptp_clk_on || !fep->perout_enable
  (preventing a racing direct or delayed callback from re-arming
  FEC_TCSR after clock-off or disable), clear fep->perout_enable, and
  return -EOPNOTSUPP.
- fec_ptp_pps_disable(): after hrtimer_cancel(), clear fep->perout_enable
  only if PEROUT was enabled (avoiding clobbering FEC_TCSR when PPS is
  active on the shared channel), skip the MMIO write when clock is off
  since fec_ptp_clock_off() already disarmed FEC_TCSR, and return 0.
- fec_pps_interrupt(): use spin_lock()/spin_unlock() with a single unlock
  label, return IRQ_NONE when clock is off, and call ptp_clock_event()
  after releasing fep->tmreg_lock.

The fec_ptp_adjfine(), fec_ptp_enable_pps(), and fec_ptp_pps_disable()
gaps were found by source-code inspection with AI-assisted analysis;
Wei Fang pointed out the same clock-off issue in fec_pps_interrupt() and
fec_ptp_pps_perout() during v1 review and confirmed the FEC_TCSR clearing
approach during v2 review, and Sashiko AI reviews pointed out the
level-triggered PPS IRQ storm case, the delayed perout_timer race, and
disabling PPS while the PTP clock is gated.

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
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v3:
- Add fec_ptp_clock_off() and call it from fec_enet_clk_enable(ndev, false)
  before gating clk_ptp: under tmreg_lock, W1C-clear TF and clear
  TIE/TMODE/TDRE in FEC_TCSR with a readback flush, clear fep->perout_enable
  and fep->ptp_clk_on (preserving fep->pps_enable for restore on
  reopen/resume), then cancel any pending fep->perout_timer outside
  tmreg_lock.  Also clear fep->ptp_clock in fec_ptp_stop() for probe unwind
  safety after clk_ipg is disabled.
- Start fep->perout_timer under fep->tmreg_lock in fec_ptp_enable() so
  fec_ptp_clock_off() cannot miss a concurrent delayed PEROUT arming, and
  check !fep->ptp_clk_on || !fep->perout_enable in fec_ptp_pps_perout().
- Allow disabling PPS while the PTP clock is gated in fec_ptp_enable_pps()
  by clearing fep->pps_enable and fep->ptp_saved_state.pps_enable without
  touching MMIO and returning 0, while keeping -EOPNOTSUPP for enable.
- Simplify fec_ptp_pps_disable() to a single locked check of
  fep->perout_enable and fep->ptp_clk_on and always return 0 per Wei Fang's
  review.
- Switch fec_pps_interrupt() to spin_lock()/spin_unlock() with a single
  unlock label per Wei Fang's review.

Stable backport note:
This patch depends on the tmreg_lock conversion in patch 1/3.  Stable
backports must include patch 1/3 before patch 2/3.

Scope boundary:
Clearing fep->ptp_clock in fec_ptp_stop() only prevents probe error unwind
after clk_ipg disable from touching MMIO; PHC teardown synchronization in
fec_ptp_stop() and PTP-core pincfg_mux serialization remain out of scope.

Testing:
Compile-tested standalone with W=1 on x86_64 and arm64 (0 warnings);
checkpatch --strict 0/0/0.  The fec_ptp.c implementation was tested under
x86_64 QEMU (KASAN + PROVE_LOCKING) with simulated MMIO, W1C FEC_TCSR,
clock-gating, dual-FEC shared clk_ptp, and persistent level-triggered IRQ
models across S1-S22 (0 illegal MMIO, 0 storm IRQs, 0 leaked timers, 0
KASAN/lockdep/WARN diagnostics).  The full MAC clock-management path in
fec_main.c was source-reviewed and compile-tested, not run on physical i.MX
hardware.  Assisted by AI (Claude/Gemini); reviewed by the author.

 drivers/net/ethernet/freescale/fec.h      |   1 +
 drivers/net/ethernet/freescale/fec_main.c |   5 +-
 drivers/net/ethernet/freescale/fec_ptp.c  | 100 ++++++++++++++++++----
 3 files changed, 84 insertions(+), 22 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec.h b/drivers/net/ethernet/freescale/fec.h
index 23b2b0ccd6034..6706bf5e822f9 100644
--- a/drivers/net/ethernet/freescale/fec.h
+++ b/drivers/net/ethernet/freescale/fec.h
@@ -694,6 +694,7 @@ struct fec_enet_private {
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
index 2e634d3effddb..9170df7b4cb83 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -128,6 +128,18 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on) {
+		if (!enable) {
+			/* The compare channel was disarmed before clock gating.
+			 * Honor a PPS disable request without touching MMIO.
+			 */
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
@@ -235,6 +247,12 @@ static int fec_ptp_pps_perout(struct fec_enet_private *fep)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on || !fep->perout_enable) {
+		fep->perout_enable = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	/* Update time counter */
 	timecounter_read(&fep->tc);
 
@@ -396,6 +414,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 		corr_ns = fep->ptp_inc + corr_inc;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
 	tmp |= corr_ns << FEC_T_INC_CORR_OFFSET;
@@ -502,8 +524,11 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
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
@@ -596,12 +621,6 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
@@ -611,9 +630,16 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
@@ -687,9 +713,15 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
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
@@ -704,16 +736,19 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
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
@@ -847,6 +882,33 @@ void fec_ptp_restore_state(struct fec_enet_private *fep)
 	}
 }
 
+void fec_ptp_clock_off(struct fec_enet_private *fep)
+{
+	bool cancel_timer = false;
+	unsigned long flags;
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (fep->ptp_clk_on && fep->ptp_clock) {
+		/* Clear pending TF (W1C) and disable TIE/TMODE/TDRE before
+		 * gating clk_ptp so a level-triggered PPS IRQ cannot remain
+		 * asserted (e.g. on dual-FEC SoCs sharing clk_ptp) and
+		 * FEC_TCSR does not stay armed across soft resets.  Preserve
+		 * fep->pps_enable so fec_ptp_restore_state() re-enables PPS
+		 * on reopen/resume, while clearing fep->perout_enable since
+		 * PEROUT is not restored across close/reopen.
+		 */
+		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
+		readl(fep->hwp + FEC_TCSR(fep->pps_channel));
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
@@ -857,6 +919,8 @@ void fec_ptp_stop(struct platform_device *pdev)
 
 	cancel_delayed_work_sync(&fep->time_keep);
 	hrtimer_cancel(&fep->perout_timer);
-	if (fep->ptp_clock)
+	if (fep->ptp_clock) {
 		ptp_clock_unregister(fep->ptp_clock);
+		fep->ptp_clock = NULL;
+	}
 }
-- 
2.34.1

