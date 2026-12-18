Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613764;
	b=nypPLWQ74fk0Ut+hCyCSGEBzSSwhqNjgpknZXTTCFJUc27Ull9ZCfLnx1sVXMro92REf
	 IZ9e26xr2rAn8ETvFej7nlOP1/QxYx36FewEBixaIgp9q63/C83yYHNVW1H3rDjLtlxsb
	 mygBsR+I9xiA7e3OZZxdKNsDqEQaEBRHdkT26oSaWob/SEvkdikjohv+L5Vq6eauFD5sK
	 H4e/pCTOjFtwab9HbVPFp8HG01zDlVq6Go+tLOzDmYFHIsHEs6C7ACTfOqGHeTpT0q5DW
	 gLV029yUeO/7pbznac4MscFZ0P+76vRh5PuzWh09Po8s0AWi7eozsbFSvFtn4jsOKMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613764;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=K+GAvV8g+g3Rq+zxThkC++cUaWO9cNYnV4WOnbfWMPk=;
	b=nMPdLi23IQcE3C6k3Fz0sm+sVRoDEGGg94aPVwPilN6xf7mSSoRYMWB5cousf8oVkXs3
	 CJn00nzQlCduz7fFb3jJJBBcPFsBM3sw/wzzgk+RQe/0MK5r5cQdY+QtyjgkgD/gBNNVp
	 nvVFenjA4HcvkqA6f7z7sk2uDEw1mbQ7WQx4S+PvOqPLcJ2fxoN/r53He5stSBkU7PnxC
	 hcpXhpi7VITcr+kifxRnolQ8CgsRMp3XZ6cMgcM8QbVjOLoAXg7iRFWHuzZowFgd3C0r0
	 dlubMJ43Egq84mTqq8i+7s5R6V0aabIkynUI2lpm6sb++L0CZlDQ8xAiKlrHnflVjRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kAE+bXxr;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A2F606A337;
	Fri, 18 Dec 2026 17:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A2F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kAE+bXxr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 549C3C072BE;
	Fri, 18 Dec 2026 17:09:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3F4A26044E;
	Fri, 18 Dec 2026 17:09:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE8AF103C1B77;
	Fri, 18 Dec 2026 18:09:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797613750; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=K+GAvV8g+g3Rq+zxThkC++cUaWO9cNYnV4WOnbfWMPk=;
	b=kAE+bXxrfPpG/+KWohTSqborfrhcdRh4i0gO5zGNr+jZfH8ZT9egw340i0Qrs+ATGAWUQp
	y4XZyVuya6ooF6eyMf9j+quHZ4WfM5g5Z83Ne54rxA47R94I/qSRb9lJRHIuP7rfBONZ35
	xufkjYafv4gBDP1T9T4hN44UgRu6odjrCbE0nTS/iS1+A56r3nQrMg42C377KRTsleVkzE
	/5xMhpP2A1HFtlX+JWSjEZ0cgYa0u/WbfRl3IU0VQIV4LBVcX3N7LEtLEZ6Qlui1HTmYYI
	jz4enJs+rxV/rSqN2BSkamfCWPS31oxjmBIoGIq/Z9IkW0bILHSHPCfXmirc3w==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v12 1/2] dt-bindings: mailbox: add Marvell MHU
Date: Fri, 18 Dec 2026 18:08:56 +0100
Message-ID: <20261218170857.156953-1-paul.cercueil@bootlin.com>
X-Mailer: git-send-email 2.47.3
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
X-Last-TLS-Session-Version: TLSv1.3

From: George Cherian <gcherian@marvell.com>

Marvell Message Handling Unit is a mailbox controller present in
Marvell OcteonTx and OcteonTX2 SoC family.

Signed-off-by: George Cherian <gcherian@marvell.com>
Co-developed-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Sujeet Baranwal <sbaranwal@marvell.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---

v11-v12: No change

v10: Add Krzysztof's R-b

v9:
- Put 'device_type' before reg/ranges

v8:
- Rework IP description message
- Only use "pci177d,a067" compatible string. The other ones did not add
  any value.
- Moved the DT example's reg/ranges property before #address-cells and
  #size-cells.

v7:
- Drop part of the description which was too implementation-specific
- Reference /schemas/pci/pci-device.yaml and set unevaluatedProperties: false
- Rename top-level node in example to pcie@0 and add device_type = "pci"
- Use "pci177d,a067" as the base compatible string

v6: Make OcteonTX2/CN10K fall back to OcteonTX

v5: Add a marvell,mhu base string, since the MHU units in the
    OcteonTX/TX2/CN10K are basically the same thing, or maybe even the
    exact same thing.

v3-v4: No change

v2:
 - Fix binding path in MAINTAINERS file
 - Move MAINTAINERS entry so that it's in alphabetical order
 - Fix formatting of DT example
---
 .../bindings/mailbox/marvell,mhu.yaml         | 61 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 67 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
new file mode 100644
index 000000000000..fa77ef639615
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
@@ -0,0 +1,61 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/marvell,mhu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Marvell Message Handling Unit
+
+maintainers:
+  - Sujeet Baranwal <sbaranwal@marvell.com>
+  - George Cherian <gcherian@marvell.com>
+
+description:
+  The Control-Processors Cluster (CPC) provides Arm-platform specification
+  entities for managing the system. One of the CPC processors is the System
+  Control Processor (SCP). The SCP is responsible, among others, for booting
+  the chip, clock and power initialization, controlling power consumption
+  through DVFS, monitoring temperature sensors and controlling AVS. The SCP,
+  as each XCP, contains mailboxes for software-to-software communications.
+  Mailbox writes cause an interrupt to the local XCP core or to the AP.
+  The AP-SCP Message Handling Unit (MHU) provides the mailbox communication
+  mechanism to the system, and is generally used to provide an implementation
+  of SCMI.
+
+properties:
+  compatible:
+    const: pci177d,a067
+
+  reg:
+    maxItems: 1
+
+  "#mbox-cells":
+    description: Index of the channel
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#mbox-cells"
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pcie@0 {
+        device_type = "pci";
+        reg = <0x0 0x0>;
+        ranges = <0x03000000 0x0 0x0 0x0 0x0 0x100000>;
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        mailbox@1c,0 {
+            compatible = "pci177d,a067";
+            reg = <0xe000 0x0 0x0 0 0>;
+            #mbox-cells = <1>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index aaa778b95277..0d575f85283b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16187,6 +16187,12 @@ L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 S:	Maintained
 F:	arch/arm64/boot/dts/marvell/armada-8040-mcbin.dts
 
+MARVELL MHU MAILBOX DRIVER
+M:	Sujeet Baranwal <sbaranwal@marvell.com>
+M:	George Cherian <gcherian@marvell.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
+
 MARVELL MV643XX ETHERNET DRIVER
 M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
 L:	netdev@vger.kernel.org
-- 
2.47.3

