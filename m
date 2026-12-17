Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511855;
	b=dTUAyPbuRXpViHP5+1Mtx34ieF3hXa1bI1x+NVpD0sMbAzSsWzv/MiHkGPFihPf9vTzW
	 D1K0eZGQSPt4m8h71OG8P6iqHfaIlPA+244IJv75/x64cTlnakP1notFwCyT7kclQXxYq
	 m1/5wDiTomkA2g/JNm/3SpZKdlswJpBLV7mbaj0NpUfbCHwpO7H3+VvxZsTWcbUwnI+NG
	 JAfc0eHUH0A3vLnrTG5xYVXoTUWQf7gwlngAQDJjYCzNXMBhh5JIFqgyZ6QthINljXeUS
	 DbRXWSQ/GxEpHQnyi5dvCVaWFXtF9t9a0eToRwUUwARQtV2Vigcd/5Sy37+kjPLuryw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
	b=T0u8YwRhlSPPZNXKVsk6bhaU2wx5ev0nPp2TZxy+xaI6nBIrmM4P8T6VpaLr7MtZjPy8
	 F4juIt8bHqOF6LXiGdwtKvVSBz4uIRDlC//YMRxawxorN2dM8AgvGW2gsE3GxgC4/oEE7
	 XlpRTA3M+CVs0werj08l3EFNzGiDNp6SjDUktF3fVCTOwaveQ8ITkjm3CrT0YFDLHsQky
	 r1FX4uz6nOKqIS2acMrVCXT795RJlssKaphmVRF3vr5GpcMIu7s1G4zp8RMogzPWiE6d9
	 pjKggSb6QMWvNvFhWE7A6mHTLHRoD7+UNIk8CDRN58XWyiBvyT+BQcfTIrRSRpJsphA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHNrN09g;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545A7606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545A7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHNrN09g
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so378045f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511854; x=1798116654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=jHNrN09ghyZlQUfJ3z7uROM5FAZWzVUM+dNjWChJHSpRqlIgUcBH6eY0kkny+U/EPL
         RFFBpdCGd9KHrl4W1qebcU9p9Dg/6JJb6SYDK56TQy7UN3qadiwxkw+wNVRjRaCeiCnw
         pjwNGxcXU+WfmvRrJ3X11iVq95gZKxb6leVyY91zLIHtWH5jKmh6QqDsSwsTjdtPu9XE
         n+9c9cQdclLMp5ogGTFNJXd44aWMT7O57MM68S0fnrrpoKpN3KK5/ynfK/RcMBWTzYlv
         yiVbQcJ8rF1xXcy4x/N+ir69U1ytaf3dfX2lNqsAAbICHbo8i3caQ15SK1oL2nQLBzFE
         fTfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511854; x=1798116654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FmOWWoEPPebde2oiE81/4cABrxFvUjwQe/fCqsy0t2k=;
        b=zKo7453gYqBwpR2EL0Ue+omVlIJZd/zMDZa2Zp2vSGBsB3f99Tm0eBYnS0SQQUQTBh
         tnEFIKxCGAHxHllI5cmTFvRi8gqsscZ/7Farq5mDh2WZwl+2kvYexWfsG7uTcqpDzmaR
         C/bvNUErtQdGADspBlLfyhVhptHxq3FDcFOi4lf9lQ0FTI1KKdJNl9s9BdpE9LbHPr0g
         RzIoGmyoyHkih78LDsM10RY7zTRT9bBa6DWLC9tM0En+ZvvN6sTMjQtj/h312ViyuWH0
         eB07gn/M3C6ICbawx26IL5G6duOod+xPov0bVfELEvKs2JLq3xprav1wVtbTqIo1CgZ9
         SpCg==
X-Forwarded-Encrypted: i=1; AL+hErE+DktbbyQsDubrWBe6ukNi0BGpnFJTnyWztSEgz3Ln2ieSBHiNXmVINoEsdOd/do04bBJg2OKAckp5Ri8=@vger.kernel.org
X-Gm-Message-State: AB4q+uECEh4Y1JwwZ+a4WQpOWW5SxVNcNgN7u9i7IjdEf1kULKgWsnZ1
	Q8jAhMN7Vdvk77VVJfRZoWVMF5sIcuVrzZGEmGsPKhQz9HaHPPeyQpNHBwdRnuMf
X-Gm-Gg: AZFdTZe2IEhGsG01g6K7As1McmR+GgmHnL562VjupdbamsQzt13+bVv8cp56Mkh8pGm
	5AS5Du8YOINoKuyiAmOQzL9ypNIGzL8s0UR2drMz+8OO4VxynMkNL9VrZvVci1nQi/1uZNbfvmV
	FcOO+RRSK4i+jB8h0i27kVGnn8lQz4SCrz9ln1XHVD/cl5iFo7VRNszzYD7otxDC2XeX1zDpbGG
	ToFz+f7nvKg05kf14XmHNiYy9aRHrIJPJFn5SP1bB4DT6Vyy//5ndjHgPEKaPBtourCQvUNXeiI
	fR+obhJu96/ogGFsiH6N9VZXl5QbS10CXFAyAC0rmXAdTRAx6KJZ6oJhMTb31oHf/pfLiiPtI9R
	4dOSKT2YburMDF6RqTo6eReX2J12DBMBdual43WPsG/t4lYl/aoWyvCBtkhVjJ39DHUW1iAoCjW
	yk/Wh5w4BwqruffKXBVR7prk4vyr8LTRcCPK0JcUFGfKndIvQ9LbdwLSk77q3qzD/4Uq5lc8DPZ
	S2qNAwMEL5TJPpROzGEXWebFDZn3vxHfAx8d1o2IXsYO3b8MieI75E+X9Nhc0mrOoQE5Oij5mDl
	3KitMa9dy1efrUy2yn0FnmxXAVzCaZKp8/gYlzPKZJWPzcfq/6fAnRj/noBTpo+/293fSF0IOAt
	EfgZE3afF7ot5b4FVoU7DE4yNZXSy+qavPWZghHuxd7dsbALciS8CtGmBUd07svE9jJwC91KhuP
	i0hmzzD3r9YpDA
X-Received: by 2002:a05:6000:220f:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ec1f76f553mr4002240f8f.50.1797511853726;
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:53 -0800 (PST)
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
Subject: [PATCH v7 01/19] dt-bindings: arm: fsl: Add Variscite i.MX6UL board variants
Date: Thu, 17 Dec 2026 13:49:57 +0100
Message-ID: <41209b032eb52fed57718c4817e96baafaf709af.1797508448.git.stefano.r@variscite.com>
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
index ec0ef6d1f772..5ffda38d7dee 100644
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

