Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511859;
	b=wxYye3KWD7HhVcPlA5qD48N0bEBxUXWYaG9YQwU0v0F+DLcR2nSgw+Fj7xg+V0GctPqo
	 3QNTR/BTyr9svN0Xg+oF1HTgY2sEAcwkwJH0vm9cfns75jpHkmwgoNvgnjkLjSlF7kGWy
	 ZXVXdJXRZ9B770xKp8IFsjUSDjYF+IMiATsd4KjD/DElr7sxg8YXtdx4GkzBWmo7AwrEX
	 utIoV/43kJnuWMt9VcO71N4Z8W0CiwSEEo+0ej7Vtc1WXgsHSR6B6hR706QexGhbZmHb9
	 4inOVcPO36PNDSCyQ6OnC2yzl5KEzp9lhg1wYi5IkIUOnVFNFuEW2ZBSS+Cq0fuQAfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
	b=dvHv5TMWc+b/s0yOxIuzke9tmBHqZLlu/Qp1euDpe9LoffAT/AlgruWogkFzVvVX843s
	 j4Zf7R/MdB00AyYNkkc/muz/dkMQWu2zSvElJi7WnbuRcQ0P9TlKUMVt4XUqit8ebl+ot
	 XJXHk83UMSGQnUeiIFL7o6cEO8uVGD/mjqr+nR0RrNRQQDNYphxQWy5e0hu7jnZYxwRYG
	 VGiCSz35rVrjmVNpQOXZ/4miKcCLBIM6/cMQPNG8mQ97f2kM3P0ngLCWIuxPgek1Quawz
	 lL6yCExY77HRxX5wfg4cSG0ujn7IFVGRsVUE1N9FqY9UB8qFRlgosnSgBN5eLoG9gzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDPK0YZ8;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA5B606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA5B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDPK0YZ8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso397417f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511857; x=1798116657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=CDPK0YZ8H0Tge4GL1mzlAi23axIs08jZ4bzHdOtJUFNU7w0seic2vX7rviLVDIRxa0
         xFYH7iVb8PBYGvUhyZ/IpiZzZxphX8IckGGhLpNj7sqfK6qTeMTsNvppzJ/DHQz3myyy
         22j1QdnCRO85bU8iLaM5YK1WVV7OcAp9YscDDDFrEL/8TWn8DDQ5J8rmi5id7/7y4LvX
         lDvSJ3w7v98HsFRd/neLZSxMzzrZyb9sP4H61osXK+jRZ566VTpBj8cwtSMVQWeoK82H
         pHAL16vCsZJodT4/P2iKeRG2pUelCpk99oFCooAUV4ry94vJ6j8TrLz1ho00mJcanycl
         yBCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511857; x=1798116657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IABlWUvDQvSpTHJJdJLzTIl9HD82GtgwXvsDiQ6AQvQ=;
        b=mpSFC7Q8vr9WnC3OwPkyJBb22xPbZ5IBTh1GFziGWTQck2xeh2mor1eqsqSCWge072
         GwWjPEW7lxsolbIt8B9LGthEd4o1IASomd+w5hxDuzO3Azdzqlu91Hz7TOgM9ZSLu/Rb
         7loK+yLlZb+infwojksvtKEoGcMJRyFDT4sSMhJlHLXz/CJrW9PDpM1uQ3iH14k6mM0Z
         oaakZBEXEyb4Wzflr9b9dtiZC6FexFPCZbpcsCsHzHoy3BvpG+NbRzlPfVsCywTMLfUs
         H53CKh2y0KsRH7qWPXmBrB/MqYT/OuNq78cOncvfrsFowYl5+YBDHrPIGHKYXL7YGpS/
         WBRg==
X-Forwarded-Encrypted: i=1; AL+hErFcxX2sXpBOZUmDmpUt/NHNEkNSCOHSstaEim4PuK4UG9AfoMd4cHRP5a0zjhC8GJzo1OZ/GA+B0Cs+Mik=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnSnr0LjmJ4FdEOl07CXUG6pzkFHlGnN6dwZkez1HcRbGkjmib
	rNzbd5WlgmzX5smFDUrYDmfsaYan/97cTyftm6jT2aj+5X5H9BXa85i7
X-Gm-Gg: AZFdTZfiEGtLAwOHvhfq06YoMjT567opbh+3Y/rghAd4WCCdGdUhp4WmmkMJmpWW4Zw
	PEVHBFBEQH2h+we94RpDd4mB5MYpqaF/NbqkqmKNlz3n4TssEFPwsQn27ky/QwuZ1oy9bz5S0Iy
	BPLLOZ6CXotJZHm6oD6LskHHLALaCwjMyxOYPh5d3dBY5iV/tj6LZTiuE4gZdRwg9nLkQHcW9+G
	32Kyl0HRK1purDFrZJeyHOP/lxy/SFvcxQDhgheJbDXFEJhDBwf9+9mr10a5RaUOmB1RecSSiD7
	/2cm8oewXV3mfBoUz6CJw2I6EEoRegiQjNTbIHs4yQV49KobCv9X9lh1/ZrUZYTm2OpW2SYQDna
	EWXAcL/42SwXYKTnsU/a1X5cQT+WjYYM3XC3HL1b1+s4WaDFqgX/p1Q/8g3QzjGPvy7sa2RWHxP
	PRwrz3Zm442hmKKY/nwWM6oGaBKUMJ1Z3UeC61FsIC6IhrJgL0qEXMX1vHPxK0OYpCzfXqSjT5I
	pc8d5QWqr9cqRigZ8zdjCTlsVefz5DYr+vuWMhMZZDNhTKzoxLs9J1hJOKdTWEhgdiCa5glWhIh
	KJa7jzfIIvD+fnzr+gir5nZYytEs7HRE18RllgUHVy5cPU0AVHZWyY9sn+SHzehFj9qceBF5Ls2
	IxiT2M8bm1HwqtdmaZ3CwsM50S+feg668qggMl2mwn98FwzXsTgqYiA/KazDEbs7fBZYkhT8hiT
	R8uu7LruA3kaw=
X-Received: by 2002:a5d:5d12:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4ec1da7db53mr3238692f8f.51.1797511857119;
        Thu, 17 Dec 2026 04:50:57 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.50.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:50:56 -0800 (PST)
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
Subject: [PATCH v7 03/19] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Thu, 17 Dec 2026 13:49:59 +0100
Message-ID: <3e02fe723c9c88a6122e8c8a4bc95eb2fc2ac02f.1797508448.git.stefano.r@variscite.com>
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - No changes.

v5->v6:
 - Collect Krzysztof Kozlowski's Reviewed-by.

v4->v5:
 - Put fsl,imx6ulz before the fsl,imx6ull fallback in the new Variscite
   entries. Leave the existing EVK and BSH compatible order unchanged.

v3->v4:
 - Split the board binding by SoC and add separate VAR-SOM-6UL and
   DART-6UL entries for i.MX6ULZ.
 - Drop the redundant -board suffix from new Concerto and Symphony
   compatibles and use sorted items/enum lists.

 .../devicetree/bindings/arm/fsl.yaml          | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index 6f3188726c68..f42f040ce584 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -948,6 +948,50 @@ properties:
           - const: fsl,imx6ull # This seems odd. Should be last?
           - const: fsl,imx6ulz
 
+      - description: i.MX6ULZ Variscite DART-6UL board variants
+        items:
+          - enum:
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-emmc-wifi-iw61x-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-sd-card-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-brcm-wm8731-6ulcustomboard
+              - variscite,dart-6ul-imx6ulz-nand-wifi-iw61x-6ulcustomboard
+          - const: variscite,dart-6ul-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
+      - description: i.MX6ULZ Variscite VAR-SOM-6UL board variants
+        items:
+          - enum:
+              - variscite,var-som-imx6ulz-emmc-sd-card-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-symphony
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-emmc-wifi-iw61x-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-symphony
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-sd-card-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-brcm-wm8731-symphony
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-concerto
+              - variscite,var-som-imx6ulz-nand-wifi-iw61x-symphony
+          - const: variscite,var-som-imx6ulz
+          - const: fsl,imx6ulz
+          - const: fsl,imx6ull
+
       - description: i.MX7S based Boards
         items:
           - enum:
-- 
2.47.3

