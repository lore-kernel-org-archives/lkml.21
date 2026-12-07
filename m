Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667968;
	b=EkWM3x00WskVH/GQFLQI1c0EQ1y97fG2BaWG9Nrl0Lsx8STKwydob1GSFq6uz+No+FuR
	 4BFwakCuTal7s/Rw1pawZRneY2w5UwOZhbUIcrFiet4seQpXlowE/Uw3SjVQ5PPh3BbxT
	 oalrIcaDaXB77POpozkA+XsbZHAWG75LLVAzrd6FTyVGiyM6re5EfzbZUNjpwoMcEQ74D
	 nAj3a7E9lR6iLv3jy0m+ZFijb63oUeoQeLvGUPZJ3dgKKxSjBHi4/kxYgaj1DHiwRvlOY
	 KBp9VT22usgvPSIWM73nfa32K1XSJ6fckhh2OL4gqvOlWKc1nr+Os+e3uyxABSyEOXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
	b=4ZPfw7sQCcH3TaPaHgRWaEUUfmuVo5JF69kpRkLO1AShe9TAdNXy6WcpMvvsfGsclKBI
	 lZpzqAXy4JbXewI8fzMcHM6TmR+Ep7fIa9Ug5wBuCiwmxUbyWU/9H1GABlP3y1Wp7aXGb
	 N9lKkBHOAO+6pCh3VEUJTOzUM91xA1DkS4QeWGrm0OgdyvKd4YLM2ARueKxZt6EEEntaj
	 BxYgliI7AZESGIgP3Ugg+g7LsZRQqwcgvpCpFrLaHcU2zeEu2Xm81G5GiyMWlgx4Up4Id
	 kqPSiKFyrGGjYpFG/QF9TvXAgPCFmh5IOPrNzX9bNAG5bj5Bs39hzOW3lqAX+vacC+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9zz3s3N;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7796F606A6A2
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7796F606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9zz3s3N
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so895915e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667966; x=1797272766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=U9zz3s3Np1smkxYui3bsyGsLOZ3ZtxYRnSPqYfM4BpekIWNKOKCgjcRaAoDzMVdei5
         Sv50vJLJ2zOiQm11RMGq3mOygCLAj78WrLiSEDS4CL1T1mhB/+HnrP2M4nBEs4q03vSJ
         IaLrjH/eD11dvEYGfB01CIe517iPOQ+6tgYSUNeWhfchJ57JVNiz86WqUdUzG1UxMbZV
         3VSqrpxLmnDiZz+2eunusgmnopNddZvDjMFfO1ghYS9+y4Q4YMtG5nI+vMhcO9XgOGOq
         E7InYt6+Pdy2DoEyFv2OTOd5GdNodYhaKIluMP+aFiFMILqdnlbDXx/IcFe+qn3+wZdI
         U+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667966; x=1797272766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZKfx/ecasK35BYmXBg09DA0Ip8tK+2OLXhLT51BQGY=;
        b=I2w6IG1vYV+bIgwvZQzy4w1/JtWaCcKrUx/U5sRtOu+wlA2skE5nhDcKCyYGfkJ0yR
         x5VURJ8sDLbn9Z/DxJKdcSGaDmyauoxTW4JN3NfnEiiYhl0aBzpMGr5Dcx9bMUU7OOXR
         KgJD+dumYT5pY8yuJq5nyPSElhkBGA9qNeTaY0sWyb0SBMCq42gP1NGushD8IrB/U4LJ
         NvpQTPg5hvUSEu9nBoH64d4m7BcpEb4Fmud1dy4FhbqnLGfj/uKMYWZuFnVSNKqfpKVK
         A2kH9DzCZ3DfMsY803ybhNbI6dk00pvOIa7UNr+Ba41zxpoJ89vU49vrMA0BzjTKpSP9
         CfVg==
X-Forwarded-Encrypted: i=1; AL+hErHF8575VOIFcQOXtZJJ4HJx3yz3K/87N4scSOg9xs0MP7nK3XE/sj4qGFxKuVZ9EZqS/7QN1mKLFyuCGwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fKebIWITJvfzL4mDTGY6kWykyTia/64HQ/Y4lk0hSaiANHMQT
	e8khQThD9MoshzNJTW+qLmjFcwqj2SDy8zO9ChLy/c0MQA1Ae3Wkn3Bq
X-Gm-Gg: AZFdTZckDkAuyHpaE8fX8n8Ik5bZbvakkm/dhDbWBoG9fMP8Drk4PB9KEdewshECPII
	gD30XoAp4gz3RzGNFxHp2RNKPbgqkljSsX1g5FFnQxnlF7zbIS31d6GsZUqi3Ki6/1jFb+bA83i
	lzYlrRvmowR3iakhuZj883CywjsNb5QMK2Kyi1TgL0jMdbUO0SMM+kUhh+Vhxmkhi+F7igI1pVL
	KHA9Zq2iBE3+tr3IvZshwpLK/kYOo0nr/5akUHotmgpvYvpCujaypuBJ+W/0w57NzCmMQRv8hZu
	F2Q2nHUQQZcMnyxVHAT6HyrdcsLo2ysXmryjziBP2Uj8LJfeJMLMKFKCDzNTeOzL2USVL6s+Fb1
	oPCrWWa6G8RCQKlgqegm9jCNJ8aADSx8rbNU2k6qvd9Q1bAstkOZpd2v6CQr2QK6xRZSVUYLmk4
	yjjIAq8VV/V/kmAGOZPpWsWExDX0V1F1MPciF5PK6j9VdtrlJd2y3w7X5UdjhYRI8kORIUx3EMV
	KN9tVQOoqQKKyd2qjtEvt9hqVvJBVd/fKQjG30sdi8KCD+AAqdiQRYk+OyYOn+s2wd1vDXZ1qTK
	Dkwp5w+spxIfRGk2FNeINYu7O7FUKfyw6yQbUfgK25NJrPqoBfw73aA7kjXa2UQQcHux6hKWZrn
	1Wn0WLFz1o2zavhKdhlcoeSsW2YX2j6tY7rQ4OlUXxogbDA6KsZ0S2f4=
X-Received: by 2002:a05:600c:a010:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc06ba0fbcmr7520975e9.4.1796667965796;
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:05 -0800 (PST)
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
Subject: [PATCH v6 03/13] dt-bindings: arm: fsl: Add Variscite i.MX6ULZ board variants
Date: Mon,  7 Dec 2026 19:25:46 +0100
Message-ID: <63ce917fc3744ef3a7c60379d323ac241dea6acc.1796660600.git.stefano.r@variscite.com>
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

Document VAR-SOM-6UL configurations on the Concerto and Symphony
carriers and DART-6UL configurations on VAR-6ULCustomBoard with
i.MX6ULZ.

The compatibles identify the SoM storage, wireless and audio options
followed by the carrier, module and SoC compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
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
index 526e45ceaf5f..36ba1e71cd19 100644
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

