Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405748;
	b=fo4ptc9HL/E6/ZiMzq6tPpGzjJ/avs/5m2R0FECQYa0J0KKjRuJZsmdd5Xoh1NWp8ehZ
	 hcAHcUsEOGTcXOTnzJTXVnpw8BYlW55Imvxv0o4MXRINsetfeqaZE6InRgjWVcBwwKFg1
	 w56JroasXoUuNZgFb60CnxHYgsjzJMEuHHdADIBtOg8mqYCPJZMELae4D8hDOB1ap7cJk
	 sonO6Nf04st312H5VpTUGeuOT7qxRxPU7iDGMyukhq5jXMQjsIOCvmnytfrIfXkJdIqqQ
	 QQDlWkeVTBsTUPtEok7EAwmY5Amd8izOYnsZzrccJjJYTv89Cr6aToqHx2gwfWmcgtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405748;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
	b=4JlaEKsgn+OF/K1g0DcU0uevCsyepREAKvfvpvvD5SYDHqt3KKRyfYadgvSfWFzkwELz
	 EJz6lxu5aLbDHfnRevx7adABPA0c5p/hyNVJaz0cJ4MSua3of5xIfHcimQmX4ZOjXHUos
	 d9EBeOGrM1eWmJR4u1QbJ30qBwhPk/avzcyFWXOgOoZsw9C9LzE/j1FeDFg7p5fMhVWB9
	 WnuJEyaDi/J0sPugIzqIqlvmF8V8rzxD4m2H6b77slB/IrTFWb6I4G7SO+80srYmcmcdc
	 YED1TqMDxcffA85+vwAFQrjKfwkJ+vp/5jrahgWR7M0HEG5fkXp7p0LxXfH5n1rWl2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8871606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8871606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55fd7f75ff2so17545481cf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:22:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405747; x=1798010547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zhq9cfm3P/15vtAd/ZjDO8vosvLdo/xGcUhHbjHnvjI=;
        b=NmiHz7ZI5Vcs8mIueMZpaaZCQWNBkW5nb3hByy5eHk14JGmrUtFB16t+HWCSlruxVS
         0Br8yrRheuZsktNHgIrQIRKRM4Lq0tSrRg5RmID9VYaLC8mD84Mg3x5OAz3kQ+/S6sOA
         Pp558t0VaqP24420QkTdaSXPzKu8rWitmaZWFVJUu6gjQwGF8D5JQ7M2xEZmil+cRi1x
         1Ki7kRiq7pcmhqHt941+krb9lBZDsoE2LI9zH/tKssoYlBJyzGEmqbCejtlZUvv9pTYZ
         NOOQDIwWj8nAucZ+2mkprHhKJQw+Vrv71VMrVCWYGcQmlvnmB3dlQmVasngGN9Rl/Ypn
         okuw==
X-Forwarded-Encrypted: i=1; AL+hErHhUO1ZeFUbEHY16g0cmqfwLFCftoyD85ln/+tuZDYF+21zkazwYnWr5/1Ybp7ukTy8lGUVxbsrIRy2zlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWZmmZWctUjMFYVGloIDOOxNfSWlNGFlbiubh7M+aOjYsL92km
	TDGJgY/osX53+OWYGQ0wx/11NDEOaktGZ8+5ZrH1K/u4GqKMBYPXQH5C
X-Gm-Gg: AZFdTZcLHpDSUJ8wETUonQKa1C2WgbC1pHLYmAlhowQ+qQJGX74J57Oe3FfnclVlR0S
	VdLX3loKB56JmywoibvonhV63WAGpggXOp25lvoOE2+D8LYXzbABRuYyxzb8kJnFgGbu8TuvZ2V
	qD8VAWb4qvYNVu06pRP404uPUKwCNDdhsnnwTZlGdFFTLucpYUh429QNNGxb5AwLiUk4ZBnDOSa
	Uha6YSFgIsh3eowW841eT1IqlZBtVL+VzHVWLUuLX2PQTTl6sQFz7ieGkHi2clNvpznVPaSeXOV
	uUBzhNA76Qh1HJOLJeaHTRUabTVvPX/qLvJdDIsjM+fch1T8v2q1g012X9fHe29v90xCTS9ozwS
	qNOtVVeQHUHZHwCYdwVrkGcOKLCyRn/anLpgjB8m/gObqyjteOHUgir4h4aDXeIBmnimfazEqGD
	XeTsBH7IukEC15H3awXqjjDcRbOh0mCv8gpHIndBHoz6wR4dC0zvvYexqw0ucIpZYNSedKh9ybE
	9imRhn2KcrK98ExKxplW8iAQtXTRMLTcCIQA3Xz8+u0Lxe4KGByg2rh/r+uJlwFrCP8ZsS6ZsLM
	mLrj79PeY4YmMzhGFIuW1cRO9oK9RuDhFFFr+rNbPmlL1FIql395bbkYgqcgbXVvIYjJuF20bU+
	5Y8t5xXuLAKEIsHnpKcyLeeZXtYyvM/m6pP4cR+tjV2OLAiqUi6Cmlry8S8MQ/dB/hAWc43TBBB
	DqYLElmczpKBmzP6E2Sc/lrXmpprYYqDknlqzwJtiZede05Q==
X-Received: by 2002:a05:622a:2292:b0:55d:846f:ca79 with SMTP id d75a77b69052e-5604000883dmr20044731cf.55.1797405746781;
        Tue, 15 Dec 2026 23:22:26 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm12852896d6.27.2026.12.15.23.22.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:22:26 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 16 Dec 2026 02:22:21 -0500
Subject: [PATCH iwl-next v5 1/4] dt-bindings: net: add the Intel CE4100 GbE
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
Message-Id: <20261216-e1000-phylink-v5-1-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
In-Reply-To: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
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
index 0000000000000..d7a7a4d0f8d0a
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
index 0675dbf094ac6..30b6f4dd2f2a0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13427,6 +13427,7 @@ W:	https://www.intel.com/content/www/us/en/support.html
 Q:	https://patchwork.ozlabs.org/project/intel-wired-lan/list/
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/next-queue.git
+F:	Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml
 F:	Documentation/networking/device_drivers/ethernet/intel/
 F:	drivers/net/ethernet/intel/
 F:	drivers/net/ethernet/intel/*/

-- 
Git-155)

