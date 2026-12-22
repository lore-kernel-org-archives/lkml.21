Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904605;
	b=j5DhrUWJEJRrjXBflg1qs3U2Q9YgIh+yWGLxu0W/ai47Ybzf0clwntbIb7piBJDFAsWH
	 YKG+29jn4Q6rkW+GYnIOzLkuc7I5rsAXsFIbajczez45zAKi9+5jaTpgFGfU864gdR80g
	 RkXrxvqqGPbVrpnQB7q0BW1V/vPqKUqbpv7H9NQewnj1FWp9iynzGDBbYWggYxlz7F5bm
	 Gdmx53Sx/B9bIeLPMROT25mEugFPyHz6fU4KHmLCFiKki9qQ7vfp9C2NBEP7nbF7PQ1+2
	 HAaGbI99jKC6VndGpLh3Yyob+hQ1U4ZekInUqjSvfNs+WF4Vpf5v2RZunJXNJL6ld6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
	b=T/aOJuS3ZULBLYp5ZR2bpG4abRanLRGtClB7/bv1q4eY5JNZsQqxB9/pvbo9jl8bgHiL
	 gXSXuOxwzhynErlBgwdxsNzy9AYsCT6HmSN1jfjZzniaH8GSHfOcHLr3jEnEj12AMT30X
	 0tZ7hnSHXDGrOTbAc0oAEINADXzi72etpjC9V6iP30zRXvVWMeu9LISPmPZA51mJoDh6a
	 Wj02+YGGE4Psvtt8noTz9RqPaCd1PiOsll249dIXN+VAdUNCzeX/gX9t3sJGSNJDa3MX3
	 vLKG7xWv8yBAbjurJ3ZvPGjGnkedm4DJ99pOsTz5hPr9KdLT1zpyhqS5pfZ1v74CqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVtpa+RY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBDD4606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBDD4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVtpa+RY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso609228eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904604; x=1798509404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
        b=hVtpa+RY1uZVTyxRpkdeiiSCWm4arJLOCqBr2g/dYBg4CIL0PS1X7p12SguJi41qIb
         3TtKAKB5O7/FHcH7eHO6qIUOe0BZHYpC+smJtek7NN7hUmNLNXpXo7RDITcI7nhvfM2Q
         qjkUQYZVMfndXnDpidGHBAZcU5w1oxvUPXJLEJHO0HyQlbJmAuNKZi7hvgZHUFHZYZrU
         XwaNE/pJ6dTDAElL9cT5GKnB7U1E976xGw9e+xEA/PnuvNdo4pBxLTVnZvnEFU8jj5W8
         eloEBjJptq7M5wMDIOqJgNqZYOVTr9JsvDxgIH1mjE651aVm6RTZ84yuNIplkDUteyYF
         klfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904604; x=1798509404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQWpaMgAwM4s2x/7ncjegyyUFEesnhIZGrjQG4b1WmM=;
        b=by2cckIRrcGhqQptZTtnWxIyIMJXxhlsx1Vu8wbdH0EVv8XUDH3tMQGXtqVkzst5Ov
         irPxH9/JqygSatn+1l8oEuNfGU7/ERPU3t+F7pkBo7L4PtkrOq1Fxn+vH2IvOffH0mBy
         dqGCrW+CnLyGKduZc0wM0peP8lZOCEowHqmWvejj1hzc/AlJAXX8Emoln4HD+sT97sAL
         CBi8uNsJtNFfNRXCHmngG4g7Udli8tbUjZvSaiO8ggHcEhOrXmqMAvhhx46oKbFSo5nA
         /XSwl4D4bRJF6Dydh5yXcNk+9b8V6oI/ooIK8ZhrA6zx/zX1D4cw0eHBiA+C/g1CvpDc
         echQ==
X-Forwarded-Encrypted: i=1; AL+hErEWv5VSELugoaUQgfxbJ1rjuhFB2HNaJgSL1X7BfpAEYdg/YJ5Q4FmieioWmoAyAfrMlNb9ictGK/30Rr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG2j41VLXj4kFt6+1ZwdEkochT47MvF+HNUMV/pFg9K+WdyTr9
	IChi6kH6L+dgYzLWfI4SyJ5ywvd6gc6e3YM6oM/qla44hTiWxa4djEeG
X-Gm-Gg: AZFdTZdOgHksFCHlJF6vRHhs1ZFlTa/vMblMt0EYYq0E+rDc4rHtwCFNW3zemyeMGrp
	tYHyeweE0uYY05JZANV1sn6HcFTp6O9N8iuJ71V2txVJNqJt8Ovt+KyonmtNUAohxJ2PnJuolZP
	B2QR6f8sPeQvNVxQ+2zZKKaxArrSufiixj1y/EEo34HXBp+O2qGAa2SSYYu3Y1M7hJv3Iuadhhi
	8oiRn2X7bpNoNNv2U/sUZIU3EhvzNQR+titSvpZQDuQFpsx8ebxayqwCZgpjA2WLniGxtNk9QwJ
	HdjYK4VAtsG28J+0TfzD0sehPHDtiVlAGiO7tFxvHLnwRmSJHM8VrXph9SXx559U9xWPRBrab/4
	zPLBq0Fnl20jOWsFk6y1R1M9D5RqY8kdLyOUqw0pJD2y8G47up73d89MDKT9CfAmgjX2QC5XfCY
	Cglp42wFgash1+IVNVrgQnipQwYciUGfhYHKuOKmX7H/TOou8Lt/4nea+V0W1tYKTJw3hbJTLNK
	5AvhSNiVIDsK/PVOK3s1pG2DGQEiTa+k7BYjX+2ebhgczYk01Z2l3IEXz2T0Mmht2xI42/56/rt
	3fQ78/609eDf9MVmYPVBlNbFDWJQjm9igqklQ5rvJRS9oGqlXY0mxaKiocmp8pdsIMrTj29UNvg
	0/Sl5ToyHTYrx5LF707Wp5iHgkrg9rGdDGA6HHWRpgKbsNJy+Pl1iAMXucxPuMphoftn+
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr629292eec.2.1797904603702;
        Mon, 21 Dec 2026 17:56:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm30703302eec.9.2026.12.21.17.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:56:43 -0800 (PST)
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
Subject: [PATCH net v5 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Tue, 22 Dec 2026 09:56:24 +0800
Message-Id: <20261222015624.1526804-4-shunsheng1218@gmail.com>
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

In fec_ptp_enable(), the PTP_CLK_REQ_PPS path sets fep->reload_period to
PPS_OUPUT_RELOAD_PERIOD before taking fep->tmreg_lock and before
fec_ptp_enable_pps() checks fep->ptp_clk_on and fep->perout_enable.
Requesting PPS while PEROUT is active returns -EBUSY, but still corrupts
the active PEROUT period used by fec_pps_interrupt().

Move the fep->reload_period assignment into fec_ptp_enable_pps() under
fep->tmreg_lock inside the enable branch after those checks.

Found by source inspection with AI-assisted analysis.

Fixes: 350749b909bf ("net: fec: Add support for periodic output signal of PPS")
Fixes: c0a1f3d7e128 ("net: fec: do not allow enabling PPS and PEROUT simultaneously")
Cc: stable@vger.kernel.org
Reviewed-by: Wei Fang <wei.fang@nxp.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index 268715f764..bafe244517 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -177,6 +177,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -579,11 +581,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
 	int ret = 0;
 
 	if (rq->type == PTP_CLK_REQ_PPS) {
-		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
-
-		ret = fec_ptp_enable_pps(fep, on);
-
-		return ret;
+		return fec_ptp_enable_pps(fep, on);
 	} else if (rq->type == PTP_CLK_REQ_PEROUT) {
 		u32 reload_period;
 
-- 
2.43.0

