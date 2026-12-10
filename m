Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942261;
	b=tYYC18qmVLoWlZ+VATnRX7CIl5VPG9k1Y8QZWdFfSNm7vHY22zzrzIV0TgCY4ln5x+7E
	 766N7fmNy31Z1hHtoxQvIPbEu9HxF+rAANQ5M0cYDmZ0fjcOCYiNrIYbAhNdBZ3zXadRj
	 cZFoMtIVeybxDO+0LKxEj5mlRUtq4g70s76Xd/3yQf/DBU+MpQKX7OqOmUiQHctDFJ/1H
	 ClkbF2ttU013bdB9uCKNMKCnsFXYyTx9HF1flgXpJ5YL1hGVImqiJO3Bzbxud2XS3p4aN
	 JjyCNMrVXsQtV+FMrQz6x8fnpngSY3rziyOWbkyIq5jzo0MIZtaT4S6tm/dEQ0LYsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
	b=naO4mVBp6ChHMnQ2oyN5FIxDnfFmxhyTjuCeW0BHb4Xe/DZCWCyk26vk/mEwnoOxrmFF
	 4VRSwfNi+zl+i42vNbNdo/KSyz2q9QoEghozieWDJ8Nr/yitEpiSPAFN5qb81p95PJQMl
	 UMbKgfsqebkjw6eZdCAWC+BuhTXzXIZByXHCqnRFy9zXEpICTQnVznf545O7iQswdmWeP
	 CXk3LlpsnOQZwVUJNgiW7JSM8Yybi7e2L6FYhdWdmj8D818jPfTzWUa86vypGVh+wOLDY
	 6YSEZHQkn3ViZ45Ml2rpSJId5mCZ74j0fSq2kmep45kH8u7/UGV7/FCPiCt6nmvlp3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TbWzRrB7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E329606A6A8
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E329606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=TbWzRrB7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so2665295e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942260; x=1797547060; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
        b=TbWzRrB7ZQSeNPCno24aQvvcTtg2lqcuCroF+6dB1wPDof8q45IMjESUPRFozxBD2b
         Hzvj4OyPXcqr2jNLmmkbMx1C53aLir4lxLvM9a1gE6GUXcq7TTkUvgdqXW5xaXAToOt7
         z64JmLaA1JFnuWWCzvY1rZ1quCgfZn5A+UvWBEepYnyfi7iOZsxdPgFCiEjCEbKdFYkP
         NT92li6oKXN0Z9kT+MJeVSk4wLq/unpbbVlEh/fv7nFBMCdA1WGuDf3yNN1vREyGnZNw
         /zNXZhT7UC6WWW/XQoTIug816aDYFstWllOGZiga8OmkegsZWmsaLZLnQZlWAc2VLhKs
         vHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942260; x=1797547060;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qPjACytFl+k6m4jViEWb7hJO9/tXB3SKzeO6u00L24=;
        b=0Z44aIsO75/qhSdbcpeUo8CQWgsllQtEUncbz+epKIbdvgjQHGpY3lI7OcUW/sIVza
         i2UuP0ADb0LU29oYsx9hiT2gnGc3UaX1xvzyC62TWGNhklhsjbc6GNGVvnuOHRdbFS74
         BU3x1lMDSm2dkspWmPST+VkvEASYpRL31+p8h19u46YJaUAZ33F+A2Cvrtq6e+1QOUbb
         xFdd0w7hkXFmzwBzwkNy82bKnToQQXQqjeVchkD30kzCwxekLhkLKQTL54f0kdO5WPcG
         MOwkgQll5tRRf7XRWvOWb4FTWsIWr01GXIJcw/BsS/n8YpxM5/zlxAibjDAkHU1kmBal
         Dqqg==
X-Forwarded-Encrypted: i=1; AL+hErH6G56PZH7djY8Ddqzk56qFqXt5CaBdpGsQ450c481XiyhNWxriZb9NZMJ3RHFPchbGXVZnMOjLQZPnqbA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tpJzTTwQFOlJe23BJmYXfom8o6Mu9sAAbBPgYLJTrqxGpskds
	lrb0533v/CXF4Ns7sc5cTAsSdy94tAALglAwYBO4F/HosuSocQBtqTenYft/Q+Ob9A==
X-Gm-Gg: AZFdTZcsp3zqwnodvkcfA5xf6cZ8cGpI4kK5iQCaRsufk4/79W4BKNpCwRziMkalMkX
	7zQzZfbZk2HHmH+SSf/N4+QzPWNIyyIDPshUnQVrr5aGZSJRJd6pL5viwRVVfH84xOZF92C8LX8
	3xdXFvbtaOAAS86CgQ9c/bFZfbxSf0v0fahtUIBR2BPhnDXC/OmEVvf1KYodhWNE38wXa9rhfp8
	ehjLzyuvl4XWgUEs0KxfoeSkc8oki6o/qk2sXeg4Oqf7AhPZVnN3Ob7dXBsqjSm7PvFuATHZduL
	M4vbmX1DMceEn74cDZOZXjThbxM4HgiMIW1QsH2gs3gaP5JZPLo5sbqPsXZsnbK/0NZnzJYlB73
	Bu3LlbcuFzxYFZmGzmPSdXPorZQ/5DwhQCzzYbgCBmkgb26HqLHgGua5KVbanrIKwWez5OE8xxO
	aC/lCI4aYz8hJKnBPB6VatP19ir4C7O1SBmHzSKHEuKX+8J74dvWJ+HmGpe9i6OE+NxK3vZqM7Q
	ounlznppTBlt6xJIG7MGOqNJl54zS+ynhjx7LXf8nR2EjTT/FeZOSYud36L4y+cXBrP7Ha9U0nT
	jt//tmRdOQQNHCOpeeTtaIUMgdQvQqxRzdUYcx4=
X-Received: by 2002:a05:600c:468a:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bc27a0dea4mr13284055e9.14.1796942259744;
        Thu, 10 Dec 2026 14:37:39 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:39 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:19 +0100
Subject: [PATCH net-next v2 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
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
Message-Id: <20261210-umac-v2-3-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4822;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=f958OBn9eDJW8DTywWMI2EOBCDjHDalx8NLvKOY0eAs=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymmZgxFdVoCeaRzeTeP+kD3JdOV/zPXn6vtf
 8hy2XVbjZiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxsppgAKCRBimpLMgN6T
 yxkRD/9cdoctdxMm/oGs/XxqdsoRHv4truuPVbox3JGWiNWhpelMKAnSQA43arz2B57/2SpMbOb
 Gui0mXauOxvQePZIzxZZanbksY6aLAWIlxXsXBV5chTIKC26FSN+agdGHzarNFO+m49MCvKtPd9
 4M6pwZULqIK/FOBgV36cCYDQuf/pBSeK1oDssK0654d0calti7rlRhHBraqj7PXlnMXILVZakse
 4AuOd3tDoVUTtuA0WZDfNIog4+0kBATCNRsOL3Hh6A+s2Ifgg5MWCCV7fBymr0+kIbC2DaL8zUD
 8vzEexgdeeyNR/t7z1+cEXWD82RMmmOTxaKMKqB+4q2Nyl4oOUpc0Ftuwj4kG14h3C7INY6Mnib
 Xb7oxJxGorvR+1rg5NiPWDKwV6vkpmjjO0UljNKWo8jFr402P1u1OVqYAQEYIfh7wb7VMxQp8RH
 2FYPl3AUJYiqCn0v0kCgqE+R881nWoI7TcrQjWhOWIYXtrZ9ynSpr0lsAWg0VRH9BWDUqnZp4t3
 jCwN0OhP05QsWY2P1poPJIbezd2ZZOVd+UWCM7qHO/YteDMFRDn3AO965Tb2cAyDGJGi4KM0eLe
 vCpPfwe9b7WJ0YShVTPZFgbGS2GHJC7tog4bwZl8UsPNkQYfjV1K9ElxJciS/fzV7EGiQEteaqZ
 wOlRDbX3ZYjh4yw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>

Add device tree bindings for the HPE GXP UMAC Ethernet controller and
its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
Gen10 and Gen11 servers.

The GXP includes two UMAC Ethernet controllers:
- One connected to an external PHY for dedicated BMC management
- One using NC-SI for sideband communication with the host NIC

The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
accessed through a Clause 22 register on a UMAC MDIO bus.

Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 +++++++++++++++++++++
 1 file changed, 156 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
new file mode 100644
index 000000000000..9cde099faaea
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
@@ -0,0 +1,156 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP UMAC Ethernet Controller
+
+maintainers:
+  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+
+description:
+  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
+  network connectivity. One is typically connected to an external
+  Marvell PHY for dedicated management and the other uses NCSI
+  for sideband communication with the host NIC.
+
+allOf:
+  - $ref: ethernet-controller.yaml#
+  - if:
+      required:
+        - use-ncsi
+    then:
+      properties:
+        phy-mode: false
+        phy-handle: false
+        pcs-handle: false
+    else:
+      required:
+        - phy-mode
+        - phy-handle
+        - pcs-handle
+
+properties:
+  compatible:
+    const: hpe,gxp-umac
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+    description:
+      Reset line of the UMAC block. The line also includes UMAC's MDIO controller.
+
+  phy-handle:
+    description: Reference to the external PHY
+
+  phy-mode:
+    const: sgmii
+
+  phy-connection-type: false
+
+  fixed-link: false
+
+  managed: false
+
+  pcs-handle:
+    maxItems: 1
+    description: Phandle to the internal SGMII PCS
+
+  use-ncsi:
+    type: boolean
+    description:
+      Whether the device should use NCSI. Only one of the MACs can
+      support NCSI, and it requires a physical connection on the
+      board to be present. This property being set implies that the
+      physical connection is present and should be used.
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      clock-frequency: false
+      suppress-preamble: false
+
+    patternProperties:
+      '^ethernet-pcs@[0-9a-f]+$':
+        type: object
+        description:
+          Internal SGMII PCS bridging a GXP UMAC to an external SGMII PHY,
+          accessed through a Clause 22 register set.
+
+        properties:
+          compatible:
+            const: hpe,gxp-umac-pcs
+
+          reg:
+            maxItems: 1
+
+        required:
+          - compatible
+          - reg
+
+        additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - resets
+  - mdio
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    ethernet@c0004000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0004000 0x100>;
+        interrupts = <10>;
+        resets = <&gxp_rst 2>;
+        nvmem-cells = <&mac0>;
+        nvmem-cell-names = "mac-address";
+        phy-handle = <&ext_phy0>;
+        pcs-handle = <&int_pcs0>;
+        phy-mode = "sgmii";
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            ext_phy0: ethernet-phy@0 {
+                reg = <0>;
+            };
+        };
+    };
+
+    ethernet@c0005000 {
+        compatible = "hpe,gxp-umac";
+        reg = <0xc0005000 0x100>;
+        interrupts = <11>;
+        resets = <&gxp_rst 7>;
+        nvmem-cells = <&mac1>;
+        nvmem-cell-names = "mac-address";
+        use-ncsi;
+
+        mdio {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            int_pcs0: ethernet-pcs@0 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <0>;
+            };
+
+            ethernet-pcs@1 {
+                compatible = "hpe,gxp-umac-pcs";
+                reg = <1>;
+            };
+        };
+    };

-- 
2.56.0

