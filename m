Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649574;
	b=3AyUPNIC3fV3foOwwQss2IRcO9ty4kv/7My5ap2EHTumooUqTvfIVwKat50E+Kx9gapl
	 V0BrpHyFKoNiiF5K2GbPCbN1MHM24bU0n3k2I/pWuHMeGuYx8UsVub67a/hxlJ0huPMV1
	 sFunMpi+pfO8Rhekfe2XrJqMr+amIrLDZCXEFf/LPTLFh8/iDZwC5GE08MuMtOtSj3PpJ
	 aU9F7MYonWIWKTjujAjlUX4mGRGIwamFncFzu8DIek8eZJ1MfqnZ53qpirdvkw3M20h/m
	 L92bWJGabnhIBh51+9M9ySuXr10qkPjdtp83dSdT9j/LKUknhhvwIAMOmaPaDnuxVfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
	b=CytYlbwyqF3UpIaZlBiERMovnr8NR6Ukqc09qVF9qY7XD6f4LrQ5kGJ8EKaeAxmRRYf3
	 pSgQ3FHxgTIYr2UTxdPmRbP5hx3BhzRYNMcTtMkeq2ctLwh1LphI8rjuCQZnYkbRZ0Tl4
	 XSd8e7IZ41SUT+F/o356sJk+oAW5uG53MYCLAIpP0g6Iu0Wk5fNgCGQCJblhmv/AwnYgZ
	 288rcu6yMRrfJR54QkBarflpDS69qeJNvFVdd9Of6HYaI7XYR7yERVe1osWnBCcvks0q6
	 T6HHBCrfCVe9b4vat+TjFv4oXoqSboXsPHI45qQXQRiLVzwnxDD/tRpn3OW6Hsv2Aqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsai5Cj7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E03606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E03606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsai5Cj7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so65173805e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649572; x=1799254372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=Tsai5Cj7JtDugwyUy4GF4vKmKg5kml3rpJIkPznqtmSODKWWd8mZaTjmUsDPoTqmFJ
         CBFbH1LdW82gdjVlY+E+ONnnPJdLowkFV8OL8sQzkMhNYbCF/9GNEm1fEJt64dDNYIap
         NY2irsD6NUB8X1j1i8mMUpusWqyeQkF6kr3rk7b8eVfNRmceBDLu2xck+d4xdjYOhow1
         PCQ1nqP6PMyH9OzH43z92xcXjhfaSNMeAW5OrErMp401Xb7BA1LOqxaL8aPq9kcWg77U
         rSAXmFqiQBzst24IvtNw/OOp2hhGKv1EtdhWwxY86/w+oAI9mEDODilfOkhjjhEz0Hbr
         G8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=p9oUaTpqLXISaBtE3jm8NgZK2EnYNN6r7CRI9VFaHvNzuM5SzDAPUzEZbWXAHx3cs/
         qdmpbJd6kSSYmFOmXvY72mYXRrelQiUrmwjqIeuzexwKs2xLKVIMmYOAcamyw7VF6M6V
         5We+qsDqcQGMdQZrgTG2LraOzWA5lyw272r5cVFBoJXhRQpguIghfgdirU1bBBNL9bkO
         DX+4EDrNiHke/QeclExq9chrHLYt+rnQHcIJ2KkRYJTxfcHwqmNLxaZSuj9KojT+HD7W
         xejbwF2N3zFxHexasCO+xCuj8n0iLZFFPogquSMltU5SsJSOJIHCQAHe1tUwRljGvNK1
         ADRQ==
X-Forwarded-Encrypted: i=1; AL+hErFb7IjQBKXTUMWNz7HvjTexc0vpQkt+VeNTmAQkM+sTJHKh0nsl2SzKX9LOvrEf1KvmXojY5LCbPfZd2Zo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5RwzsAXS8A3+fwJL9HoIifcRUYGXPemoomL13btT5dgqtPWf5
	5aZVUrCK3p1fR5QPc1VXc/FAE37bl9TABL3uYmsBspAuTsfpi+wK0zkf
X-Gm-Gg: AZFdTZfurq57XaDsZ3k+ORFtjeZQnHmhAeKUvBxtWZfeofBBe62eFZ9g96yzDd3s9RR
	JVDmh56C4IS7FbjUfSb+kihmB77Fw7/qDF4TBhQ6Fb/gAbGcCB544ZHjRfw8tFKCdpacM2/kgqA
	wKNFSFv8cbiZDWezZlJfN9ZEqOoyRLyYTePTOGc8a7jWHFyUx+ytuvhMa5aRbGRtS1b1wZJXtnI
	P/aRpofsrZXvm8Y56ktMz6OciXnWzJkfh48sMy0KK2F/cU2q5sXBHaV5QSDQCPor+xYFkQxxC7s
	w86YyGb7+4HnR7N8WWixxfxmcVdBuRoyD11L3qccyYfPNWCUx7o1VHDN9Ubn/kyMoOWZznzLNV7
	TYuR01XyzrkP67Q4ye2JIgyDlKgrF8XvaS18t7S2UIKRA0RIb6sd9+wVuf3wfN2HOxAhQ5LCCNE
	lEI5Qu64dIlUfyuYeRV2/VLnZEovNyfiSNvvUb4qyrptas8M0phXio1cEm7QYkOzAYnZlUpb8zq
	WLI56iR8kDKFbqjFZCQFtfE4dFVPzJ/ltY47C3yQ0vt8Y1QuIja3M0KH+EBhA0NsoUyufXYPQiG
	didVwJAb8C/XiW3hItOXyrt3dMYHDtrgQ/pTnf0Bar414yCHFCEmB2UihlL0yD34vZtvnro3Gfq
	mSRaqWL2iMICYJIFvsIyFaQvm+TBK5ZUxza67bIrERTsKED61gfmKowPMNv1bRi1IUdX8NGBrRa
	7KnFnizrVW/KP3
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id 5b1f17b1804b1-4bf3cc1a675mr111357545e9.11.1798649571501;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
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
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 1/3] dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
Date: Wed, 30 Dec 2026 17:51:47 +0100
Message-ID: <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798555375.git.stefano.r@variscite.com>
References: <cover.1798555375.git.stefano.r@variscite.com>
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

Add DT compatible strings for the Variscite DART-MX952 SoM and the
Sonata carrier board.

Link: https://variscite.com/system-on-module-som/i-mx-9/i-mx-952/dart-mx952
Link: https://variscite.com/carrier-boards/sonata-board/
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f772..179a25a8028e 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1686,6 +1686,12 @@ properties:
           - const: variscite,var-dart-mx95 # Variscite DART-MX95 SOM
           - const: fsl,imx95
 
+      - description: Variscite DART-MX952 based Boards
+        items:
+          - const: variscite,var-dart-mx952-sonata # Variscite DART-MX952 SOM on Sonata Development Board
+          - const: variscite,var-dart-mx952 # Variscite DART-MX952 SOM
+          - const: fsl,imx952
+
       - description: i.MXRT1050 based Boards
         items:
           - enum:
-- 
2.47.3

