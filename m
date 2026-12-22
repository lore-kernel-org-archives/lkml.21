Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953846;
	b=FmuxBd4z8s2lSTfQID855xA0AkFHb8w0Np2bJ12IwFtUS6HPBuWajUxYjgp/JUpu+DiA
	 x0otlGudW+sv9rzVe4fFk4HTL5TAPY6/fz9JEaD+/2AMilGwcpe8SCUTOoL0yOZyLTcuW
	 LY+QKVvn7XCK4KqCU+zK3Bn3w9oG00k7E7r5jlWGdKkoOogU6qOReK0JaTja4HVHX2x1V
	 mBBP2OV6J4Y8pTproItwRQAY5uQZK1uV/ycS/C65FvcTEPlh+00ljpYgmy4x9OiAoyweY
	 CnK1IJQXJJ4kn4RE3QpN7cScsuoY9H7hPgmSzK/Msji9rFJ5gLZdyyXdbfPXGcJO4AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
	b=EZL7y6mHGzRpbTxArMcmjQoKhONmrhZdtY0qlIBtJx2F2LPgbiHWBeHDjA/cytZgau9C
	 Ty+VuZ1Vzqx8UNr0w7nS80YnD8Jp9nPf7LdBeXF3WJFDrbUbCkBAezDduyvbdMG7d7RF9
	 kCgfp12YzlCnOLbKkTvvOoEPbON1Rzze1L398l4VirLphw/RYh2QAEp5QMs5Kv7XFlEHZ
	 pbWIRywyMl7UaYRe6ZIJ2g3BkhQwkW6Gyv7EnkCTY4v4ke5JhM9oHcVSAV24t55vQfkom
	 6RMBkI7VIbHr1r1C6vVRlapiI9HPynVIHLNFR9JN/fvOxoE59SQ9FpwqNAgnPNzHwMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyWOOXb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC21606A680
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC21606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyWOOXb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so7994535e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953844; x=1798558644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=FxyWOOXb2cFzqZnTeuDAm+Rxq+pSitWWvmt/fk2IWWFmcdQ0J5aBLvgm7avw+FTSPN
         QxYOpHSSWvWHCSsgOvxdVeChPQm+xoMmXexasl4+CVt29uIlAeXEgJ3TLCieIh7HYu9P
         rbyKGT+DhzD4P0zPED/6w4wGBQk7vR9fDCCOACqWWuk1+SRKeoCpvCCiBZFq6p1Gi2ou
         xvCQX8fipfrR5+SQvxCe/Ie0GzD/mucTk9plnb9LYyVK5DPZ20qRZo5no4t22VgbgpDw
         qbR9mCl3ac6iK00gGYCKyeOGXHehdGhstykc87Q6BUtt7o9mWISs5c65DMbGvxEA90aL
         P1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953844; x=1798558644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKUi5XAofHVC/PWDRdqmFy9FXKi/ajxtVDWjQlOkTI=;
        b=rU8CaevQwF0hB9zz1kW6cbFlQ8AjAaZ8S9p59pwF5ADNxrpaAXK5HcmW7gmH5sBUeB
         tOZToiaKQECyqythB4hRFzLj8jAd3Kah+6k0PLYARXM2BJxHq0bJOyRsUcK2uTDlnRnQ
         QrF/2AvF+OhlppQIcYm8CbjMIgT5Vg1bfD/mV/3xZEKQA8m7pYbPAxIC1I4PbiI90gL3
         Iw571XQNdANDcuaIvBfNOg3pL3oIOGlYrxXLYzrDOAwC+XGhFhN2HvzvK477PmoUZ4kx
         75y5SvpGK5i8XuAE9NuqOqGVH+BcitkNpEPzWnS+zzncofMFOjYnDbvW6fxR9wvFtGbQ
         Ha/w==
X-Forwarded-Encrypted: i=1; AL+hErHChmbHD8mL0LMhs79E76lfC2aKACU3SbW1bTkQTogOnRyj8ADHPDSO+tabwhGxcOCpuKO8hRs4j54acz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIIZX5zz52zBOM2BvJ5O0n03NvIAB6z9X+ZD2u9y5G/qXzwtvt
	TwpENDbsljwkAIobGs5EvuGqxmYr3i3bBJjFX8wLxvNi8yD4MLPHB61E
X-Gm-Gg: AZFdTZd2J8a5iLN/zNkKhh+2aVPdYkbBbfvPA5c2fCR7g+YP/Ad35sB9aCCQzWUk4U6
	rRKyxeBqg/mBseOq4ovwUyHFvKSgtB4GwMSVj6H/ZBkqGYWJ7ssN7ASuCUFbzxyovsDP0KBIe3u
	sjiIlEr2Jv4vG0I1WgF+Z2EvpK++yNDKXw39YAn4czy7oqISESswhhcbOCPZ/2NwhDRy64Z8kCn
	26bW0QdZAPteAUeO0Vwo6YdN2jquKwFDFrYDXhHEshOMMv+8y6UfPpjXkoRGs/NCMdBv3Uuks65
	HLrf1Vj4oW7Bi64Ul7NRFdFN3oLOyj2mZtJXwrWJqHb3pr5uzsctzr7lUCgf0EPmTH1lflOc7qZ
	x1OGoQm5zcmjWGQOxnONZEc1+xxogSnlMxHi4MzmBAcgI3ucXvw2tpNY7+1bY4dVAKe11B8rO5f
	K29BPwunzZUZgKehl/2js8CTX6J2rWy9M6KZ5drtv7adt4nMLs9EV3TZs+cki4ougJhBHw2ABW5
	Fn50gZ61qGbj5e/SAIWjdTK9UDqnNWBReXoc5sPsfF3WJmhab4PaBob2Ha2gmIYtLfTZQb/zGal
	20WV3Bg/2riwuPqlg/Ys8//xi8MzARMsWxJLRP1AdLF0/wRhO/88P8JE6h8fqbEBtr4yl/1LdW1
	PEqGY+ACHnvkzM7ZMQRkaALnhH/dimxTKstfRxKD2GQZ2mGoK4afZe21RMBoOBXKv
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr43049115e9.29.1797953844507;
        Tue, 22 Dec 2026 07:37:24 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:23 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 1/2] dt-bindings: net: airoha: npu: add clock and OPP property
Date: Tue, 22 Dec 2026 16:37:08 +0100
Message-ID: <20261222153711.369425-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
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

Permit to attach the NPU clock and OPP table to the NPU node to permit
scaling it with the 3 state of idle, nominal and turbo mode.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b424..105ef76efacd 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -23,6 +23,9 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+
   interrupts:
     items:
       - description: mbox host irq line
@@ -64,18 +67,43 @@ properties:
       - description: Firmware name of RiscV core
       - description: Firmware name of Data section
 
+  operating-points-v2:
+    maxItems: 1
+
 required:
   - compatible
   - reg
   - interrupts
   - memory-region
 
+dependentRequired:
+  clocks: [operating-points-v2]
+  operating-points-v2: [clocks]
+
 additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/en7523-clk.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
     #include <dt-bindings/interrupt-controller/irq.h>
+
+    npu_opp_table: opp-table-npu {
+      compatible = "operating-points-v2";
+
+      opp-400000000 {
+        opp-hz = /bits/ 64 <400000000>;
+      };
+
+      opp-600000000 {
+        opp-hz = /bits/ 64 <600000000>;
+      };
+
+      opp-720000000 {
+        opp-hz = /bits/ 64 <720000000>;
+      };
+    };
+
     soc {
       #address-cells = <2>;
       #size-cells = <2>;
@@ -83,6 +111,7 @@ examples:
       npu@1e900000 {
         compatible = "airoha,en7581-npu";
         reg = <0 0x1e900000 0 0x313000>;
+        clocks = <&scuclk EN7523_CLK_NPU>;
         interrupts = <GIC_SPI 125 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 103 IRQ_TYPE_LEVEL_HIGH>,
                      <GIC_SPI 109 IRQ_TYPE_LEVEL_HIGH>,
@@ -103,5 +132,6 @@ examples:
         memory-region-names = "firmware", "pkt", "tx-pkt", "tx-bufid", "ba";
         firmware-name = "airoha/en7581_npu_rv32.bin",
                         "airoha/en7581_npu_data.bin";
+        operating-points-v2 = <&npu_opp_table>;
       };
     };
-- 
2.55.0

