Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930460;
	b=vk7tuYiFivYqSL+sltCczReNLiR+fPhJzVpMbh5QET9P32WPBPiLrorG20qbQoI6FXyg
	 YUxEUs8d4A9GjcSZabxD3W6/lBK/Lk0rEt59AImcgyGs1yFLq51w2oPwHtuZHVtsYs6wD
	 Xb4B3an+5Ap/hJ0724oBxybZfaHpdXV9Gw62VReCkwUEMo8dFwtMABqo8RgyPdh62x+63
	 R5nZ3IFT5m6Pc4YngW81u6WTbzARz1miDwLnjg+di/7yRu1W7FQErjQxmK1UGD3SvKyW1
	 TBfjScezlW+H3c6xibVbi0zDlLEJ5Dawlil9v+ZnmT2oz96ldwCBVBAi49udxHg4SCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930460;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R69QqSrjkzYV/iE99WLiCOD/nriiE5Y1WfVgqPJhmz4=;
	b=aa0c+qxQRfD+LxrWqknyLegCCVXO/xj5qcRVR6fHEXDGp9yE65oxQ5apOgj6auMJG5gb
	 6E/KPmK9n2oyPrY3DzcktJVo0HRafVMoNRGdn8sbM3oSZlocuRoHG4KDcethoRHF2iPvg
	 l9fGk3JnSt4DB/mGo8puo2RAzHNhTDnt+JmBXQMhRT6tauoBDnhgPuY6B4OF06bES7hEZ
	 sn/8JhPVClX58hJwktxtuyoUjU/o6IklT/Syr6u181QthyXdINEF2YKIG2vvWh2F0eJeV
	 nLw+bJW5r5qWaLA3rvCJGRTd0M3bTVQJ43IIWDXhc4uhlScS0qD2PHVuZh/UxlS6xLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kQ2M5Q/7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96375606A31A;
	Tue, 22 Dec 2026 09:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQ2M5Q/7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930460;
	b=ZCz/il/IU9VZ+li8CepGvLs1JSOv7G6gW9vC7yZ9DbtmldsoqRduSsL7HdTrpygeVz0i
	 P5JWD62D7pi/eW11v+ooMXdqXkhdCla9QfgQXl+TJM+pJdvdqhCuVvDJ5j57xCPi5GI1f
	 GmC4hAxK/4zJTIh/lGluuwUI+N2Ihlv0vDFkSh2Q5fUOmwxaF0EP2p2rGJ9e5bvqG0C+I
	 mlHPm/vz/gxjsTRH2Jg6snDnTX60iRtWker51Kb8u5ctE8Gtfd7DuRAHeQn/monh+W2If
	 5b7UP1LGKu4hvyapq7OFj5taNUYZzf4Q7aUV+bdCR06pNO0sMsDRAVZ1Hnxmg2B8a7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930460;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R69QqSrjkzYV/iE99WLiCOD/nriiE5Y1WfVgqPJhmz4=;
	b=z7QedG/45Vx4oAdAPRX7k2SGC+MlpQrcy+OScdCsSmsCJ8SmP8YUWIw8XMoWvfA0bJJA
	 qPjX0fcDOVM83yupc7tj4I7u8/86tVHsi2zPxnSsq1Eyzi1EU+DsaJ5a5LSEuklWBotIH
	 X1C6JSEtNze2I9R8nu/jaxRXjNalxPsWuqdP4cMs/ibYZi/W9ZFt/HUlR4uAjze0rmm7u
	 RbtoLb3Iv+V2RTHZmYsvNSq4PtzSzdN1QtPHq/frQbuTUwTubLRinC9bZ3sIKKDXv0Tk5
	 Lj0rzt/5dRwlOQ+NYS+aj9EUKvm2Qn4QkmUqMJ4oczF15xn1nQTGaEhmqz9/sjylV+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DC80F1F000DB;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930460;
	bh=R69QqSrjkzYV/iE99WLiCOD/nriiE5Y1WfVgqPJhmz4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kQ2M5Q/7FMDlgtqaSswub5+xP/dAtqiYvt7nav/OM1GHS8EVuRMEMe/oDsJO8sq5j
	 oqr0NgYCULfltvn+mj/Xk9mMQ+zHScHm74ma9ctOPPv3v0nVNltxiSC5cn8GGhKNrS
	 HXj4ROw06dw3bECd1A1Zqz/Mxv3ZOGresnCoVyhyHovLAv+D81njCogakdgbW1UsTU
	 DS/DbZenaBeGvxealE9lQj2y3fDN/vy9bIpIAKho2+uJcpd859UBieye5kAWdBtjJ3
	 iCoEYYOg3e9he9p83cBtlOj3OZV0BDwS0y0IgbiyRP7NiY4l3P8245eIhzCmLm2jEy
	 qcIoqUD6vSFXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65C0D566D3;
	Tue, 22 Dec 2026 09:07:39 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:07:38 +0000
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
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
Message-Id: <20261222-sc2-irqchip-v2-1-7e272c4024ac@gmail.com>
References: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
In-Reply-To: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930459; l=992;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=HJQqzNTbSMRd8G3JrfAAmtumq3t06HLYt7aGn83QMWI=;
 b=OfFadFGuBu3crhjltrh9zLQx3Q1BllRGIGFAMaYCOuxPErRFIJI+9tUkMrka54/yCkmCDs2ZL
 T/64s1RBU8gAChZcphpMreNnTgNZHtgP/EoVe7NGa3wo9+nguo3eh+w
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add a compatible for the GPIO interrupt controller of the Amlogic SC2
(S905X4) SoC. It is S4-like with 87 GPIO lines.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
index d26671913e89..eac649f4d057 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml
@@ -44,6 +44,7 @@ properties:
               - amlogic,s6-gpio-intc
               - amlogic,s7-gpio-intc
               - amlogic,s7d-gpio-intc
+              - amlogic,sc2-gpio-intc
               - amlogic,t7-gpio-intc
           - const: amlogic,meson-gpio-intc
 

-- 
2.43.0


