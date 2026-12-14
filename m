Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216453;
	b=EvXxfk6UZC18mXX8YHZiyAXWpaPbpXw5HnEHra8hAnsdis1Vi/O1CW/qpdcSMp+g6+BJ
	 +wuHmLLF1nVFszVCwiBtVlrYaC42hmP2jcIOhDKY3AgI8zJyCYQPKpuJkFYAjHP3EKWnt
	 wARxnJJ/ZrAHC0LEhOIYaWnUtcXjqSqGRfFG3Zt9zH1h3KCak15WrNGAWeIqhsnx5zGBJ
	 t/ZRAfy+788FSm07KjNR7PESBE3fEGI/K0WvO3MZLIr9DitTr7QKl0XOPTwTuc7bI0Y51
	 PEM9lGv82OIsCUrPY4AtQFtwKO1x+uM+cEqsmMBHX3lbbhNaD2+uQ46WZkxnNklA25Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tZCDbQECJVvI4Bof3GuEsNYGRQykGRsy3M+0rwkqHec=;
	b=ygpmmEVZ80FQI0VGAO83ttv5Mp58hRi7rYJmX3E3pPeoSf93hFQRjKKdGs57xIXWcFLW
	 DDOmB4CnKSPsj69tTdUYNc83hLLwks0ZoDmkRXU7xlIib1RefpqUvE0WR7ATgR1opvFXI
	 XjkZNX2rHHqe2WTqUcEfpmrNbDaHCRkc0Kt6nlkyE2g1W2s/RM80kAUTe4nd0IOQomLag
	 BlNLxZM6Fos2qANH1zaYGghf8GMiCDa2l5FhoW1kJc7qsnhPFu/sktrjW+QrLwPs0jfy1
	 4MocnHn5uQe6jWqhTtXjsMw+Igg4/utwzNl3ww/KqYhYEB+0yuFCdezndpYFqfz4LIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzr2LA7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF89606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzr2LA7I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216453;
	b=vbqmbBYNbTiAAO/6lBvQXVgNQuZaoh2WAdvimoKGtdI3XHbsmbaLHe84fd3LoMKq2hgx
	 oynE99vcB9V8DtzroS6dfnlBP+JDt7CPMG5kT0zu9nkdKtiX08bvrAfSWUrYkpiCBclVy
	 Ae85pVDPQDc1huB90cpiVrlM9MfxGMbMpqabgNoNPUBek+/PGbeImQ00cizGO2lVLq2gk
	 1uRcizBZtBoLainwFsfORM9k/IDMo60ehnia0SfRoa49bo77S9B3X/qfhjSMeZqMqu2fd
	 UHMFNC//KvgwCh8aCOYoxH/TKUZMd+91RHGonnRmAlrlFikLraBtcbrs3akBXo+a6+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216453;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tZCDbQECJVvI4Bof3GuEsNYGRQykGRsy3M+0rwkqHec=;
	b=fAptKT3hGiVr9U7L8cASO4IOLUlVsi2B9oksexRTVcADWb1MZ58cjNAUlMkkNr8GoGfP
	 3i+TYLlCjmvlBU3vJoodu0W5Vo0s1SGJK3GwOhd3ruaMIduvAUeChswGX9XL0BqGVTTxy
	 iZOTXGQ3klU88mvo5HcHMjYZC/MhMybaSfqQccb5M/9g1WmCkaIFNcxuMFbZEGeTEHf+i
	 pEc6T/GvWLWW8XO8ISRTw/8WRI6wF6GCPuZEJ9FaL+RogWNiuf11Mx9WQArrjT7GAihVx
	 7CIbycAgOkxA9ddy7OtQuILm+GDRFjpJ9idYQLmKI3fHbCC3gOIm60W4QBmXYo7JZWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC8C51F01566;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216453;
	bh=tZCDbQECJVvI4Bof3GuEsNYGRQykGRsy3M+0rwkqHec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Vzr2LA7I1+cXd1+Yr0RAJSzHE/ee6MFbnByniuR8srsszIGF1i67AfkY4dVEKyu2L
	 j79bjg5vLVnYBnF6JLkEN4MyKA8jrlSBnqWcuGg9WDxefaKmQZxYkc3tHD0/xALY5i
	 waWRh1e02SJL6zd3l+z3KeU6IqOyy3AYrpZoaqiazXmXYdW0D8CNCe7wnT95z86oSa
	 ZpT2/1uQr/qC9W/jzx+G5Q5IO9rzBewHuTwgMlf6C+ab5afhp1nDbHGKkQIlSWNEOV
	 +IPm1o9Lf0fxFJExZzS3d5u0UIoCC3HkUtsSVs1Ncktpw+2jxF/7vFQhdahYgGXJfV
	 6LTBRIzkhhqnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58ACC53871;
	Mon, 14 Dec 2026 02:47:31 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:28 +0800
Subject: [PATCH v9 3/7] drm/msm/dsi/phy: clean up the PLL when vco_prepare
 fails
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
Message-Id: <20261214-rcg-v7-v9-3-43a04ed7c811@163.com>
References: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
In-Reply-To: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=1187;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=A0pmqTEtL0EgkTx6fcP1U5MQrKScnu/r9/WME8TOaNA=;
 b=PneopaWIlegDrFc+d08G+BR7w4udEluZv4inc+k90amZ7mqKlIJwgyLWlgBrEuZJMq0PQBS9S
 w/oXM3XJLiPDxkt8PLopQqfQnyda8gTwh5dUJc19yz/M0CHwbBYnPG6
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

dsi_pll_7nm_vco_prepare() takes a PLL bias reference before checking that
the VCO locked.  When the lock fails, for example because the PHY has not
been powered yet, it returns with the bias reference held and the PLL
control bit still asserted, so the next prepare sees a leaked reference
and a stale control bit.

Clear REG_DSI_7nm_PHY_CMN_PLL_CNTRL and drop the bias references on the
failure path.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
index ce86dbf61..25f7c2570 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_7nm.c
@@ -513,6 +513,10 @@ static int dsi_pll_7nm_vco_prepare(struct clk_hw *hw)
 	rc = dsi_pll_7nm_lock_status(pll_7nm);
 	if (rc) {
 		pr_err("PLL(%d) lock failed\n", pll_7nm->phy->id);
+		writel(0, pll_7nm->phy->base + REG_DSI_7nm_PHY_CMN_PLL_CNTRL);
+		dsi_pll_disable_pll_bias(pll_7nm);
+		if (pll_7nm->slave)
+			dsi_pll_disable_pll_bias(pll_7nm->slave);
 		goto error;
 	}
 

-- 
2.56.1


