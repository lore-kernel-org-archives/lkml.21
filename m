Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644165;
	b=g7tbUjkWoHfaKbehymWmRFQCJCD+o7aiNPUj8vGtkLY5k5IWPnGKd+kFyZnIEzUojIFg
	 FqW95ezOZySnmRUglmm1CfQG0VZ3JoVikYjckulWXTy7ePyaziTEeidQc+frrcykMeDzj
	 M92qlKpy841C3f6LShVVFpgAr1SshSpUleSkHDy+hSJ3rxSrAF/CMwRSAiZaCUboFaZrR
	 DuydBieWOk5z7s76d275TefJ92LGRi/5BEzYzS8ZUQKedlXL/vzmTNsrb8LGK5Kp0XAxR
	 4JfRJACpKx7vo0mYDOUT1B57l9u3VGtzOzXoKfwFEj7gsL5hTtsADtpwuvQ6upa8Ofw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wwBBvzPHNnw8cCAZl7yj9NNhXxnKq+m8w1fKQaGOfM=;
	b=wTyiFm/O+qq4qpQUJgngbK3GjTQ46FaLOu9Vg9YY5MVmPAVgj9Zo+eWWYIAipRGc1TP5
	 1GcNZq9eCcr6uGFui7xzl7VVCK0LYMiEz0FFus3zTNabDgtJxSU7uBcdBc0o6yHFW/t3W
	 n1OPO3Xlx7xA7VnV38svUDfP/064kNeg436ytJAWohrmX0pgxGJuFu5UtID9TAskC0aOE
	 JqK47oKrMkdARvSbLa4vcf3LqsAaU4PQkx3WyoztUQt9pa+pZWLdIZIXI0KdLftg/Yy6Z
	 5YHc2xmfVChYBIFxgTuvaGGiT3f/gMMw/aQTILuYhdzaUDFUxSkDlO6zVyyVd3nriAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7trcjK+;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FF5606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FF5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7trcjK+
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so763755b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644164; x=1797248964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wwBBvzPHNnw8cCAZl7yj9NNhXxnKq+m8w1fKQaGOfM=;
        b=U7trcjK+Uoeish4iGwlAa9NmQDRyL0tK3oTCS+RrRfiutW76z+Tc5tTAgw9Eq2pyOo
         ZUJRE1Ndsi4NVeV97gRO6HMPsQ0fYRNBOZmxVV7EaTI9Uy2kyuQu0gKxGkqnDSOSeXC+
         yDZ0Yk+rtZo8BVvgCeVH4xjJJTU7+0NIsxpkCYuI8KWscLZQWTP+PSvZD09qQaaTaac3
         XgIv6cltMg9KzWw2fEDCgOvCxdHZ1dzLt5SNCk5AvmazHX726rySxbsoTCeHbZTPZC7V
         JWBCVPASkHJcT9B2bWuF48xa8Qol13Ab/9HTrH62LFFDV+EyWaC8yea+WYlpY5B+0Cgz
         E59g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644164; x=1797248964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wwBBvzPHNnw8cCAZl7yj9NNhXxnKq+m8w1fKQaGOfM=;
        b=uNR65iPcbSpl0qp5DQUNmHEK8BDFimXq+QJJ/ccx8pK0NYe5asxlcR1dOcKwZv/4fM
         J0fZiwuS9f+iGf21YGdQKwe/RphmMVAOlzi9hHoXIFgkU1CCw3Fx5ogFgGjVlZ2tAozy
         grhcaKiqbBD/awsRXot+V2MAfV4jZQuIkIuGNqf9pKlTsXaOl8sfdG/tpH86gKAnq6LD
         X6t2OmS53qHslgUmzBum5JbCsdcIKPL+JYpahtZGBtThHoqF3RwBRaFYJ+UtiTFrfVXP
         i+rPmRCNXxt6jVbbKBiDKT6Z76NZZu6EEiJE4XQGPg80rnjTGebCEOLVQFWChKfq25wd
         K8cQ==
X-Forwarded-Encrypted: i=1; AL+hErFZIt8Qhwu1oc4xIuBPZvObcZC6gat0XRuIfQ+HvyWJLQj3SH/kKDnV25Ol0fCqA8jGhfuCWhLr9HLniLU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NOylNNJT7mh1SXIRiuDijqeZMNmMqihPqATVCzjUb1VopvJl7
	Qy4WbgdnnTPwQ4DhQZWq+UZP0lzkEUZvOSM7koby2qbZ1vNdMyi71uQl
X-Gm-Gg: AZFdTZf/m8r8lTBEyV/c+DtRVeFzqvktwBzg0O9XSt6NJKD7sGVLK/KTtPe4jIXLrEB
	LJ4eZHJ4O/Wn2Weoi7c2Hkhzi1aQhmcL67GD2koU3zatdLfUorbnigWkmHu6zbzNvJJLGrM+IMm
	flNCbSkmmmoiHhXmXVK/iQgdeZs0Ue+pDQkbGBwgFRWTQ1SPvqUGg0dKyWxLcXPbEJRHYK3XcHH
	2rQpJajQHV58DZIQlvW+aoepE/0T+R11pGJe4PxR04Caj9fam1Lwyo1kW9lvyzMemZIe9IOggh3
	3zTY2Y/ofMUfW68mGF4eEWl2OBPDr7Y8jVZDhky8nQToHVWGy1mAiVl1GJfAXUM6Y3o5oAOP4Vq
	hYQF6wGTPvkALFcwMZu6XvVjx06wMaxhTkIk66ZHOLMVKxkVH621bvF+XT/2jPOOz4rm6inL53J
	Ee45+fP/MKj9vGgS7K5nw3IPYFzdZkT/HAHOUIIIFrf6y/WVZPzfICtv89rpoXCKFSIfEPi/d69
	QDaHqgs7qngSK8WG+w528MapMX72ZYePpK08NDAUV/H/WLWJl9OQeTex7OL4kTajeYWRVMIbk9L
	q45TEPYtmaCkwJXlT2zewL0bqRcEYjJCx1g0HU/JENbGQt14zci4j6PmBtzpFYTwRryKJcGiVL/
	+n8v944IhGgRS4U6Fhsx7v7MvTIDVsoj1ekiyqOtOtaDkAc0=
X-Received: by 2002:a05:6a00:69a1:b0:8e0:467b:9b32 with SMTP id d2e1a72fcca58-8e0467ba9ebmr4484728b3a.33.1796644164207;
        Mon, 07 Dec 2026 03:49:24 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm1588496b3a.26.2026.12.07.03.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:49:23 -0800 (PST)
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
Subject: [PATCH net v2 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Mon,  7 Dec 2026 19:49:05 +0800
Message-Id: <20261207114906.2893788-3-shunsheng1218@gmail.com>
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

Check fep->ptp_clk_on under fep->tmreg_lock in all five functions:
return -EINVAL from fec_ptp_adjfine(), -EOPNOTSUPP from
fec_ptp_enable_pps(), fec_ptp_pps_perout() (clearing fep->perout_enable
since the hardware compare channel was not armed yet), and
fec_ptp_pps_disable() (checked both before and after hrtimer_cancel(),
propagated by fec_ptp_enable(), without clearing fep->perout_enable
while FEC_TCSR cannot be disarmed on multi-queue soft-reset parts), and
IRQ_NONE from fec_pps_interrupt().  In fec_pps_interrupt(), release
fep->tmreg_lock before calling ptp_clock_event().

Because PPS and PEROUT share fep->pps_channel, also return -EBUSY from
fec_ptp_pps_disable() when fep->pps_enable is active (checked before and
after hrtimer_cancel()), matching fec_ptp_enable_pps() and preventing a
PEROUT disable request from clearing FEC_TCSR while PPS is running.

The fec_ptp_adjfine(), fec_ptp_enable_pps(), and fec_ptp_pps_disable()
gaps were found by source-code inspection with AI-assisted analysis;
Wei Fang pointed out the same clock-off issue in fec_pps_interrupt() and
fec_ptp_pps_perout() during v1 review.

Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware clock")
Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock")
Fixes: 4ad1ceec05e4 ("net: fec: Let fec_ptp have its own interrupt routine")
Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Reported-by: Wei Fang <wei.fang@nxp.com>
Link: https://lore.kernel.org/all/AS4PR04MB9338FA575C86EB22B071D85588572@AS4PR04MB9338.eurprd04.prod.outlook.com/
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Note: Patch 2/3 depends on the tmreg_lock conversion in patch 1/3;
stable backports must include patch 1/3 before patch 2/3.  This patch
only guards clock-gated MMIO accesses and shared-channel PPS state in
fec_ptp_pps_disable(); pre-existing PEROUT enable/disable races and
fec_ptp_stop() PHC teardown ordering remain separate and out of scope.
Returning -EOPNOTSUPP when !fep->ptp_clk_on and -EBUSY when
fep->pps_enable is set matches fec_ptp_enable_pps() and avoids clearing
fep->perout_enable while FEC_TCSR may still be armed across soft-reset
fec_stop() on multi-queue i.MX parts.  If the clock closes between
hrtimer_cancel() and the second check, callers get -EOPNOTSUPP and can
retry PEROUT disable once the clock is back on.

Compile-tested individually with W=1 on x86_64 and arm64; applies cleanly
to net and net-next.  No physical i.MX FEC hardware is available;
verified in x86_64 QEMU (KASAN + lockdep) with fec_ptp.c and a mock MMIO
clock-gate detector: unpatched performs illegal MMIO accesses in all five
paths while gated and clears FEC_TCSR (0x7c -> 0x0) on PEROUT disable
while PPS is active; patched passes S1-S12 (including multi-queue
soft-reset retaining FEC_TCSR, mid-cancel clock-gate and PPS-enable
interleavings, and 200 concurrent stress iterations) with 0 illegal MMIO
accesses and 0 warnings.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 51 ++++++++++++++++++++++--
 1 file changed, 48 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 860f4b6955229..5b5a22804b2e2 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -128,6 +128,11 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	if (fep->perout_enable) {
 		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 		dev_err(&fep->pdev->dev, "PEROUT is running");
@@ -235,6 +240,12 @@ static int fec_ptp_pps_perout(struct fec_enet_private *fep)
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
+	if (!fep->ptp_clk_on) {
+		fep->perout_enable = false;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+
 	/* Update time counter */
 	timecounter_read(&fep->tc);
 
@@ -396,6 +407,10 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 		corr_ns = fep->ptp_inc + corr_inc;
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EINVAL;
+	}
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
 	tmp |= corr_ns << FEC_T_INC_CORR_OFFSET;
@@ -499,9 +514,28 @@ static int fec_ptp_pps_disable(struct fec_enet_private *fep, uint channel)
 {
 	unsigned long flags;
 
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+	if (fep->pps_enable) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EBUSY;
+	}
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+
 	hrtimer_cancel(&fep->perout_timer);
 
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EOPNOTSUPP;
+	}
+	if (fep->pps_enable) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return -EBUSY;
+	}
 	fep->perout_enable = false;
 	writel(0, fep->hwp + FEC_TCSR(channel));
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
@@ -615,7 +649,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 				return fec_ptp_pps_perout(fep);
 			}
 		} else {
-			fec_ptp_pps_disable(fep, fep->pps_channel);
+			return fec_ptp_pps_disable(fep, fep->pps_channel);
 		}
 
 		return 0;
@@ -687,9 +721,17 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
 {
 	struct net_device *ndev = dev_id;
 	struct fec_enet_private *fep = netdev_priv(ndev);
-	u32 val;
 	u8 channel = fep->pps_channel;
 	struct ptp_clock_event event;
+	unsigned long flags;
+	bool pps_enable;
+	u32 val;
+
+	spin_lock_irqsave(&fep->tmreg_lock, flags);
+	if (!fep->ptp_clk_on) {
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+		return IRQ_NONE;
+	}
 
 	val = readl(fep->hwp + FEC_TCSR(channel));
 	if (val & FEC_T_TF_MASK) {
@@ -704,14 +746,17 @@ static irqreturn_t fec_pps_interrupt(int irq, void *dev_id)
 		/* Update the counter; */
 		fep->next_counter = (fep->next_counter + fep->reload_period) &
 				fep->cc.mask;
+		pps_enable = fep->pps_enable;
+		spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
-		if (fep->pps_enable) {
+		if (pps_enable) {
 			event.type = PTP_CLOCK_PPS;
 			ptp_clock_event(fep->ptp_clock, &event);
 		}
 
 		return IRQ_HANDLED;
 	}
+	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
 
 	return IRQ_NONE;
 }
-- 
2.34.1

