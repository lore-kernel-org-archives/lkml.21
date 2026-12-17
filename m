Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511857;
	b=YfRIbWXc7Iy5Dl08k5QvrnivHaoLtf1Q/xxl9zeSifiIR/F8/SCsbovsDaWyoDEBa7tA
	 P7LrUU6kYB0sMaNq0Bx6k43GtLwxm7t8eZ0kEdBby4orRMZZ1Bz+Nvz/BHwpjqN1vzPjv
	 5zc0FHHf1M4CAQeg+Aa1HPq8sPvzPkjDoMMbyL4i7d2HsZ5ZhMJ2/DK+8Mrppu5DydZ93
	 DiuoyKFjqLEaeNfU7PV9uNUljt4GRLU7T+9q60Q79waTIs8yRalWCF/Rgng0TkLAgnJuI
	 ir3kxxen2EsWgtgIBp4Qg0bcUxdaqB1Vy206ibwF9K4Iz7BG+WxaV4fcx2J0Mp+mS5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
	b=10ZN8oC7AGEQdj88JzJ0lupytXQE1zMiGyK4u0PnsbCOLlieGOrCLt1D1NudyQqQ1kl9
	 fgo7HgLq5PCPwOKvb5I9NxJDA85EgmxNtOjY2h/DsEqv6eWV0MupxF7gYeqO2k/QI139N
	 K6wrWHxkVI9mmHM2ELpors5EajwY8uGCyaVTYnYRzd9DSwKv+MR4VouIp/Dba/M05BRSS
	 578UH8QYMBYBea3N6MKxAKah21hJOdV+EDYOvvHX5oPxVnRF979TqAW1/rTxBEMkcwyVv
	 Xs/EUUBCvvohPgx66VYOSUnGKNbe/2mH9/y/XvQ6Yo1JqhPKxtQUelm/vMKpwLUv72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saTNNSGT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B61B606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B61B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saTNNSGT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6981935e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511855; x=1798116655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=saTNNSGTns9WQJIgXKCAjL1i8gRmH8mQM2IJDg+wEWrBOK9DWO1X3O/z3ESmyMAwIp
         Mk6pe4wmberyQtRE7DDY6L/A3qFCvXJqT351r8erEnzKbGXSmY9h3DVn7dJIGFgJSF3a
         CfL4dmOqGgOGNLPg73HeuWa2W4pww0b39aECX8RQNmHHLGHczyN8LoVR4Kl4U4x8YpzS
         rE6tgQDvF1PDnhTxq7nxYvt37p3QVxB0gzB2xA4XCY7Ob+65Z238CfH9rV2qMc6vfG3q
         6/osAvB13bs8LT/23cpsB8T5HagPYgV2BtS6D7H08K/EkSQTrEH+7hexjh2XpsPxNyae
         tSvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511855; x=1798116655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67MQNLiWp4KvcyW6bkvAH83JSChJkQDbTW87uolc65Q=;
        b=ic5LEaQdKLvug3f1QfcdjfNbndA8copO5SoamsXjPyM77hAHJqhnrHyAOKyoTmZVSw
         0j9ySdPSx5BCe9HsmllZtblhj6lXu9q+hPDjIad864z8kev9KNCCkhxOODkJA+eTjqiV
         BXoDm8Rfsps5ZrYhriaE9zZxuKFoMdG6Low7lG834O0+yNe6n3CKsRxI2LR9t3g4gQHg
         F1vPdazafV7w6zJ5jYhwlV2crX2lUKqWHJM/vrqy6dlpSV+toQkI/X6nMx4rmniJks7G
         WfZB3E+DySU0+XHRyO9HscxeUMlRiYmRFz/Jv/5Z5DiMkA8pL9/Fd+JInt5N7C4Run4Z
         fSZg==
X-Forwarded-Encrypted: i=1; AL+hErEMsloYR0YfZkXK1rSYjN3BTjPnv7fDkA91+vo/cjDTz4DZl4T3MlJtIFc1IOFqTGaY6H89ZF28Arm9Dyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWD0G3cKnFg13ivLu42s/e4/p2U2fs32jhx5Hd/AGRDeBRjpVV
	zySI7CJkB8bIBAzx0gz9+9XBWdB/+tGKdkjgnd+bIkmFqmFgctXK23LZ
X-Gm-Gg: AZFdTZcKVbP7dGgCFjSK567Dg5Jh1EWYRZSW1e2Fs8JqcW4DknJ90yJxHh8kFDlZ7UF
	TKFfYEBIRuO1Rg4LHFgksiE0r5DpcgtBPHO4hNRG0ZMC3hxq0OfZcIk8l++Sd+c37y//yDdeEYR
	9aUUoIAVV4hU6Wn+M/dUvypEi2Vb1xkrwIxUyClUw+dH+nkmC0EOJbdwxxu9Q1FjmNZvi/PlH0u
	d08BfhrVRqdY6xuhy0kau+5y6/sEj+ax++WaV8bmiz2myn6ehspUW4DvsgGozCmAbwa52VkYeuw
	aG0E4pwZRJSC8KBBsU7oJFtj+8+gR5J6l51KikggXOoUsbFsdgV65T9T8WnlfQ95XOxj26N7I9O
	QOWejp1WmgUQk69vXTpyfFERD74xofv+Ec2Zzv8cHPfl/8ryWq3ZQR9d3P3FmDDnOxkGAtSut3w
	QCxXyjrqyDeXsPwiGvRjea92+94W9VnAtjHYWi3DO4TU7ijwb7hXve24yocw7Vd9KWcf5AhPSM0
	k+/GdT3wJFdMEdTtDIvydabBO/9+aQCbt/V7Z+c+O81TRxATDTG+cBc+E+es8bK+KwWZGXWWnAW
	VFYBd1GznRxDjs3kksL+YNffh7bmERvQfoHMh4kVjQfREYsKGa1tBaipZq6+i6zFWtKKdgX17vb
	dQgQJ9d0MMkKJmS0RtvC7gHzxaMWPmx7QBF99e8s9XI3UWqFv8AM+mEKxDwclxEldOxtc4uNTrN
	ff4qcf7/tSgSXsaw4NPjgaWODKDbFBfKIC
X-Received: by 2002:a05:600c:3509:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd9e0cea12mr32785465e9.20.1797511855380;
        Thu, 17 Dec 2026 04:50:55 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:54 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 02/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULL board variants
Date: Thu, 17 Dec 2026 13:49:58 +0100
Message-ID: <4915ef0e2d4ab47ab68563481013fa99e3549d51.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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
v6->v7:
 - No changes.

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
index 5ffda38d7dee..6f3188726c68 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -837,9 +837,46 @@ properties:
           - const: phytec,imx6ull-pcl063        # PHYTEC phyCORE-i.MX 6ULL
           - const: fsl,imx6ull
 
+      - description: i.MX6ULL Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ull-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ull
+          - const: fsl,imx6ull
+
       - description: i.MX6ULL Variscite VAR-SOM-6UL Boards
         items:
-          - const: variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+          - enum:
+              - variscite,mx6ullconcerto  # Variscite VAR-SOM-6UL dev kit board
+              - variscite,var-som-imx6ull-emmc-sd-card-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-symphony
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-symphony
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ull-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ull-nand-wifi-iw61x-symphony
           - const: variscite,var-som-imx6ull # Variscite VAR-SOM-6UL SoM (6ULL variant)
           - const: fsl,imx6ull
 
-- 
2.47.3

