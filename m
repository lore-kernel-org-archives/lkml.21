Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316827;
	b=uHP86Td2BqyYtf+RFFkgXmou7Tq0TRVTZ9pG4mQ0n5uvNjfJcyErgdW4OrA3fGhIiz/U
	 rBgiI4wcqjgurTCYNlcPM6g6cj9pXrq0t3Utk8ZXHM+HRRrX+wUAYU2EFKkDeKImFEV4n
	 yY2TlBMqOubQ+m5WhVUiDak4PJzhuAH6kSEeCPoJ/0+3qlrlCG3N60/5jGncxiPs7e+wd
	 j9X8Nt2ojLFiFL6o2fhST8LzO6wuX0btRIq7kW7Ak/vS7fnrf1d8ngCUAyC/SxVAporjQ
	 8sjUgGzKNp8UBNOSSI23470pfWysokEmndSzFBeF9Ec3PCgoGaAECEWElqrMf8RrDAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316827;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iwX7S5DHmsri4/88SeV4VBve5ZSHXWKEhKqTn/Jjg3I=;
	b=Xc5dmdguJ08YRlF+K0o6shEEuROi0CxLJ/08Ezdx0iZSyfStyS8oCpAjaCsYN5yZhPYw
	 v2X4LUjSy6H8ksbU8JB1hQmx0Kvi2fxHdQ3/5+XPi7jeNz478p0MjWqQgnEOY6pqSxiTQ
	 MDvwOhmO5O21mYAbI9YRihzBDLf/cwXw4Gn9AOfWVhp8ckV7UoXFDLgD8zw+kA95syOZB
	 kJ3uC3Un05tVLQIiig3xtEdFjNQY0VaTJq9DPEoTPzJlh/cdMGfM4gttjt7HlvyTkjFwR
	 UGJ2IWDfcCt9LEiUhF11RI7UcoUuWn7yfddkxsEdJilb1Ws2Kd/VR5iMlTd4Ul84gYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9260606A689;
	Tue, 15 Dec 2026 06:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9260606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07457894|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0655199-0.00124981-0.93323;FP=14330895726026429589|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kOIIkNu_1797316814;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kOIIkNu_1797316814 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 14:40:14 +0800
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
Subject: [PATCH net-next v19 4/6] dt-bindings: net: dsa: add Motorcomm YT9224
Date: Tue, 15 Dec 2026 14:40:02 +0800
Message-Id: <20261215064004.2133749-5-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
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

Add a device tree binding for the Motorcomm YT9224, a member of the
YT922x Ethernet switch family. It has 4 internal 2.5GbE PHYs on ports 4-7
and 2 SerDes ports on ports 0 and 8. Any port can be used as the CPU
port.

The YT9224 port layout differs from the YT921x family described by
motorcomm,yt921x.yaml (internal PHYs on ports 0-7, SerDes on 8-9), so
give it its own binding instead of extending the existing one. This
also avoids the dt_binding_check failure caused by yt921x.yaml
declaring compatible as a const for motorcomm,yt9215.

Also add the new binding file to the Motorcomm YT921x switch driver
MAINTAINERS entry so that it is covered by get_maintainer.pl.

Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 .../bindings/net/dsa/motorcomm,yt9224.yaml    | 140 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 141 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml

diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
new file mode 100644
index 000000000000..3438627aa9f2
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
@@ -0,0 +1,140 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/dsa/motorcomm,yt9224.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Motorcomm YT9224 Ethernet switch
+
+maintainers:
+  - Kyle Switch <kyle.switch@motor-comm.com>
+
+description: |
+  The Motorcomm YT9224 is a member of the YT922x Ethernet switch family,
+  with 4 internal 2.5GbE PHYs (Port 4-7) and 2 SerDes ports (Port 0 and 8).
+
+  Any port can be used as the CPU port.
+
+properties:
+  compatible:
+    const: motorcomm,yt9224
+
+  reg:
+    enum: [0x0, 0x1d]
+
+  mdio:
+    $ref: /schemas/net/mdio.yaml#
+    unevaluatedProperties: false
+    description:
+      Internal MDIO bus for the internal 2.5GbE PHYs. PHY 4-7 are used for
+      Port 4-7 respectively.
+
+  mdio-external:
+    $ref: /schemas/net/mdio.yaml#
+    unevaluatedProperties: false
+    description:
+      External MDIO bus to access external components. External PHYs for
+      the SerDes ports (Port 0 and 8) are expected to be connected to the
+      external MDIO bus, but that is not a hard limitation from the chip.
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - $ref: dsa.yaml#/$defs/ethernet-ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+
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
+                sw_phy4: phy@4 {
+                    reg = <0x4>;
+                };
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
diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..30c7b27869eb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18941,6 +18941,7 @@ M:	David Yang <mmyangfl@gmail.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
+F:	Documentation/devicetree/bindings/net/dsa/motorcomm,yt9224.yaml
 F:	Documentation/networking/devlink/yt921x.rst
 F:	drivers/net/dsa/motorcomm/
 F:	net/dsa/tag_yt921x.c
-- 
2.25.1

