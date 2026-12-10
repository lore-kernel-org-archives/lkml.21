Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901985;
	b=xzmRSC4kEFBX2P+WPgkteEdQTRlPjJpOlbIz1Ae54HWMk6UZ0/ECdHkmo2KvESQwxEBQ
	 CcC7WyvB9Q8lzrYtisvERsSJ+AEIbME6bMqt26ZmYzp4CBoMudDVOKQMjcDw5vKwlImM+
	 VYdw9zLnoyS9Rm7VoHtg+WFnh+PRdoCkr8D9FnrNr7X7653O9s600gu31RqwvbtWZoHVL
	 ICfuNX6axG7bkHCwq28/wxKkdKUCDNHmJELkEcYWRgx4fZQU9umfCTca6OJhcy7CV9WOj
	 jmHiuHV3eRdaLsHJswYmfQFQqwpEmzoPv/bfC19PIdVtDr9MRLtM731EtX9XBUt6U2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
	b=SJyKs2EZDkuWJcbdhj1PKe7ue6apav4tyPWyyCmYkSHQTJN1t5fL3GHBG36aTmt68cjj
	 gAC8TeJEhwr3CA+8p+gzdKPRzb9kCkaFvVCbq5yWpnauPc8RNAzbS+vtvbSd3SafKw0W+
	 9/zshLPsO+FuKfTJtmBdwE9+5CBYTyPjp1Z+4YUmQfJv5xyBDehhzLZJfWMnuUYzebkeT
	 5PsxI0FB18XyyoCNNE5Bqx2ScknZffn2FUVFoD6oYGzmItiraQruGT0OhoevFbs6NGUE5
	 DsKfJH1/XAUqLoy9K5PZPP0YPqoZe+m8UGIU/q7oT2DU/J5/hPikuAty0eHNW/4pmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPLaqV2q;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DD9606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DD9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPLaqV2q
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso607323eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901983; x=1797506783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=vPLaqV2qFodr0fKm6AiDN6wT3ByZnx5dnW14uswl8kcHfi2i5ykBJ6BRJ3iaXG96Tx
         bnfZ8aTHoJsU0jrVFVtk0Po/IVA0fs5K+HaynMnlmd8z07lXmNsyMinBP3hNOgW0fnB7
         kY2T7vbDfxBBlbBjSpYnbbCsdGWuUjs37DIOIMjqu2x+jXfYJqXUPmEYaLMDhUcM9zBT
         HfCfZ6w/duBmIJ9N6voM81JYZG0Mxn9EWuM1U00supR2yiGGJ/64Hd3dTInbpxjTAf3S
         y5ciCt6s174FEhTiOvIhsRzaXIJYoGSBiZHCookOug+sZX/P2HDx/UdSJriFaEDkMdkn
         EoDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901983; x=1797506783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VKYGlmLx/K8vz5j0qK1iLhM9N7Rfs2yDLGtGIhLM/U=;
        b=mjN7o91p8hnvK3Npmjn+678gj8teZp3vXnIzOY+DAP2llfBuZa/TzTNA/pjuzRrqRz
         /8fVbA2o38jKuMzw8XBwQrfTbVlV9+ux/fTTzOApiG0TlONDCu5TnzLDukPHa5GuGjI3
         Pe18y7SvWW9E2cWvnyzcjaeK4fMxFb3cOodxaxIvRkqQOqJXhCCdgf+nGu74NL5g7A0h
         DmvoEqcYULhh/KPOnv9hSFEr8Y5woatIOAIrnVRu4qy6zlpipoMcV5J84C5MuQgpkgkl
         d8B8Ijj59OIbv2msaGNytkmVIc5L0mKKpBto5P6eWZpDN62DX7h+UyG5n0P8VycxbMzL
         MRhg==
X-Forwarded-Encrypted: i=1; AL+hErFuoN0mfd02FWjtBYXfMf7hLksz8SVWSgaCUIhEPKQabKZI35oCnC5hBkXwTjvNJBhfSfrFeSb94PXKPYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDyvSat+kVjw3cc23ISgwszgCYaOl44loS4D6t7fwYPF+SIt3l
	vJ560qRoBC9/H0t7DWQLGV5C8Shw0gCwarDk5fZtqjFEuU5km+z3NyGc
X-Gm-Gg: AZFdTZcdhcg2BQO2EtInB+qCSAVySt3RXdKxI5ecvhxIXi3gfUm0H03Ft2+4TC8TxCV
	2k0kOKm1vllidCeu2HLb++A80e61GPOF05Si5i71eKMW2nA+NoSUhpmSRaj/kUXDoMx3q9SP8k4
	tYPK1YpTl6bIvdunAdEd5wXABK5Tks1siJfqyQJH8ek9GLdhjVEsOiN8XwfLkQepF+q1M8Q64Ze
	2jAKmBPiT1Tnr8Hab4jFE/lFjvvTEmjIArEvV/9wNFljLuj+4AUIAur1Q8KFRP9tuJEcs7NE7cc
	glH89LY/93XR04kcDcUSNXcG+zSnJGXua4tD/Pj5A0m6RvUiLPhy7+jcvngh/ONZ6UpW3yjRIth
	cw4PydMMTrsoNhJcd8WuJlFIZN4L2YzFWEkn7fxURzw9jGLmkAvXVvSBPN1ayU+NNpFZJAq7Ccp
	L+ce2ZPdIAqoyR6nn3EDYCIwPkvJ5ibBHf2LXNB2vH+oQapZDuCswpz8sMsgc3Dd9dtvyED+4Qn
	rY1MpxyL8jzz1uwVln4UzYzktmG2yphutQQr8IbRvUrMDgnCOhcfsB2aObdC6Pe5/eWeHYDOen7
	AsuHIbYJTPqEhOu1bCfgwcVi8w+fjwGmBDAgNyxKUh1nfVGraqrTU4AJW1hAMHqQndFMHAiQPBv
	ox5007Ry76AoIhzCMykEQObiggEueHlGNCSmt4FHN4HfqdqJt
X-Received: by 2002:a05:7301:1623:b0:387:422c:fe14 with SMTP id 5a478bee46e88-389bc5ec474mr6093456eec.40.1796901983516;
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/3] dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
Date: Thu, 10 Dec 2026 08:25:55 -0300
Message-ID: <20261210112557.36960-2-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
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

The Allwinner A733 USB 2.0 PHY shares the register layout of the D1
PHY, but intermittent USB1 enumeration failures were observed on a
Cubie A7Z with the D1 SIDDQ/reset ordering. The A733 also requires
the OTG bus gate to be enabled for PHY0 register accesses.

Use an A733-specific compatible without a D1 fallback.

The PHY control registers (phy_ctrl) are in the USB0 (OTG) register
block. With the OTG bus gate off they read as zero and writes are
dropped. Add that gate as a third, "bus" clock, required on the A733.
The other SoCs keep their two clocks.

Co-developed-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
index 580c3296a18d..fcc0c15451ac 100644
--- a/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/allwinner,sun50i-a64-usb-phy.yaml
@@ -19,6 +19,7 @@ properties:
       - enum:
           - allwinner,sun20i-d1-usb-phy
           - allwinner,sun50i-a64-usb-phy
+          - allwinner,sun60i-a733-usb-phy
       - items:
           - enum:
               - allwinner,sun50i-a100-usb-phy
@@ -38,14 +39,18 @@ properties:
       - const: pmu1
 
   clocks:
+    minItems: 2
     items:
       - description: USB OTG PHY bus clock
       - description: USB Host 0 PHY bus clock
+      - description: USB OTG register bus clock, gating the PHY control registers
 
   clock-names:
+    minItems: 2
     items:
       - const: usb0_phy
       - const: usb1_phy
+      - const: bus
 
   resets:
     items:
@@ -84,6 +89,25 @@ required:
   - resets
   - reset-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-usb-phy
+    then:
+      properties:
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:
-- 
2.43.0

