Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861035;
	b=05ydg7IidbFWVWxNvMc0H2px6D8+V+c7ERrAeegoSJvtG29MYS3H0H93gyeHjE7eJJR5
	 zEagv9KUc5W+0S2UnLGHLyqvg/IAdP2ofHH2ybBUmCNm2fX7kbYlOeGPNqjFAPJaEnDFD
	 CoxV55kT/i1qpFEbjN1Lw+cdHteJFaHtEnQB9h544jgrigJAyHV20v6FHe/8eSzrkfgvQ
	 VM3QdbWmUBxGCa22Z+s8fmshtXebfbNjb554Mz7M5s65nrDzMtyLCGqVBDzzLWerF/Ogg
	 961A/Wns7BikyaNSm28R3xH+2yScdnpQ1oE9VmYm7ve8PfFqg3c+5qT9VQCR8m9swWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
	b=O2ZHTa0rph4O9JrYNDHXGgJNhK7+4MiJDj9E8znklqCbqnyZp65N/tTFgwYGMlGMIZM4
	 ApjnVbEyL3UndcYTpDaAG7ikC9huZxLfLZIeIZIKIfIHpX2C9d56DdOYewOMCDwgKsBCS
	 dXrA0atDv1dfndO6xbdn5UyHeB575SCESWb/cv0hTica71C0c1Hu49Y8VqT34N9BZUPC0
	 ZU44tBQEl+y051roFa0KH5btjf1846wSYL3jmuc6tSYQFJOKoLVFXr5IdDdOEAKASBP0F
	 gT1LUsP69cB0FrKQ0ovjgZzqrq1pBkp2N1wNI6EZksK2iyz4LWEEHNqEtKlVUT9u7zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9309F606A339
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9309F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwB9EIXo
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e2e3488d66so24949b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861034; x=1797465834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=nwB9EIXoEQ8h0Du5by2YkuymWkFCgt6RHK7Z0H2bATtHAej6Pp0g6MSSGqluKtBtiY
         Trfwzysij63Bgi7g5uUBlOQVcj9yk9des6tFKBLFakSFPty/uTvehyVuIvJKdjnIm2sA
         qJuJ+LY+O9BHfQs/oyahk8T0dLEa+wXnCrcJWGanyhZO+fLL/oI6HIodvtV16XzVo+l4
         7ZYfHpO18vbpNhBM16Ovdd5ShuQzPMoQKoM0mPV/qTMxMEiITprCfJ5NeUziIKAu+TvB
         E1p+nkzW4hXh6nMEE5nh1lIqSsjME49sueC7nw0MrzlmsCr4iHAHfzLNUbAqcVH9pZrg
         oHSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861034; x=1797465834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=EY37OOlishBKNDDNoiwXFz9a/WwkUUYb2INKzsXXJ1dOfwhZfR0KCa80FUnkI10lDU
         dKvLh5HzOLZhJTCn431LCDELQsWjdtWN5yKWRSMxeceLI38H8WXWDoc+yJLl0QkxQGjl
         doE1uwA58o6QWaW6F9O44vM57u3QI3Ohg133fkZ4IS5uIWxrgXFQLY6h9DoCnp+7kC2e
         erKn2e6g5ngLUwYbzgAMfLrYySTj0mjEg+jSlK8w1o0EnwkmTFRfNupoRZnEI+TZWEYV
         wmnAMAaxvJKD9LgJQlzGWlYJz+t1HX6rjrFz7Ik46x7gcuFI/gsHAF3aYRewPk3pAfPM
         D8Uw==
X-Forwarded-Encrypted: i=1; AL+hErFVPf6znD+dNonjv2gZBbWprH92TxhmVkQ2JkU3Y4SarASmwacLHKWUEirOrYv4OPbYNTDtdsa0QoAZd/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF73JvOoxbRB8+u7sn7s7PYyeZRL7AVuNioj0+KYAfM4Soakr0s
	3keT5zZamlsEQwEOAq1rCVgSrGmMnyQIytJwqxzamOlj0P2sicW6Qbch
X-Gm-Gg: AZFdTZdrW2XGyKwa39oWD0hPr0GwcsoPbPGo+mwL7BxwHAQiFamZIW/vUMmWD9RApM0
	nwBGu0yDdNuk2mwUPyBbEJWPBBxku5n+ENnliQm10FLuREswDSTIDpTeZ4IB2nZrfqlKM2NNbE9
	aG1t4k7MNDQPTob4qHTytxG7xDkQ9yxu7mkuMT3SBuEzgnyIDsU6PTNnBiLPVnwbJX9cOd0Kovs
	nXGTGwSE6ico/97GXzLmO0ganVgfcJsOt+IYK1WEZo5tMPCVErmLP/oS3v2alXzYiSVYXKRjH7O
	sdVulncyrHv2jepDcWSRdREiWNixa7AZD1GnZRmFr78Fsjrp+q4e9FymPhOe+jFLvwdhEVqp5eI
	FJCp2Uy2Q5ILgw+dOBVKZhq3VJej3QLJxXyqnQCIvdfg7A04/bmDahIg0wBKgM+76mHCdPToy/s
	J0+a8uT7RIT17GDB1TMICNGbR5Lics5Ujc4oc2D29onPq6wDQEmyx0aDpBoeZBRZG8ItIuv+TkT
	DZkxXcgf0Thx9vEqNUmktQ+Kr+mnXutkA93RPRL/wvFbUGgAG3OS+yy97mWP7RESjBulWL7y6V+
	q9qMRnJ52GtRtKPq3VSCkuMXg2Hs+DAquagteubE8eJhU/zqfKAvy5uhR3gXmT8C5g2zDIWqfYt
	3PVNB7CVQJj7srHE=
X-Received: by 2002:a05:6a00:94d3:b0:8e3:ff18:ccb7 with SMTP id d2e1a72fcca58-8e5003a2f40mr5136314b3a.51.1796861033712;
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:53 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Thu, 10 Dec 2026 08:03:41 +0800
Message-Id: <20261210000342.1841100-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261210000342.1841100-1-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..d05971662a5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

