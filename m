Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683108;
	b=LId6HY9mtKxdGggcJ7RRRhyDCyEukeTqmf/iMREkBnXsREvkuf6LAN6NCQzP3gPedAE3
	 J6QmvgSYsmFMMyAf8IYMe30sHzgTFEuFBHdDsOfcN9fHsCMJ5Vr/oDmOYzOqgZ6+/HEMU
	 9X8X6BT5t6qb8zZ5k5qo0cgh1R3KGyiDv3/4WqNtkAODudrEXHlu02xnbe4HUUVPN6FTv
	 nQwPe9ipc0jMiP1nxo2AFhugMqVM89uN6UdqKrsaIjz9IRxB19MQH1hnKQaDsfTlT0K/L
	 ancqUdXnSLJB48bLrOAdbBfaVp4R0OeSuqzyR9tdjcCNI+5yN8hKbUAEiR6DOGcucMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683108;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2/QbxZYLgXTHd60T7IwYqcOwTGVi9Ht5ulVLAl8/mtA=;
	b=T+61i1gYHQjabVFiO+3IuohfNoMZGbmxL3pz9Jlm8p9ku1ApYrxUo8Aj5c81ZjnXInCD
	 r2b8j8V00Qj62kMJauPmALNzEr5F7bMVnq8XPcSlAImu9YaYN1mKni34eZ3Qr5eNvYkk5
	 jlW4ilLaM9lZnrrK35gl1wvbU3JNKwX42Oc1JweHGMVyed4fos4uTRClox6xBZPGuF4ZV
	 ampj/g4FUCrvY3lo1xfZnnTTaFIMvyc2wnOUSx+AFxwRqFwmXu5sCEFidL28C4TKXuFyZ
	 r/qwsqdLgMIhYzmPJIZKMvmujx8ZTLVMDrzfKXxwV+c0cSPzhzTQeYxuzwY38kLFlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.123
Received: from out28-123.mail.aliyun.com (out28-123.mail.aliyun.com [115.124.28.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27F0606A68B;
	Thu, 31 Dec 2026 02:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27F0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07960749|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.694023-0.0022859-0.303691;FP=5683992275423217041|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.ka27ryc_1798683096;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.ka27ryc_1798683096 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 10:11:37 +0800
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
Subject: [RFC v22 net-next 3/5] dt-bindings: net: dsa: motorcomm: add YT9224 support to yt921x schema
Date: Thu, 31 Dec 2026 10:11:26 +0800
Message-Id: <20261231021128.399744-4-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231021128.399744-1-kyle.switch@motor-comm.com>
References: <20261231021128.399744-1-kyle.switch@motor-comm.com>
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
 .../bindings/net/dsa/motorcomm,yt921x.yaml    | 117 ++++++++++++++++--
 1 file changed, 108 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
index 93ba5b181205..9f35aed48356 100644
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
@@ -188,3 +195,95 @@ examples:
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
+                yt9224_phy4: phy@4 {
+                    reg = <0x4>;
+                };
+
+                yt9224_phy5: phy@5 {
+                    reg = <0x5>;
+                };
+
+                yt9224_phy6: phy@6 {
+                    reg = <0x6>;
+                };
+
+                yt9224_phy7: phy@7 {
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
+                    phy-handle = <&yt9224_phy4>;
+                };
+
+                ethernet-port@5 {
+                    reg = <5>;
+                    label = "lan2";
+                    phy-mode = "internal";
+                    phy-handle = <&yt9224_phy5>;
+                };
+
+                ethernet-port@6 {
+                    reg = <6>;
+                    label = "lan3";
+                    phy-mode = "internal";
+                    phy-handle = <&yt9224_phy6>;
+                };
+
+                ethernet-port@7 {
+                    reg = <7>;
+                    label = "lan4";
+                    phy-mode = "internal";
+                    phy-handle = <&yt9224_phy7>;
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

