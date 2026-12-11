Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951274;
	b=TTbCj7RTKJQTGd/MSfa+Os7Vd+pVUTbRJBjsdNThCuZIcuZLvlXRECviCbDKTVrOeZKw
	 MpCKpEiYqU8h1nSxhEcrYuiKQJKCYemf80vvbyn7QIhtQlBUqIN0lMpjNCz/TcLeme00r
	 hCGnX5zjvVvOKmMajPMg7BROWO3qTjQSmcbUinweklNwHZCgI2aJTW+aofcZH/8+Wur1q
	 brrC9uLe+EaIvcuBPqN2NMKwYgd9vwcLL//eoYD00wdAOAowT5k/MYUFX/uB28NTXLrRs
	 lhJMPmiMLbJWbqhDjTNob0dzc63xNSjCBS7KdWqboyJ4YgL8BgxKlAMo7JVfJeSMBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951274;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
	b=irwvu3hFn1PbTp01pEeFPnn4AxCvz2SCTjOcxYGtrmPwI4/12m8JaVRcxj5d6vU2Je/2
	 8bHNmviw75U2gMdMhjI6aMYnwQQEASZiuPqpulZWjj8xqZrL30r4uXV47aBx6tnxFFHth
	 2w+9ysKPgSJW2SDjyGwPCJ2PZ/hicG3j+swBv2V5p3WjDkIaVh0/15ST9jmf1AF2HuoaT
	 4tolnUwkPzk9udrFFNbNLBa5Iq4NTbNtIACFc2B+KlOur2H1yUf0r5zbcnEL5ss6HUNeb
	 mdmv1MXi35hIBdAMwyrMrfZT+ZoWoW0V5jQmz/3M2mEifikRBklYiKL8mXvq1J5m8qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FB6606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08FB6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b32daac9d7so1111167b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:07:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951273; x=1797556073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCHUPYLJN1+pApv0wak+OCccmrLGQelBLXfMtc/AAEk=;
        b=QjM0L/CpM89gzQK9RV2GHeTcVISbG/vbZ5JITSU0J48Sq+0cEX/v07QzUbjizOXerq
         Iv4lW1JXo7+O8k9CkTATIxJ52zb9Z3z6oTZMurfDI6NJ2jbauUkqdQF8VtFlEKKWmmKh
         MUZL4o+csMRIQP30nIdPwU3rHvYfGxxt+YiRTaxGocITO5BS89XVS4aRt8VqDczXYmYt
         ksnx532Y+tvcJMXZiz6Bm/6l0b9ucYh/wsG10CIo2KE8oJCDy1mGIsDJDPYfCzmCKIf3
         gD+mjmQcjGRdtIUZgYZoRJX9jM9MylNL2SpnRRDPrOXn8PpYAXjkotHiA6nTvTYds3DI
         5UjA==
X-Forwarded-Encrypted: i=1; AL+hErGZ3deVFKCnqWMmG4A0qkR/+Zh/gAFyhVl7zjYdQ+R6RkBzXJHJwG9RsEZ13iCvufURFVB0OMr3wmGQwtM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+isIQ62GIbfoGnpQTnkQZRuRGZ/myMKiLB8q8uA85Qb+XpqbIi
	eRiusp74bRObipP1szANGXWR4YE9FQkMX685gLKAsZ5jATDIAfu+Jw9K
X-Gm-Gg: AZFdTZeuPEt2XBrhUk151O/ELJPwEsliXFtnQyQlk4t7mf+lpiuBDd0gY3pGGV8ysFd
	iJ0fCm/UwKG0maxaMylgchEyskJt7sg4Vgzuc55iP5jfda22Jk/gW9cIfJ6UcC3f0O86ReMtoJO
	y2pyEM2jZq6RkamTb/d+/VSrEuvUQvUajTGSpFXiyvmV5y9Dbeft0JvASRDqi4SKWiFT6ObxK8s
	Rk+mUlvSqLDZi/RT7NhQ0qYY2fn3U//4VJGtvr5vVGq0bHJTIReDT1h3DrX6nixKILMhd1PcZKE
	Mpf8ECm93AyUc31UBh4OiisZ9h+Zqk8Lx0zeguBII7GZ1anu1bbrJP7ZatfjB1DSWEsTwJABHQs
	IFNcJtXCW9Z64tCHpqH9tcjnQ0isy2cHhapdgifSuTC5KRNS+6SDY2MySs0BXrvAlYIZwuGgI/C
	KSxj18gqGNugEKPqWzyMiYeCwQjd7ImbrBPaqly6u+3d/kXtTFuvJs/hBvBwbWlPxWqTmD4Zrx8
	qeKE3WHHqIVRSvHJxzqWbQpOgiAQmwYeiQLoTa3ZfFlA3uVYZ0QNbkB6l8c3SQYRjqWeVVj//aW
	yMaQ8hdV/IIAzqZBHXgX1G1YiTS7pIC0XBu3DPwg9a6dL7kA0uWQiFFIUei9T1Q7RHyHyqfcPU8
	HwDA16DsLV8PeJd5nASFB7art4e6ncQc2JTZKDvnLQbgm9TYO7KE7B4a5YhbELEd33tgDrqoAhA
	ON6/GxPNI+ZKADazYfSFGnnCPp
X-Received: by 2002:a05:690c:7103:b0:8b7:5558:1aa5 with SMTP id 00721157ae682-8b7626ad3e0mr494787b3.17.1796951272989;
        Thu, 10 Dec 2026 17:07:52 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea60483sm3904717b3.6.2026.12.10.17.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:52 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 10 Dec 2026 20:07:47 -0500
Subject: [PATCH iwl-next v4 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261210-e1000-phylink-v4-1-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
In-Reply-To: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The Gigabit Ethernet MAC of the Intel CE4100 family (CE4100, CE4200,
CE5300) is a PCI function, 8086:2e6e, driven by e1000. It has an RGMII
interface, which can also run as RMII, and its own MDIO controller.
Boards put a PHY on that bus or wire the MAC straight to a switch port,
which the device tree describes on the PCI device's node with phy-mode
and a phy-handle or a fixed-link. An mdio child node describes the MAC's
MDIO bus. Document the node so those properties have a schema.

The existing falconfalls CE4100 tree lists the full PCI bus binding set
in compatible ("pci8086,2e6e.2", "pci8086,2e6e", "pciclass020000",
"pciclass0200"); only the vendor/device form is documented here, and its
IOAPIC interrupts do not fit the INTx pin pci-device.yaml allows either.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  | 90 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 91 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
new file mode 100644
index 000000000000..d7a7a4d0f8d0
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
@@ -0,0 +1,90 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/intel,ce4100-gbe.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Intel CE4100 family Gigabit Ethernet MAC
+
+maintainers:
+  - Joseph Telaak <joseph@telaak.dev>
+
+description:
+  The Gigabit Ethernet MAC built into the Intel CE4100 family of media SoCs
+  (CE4100, CE4200, CE5300), a PCI function on the SoC's internal bus. It has
+  an RGMII interface, which can also run as RMII, and its own MDIO
+  controller. A board either puts a PHY on that MDIO bus or wires the MAC
+  straight to a switch port.
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml#
+  - $ref: ethernet-controller.yaml#
+
+properties:
+  compatible:
+    const: pci8086,2e6e
+
+  reg:
+    maxItems: 1
+
+  phy-mode:
+    enum:
+      - rgmii
+      - rgmii-id
+      - rgmii-rxid
+      - rgmii-txid
+      - rmii
+
+  mdio:
+    $ref: mdio.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+
+dependencies:
+  fixed-link: [ phy-mode ]
+  phy-handle: [ phy-mode ]
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            phy-mode = "rgmii-id";
+            phy-handle = <&phy1>;
+
+            mdio {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                phy1: ethernet-phy@1 {
+                    reg = <1>;
+                };
+            };
+        };
+    };
+  - |
+    pci {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        ethernet@c,0 {
+            compatible = "pci8086,2e6e";
+            reg = <0x6000 0 0 0 0>;
+            /* MAC to MAC: the switch port adds the RGMII delays */
+            phy-mode = "rgmii";
+
+            fixed-link {
+                speed = <1000>;
+                full-duplex;
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..a4994ccd072a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13425,6 +13425,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

