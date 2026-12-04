Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404524;
	b=5MAJ+v2BkNKjNcPiAQ0xdjl8BMGJCHUWeV3AZCo54RatPkDXqEuQtR+ePaj6x9SSWBz9
	 H69CV9I5bs45GRXqZ0tfjgWiOYestgg8ABcYLFgRG7XiJckT1kgisIdXX+MTd2sfwjE+U
	 l5Bb4/1sRyH8ecyonf+icEr1Cm09+j3Hrd8oBiNjp475p7EjtrOlvjArJLmuw/28WPrwL
	 iMxbxqAyTj06+M9m7971K0G504mLkAXTWCBV+3y5C+VZJRmqyO1IVuDiAxjKdTQ4NdZcQ
	 5IX5lllnN2qN0y3CvF7C7l0Bv/IZ8MX6kjw/1R3tYfDrLE3m+3FYafKbG905p1DNrJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404524;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=7DPv7zPC+e++hx0TAfYCG1411e63Jl4upuUjODXaQJo=;
	b=ErAabHbTHgJHtitE5jHhpi/RCjHPdQOY4RENMzYySGq1GBXpgAg6uGAybrrcYGn6SrLh
	 RbZ0VT/EcZclTwbR7wLnuP61sMVpHG+J6wifNQli5RX/8yyRbSf5lLVYyxenvYgPrjy65
	 741fR4WPtHOTu/TG0jT1bUYCCfzMTMUjeaxE+WyBVqNOUePfgVTOO/xMWDT3clD3W9bPt
	 IHb2IU1qqYO6PFHy8SjMZTuo3Rcspfj8wXD+uF+IAgqcMfVdOe0Avn+HPa8sg/UebtqhS
	 McDn+AT6RJe6rJJDz9W1LpLah8qQml5EoAK57EdTRBIojmKG5/lWIqJCucim9dIMeAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="R5pjaGp/";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FC5606A33A
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FC5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=R5pjaGp/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 149EC1A1956;
	Fri,  4 Dec 2026 17:15:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DB7B1603C4;
	Fri,  4 Dec 2026 17:15:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6B2B711EA1860;
	Fri, 04 Dec 2026 18:15:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796404515; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=7DPv7zPC+e++hx0TAfYCG1411e63Jl4upuUjODXaQJo=;
	b=R5pjaGp/48/Jh/yxoTUzI836L80JEM/PKkaMUyepfRvkTpwfttUzOi1vOx2voU/zc6soSG
	XvZ6w350lPVA9X/kQioW8x/VU2jZzzCnuPI5OeK9KL5r9A2z9IWaEWl7xs/WWL1NRBQzYK
	K0AfQCfemoWaVHTB0HYU8vCpH/HFTMf+eHpxqIGjqDzcyZQWKzgqjNxaoqiXQr+1G3ZCGw
	k0n7sg6BT8M4yA9erO/HjdwsmOijQa6wSoMl/8FIgmVDaPJ8A/APxp/iD6yRZ/gOl7R2At
	GMIjcWyhsPLwGIBdXsrenD7zFfTlMH7zB0b0FpL4WfN6o38I3lz4KSzuao+Rxg==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Fri, 04 Dec 2026 18:14:54 +0100
Subject: [PATCH v3 1/3] dt-bindings: ili9881c: Add Saef SFTO340XC support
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
Message-Id: <20261204-feature_sfto340xc-v3-1-2417aeda6126@bootlin.com>
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
In-Reply-To: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Kory Maincent <kory.maincent@bootlin.com>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

Document the compatible value for Saef SFTO340XC panels.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
 Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1d..b28a990a4cb88 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -24,6 +24,7 @@ properties:
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
+          - saef,sfto340xc
           - startek,kd050hdfia020
           - tdo,tl050hdv35
           - waveshare,7.0-dsi-touch-a

-- 
2.43.0

