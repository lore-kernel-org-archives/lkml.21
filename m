Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923592;
	b=lmSKTq+yZkFB/WGv4fs1z/ucK7kh9Ez7gLOk5o+ofPVFOhN7kCfo+v3MbO6qTS+K0Zxp
	 MirR7EUPpKl+59cElFjulnancLTFuLxDtG96qi2/KpcwczMZ6H3N9j32cu4DqSKFhf1CR
	 +Ib84mNz7maVZMYZoaRLwI0c8DPp0hm2retgO3CZx26inR0Ya0/y1yZAxlM6UF8NrHPn7
	 V/MiteEE39yvzt9xGhjDB1lzPDkLp4hdtdlqbaOynYz/xbZ6JA4uNGMlykkNGak4haZnG
	 /w96vpx2IUji4vR3eLxFepuDO+DrljiN6y2YdZJoSSrvMbY93y8xB+kLoh/8bOTl2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923592;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pCWabGSGtdAiUJr8NI/BkKDBPxWp4MbevfK+itTt1Cg=;
	b=ShdXNOx3Ac47BcFzTlUGPVsn59bXbI1Mn+OECriW7bKLSUV7do1pt+vFNPmBlTwKmSJo
	 d/QluEPDKn78qVvkQ+443ANaOyZoQrJOBck/txU0j/Kqrg3QhoNucNwxm6Fz8KlGi60/2
	 Ddwa8T4gp52/qxsuTFvS9x2mU/AHg5+YZPDa+pH/4szzeh07Ocd9mz2PszgTiiA9dpxMs
	 1cZRO9wFEPXDx7SGPQpZtfaB/NjSvCbEPycMKgVJLjAmTNqp7jqtaLtVWAlCcYs6i2Hay
	 Zws1xmyZGorlWcBVvOXCaY2sI09qP8VIsjqerMryX+oOt0SJgo4/OVFmn1pgcm8befg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB86606A33C;
	Tue, 22 Dec 2026 07:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB86606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07538182|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.487037-0.00233875-0.510624;FP=14907364320935564433|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kTVD4DN_1797923579;
Received: from motor-comm.com(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kTVD4DN_1797923579 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 15:12:59 +0800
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
Subject: [PATCH v20 net-next 3/5] dt-bindings: net: dsa: motorcomm: merge yt9224 into yt921x schema
Date: Tue, 22 Dec 2026 15:12:49 +0800
Message-Id: <20261222071251.3430711-4-kyle.switch@motor-comm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-1-kyle.switch@motor-comm.com>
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

Merge the YT9224 binding into motorcomm,yt921x.yaml to avoid duplicated
schema boilerplate:

- Extend the compatible enum with "motorcomm,yt9224".
- Update the title and description to cover both the YT921x and YT922x
  families, including the YT9224 port layout (4 internal 2.5GbE PHYs on
  Port 4-7 and 2 SerDes ports on Port 0 and 8).
- Keep the YT9224 example as a second example in the merged schema.

Signed-off-by: Kyle Switch <kyle.switch@motor-comm.com>
---
 .../bindings/net/dsa/motorcomm,yt921x.yaml    | 116 ++++++++++++++++--
 1 file changed, 107 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml b/Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml
index 93ba5b181205..cb34983c514e 100644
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
@@ -188,3 +195,94 @@ examples:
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
\ No newline at end of file
-- 
2.25.1

