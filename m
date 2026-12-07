Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667966;
	b=u805qyceASNAX6xIDWV/8sZ4EvzrVRXEUBfin+SdplXxBLSSItAirjRcP6JuuON09Cwy
	 TSjXdMryETCm2tQuxjuNvCg0q0+q/VyoGMWUBEsP8nQ6BFVoLBjF+kIJg4nEzoXiutOJE
	 ZslRuoD2+2djkmuNZbt8mk5V2mrz2/t835g3jFekfHZNBKVwVlzTk3gISd2zPf05Jl/Ts
	 96Y6OrD1INkuqhTezx7S4TSsUIxGgJoZ9XV/FHlaQh8PX88Vgp6dyX8hSZzSry3fJ/YZq
	 xKtAwsTTKoXRwqjZ6xupx/Y6VvHZsahg3C8xeYyd5BiDdELvuxPjTqqDrCWV9leKIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
	b=BFDPKSRXG6EP2FDB9DRtGzJ9otwXjCo5/ckSdxxy9ypD31+FMAigeVuM9s2wzoclJYw0
	 I7CspCsey3s7ZwIUY87O1FUCytFgidjN7T5oCY8chC8C5YyUiH43X2jfoBggEegM+y03E
	 Q5NJefrzMlpwre957es6PDAUK5V1iGoAF6lZ9s5XMl5kqnXljWGG87HPAClTjRVC1XeXK
	 kaiUwiZCd6fhFCaFOS7euiot83WyT6cK14evTFjfPlBoep1kITws/op+8QHAd+h0ZYuqE
	 vcCG/VJAHTXuiN5pQMGmhCuqeMUzfiDy7wBnGmfBFiAf+PlNyVY3AwnUMqBXMLtQnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Juc4jdVX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3501B606A689
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3501B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Juc4jdVX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491846221ffso3209887f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667963; x=1797272763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=Juc4jdVX9Q6iTZMrzVkmVO/qw3PNPly1L5vO+U9qJ0b3Zmp8XXrT3mgOSXnmyetaQV
         ORyNPGmHHs+TP1xEuo4Tats3JOW39lRZme/G/zRskNvNOpk+p9M++FQNEEF9aAn9Epnp
         r/BHHkM3KtVVuTtV2MsTx09TIUmJjg9m62BoI/daB88gcLpEdpd4Rmjs0k0YSUwSksCe
         2uLmUKtj7E4SrpUlBoIpWEcPXsiMR6xoybJ3uGBks5DzW3kYjvEXlbIpI/k4o/xT74OS
         CetfkUuEXeRe+dovivUjy47cTjfEv9iYsePUejwb/eXFZw/Hw3epdmE7HR5rid70WriO
         636w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667963; x=1797272763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kG9UU2qJzV39ggM409zr40OuIDU7fgxO8sjfxbrE4Lk=;
        b=evjROPE0gVIak1dda3z9SxTFooTapRBeM6HGGCYN78MH5Q8X2Jr0dB2gbuam1AEcdl
         NmU36Yl+X+6eA7PGt6tyi1Hw5mNK7vABuKNJ1NgzFaIqWM8D2qjoL1K2iFi15S15qAWN
         5g6569Ykm/0U2pX9yT9R8M4wo2bzT7iDSnJzMk6PpnxjK4R/kI/ttq87nPXwmqtrhqxR
         UA7pz7KcvsV5pw4Raquz5CxcOzSRFQbLTb02NRhjGuFVex5TvZpjpsG+midoQozahvaR
         bH7aoUsRQwcCy32Zxkxj3PU6/Aq4idSllZbGHHhqdcRWXJBtWoNEp4MJg57zSxWCTRr3
         ixRw==
X-Forwarded-Encrypted: i=1; AL+hErHIUaIf5mhWY5LtJYKP/EXWX/qLZYDQ7wOIIiM7fHDrPItY9mV/gRJE7RtYWs+uOAUYgtK5ZzSGqmmHP7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN6cMnn71nk2Zgde5YtiAfonPTpQ2Yok+h47YWd+Rbiu6/LUzH
	pNIIAVtTnq+Mc8CsxhIRr7hD4KmBV6DTxcPOcogD5ayz7SflUeuVdnGj
X-Gm-Gg: AZFdTZdXavCXtiGyZUDa/srXYZH0Y4pQpcC8De+3clDcSFXwaLsYI5dF2q96i7Yd92U
	CfyUW/gpunsNnZqVlWt5ULy7s/IzHXvmq3Fv9Q47v/QOKXqUyy5OxVEwL1cRNy7n41KRyovl/Ze
	huDkCE+hv0DlABt5iQ1kRMqfMuTOpRXQvoVFYVWswTYlbh57o7qngYRHiVLdhLlIHOJrhXNKyOW
	ytCFMGZmloI70BBFwkQa6miNBEtxtS7GOBdl/YmQ7Gkvp4jGdiSB+Or3eu5Ph6pWD9Jh8zUV+xp
	Yl6DEV3DQuc2M8Em54EQ6ps1aoKc9CStheiQW7vyLwwvk48Rc/Sq4UZbbg0zSLxWAqbStVUHwX+
	ntfNuyZL2EcgzfJ5xigLJPY20wPMNOUso67XU85DJZlpFwlnpwwA40+qmPRQLhPln1cyDTgEZin
	m5sy8oJy0GXd9LMdFM6+1D4tfhzSUyH3u8ka2DyjiF9wPm0aznIIDj2hrhk/wYkaQWJDKioQza5
	ITMw/NbjoK0GFUDSSHyASJy3m9SRlmG8GZPrRkmnwnsi1NLrdT727pW+kJx0DgHnlWKuUNmWkVu
	EjLmT87WjOnl5TZpYYVb2I/2JBleL25NFJU3V7qvmJe1zC0hubppmEmLzQWwR5kONUsSQ8HAC8z
	O4VvKyAIXd2BOXKFgqkKLuWFmKZXZDYerLe8FYyek1gXCiXvd5jnD/b4=
X-Received: by 2002:a5d:5f93:0:b0:4ab:97ca:c110 with SMTP id ffacd0b85a97d-4d1e9562c24mr24193431f8f.27.1796667962529;
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:02 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v6 01/13] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Mon,  7 Dec 2026 19:25:44 +0100
Message-ID: <44d5042ddbb7fe51697c76aa21406d5a4af67309.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Document new VAR-SOM-6UL configurations on the already supported
Concerto carrier while retaining its legacy compatible. Add
VAR-SOM-6UL variants on Symphony and DART-6UL variants on
VAR-6ULCustomBoard.

The new compatibles identify the SoM storage, wireless and audio
options followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Collect Krzysztof Kozlowski's Reviewed-by; no binding changes.

v3->v4:
 - Split the board binding by SoC, extend the existing VAR-SOM-6UL
   entry with new Concerto and Symphony variants, and add DART-6UL.
 - Drop the redundant -board suffix from the new carrier compatibles
   and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 39 ++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 041067c6a0bb..6683116c9402 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -691,9 +691,46 @@ properties:
           - const: phytec,imx6ul-pcl063   # PHYTEC phyCORE-i.MX 6UL
           - const: fsl,imx6ul
 
+      - description: i.MX6UL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ul-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ul
+          - const: fsl,imx6ul
+
       - description: i.MX6UL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ulconcerto
+          - enum:
+              - variscite,mx6ulconcerto
+              - variscite,var-som-imx6ul-emmc-sd-card-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-symphony
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-symphony
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ul-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ul-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ul
           - const: fsl,imx6ul
 
-- 
2.47.3

