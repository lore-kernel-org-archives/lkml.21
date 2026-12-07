Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626883;
	b=s6WQJkTxOZACvIBlR0AeHe3o16AGYynoHLPx0xlB6034l0fy1edF97WO2Nq6K21DETCu
	 A5MX5wpQwzG/Uf4WeVIEmG6+1n+CEPHBOFN0Q0imGeIQtcZ87JeznrfKYixMdch8ZN75p
	 FmRybziK8eU3RMXDgq84Rj03dnRIWaJCidC2RcF4A84VqtJ37f6eq3WlRGK7QaBcVNjPv
	 wuQ0p+/YkhVq7IsFFqgX15NOEv+yulY0n1GBqjjWctoL40A9BjpQEd1NTc/fLH+3QNrR3
	 eJRnxTpC+gQlEko5zvKGMRQ/oXM2zizoYecx/RdwA9XxA2AetEt3BPHhazslmbF0g2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
	b=Dp3FXrK/rTWuUQoG+EpbBAIsQA/va0B98Pwkudfa6oeikm/3dinC2Mtk7v2S1QR/NQi1
	 JmT2pbHeGzbebDKQvMnC6T+eBTBX3dfvMR/VVikaHCYpbyF+oEcFd4Eb585k+NXrPZnqf
	 90iTyysqfCGsMCXcTDKDX/hZ3RSNW39+Utk6Q+YCPZRyDCL7PWXSemfBTiQVSfaet+06l
	 fBVub6uZdsvZu6IrX+yIOcB/mKcBEIBfZ7Of9WNHnbJeOcgt7yZ2vlcMn+lK+Gp9H9d0K
	 J5Qg+WbW5nxS3XzDH+P2ZcCY4NO7pSK2PTNQdzXhxtmb8hJ9U0ljRak6KW/t6pBdUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVs8DCHK;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701BA606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701BA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVs8DCHK
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd7870927so819661b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626883; x=1797231683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
        b=uVs8DCHKD8h6gufLu1OCVI5G2gNELHr3CG6s7hfkuBACIV4qqz4CLdDzsanyStypUK
         nGD4h9ml/fPwveaDX4X7QUcqAPw8eMnxcTC6P5O8M1IGMKWDMcDE0dIJHLnxx75SYH3B
         LBRqmlmGzEHiKLsNKqYo2pfdyniAYk4jm+aH09yztKRqbqAuuAsFqw6npzi0mU3K316N
         ITUZkF1oi1nAE1sCEsNpSG95EYgvRY8x3K69Umsmaz4+enNOyCYkpKZOxnVUhN4piwzA
         Qwro1oGx2271K4ceVAqkSjC9ANHsz0c2mkmYEHYvKWO1zTmyEYN7Gtf4J7/Gw0vA2UCV
         WKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626883; x=1797231683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KOucOvvnYqydqtgGHH9owgYVcV+or6SO4XNqYNjkZJo=;
        b=GxrWfD4ndkxAENfjk+spbT8CMJsEO8nreAgRJU/F3AcG0avQbltWMVPBHzrTK9MS8m
         NTTZD8OLYiTs+ZiK3XKmwd9QegW01rqYPJ9K9yL9RJfE6DlKuMpbE8AHVlLNQngBeCG0
         Ak/fN/9ZjowK29aOsP0kwySXe3JQnUigLE7gEF7kH3QNRR2xwF2x+yd+t6mm2lgRDPSk
         FZrGBCnHLIWBCGcjAAOqYxYdUg20FJRwjseSQAOegfTXT89E52mnqhgexvTpkX0/v3oi
         sQpVJJZ4OQBjiO+pGR7TVICQGi6nCYcv6hgHQ4grRB+V28n/tskgFtLlV29Z0Be64Sey
         ZVWA==
X-Forwarded-Encrypted: i=1; AL+hErFg9+HNiuEVg1Y2dxiDg66EUayJJSyI0t7Dp/DswQxropekJyIInOMoIh+bzXsjtmB5aVrN6d3epOO9ZE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z81PSVFMbZ9QG+3SLIx2ei6FLlxkFg2KfDKUKje+siXi+PbMxSH
	t71N+rAf7l9L0g50Brmjse2cNW9J+U1R40FusC8pPGiw6NAy2SkNtgmM
X-Gm-Gg: AZFdTZeq9XOr5Lh4FYkVe0bNQ3Qj1kLtTe5tjQS2QgmafwbSToNt/Bf0TZ1xllYp0eK
	KsFl0Yf+vCr9feqWMN5Xs7OZtbG3EIUmKiakZ7QQ9krUptSuOeVfOniRpffybzq3LCrkRXOmxyk
	XlI3U//Prr9gw3e0VWhrUyfZoYBsFjCL89l72HbO+n+VoT38HeyNcYpnvSrtn+FQohux7Eed5W8
	LB0rvx8YhpHhuBynjjoFkTvqgfUD4Mqi+lOeZx+XSkVtHZwK/nf4ftdUeQA7AdxQYSkcMKj4XU6
	Uyfrqm0x7Gdp8kEVgYhkbNn2LjUW6evOl5mFLclXLlUrctsjQoV0KjsZHfVhgqr1KofFDUg30ZM
	c9yxXzWYNULxVwcznFHFLCK8ZR+KeSA9QvTInJIQls2uKjasEG5dX18JnQEHb7jo2JWGP/V0f+l
	C8r/S/i0h3c2SJJbkdttKG29xWPARIjCHzELhQ5eif3y8309R8fIbV9CIlncs6QsJffF+qGxDow
	fKQkZ+En+YZPGClXMfOkOqmvol27Ct7NyJvkTjThaDedVwMmwOLJEUtI0eKVNirBZOsqc4UnMQf
	iB54KK86H/h0IJ85Fpk1BR665MPOG75tlD7w19SUOUZHzG+bOKNQDXtumL0MnWWcsrRMo4pLxX+
	Y7qI1mjlhv4SbcCvK/BPocvxVyOBjPM6mkXTmtOTAdQEcB9uZ
X-Received: by 2002:a05:6a00:3a1f:b0:88c:e59e:e168 with SMTP id d2e1a72fcca58-8de2e5cdf94mr8911076b3a.52.1796626882541;
        Sun, 06 Dec 2026 23:01:22 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm5301464b3a.23.2026.12.06.23.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:22 -0800 (PST)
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
Subject: [PATCH net 1/2] net: fec: ptp: guard PPS enable and adjfine when PTP clock is disabled
Date: Mon,  7 Dec 2026 15:01:09 +0800
Message-Id: <20261207070110.2593457-2-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207070110.2593457-1-shunsheng1218@gmail.com>
References: <20261207070110.2593457-1-shunsheng1218@gmail.com>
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
avoid register access when ipg clock is disabled") and commit 6a4d7234ae9a
("net: fec: ptp: avoid register access when ipg clock is disabled").

fec_ptp_adjfine() and the PTP_CLK_REQ_PPS branch of fec_ptp_enable()
still touch PTP registers without taking fep->ptp_clk_mutex or checking
fep->ptp_clk_on (and fec_ptp_enable_pps() polls FEC_TCSR with interrupts
disabled).

Guard both callbacks with fep->ptp_clk_mutex and fep->ptp_clk_on,
matching fec_ptp_gettime(), fec_ptp_settime(), and PTP_CLK_REQ_PEROUT.

Fixes: 6605b730c061 ("FEC: Add time stamping code and a PTP hardware clock")
Fixes: 278d24047891 ("net: fec: ptp: Enable PPS output based on ptp clock")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on net (x86_64 and arm64).  No physical i.MX FEC
hardware is available; verified in x86_64 QEMU (KASAN + lockdep) using
fec_ptp.c with mock MMIO and /dev/ptp0 ioctls (unpatched writes
FEC_TCSR/FEC_ATIME_* while ptp_clk_on is false; patched returns
-EOPNOTSUPP/-EINVAL with zero MMIO writes, including stop/reopen and
concurrent clock toggling).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/net/ethernet/freescale/fec_ptp.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 0574a1a187020..22a24c67c5607 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -395,6 +395,12 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 	else
 		corr_ns = fep->ptp_inc + corr_inc;
 
+	mutex_lock(&fep->ptp_clk_mutex);
+	if (!fep->ptp_clk_on) {
+		mutex_unlock(&fep->ptp_clk_mutex);
+		return -EINVAL;
+	}
+
 	spin_lock_irqsave(&fep->tmreg_lock, flags);
 
 	tmp = readl(fep->hwp + FEC_ATIME_INC) & FEC_T_INC_MASK;
@@ -406,6 +412,7 @@ static int fec_ptp_adjfine(struct ptp_clock_info *ptp, long scaled_ppm)
 	timecounter_read(&fep->tc);
 
 	spin_unlock_irqrestore(&fep->tmreg_lock, flags);
+	mutex_unlock(&fep->ptp_clk_mutex);
 
 	return 0;
 }
@@ -533,9 +540,15 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+		mutex_lock(&fep->ptp_clk_mutex);
+		if (!fep->ptp_clk_on) {
+			mutex_unlock(&fep->ptp_clk_mutex);
+			return -EOPNOTSUPP;
+		}
 
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
 		ret = fec_ptp_enable_pps(fep, on);
+		mutex_unlock(&fep->ptp_clk_mutex);
 
 		return ret;
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
-- 
2.34.1

