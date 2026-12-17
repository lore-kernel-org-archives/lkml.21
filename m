Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550333;
	b=1L8+MApcf6Lg0/cSvYO49owph/7zGux78gnm83i/1lTKSHrlboxaW/7z/Hqt0mwyRyQX
	 LhU3RC1RzAiKEFQE7nKeN9S0aJ6mJNBdWAQD98wLp73KPe0Nugro3/VnWVjHVjL5TNKgV
	 +Qvms2LHZpcIIzw4wnrhW4PtoPZaeFD23K0f0zTg5AzRVfw8vdxaO4bxTgihrbb7VqvES
	 yYJt5cQhMBLHoCSrbBWFFsFJqgbWrU/ZX7ievasc8AJKBpLAWkPOS/zURqhJWFLf0lNzk
	 S9xf8PSFKi7bn1fwzxDUoNarsFEIvFgeglYJgYeTkiqCkt9vWmfYZ9IodKaI5Omm7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
	b=L6CSsHYHsGDf1Tif5KDPxI++lLYod2xvzzfWpqbvszT0y9l/f5m1ZZjqcjlvg9pcNcBs
	 CBPdx04ZzMyFmnuKWRdC0wIhz1PuyWxKdtelxNpqht1zX1NllAUSVgj/6GWg+358Iil2X
	 h/E2eHXxc15xNI4gzojJnCz7LE5DQQTBW0bc5U0h3fJ0dmjbxHgb6Yr9aFXVoei9AdJ8U
	 QqHk/PUhImAPYPA4mja6e9qgqSYQpUJIy1tZ9JFIZSPBRX6dW9aN22ZuEEdnYbhX87MhI
	 ei9m+M3Rb5PctBg7tfiIFUZ3kNxwJJyCyHMFZOJOAbQyqNx7WJ3F6jeY2JrH3QqYiOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="Dv5s/JUq";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D7EC606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D7EC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dv5s/JUq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1017404f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550331; x=1798155131; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
        b=Dv5s/JUqMZUN+fA9NDBV6ouiuAE2OG7xXZ2bCnxp0E2sU314AtMGXW2EVfInZI1eEv
         eq2Cf2XAPh0OMR30mJ2pQUJsYHU1Xjy7HMzzYmnlT/jQtkH5/KrxyPAe145tMdP33aZ+
         c3cuprCk1zdelBNK2UBy1ROWO+0Hj53UWsa13n3UlMfM9RXZgUrTBO/KrNHC+ymnnrg2
         Krql19DDFLtTHrNwItPOFEOrUz4Lbm/IUnBikyM/WepFXSk272m2+XUJa3kPuoQEfxQJ
         4Kv3USZTfvgXrD4HUMraPay2JQK3bjY1XYgXPqsO4n5NNp+bR6ucDHRtO0VI7jv3Vluk
         0FYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550331; x=1798155131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
        b=gyxgjixZ+P1bYqT5EtBReARCfKLYe+Sob7l2KeMlSW//Cktnof4am+X8BREa60cP6e
         OlmJn1rhpOaJ+H0HEgWrfowaNA1AWxtiVqbhG0VbJ/PXvtvMKmFMhy54g7O+JRJaOKQ5
         H/9syR9ip3FLBB3mU6QZx0balU9HiwbMqzjbuCv6z6bK/TfYAc5M6lSJsG9RcUtOsdcn
         p0OR1G9vWH+69FPGq2wwQt9CMHSVaJ8qHAPdDV64oP+ZTGD+aUK91q68/v/Ue2Way5Wm
         NE3RQ+ms0t1tdPkSekgqf3EtQN84iYdfCfpn5rJqQ5xQ+YIlrLJOpvJr8ADFTtn4fUcx
         yAsg==
X-Forwarded-Encrypted: i=1; AL+hErGmJLp1X71Wt0YSYWkd9aqXCdOI2GgG2oNS+PgEIwbol1+PcG0eYzP3Igo6CbgJlL1QItn5257e8S9d1IU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+a1yzrp3AJMLaBL1dINgBoWES+iCo5EzokXUXE9BddSXUzRpf
	sOw5C8X/aecZMeNIwexr47pEhhxQ7xC4dJUZusZDraFzijxrfJ6EnpBsfRGoI/54GJ8=
X-Gm-Gg: AZFdTZfqd+l5ituFTaWFo2g4JSlqev2MruG2EOaI/cIamQKx00LbJiF8Hl6Al3rxig8
	NnQHl3jTZn0KW6w470AavYsoLV9kPLMVuGGs4/Bm+TveVTdE2gFXCCT3wW5FHLBI3Nyv2PZ2q3M
	pd8iGgItBpxx+CA+gqTp2n6ZFhqJZDtoNYcGo2b2FDYNB5a4m7IxLAVVbCPXE2kxFZxbYaxqFTm
	F1/cbFvUKq8O/Xmb5NkycjhfooDCTTN3VC09q9y5428/BEoHsG2AO97MR+jw0eoyWxovf93vz2j
	nfL53/IOeASGbM8OHK332bc2YzJAH/69XZirdHuukxIJFKzGBXIf482w/fyZG+9OJehPcbtqYvm
	GHYGdhQHHoZUU2tLTuJ2D7hEaPgqyChhLo6pBwo2KbyrQA4YJW0sER+HkLV+axnEizZ+4d65laE
	2Zhi6PIKfxH/nnyHbhdQ6BJsPVwTFHBtsEo9MIxVa3SX/FTzDTN6AX8p6zkGEhv6LuOHict3Rgr
	1yKA1tXW+0MGtcj9oMrc/FeQlZEwT/9AA8wl8tFc4xckOxnIx55/HJMqjv+4/qxFRxPIIV1GrP1
	rHkA7FH9er1req2fvclQE+tbYtTa/JsYMGnE2GCcrza9OqP/SsD0k4pNHl2TSArPlvjALLCh9VR
	KMQ==
X-Received: by 2002:a5d:5d86:0:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4ec1efbf6e7mr6681927f8f.51.1797550330943;
        Thu, 17 Dec 2026 15:32:10 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:10 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Thu, 17 Dec 2026 23:31:58 +0000
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: Add MT8196 SMMU
 wrapper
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
Message-Id: <20261217-mt8196-smmu-wrapper-v2-1-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

On MT8196, a MediaTek wrapper holds the integration settings of the
multimedia SMMUv3 and merges its interrupts into one GIC line.

Describe it as an interrupt controller, in its own node next to
the SMMU.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 .../mediatek,mt8196-smmu-wp.yaml                   | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml
new file mode 100644
index 000000000000..b841d9d0e3fc
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/mediatek,mt8196-smmu-wp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT8196 SMMU Wrapper Interrupt Controller
+
+maintainers:
+  - Alexandre Mergnat <amergnat@baylibre.com>
+
+description:
+  The multimedia SMMUv3 of MT8196 is integrated with a wrapper block that
+  collects the interrupt outputs of the SMMU into a single interrupt line.
+  The wrapper latches each SMMU interrupt and keeps that line asserted
+  until the latched interrupts are acknowledged in the wrapper. The
+  wrapper also holds integration settings of the SMMU, such as clock
+  gating and system level cache attributes.
+
+properties:
+  compatible:
+    const: mediatek,mt8196-mm-smmu-wp
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+    description: |
+      The SMMU interrupt source:
+        0 - Global error
+        1 - CMD_SYNC complete
+        2 - Event queue not empty
+        3 - PRI queue not empty
+        4 - Performance monitor
+        5 - RAS critical error
+        6 - RAS error recovery
+        7 - RAS fault handling
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - '#interrupt-cells'
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/mediatek,mt8196-power.h>
+
+    interrupt-controller@309e0000 {
+        compatible = "mediatek,mt8196-mm-smmu-wp";
+        reg = <0x309e0000 0x1000>;
+        interrupts = <GIC_SPI 477 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+        power-domains = <&hfrpsys_hwv MT8196_POWER_DOMAIN_MM_INFRA1>;
+    };

-- 
2.43.0

