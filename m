Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736899;
	b=sI775zFpXSdvwExp63G36RAbVZ3SrnUDJUESMxJEVFkfQO97uTWvjBO6v0Q+//pifnuS
	 30FKr0DB4PeMyH7oBUr7npE8jokjRp5Fg0k5khFC6QPkEApCe1yPqK3GelgKY1b1pCEnQ
	 YSKcPoadaM/d7EB4fS9M3P0zxtsN054/8jWKnxx4V3kYE8atxoW6CakucrPYNY4/O65by
	 4lyBLCL7ZLRdoD34MYpKUTxb5BiImpvwOyFkSAOyoQZ7mMhQdrfZ/KOH48RH/9A8EuhcG
	 4tC6V1H4fZmDVSvL2RaNooNnOzO6Ia9yDKiXeq9+zyaJTbNVJDlSqxlP53ds3CKH2Sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=EQR+mbtAFemTXksZjoYFTghh0YzbQ+4VtTB7CiwURZk=;
	b=JZD4s0NZ0mCJ3pKiGSxHNc0vjWhYhfjZ7CjTHb9mo63py1kJMIzugqvcJeLA6wff/lwb
	 tVzJO5hhtLEAtrF+tpfHVQ2cCRbBqww8Y+ZF8VBEe2dN47AHibVtsDkJG7Ne/RUE7lfF3
	 hFtXVgADmPoJuV/lMsMNG7/NjJxDyFvQET1rmSS0K29kWskwn+cCs4Znt/WPZi4lUEdZw
	 naf+Abm2/QX2Qna9dHY17jgxuTVxwzR2dvrFiOtsKWrRtbFkDPRetxz77x++vfs1OmbGI
	 5QsZPfGHoI3W/3NeWgh3LrHjEnynZoY1wpRUAT53/VteQfG8F/B2Axqv2gvupw3wdLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TQXnDFtk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A77E7606A333;
	Tue,  8 Dec 2026 13:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A77E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TQXnDFtk
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C04AB201862;
	Tue, 08 Dec 2026 14:34:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQR+mbtAFemTXksZjoYFTghh0YzbQ+4VtTB7CiwURZk=;
	b=TQXnDFtkMNlJnkTzG7M6dcVOiMmCM7hCjVpXWHbYkNNZuTjx3+18CT+wwrSyje2TUeTDdk
	CBX65KWYLuBHchLYlDS9cI+juO6tezEQERWVpRtqyZaTCxNxUA5a3spLyyYtBs9hfu385P
	QWs3YLFuMWdCi9eoRM9kMmE62tlXmBJKAh54eYisFQ8NhGENjk55Obvl+ArdYzc9JmhP0m
	X5eQtp9XmI5qCQQx2rduPx5I4hAwGWowi/QZ91t3IAFNC/447dLcR9b8M8EOBYJhNRyf+o
	UCBHYmNxC0Jto9xwrP/MCO7gzn3pk0Wkv7WPH2MqxuaixnSj3lT/d+puMpeMTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQR+mbtAFemTXksZjoYFTghh0YzbQ+4VtTB7CiwURZk=;
	b=YuwfaZFbo0RHV0qL6/Hz2N6PLLqSYWPwblzP605xQgETAygndaeXwzQJbBnJwAc163sMIj
	ry2xUXUJqHWFc8Y01f29Hip6cxEuBauud8WVM0/0pRpmmRKb1hyaurMM+V8QNfHAHcnizN
	S7xZJlEzsTSJRrYb7UevCxt//lmPCqPYFVT9p+A08HdNLbYSygC4/fetvbRHwpDk7RYZSE
	60Er4NycBNH1TPUwH/t4qGSVVOGnz2UZ9kVAc+UhTLNCE33DDQDjqbicM4cUZlsNxLfG2W
	1PRYQS5OyNm8DNESbv2FRl3q1TRBOlZ0V2iMP7FF0hWR/P2siClhmpb3dyp1xw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736895; a=rsa-sha256;
	cv=none;
	b=MQ7w/0ehlnLMvxlDmHNcSS/0g0ojj4XtkJbDafUVlNLcFqUay4tzYMNSn6xC6JNi3vu9O7
	6Rn7dE328smDklRcZtxs6KysNB3zzgRH14auHE6TXeL2RPirz6lNjAGFD8k/YOgiuK1VUf
	fSwtxYD5/D3Ezcm4Se0bf3YTZx6ZyO16vbkPoGh17Pt90ThkgbqBrgZPWw7M/UjkR9giCw
	6WhLnP75smCmUariCUwfN3D+witz4MvZuNjOYF8Fco2sRhAcifZOK7MuGr6Gy+Ue54uiCO
	0w66sMYImmKW/pVRPW9jj/pP49N9xmmypOuLZSc17IM9St+78cTFFDS9wftrQA==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLL-003QPd-2B;
	Tue, 08 Dec 2026 14:34:55 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Tue, 08 Dec 2026 14:34:38 +0100
Subject: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.15.2

Without the PMIC's I2C level translator enabled, probing the GPIO
expander fails with input/output error:

       pca953x 0-0020: failed writing register: -5
       pca953x 0-0020: probe with driver pca953x failed with error -5

So enable it.

The GPIO expander is connected to the level shifted I2C output of the PMIC.

Fixes: 1a7d97c2d386 ("arm64: dts: imx93-11x11-frdm: enable additional devices")
Suggested-by: Marco Felsch <m.felsch@pengutronix.de>
Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
index 33ed26aafde88..b3dfe516b1d55 100644
--- a/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi
@@ -216,6 +216,7 @@ pmic@25 {
 		reg = <0x25>;
 		interrupt-parent = <&pcal6524>;
 		interrupts = <11 IRQ_TYPE_EDGE_FALLING>;
+		nxp,i2c-lt-enable;
 
 		regulators {
 

-- 
2.56.1

