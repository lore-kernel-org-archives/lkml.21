Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802294;
	b=c7uqPHVThMTWlbDSKpTS5vpIsYf71kh4Ex+GXDGjpo9k7GNL/nXrbT9TcTRY6wGCCg/F
	 A8aNzDvveG0oEbHstss/p1Iv6xu/8qBc0yBGy9GQDlEaigKN1aNI6KRZkBryy6mmJ5TEp
	 VhVUa9CorE1tiBpPGl8N8BRZYjIRHY3JIape6X9Skjeo0hftNIuQLSk9IU/5PAkWGq5qk
	 XCp8QEtq9NLHdGOGxX/R1174Zj5aqLAO9c7vtDt6ZL+KDL8X11NXoGJZxASec01DN5OW2
	 iE9N2vWD0nBEzHp9Nslup9UgZmoIy9YGxJ/8z2nepAQgpEVknsnXJ9jUGp14ObvN70Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
	b=tlc2Z3g9776R8ZHx8oEOw2epHA2+BAJvd1ci8cwms7a3wBZgEc0/f8FwMaOMdDjwfVb1
	 Kp2WDS9BJu/lw55dQLR5D36hIh8VXRaf68eryKet4/ofrUXQ+LxmJs2Z19xrrm9qE8ygM
	 GKQgcgcTWDwcoqxipmjOT4/HLnA1lafdygwcuq/dEcwRipgsgEjLVaVfFJIxqhZ33u6Dm
	 FpH4+RJZP4B1+290x/jTXdifKUuz0pyVambAcd1CXD1nlKVwfnuKWUrnPPXGFimdY49CE
	 7TVRdtvYk6gF1p6E5gblRevb6fPS/mEDdFThu3nZhA8Myl31IKvGuvr5sy+cepKtAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwOY7gDF;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E727A606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E727A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SwOY7gDF
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02ee04378so5846785ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802293; x=1797407093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=SwOY7gDFmMJe1TSzjpmv1fnST3qg+SmkM++nlYHbEYGTH/1uB9BSWwskU41gylBwaB
         rQqGTReAaIdl9hGdeRbQwuVyN3HPh8GWt/XJqGrhqgTP9rg1hQuAHf6KH/6uI5DsXW82
         ewIiARPG0lQhHR1givXrR60E/yS+4MBK5H5E2WCc64kTGMSq4cv3hBRgks+wZv66G3V5
         99ANQupobeu3pBSCrsFBoCq8sX3PrKxiENd/qunRLZAbZVmyTxPOVCgAxyfiFpAw3V9m
         ZgQmiAuP+k/QweBwZZooWwiD3rxwzLUNJigrEoOKUJ+5Eq7BUIGn+s/djsHKsAq4cx7u
         Jz4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802293; x=1797407093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=y88tHwBsqne1QN+t1zKm4h/BNsCPJQGSPWw8magx3TqPu9kUsf5+PsEZtueGS7oF4E
         kxoiwj2VsspFhugSwvQKDWIR3eaiPQByX/suwkUoNV7pOdT3NxEZ7gj2tBiihkRIV6Fr
         17g9fasqx5nNQZ+0YfksxS2Ai9xXMXWOxWwv2bV1lpNf4UiKbSgRi/RsPIIuvPl+YGM1
         5lCkmTk1G5+tEwprCFmulWmj+pRpyR43bcvomaMsdhbCRnVCIXLpTcxDYhrMEB33rtAk
         kmNNGpIqb/rfFBE9IJNWdazdZ2CmM8E4KQyRqlUlYiNqxI9g6xK8y8pj2U5gr/nT4/BA
         Cqfg==
X-Forwarded-Encrypted: i=1; AL+hErF/H3XExVEuRiczfI7a2jpCh9qavbFI9koNuo3VyTogYH3UutlBmvtS+uFNsdB13wGjy70v3rX9Kl/hRwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBHI00S3ZTeah7PU7+CHajF/IgaxZqWi/2Tg4T/Vbd8lxP1yaH
	J1mg0WskogjBK64N40vRe8mJ+f9F3W39L5mDZBt+JOljA8MiWLu4d084
X-Gm-Gg: AZFdTZcQbO2BNKOUM4GrPXgSD/kfqZiKoLVg84hLZj7u4qnShOyO75O181WnOykUCww
	NKwFzjWYLQUQbN58IpqmcN5gt8ZpUbQuDs+whmggKvRrvE6esGjnxonmyNzAh5u1x9Td6b3CmDx
	NTQwkySNShPqoskM7rvpC+3fql+FjvJHyml4GMVd+1UO73oxH4FreLS50FgHYyjc+eGs1gQR8Z6
	aCQ0DKZTE8ErhF1wti4d6vnV7xijqcYmRBXmOAf6uuTtxIFWbVDm9+/ufKGZJ9se3m/aT0Ltv+r
	FJCZfOkRQzTp0vQrt2xwzwxHC2Tlq3V8N7LcQCW3is7dxC277ArFV4Tyr/RlMkkwiXE7WVhbXcL
	DHjHTT2EgXTywhbM2CXJvPuAUJO+FncNlcA7x0KVVFcuvxE7Si70IP+29/zodfLq6TgZnAlqqHa
	3c5LEfWQC1Q1C7laW9nRoODYtN32cE/WEmHkxxTWQQwRnTd7dzh/5hF6wEdqSqhENwo0/Yd/hdx
	sn2d1f4PJMGXkiNjwp4RxzhPVZTBlzeMNve04sy0Jf2gjXZ1wxW7Dr1zt0TWRp92cH8D8Lve3oD
	PAMnUVdrU25r54M4902PTsYm9UiOaGrkPS2JTwb/c9X7mLRV3D0i3dTiMEvtaf4utzWIyFoWVW5
	74JIRq8aDQmI=
X-Received: by 2002:a17:903:906:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f42c53ab42mr23777765ad.45.1796802293206;
        Tue, 08 Dec 2026 23:44:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:52 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v13 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Wed,  9 Dec 2026 15:44:39 +0800
Message-Id: <20261209074441.2726458-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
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

Add device tree binding documentation for the I2C controller
found in the Nuvoton MA35D1 SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../bindings/i2c/nuvoton,ma35d1-i2c.yaml      | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml

diff --git a/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
new file mode 100644
index 000000000000..0713e1c1ecb8
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/nuvoton,ma35d1-i2c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 I2C Controller
+
+maintainers:
+  - Zi-Yu Chen <zychennvt@gmail.com>
+
+description:
+  The Nuvoton MA35D1 I2C controller supports controller and optional target mode.
+
+allOf:
+  - $ref: /schemas/i2c/i2c-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-i2c
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Desired I2C bus clock frequency in Hz. The absence of this property
+      indicates the default frequency 100 kHz.
+
+  resets:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - resets
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    i2c0: i2c@40800000 {
+      compatible = "nuvoton,ma35d1-i2c";
+      reg = <0x40800000 0x1000>;
+      interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+      clocks = <&clk I2C0_GATE>;
+      clock-frequency = <100000>;
+      resets = <&sys MA35D1_RESET_I2C0>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+    };
-- 
2.34.1

