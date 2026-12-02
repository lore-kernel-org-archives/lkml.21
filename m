Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207679;
	b=wjvqEd6flblgTt6JmZvioRAy8Tge0kUzWHKiGswUH1EsKDwL4R9lpFlH5e7S84kvgM6T
	 fE/Cb62IZYAtYqL1/xCMysx0kkURL9kbH9X/TS2eXLNac1TSIPfJ4D/s5m3w56Ton3TlO
	 LSOUdhWfEA4UO4kejvaZ7u8w7vBztLhHGuNDV3p8Va18NnLExItDdYKLQqepc+VoTHvUu
	 aQUEJfb5aPTfQ2xkNmBh0pS7HNsHzHIk7dq/hFYnAz8Y/TtE2Ld1Z95H/hGfSsDm+25as
	 jx/CI0mRSk/q0wC2gQpXDdSf/4USO+J8ety0FwaFMBEu60nI55kxm9SocYRaQScqF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
	b=nCYj/ukDodGSxiO7b+oqdGjTyeQIFWp8xzH5W0BuJs1qihHZmtIoeEA7lyNzktp0nrJI
	 B/Ahfv+wTAVbjRQuPH2rRxZPdiD/ZJTf5hCj4O1mkiVo2ofnbKj7N+4ujoaNDicfw6a/C
	 egGm7I/CgFfAz/s6EMv2Ls2DiAAnmMsjw6pJqYOGR6L/H6KA7zYZ8363Vi+Sq7L6lMo7H
	 JZQj3SNVyX8upn00rENYr1quifnGu8InTXlt9LuQ78IZlrc35gl+QLc1gRBmZ7LJBALrT
	 d/78yhBkflm9JJV5+ukCmKqY2WOA0OHb9DrYfJDBVYon+OQr1ElG3SSXQPpOglxe+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389BB60A3804
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389BB60A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Oubg94xV
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so9056838f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207678; x=1796812478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=Oubg94xVHVHoaQSmkf4V0jOdq1tbbl8JSKIcjtfqqNw5axpAhUtBDg0AZaeU37B9jB
         UiiIeD7BoHKwxFTqnu1koUZTFLHWg42KpJhFY7q+cgETtgrp9ztbxPEgPAaDlc/SF+vO
         zjBa3YVPKs/U0LzNMusgmrSxnYeWLbeBc4YmWK4Lwjb/syaMz3h/a7ZMMk4PgqjT6FSd
         5v2vgIK1Ud63ai12Nuha39WYumal5EPN5HBZH4NpMKjaB9/RiH/4tNC+PN9xe9J05WE+
         3BXAMCVB70suski7Ivn6tsFdM+gJJmeYAnyrM7pZpjIRipcN3VZfkxqD62XoJmaGdIKQ
         5Bdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207678; x=1796812478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2+4potxOFcgmCVQyoxEriCF4R+qTKYaXDXzQ1q+ukc=;
        b=rAP64w1h6cqOJGiHFAetiq9qnWWRTmOeiHghgJHgCcnMSvhqBtwu1z9TfksbxliEAo
         7twUJsYdHPL3enpyGfv7HBuzt9Z4shBUX3y8w//bREYkeL9UsJMiRJKaaAcZV9PQKp2b
         t00okj4+vMIZxlqUb7lOcW9RQuWnHLHV2RNZimFDLbwhD7qLvYebdqyTu0ZUWEbd9KTA
         Rynre0ZL0cKLfB/R3sHzRrD/fn0zwha4ZzlqQHkgzR0L3GvAIjTSKNtpPd0d8RKODQ9j
         5xkLW0ritLHw/FMjLVyKN9DSS6pVWKOM5PU4WT9HtszmMz90uQRzTthsQuZeSl33P42n
         MvSQ==
X-Forwarded-Encrypted: i=1; AL+hErEBEW+o6wNNXybS8qNwYFi38iZLROLIAIHIXMy7pNPyVAN4vdsvFBtOyCKCrpMcZgfYWUbznZtM+4LUuCk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JcCn+I21lO3csms2V95l3hp5curWPpk8n13FIsW5V4INGNRLo
	8Fdh9CVga/7MtxQfiTHrDsx63QaC/g/N/VeGVoUQhkt7M7iC+jbZZ7xonOqBf97DDc7aPShBqF1
	3CBUVK7M=
X-Gm-Gg: AZFdTZfhhJxaQY1Itds/cDyDzRN5xqFkLz+6MQ+rJHaTitSgBfUDemkho4XzM8W7Cg2
	XyTpsjEdIeXt9NmWYcP+llsOyuT14VWopE1cl87e99rfMBfbtjzo6Wf2WnfVKcUEgaft74qu22Q
	OKXdjZOGqAyyxm+4SBtWnuZrHX9YajOLyKhxkTNr04IZOSbJ9ZTPRo3lwc111Z5uPZzH8ISIO3n
	BRz/JgJddEKdgYp4TIRmL/e4TrFhX9B46swYjK+QBp21MxTdiW+HGWQimvTRbluvOFhVf8w385Z
	FMSgehrDXZ38TM8aXmWVoe6w6vpq4EEnMX+bKHpb6ppdZwBZmEtTTcqeUrV8aMnMDlXHcTPdich
	vneaKfirC/ZrKGv2fYrCGTB9hxpU4SXClwQJlr8nEvQ8SIVLtA5kWtlLdViHL34QKW4i94ko+mk
	oncZP6yrZbnq0QnxWRmVNr8YHqks3Ga5X13t2m/mVZweG9XjA55P6U61rNUCCG7zNoYGQlF/on8
	BNLkQZXkc+SaEvAQLvFCknvdjo9BTCvfEg27v3NzOu5A+Tcl8ouKer9O6i3M8ZbmAZVWiyWnNXK
	2i7Os7N64tGdY/ZSg+YQ6mYSqtCyZ5ZQP94NTd7/5W9Dotuh34bbWtpQtQpDgrGZYFBX/8oEr1H
	pouFkP/Qc6yyn/+r/Cb85e9+oiyxjKDPyCmQ6nxxTrI6CsEwd+rooApb/cQYq+EmL7ZxkWNAie9
	oEgLZd/sOLxruJXLPKfYTBC8bIP+dhyQq3JrFLIlFisHCMiOu56rZXlrszRdxHLfzNHeAEJdVej
	G8msuZcDiKUTJI=
X-Received: by 2002:a05:600c:1548:b0:4a3:5aea:21e5 with SMTP id 5b1f17b1804b1-4bb887fe7e0mr810115855e9.9.1796207677570;
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm77011795f8f.3.2026.12.02.02.34.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:37 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 07/12] dt-bindings: net: wireless: add XRadio XR819
Date: Wed,  2 Dec 2026 11:34:26 +0100
Message-ID: <20261202103431.3727508-8-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

The XR819 exposes one SDIO function. Boards may provide a MAC address,
clocks, supplies, and wire a GPIO interrupt instead of using the SDIO
interrupt.

Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 .../bindings/net/wireless/xradio,xr819.yaml   | 92 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 93 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
new file mode 100644
index 000000000000..afb640ebad6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/xradio,xr819.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: XRadio XR819 SDIO wireless controller
+
+maintainers:
+  - Arthur Heymans <arthur@aheymans.xyz>
+
+description: |
+  The XR819 is a 2.4 GHz IEEE 802.11b/g/n controller connected to the host
+  through SDIO. Its out-of-band interrupt may be connected to a host GPIO.
+
+  Power supplies, the active-low reset line, and any host-provided 32.768 kHz
+  low-power clock may be managed by the parent MMC controller using
+  vmmc-supply/vqmmc-supply and mmc-pwrseq-simple when required before SDIO
+  enumeration.
+
+allOf:
+  - $ref: wireless-controller.yaml#
+
+properties:
+  compatible:
+    const: xradio,xr819
+
+  reg:
+    const: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 1
+    items:
+      - description: 13-52 MHz reference clock (XTAL2)
+      - description: 32.768 kHz low-power sleep clock (LPCLK)
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: xtal
+      - const: lpclk
+
+  ana-v18-supply:
+    description: 1.8 V analog supply (ANA_V18)
+
+  dig-v18-supply:
+    description: 1.8 V digital LDO supply (DIG_V18)
+
+  pll-v18-supply:
+    description: 1.8 V RF PLL supply (PLL_V18)
+
+  rx-v18-supply:
+    description: 1.8 V receiver supply (RX_V18)
+
+  tx-v18-supply:
+    description: 1.8 V transmitter supply (TX_V18)
+
+  tx-v33-supply:
+    description: 3.3 V power amplifier supply (TX_V33)
+
+  vdd-io-supply:
+    description: Digital and SDIO I/O supply (VDD_IO)
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  clocks: [ clock-names ]
+  clock-names: [ clocks ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    mmc {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        wifi@1 {
+            compatible = "xradio,xr819";
+            reg = <1>;
+            interrupt-parent = <&pio>;
+            interrupts = <10 IRQ_TYPE_EDGE_RISING>;
+            local-mac-address = [02 00 00 00 00 01];
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 0cf311e6c4be..6e7b5f6beba4 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7211,6 +7211,7 @@ F:	Documentation/process/cve.rst
 CW1200 WLAN driver
 S:	Orphan
 L:	linux-wireless@vger.kernel.org
+F:	Documentation/devicetree/bindings/net/wireless/xradio,xr819.yaml
 F:	drivers/net/wireless/st/
 F:	include/linux/platform_data/net-cw1200.h
 
-- 
2.56.1

