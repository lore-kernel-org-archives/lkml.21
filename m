Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310854;
	b=D2aOCQ1J8WG/ao6ji/VPZRT0KS9g/fTYsGllF8KlQXdp3Ca5O32xDSUQyDdZSg+T/fPd
	 1zJupFn12KO2J+Cx9nEkjknDcQoVSCrJRwY0z/C2E++4xXcv3yKgO0LCTh5bL1EnXpTLr
	 ztQvdGUQBhzT79G0oML155+nXPvPCvrQ/zw2t6msNaJXXzApuoBof6eAnZ4nm8cp49D9U
	 xwLw9yfK9010MIzTEuubVULIcl4Z84uy/ZIh1F5Jbtc2gu/wit2KolXg9uqQeaUp8xwbj
	 ZJGKZrfhk7EicHeu1+XbVV08SQjJr72I4TKDdS9u6WPv/RX598shRQBMzakq3aBerLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
	b=VAdH7YKE+DhnINiktfUJVp79G+CqOSTqeXH3Er/bsk4bGFWLOVnmIQljoji86EOAT/kY
	 jMb3r6V4zL2GN1E3E6YI9Ov+MvFCp2qTqSAkbRokcNWHzc7BXm1mW3wRYvkg30uoPzo8d
	 v1TVcZPtn+aqIr6NZSZtWB25e2ZRi4eSdplZJCbM5olGQD+qz678fGa5Cv/FXe9Ofwdcn
	 azCFaMwrmKelH/XXZNybKVkXpCJ7BPmb1u7VYvkuifyzS7NM6NNNGUy+XCoQY60C4+Pi+
	 /5t/mnKBErR6QuQFKvPEru2WF53L/2PtoYEA416jzRXJ/S5W8DvDQXoHzR8a8Y+4ttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YylI7ZxM;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A41C606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A41C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YylI7ZxM
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so117772a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797310853; x=1797915653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
        b=YylI7ZxMy1qHC3ygV4W+PhTfTG86XaO+Smv/E+BeY/l9f1Ptl8MCLbljIo4+DscuPx
         THHBEpcaJkDA8NAAE5oCHwZIifayiBpYe4djs2V/BWXALiIF4yIp2mUi9rFw34eE5bbt
         z92j88doIJWnd5ea8UJxdwQltVg48xj6r6Y2Rc2bDf+75LvUIjkdXvkgCDlzWHvoRDuF
         p3jtwqX+4Iz4lFRkUffivgCTLgBqk/GqibfIKDxBVsONVRVvOZIQu1Xpy0hud8V0H+TA
         mbUspUvcSRe+pBfN04D58K2fQIq5GJwDLY1Q0MVtRW2EgVaQbh3g6VJCksXBlh1gBTHY
         TnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797310853; x=1797915653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nW2rLefvYNyh1pvgpGEe2UR9gx16YbFwnPFRjf2DDMo=;
        b=xhstvct/AlZW1KRlRdULQUG7e72NXwHTTm1bgjwbHp6OCfu89rQxlwWWH+PisHmeyd
         /Ao6k+Epi+6jWnJ7/LX4lFlDx4nTzRfDmULAoAue4ZAD756cQffzRp/nPbx2rwHTzqe0
         5WR40X7+ws4FmfQnCl8iu1P+5MPvbDHK++hT3xUrS9FPIKGM6AJlCip/RgFTLlYPVd4F
         u9C+346nkpHrCfNd0vtVVV5me3ahJJtH59o3qiWHpdhU5HLUA0PoJdWnWV67NRkNuUSw
         GmngN8IpLZVL6sl26n5YBbx8USfmdzwsF+WfUIKT/6wjeqvx/X95zPJpA56p64dhkgQi
         jyUQ==
X-Forwarded-Encrypted: i=1; AL+hErG03/sRbJNcqaGCLgs74RWiuDEC0REWIm35MJfiw3DEvHBPePegQtrwgAxDONaOP4bMtBhkcKNauFpn/wE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqw5S7S+aG0eVy4RdDG/UHdcjXX6Kjcs3iGbIk9N5gz2hmX4S7
	yN3PyuXnd41kbipjwVehewO1hzOQQDtwo3KbyQyODL1AYVBa5/tZecH0
X-Gm-Gg: AZFdTZeGY9aaTvT71wHeU5ncaDdxVCBfklQcKk6gt0Yh2XuRmZ3zJPBk7WsxRPly51z
	pkeouZdR5nUTZgkXfHYF3/ApYWeb+9TBLlIvAmJlLsVLP6m2zkdL/krMkjPvw8oXP9uO8nO3wMt
	CABpeYjnOltTR3JZafDBUiyg20LeKknUvXAel4E8M9zqkb3pn8SvIE4HyRJlOmbkGRB4mg83gpM
	yY+FZkPt4tZm/jBL7gb+C7etgoLIEi8/9Mu8hfxleHgYAu0npcqybGDJzORlTaO4VrUkTZ0kmTe
	JCvbEJ+Rj+hIkx2IZD2fvMF/oFNRSADkuO8mWQ9auRbbUUvt7q9JxLyJceqfxoPoBGMLCBhGYEy
	XCIyyhU3ougjHV6cNkxkZ9PwaC1kQ2dZibQD+iIx7/WojQ+wgIWbKBTnqL/P9nGoxnTBbI+XwdT
	DV9xM4/WZM1AZQx4LmfqBHIHN4P968GKyqn5YEn9Kq4c1HgJ9fmHttnpbgFGjVsXH37eWofPCJl
	1j95WxzyDKq483lwjoICXDa5p4kqvycQlsgzgVffRjUF/ECy5Vtnm0mnvYjrwayLzsmmxqqxRXO
	8TxhhNWJPT9fj1S7Rn96teJRg2V5bDFDpy4cKqLWgHW9LlvlKD21QBNad8Yyha5p4cPz0y3kQBh
	SeaVOdE1U1BBcgXeBnf2RNXMZYTd0giW3PO/0tX24nU7LtjqPM9I0bkyf77w24Pc0yPw=
X-Received: by 2002:a17:90a:c2c7:b0:3b8:e0a6:2046 with SMTP id 98e67ed59e1d1-3b8ea025b24mr6332987a91.32.1797310853338;
        Mon, 14 Dec 2026 21:00:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970579fsm571829b3a.20.2026.12.14.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:00:52 -0800 (PST)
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
Subject: [PATCH net v4 3/3] net: fec: ptp: do not overwrite reload_period when PEROUT is active
Date: Tue, 15 Dec 2026 13:00:30 +0800
Message-Id: <20261215050030.1809001-4-shunsheng1218@gmail.com>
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
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v4:
- No code changes from v3; update stable metadata.

Testing: x86_64 and arm64 W=1 build-tested; verified in QEMU x86_64
(KASAN + PROVE_LOCKING) with a simulated MMIO harness that requesting
PPS while PEROUT is active returns -EBUSY without overwriting
fep->reload_period; not tested on i.MX hardware.  Assisted by AI;
reviewed by the author.
 drivers/net/ethernet/freescale/fec_ptp.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/freescale/fec_ptp.c b/drivers/net/ethernet/freescale/fec_ptp.c
index cadc4dc087939..1ac719340a9f0 100644
--- a/drivers/net/ethernet/freescale/fec_ptp.c
+++ b/drivers/net/ethernet/freescale/fec_ptp.c
@@ -159,6 +159,8 @@ static int fec_ptp_enable_pps(struct fec_enet_private *fep, uint enable)
 	}
 
 	if (enable) {
+		fep->reload_period = PPS_OUPUT_RELOAD_PERIOD;
+
 		/* clear capture or output compare interrupt status if have.
 		 */
 		writel(FEC_T_TF_MASK, fep->hwp + FEC_TCSR(fep->pps_channel));
@@ -560,11 +562,7 @@ static int fec_ptp_enable(struct ptp_clock_info *ptp,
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
2.34.1

