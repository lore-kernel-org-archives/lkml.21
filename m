Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166859;
	b=i2i0VV7z1jVuCcVDMdyCVfLRk9yF2D8q8l/NqVcEJQRKOlwQQzGD7G6sNgXn+g8hD5uv
	 88atBuF8jLiUXwrkga7CWhnt11V5pV6w4CSOq8adg03ukjJok5pFwxDWtj3Ae/HMdL9lG
	 7BOYiYuTx+P4b9+7GlAy3U1u6fCaSXjEe2NaDG/v/z/sJSB5z7OGfewyvvZwrG+YW3pdW
	 ADz4GCv9l/6MQcHO0IHEyvj+bIOK2fE/OqJeH5Xs+zoiQ68n4nigjKX6SpeMxaHSqTOH5
	 TaM6akMSiO3Kgq0PYeTgunCnY5sS+aXpm30WigQjy/rLuntSH2XtSb+2P2oNHZF2bNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166859;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ce9z/yX9RCtoUsbZVD/cHEK/1tuCf9FtnP7qUqvXOWM=;
	b=dXS786qt7Zu22WELlTL440PQ6mBo13Od7rEztPR3f6r5ssb/pClKDyPN85f+FJmiVAy5
	 MHfGwWVNpk98Qq3BSkutBmibY7cPks8+Pt4D/sdZqAIyRWON4Hhs/G3bobDZbJ6ZbD6iv
	 BIlDOnb0qywanIsSN5XK//kLcOmHcmBCmzVXv5WZpOPOfn6y9OdMJ7EcNb+qOj381/YAA
	 LTSMnCEfYxhZRaAGOfiCS/ynhzYXuf7gn07/6/KFjJCGeXoF9HXqLUfnSrM+ZwR1ZehNf
	 XGHMoc/idpo/wLZbh9IUNOEb4jtzcsgeUnzgTbO/E8+OoaLM8Ng6J4kvyRbhFvTmeIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.217
Received: from out28-217.mail.aliyun.com (out28-217.mail.aliyun.com [115.124.28.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08420606A68A;
	Fri, 25 Dec 2026 02:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08420606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08205555|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.694023-0.0022859-0.303691;FP=14907364046058181777|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033024159255;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kVaMMKW_1798166845;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kVaMMKW_1798166845 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 10:47:26 +0800
From: Kyle Switch <kyle.switch@motor-comm.com>
To: andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	mmyangfl@gmail.com,
	horms@kernel.org,
	linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	david.laight.linux@gmail.com,
	ming.xu@motor-comm.com,
	xiaolin.xu@motor-comm.com,
	jianmin.wang@motor-comm.com,
	wei.zhang@gl-inet.com,
	sijia.huang@gl-inet.com,
	robh@kernel.org,
	willemb@google.com,
	mail@tioan.org
Subject: [RFC net-next v21 3/5] dt-bindings: net: dsa: motorcomm: add YT9224 support to yt921x schema
Date: Fri, 25 Dec 2026 10:47:15 +0800
Message-Id: <20261225024717.3956627-4-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225024717.3956627-1-kyle.switch@motor-comm.com>
References: <20261225024717.3956627-1-kyle.switch@motor-comm.com>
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

The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
and its devicetree binding is structurally identical to the existing
YT921x binding: both describe a DSA switch with internal PHYs on an
internal MDIO bus, an optional external MDIO bus, and ethernet-ports
with the same required properties.

Add "motorcomm,yt9224" to the compatible enum in motorcomm,yt921x.yaml.

- Extend the compatible enum with "motorcomm,yt9224".
- Update the title and description to cover both the YT921x and YT922x
  families, including the YT9224 port layout (4 internal 2.5GbE PHYs on
  Port 4-7 and 2 SerDes ports on Port 0 and 8).
- Add a YT9224 example as a second example in the schema.

Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 .../bindings/net/dsa/motorcomm,yt921x.yaml    | 113 ++++++++++++++++--
 1 file changed, 104 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
index 93ba5b181205..bcdceb984e17 100644
--- a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
@@ -4,21 +4,25 @@
 $id: http://devicetree.org/schemas/net/dsa/motorcomm,yt921x.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Motorcomm YT921x Ethernet switch family
+title: Motorcomm YT921x/YT922x Ethernet switch family
 
 maintainers:
   - David Yang <mmyangfl@gmail.com>
+  - Kyle Switch <kyle.switch@motor-comm.com>
 
 description: |
-  The Motorcomm YT921x series is a family of Ethernet switches with up to 8
-  internal GbE PHYs and up to 2 GMACs, including:
+  The Motorcomm YT921x/YT922x series is a family of Ethernet switches.
 
+  YT921x series (up to 8 internal GbE PHYs and up to 2 GMACs):
     - YT9215S / YT9215RB / YT9215SC: 5 GbE PHYs (Port 0-4) + 2 GMACs (Port 8-9)
     - YT9213NB: 2 GbE PHYs (Port 1/3) + 1 GMAC (Port 9)
     - YT9214NB: 2 GbE PHYs (Port 1/3) + 2 GMACs (Port 8-9)
     - YT9218N: 8 GbE PHYs (Port 0-7)
     - YT9218MB: 8 GbE PHYs (Port 0-7) + 2 GMACs (Port 8-9)
 
+  YT922x series:
+    - YT9224: 4 internal 2.5GbE PHYs (Port 4-7) + 2 SerDes ports (Port 0 and 8)
+
   Any port can be used as the CPU port.
 
   Each port has at most 3 LEDs connected and can be declared using the standard
@@ -26,7 +30,9 @@ description: |
 
 properties:
   compatible:
-    const: motorcomm,yt9215
+    enum:
+      - motorcomm,yt9215
+      - motorcomm,yt9224
 
   reg:
     enum: [0x0, 0x1d]
@@ -38,17 +44,18 @@ properties:
     $ref: /schemas/net/mdio.yaml#
     unevaluatedProperties: false
     description:
-      Internal MDIO bus for the internal GbE PHYs. PHY 0-7 are used for Port
-      0-7 respectively.
+      Internal MDIO bus for the internal PHYs. For YT921x, PHY 0-7 are used for
+      Port 0-7 respectively. For YT9224, PHY 4-7 are used for Port 4-7
+      respectively.
 
   mdio-external:
     $ref: /schemas/net/mdio.yaml#
     unevaluatedProperties: false
     description:
       External MDIO bus to access external components. External PHYs for GMACs
-      (Port 8-9) are expected to be connected to the external MDIO bus in
-      vendor's reference design, but that is not a hard limitation from the
-      chip.
+      (Port 8-9 on YT921x) or SerDes ports (Port 0 and 8 on YT9224) are
+      expected to be connected to the external MDIO bus in vendor's reference
+      design, but that is not a hard limitation from the chip.
 
 required:
   - compatible
@@ -188,3 +195,91 @@ examples:
             };
         };
     };
+
+  - |
+    mdio {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        switch@1d {
+            compatible = "motorcomm,yt9224";
+            /* default 0x1d, alternate 0x0 */
+            reg = <0x1d>;
+
+            mdio {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                sw_phy5: phy@5 {
+                    reg = <0x5>;
+                };
+
+                sw_phy6: phy@6 {
+                    reg = <0x6>;
+                };
+
+                sw_phy7: phy@7 {
+                    reg = <0x7>;
+                };
+            };
+
+            ethernet-ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                /* SerDes port 0 */
+                ethernet-port@0 {
+                    reg = <0>;
+                    label = "wan";
+                    phy-mode = "2500base-x";
+
+                    fixed-link {
+                        speed = <2500>;
+                        full-duplex;
+                    };
+                };
+
+                /* Internal PHY ports 4-7 */
+                ethernet-port@4 {
+                    reg = <4>;
+                    label = "lan1";
+                    phy-mode = "internal";
+                    phy-handle = <&sw_phy4>;
+                };
+
+                ethernet-port@5 {
+                    reg = <5>;
+                    label = "lan2";
+                    phy-mode = "internal";
+                    phy-handle = <&sw_phy5>;
+                };
+
+                ethernet-port@6 {
+                    reg = <6>;
+                    label = "lan3";
+                    phy-mode = "internal";
+                    phy-handle = <&sw_phy6>;
+                };
+
+                ethernet-port@7 {
+                    reg = <7>;
+                    label = "lan4";
+                    phy-mode = "internal";
+                    phy-handle = <&sw_phy7>;
+                };
+
+                /* SerDes port 8, CPU port */
+                ethernet-port@8 {
+                    reg = <8>;
+                    phy-mode = "usxgmii";
+                    ethernet = <&eth0>;
+
+                    fixed-link {
+                        speed = <5000>;
+                        full-duplex;
+                    };
+                };
+            };
+        };
+    };
+
-- 
2.25.1

