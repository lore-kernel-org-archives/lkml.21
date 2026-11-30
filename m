Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009052;
	b=laLQiejBVOT5Jd2Og2JPmTprREcMq6tUbWFS7/Vg+DokU5rgW6jHjHgiJEsRKME2lWia
	 +puHMcIHIc54avbYUjNsHHZI6Qy4t5GL8rK6T7/l3tM00i3DwbNJ2BYoS2BbTO2WkQEye
	 Ba9fe2amGkfaYuuy3CYEDj8fdmnHCvTdRxlRTR2YAek0vbyYII54kOsZh+Y4WX+vAFnRX
	 c4hIWoUm+iuMqUO/nlvBbCYyzK2uqB8qXihub40p1vFeuVvsBiEt2Ov91r7WkxCSy1yJv
	 EbOsQJEXojhnDdu3Fm6c/0p/po4U8xe5dIdfvySXEM5d4SuHmbFVmi8o5UL87ziMmiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
	b=HXAudhm/S7L0r5ZN8Zib97UNLgZ6GZEH6N8u4RMEhRvMKJffNZos+d2HSiW352PA2YpV
	 +8Ibnzfcziug1NNzRN2fRYbwQkKd7yC/m1y38a28XSrriExIGoOP1M0PFec7Gzmle9LSs
	 2PHeySfXlwrvi7zf4um0V519pz6tsPMCwEzlRG4rwsvrjtpqROuWHm/n3agJgQHUXVoCo
	 dA94Yb7LgZoR9gcsig4ddPWNBg/Gp+XdRkaBvJlgoEUIaT+Y/i4mBbfn5kkorHvdOqVPZ
	 Dtn2f59cMLs1j5NThNMPeXtHiDadXfZSAcsKEC8D0UgomUe99Sz+sj88S3UDw9pbrAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFm+TUa;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5AE606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5AE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFm+TUa
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so436798a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009051; x=1796613851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=SpFm+TUagjwa4Ql1KYl8Vx7af8A3XP3wSK0DJFyT7DD5iJ7yDdW3MyzTFSTe719YZn
         Uj1B/tVWNuin4OE4F7b4WJN0NYV6sv/GikIM/3DeSUSI+tDGj96tzB3BS7+pJSe7utYh
         cSzzENz2yKfAX1U29otEZm9gpYi5CMgNHhVydUem+P02uD8Psu7I5hGE6wJ8TdfVb/Z6
         rM0QgmVTD0LLjUUozf2EWS8qt6bmS0sXd4EqBNz+Hzz3rL1n7PyAGwnLmJDskAlt2j7v
         HlkhCYkpP6uWJhyOooFD4fN3IfAYlG7dAr2YiClxZXrZD60qj3EuPRiNNZIEy4J1Vk/b
         lKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009051; x=1796613851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W2FqaMzaGINgzjJOw7zufrrcqxjVM6pp3g9UOy5lEX8=;
        b=kRs5h5CiaIoQ/JDWQKAYCwVm+cZ+k4FopLTE4CbKsJeGaJO6AbxvJMu7+he9ATAUZg
         K3G4y2D1u9jEvZ7j9eG1n0anam0yKWoAEfnjT12i4jb7grn/E1k6k+nBPkrRP2Ek5NiX
         iiNJoTgY1XCLxEgH+8UejiNZlIkt0WnN1HbjPutNbutxSlnOwToHXJlO/YFhShFRMVwf
         NDVeVmeTHUsSxBOHDrsbNgLkZH/05wMloypliP5Ar50Vmxsf8nxFmPn/e1WthLobhSFV
         Z7aEIHN9FSoCKIpIxcAxtfZbhNqWGVCuSYQIBVLC6UHQ53xl4pKBrNes5lpHDaIrkY9o
         dKYg==
X-Forwarded-Encrypted: i=1; AL+hErE+Urjok0DCmxVkNnSybiybKCIve15zEPmSck2a+J11HR3jHDSPAjBu5kcLuUcyenXQs+VEECW3WxpuAac=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0X9C94afeetrnD/5AshLypLrprlRaoeZuhOKaPwY8lZbqN7sk
	/8pdRgqrkVKdGV2owkI1bq9OAMOxXHhS0cgKlSnkpxG2NSHPN9V/f2Q7
X-Gm-Gg: AZFdTZcjgWvnfxahQicQ1lifTrRxxh/XhiyccpeVqz38Ygsar7uynUAnhh7E6760vQ0
	eScLpBjz1iI7CPIrSTNax3pUWyLxVL/SaEjbWxDek1nAgXcrtj6jbUOHnUcDzERTJGzjZBDwi5i
	1cMGiFsX+XZZ0iUzvHfv2suOOHYsK6T1e0+OFNq+HwTavcCpmGtDCcnB6BSp2QvX5gSoyRA0Z+d
	S+KSiNPhhL5g6wSeCqTdc6qF7hCNrMgZblxsXeNd2aRQpyi3P+qyyBoK0jPu5d4mbCqest/Ur1I
	N5f9DCqVU6wCSAoSbXZDDVhqO2hUGotQqDEmuAa1+jX1HbaIO2EZyTHE1NBGSb6X9lJ5Y7WhpGt
	65ujJJrNQT6WS9xf+JqvPMPJNVKK/nSwyBRbh5LgQb2tFllbWvnw0NA6YChLyFTKhb8/hr4WX1g
	zcdA2Tb9RsShJs8Ulc8nsVfrIkl3IuDguFcSh9/DJwf82Fa45rrZ9vpE3kpahbumwrePhYyGz2h
	1RsfIZXhtJcmSmDfpJeY4nnvWPL6Q8W/fKfpWfhHGZFBME/4uEvpi4OdVYbC/dc5FJM85+MptWk
	eUUJJA1uT7PKYzgD3bObTv8gAV4daCLa5ARTZgHjXuCigx64GlKP5BG9zw+Cockn/kxVpjkGPzc
	Jrz4dLcZBTbI=
X-Received: by 2002:a17:90b:4a48:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b41c7b60b5mr29738962a91.6.1796009051375;
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:11 -0800 (PST)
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
Subject: [PATCH RESEND v12 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller
Date: Mon, 30 Nov 2026 11:23:44 +0800
Message-Id: <20261130032346.1720769-2-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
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

