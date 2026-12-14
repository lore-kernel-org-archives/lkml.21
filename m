Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248644;
	b=gLxrQvIT+9pstdX70oaPXC868mHAmqDnVDnwnoCJ0vQWSABEIgl7RFLtas+wvodRlycE
	 6OnBgRwTaZIOseD8In7Vo85fjzE3qh+gYPvvVJvmKuvtMSGHkovTFao2nTr8Sg93K29sL
	 v2eacQJ8TXhd+4zuUmtTAfYY5unnZgGeYb09ql9fH+vBBD0o1xKmliStq3luJMqDr0g5S
	 H7RCGc7y1NP/nkwIBTKtB4edsL+oj3nAMD4zrM86+p5ZelX7Hmv55jAjVBGWUSeLoGZ4u
	 JXM4tBJgSRKO+huLBK25RQBzmzDP7DAtnSmlp3yz7HBQOCT4IotblOHOtuwGdqfJwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248644;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=lSgRenJ6iqFhxRLb94DPYDeI7M6NcSsrOx2tmgBFqKE=;
	b=IeLEgP/Yu6NLkGquRjhlUO+o2SX/DNwTgyCozkE1ropRX7Acuk+K4HyFCaJh84LqBUT4
	 x/M19JOaaUHE2hjmI0Z3QIL8ZJMGpZ4aEAJJJRPAuduS+uqFjc2/a/8+raNJt1AHFqThR
	 3GpPh7npdVAbkkqEGIzU+yOOGTE33jkI269cu9rLLdgA9TqBSZHZ2kjdXfm1HGeriUY8O
	 NyuSIX6SGgXbswGunSDbHf6Jv+V0qQ/Q8GF9SBytkqXtbPzyTWPfEEe96wAVXTKH8hudE
	 sbBknU5U1qoDerDd5Q7BNz2DDD2V+7n8jGrGRL26SzI4XcIUp/itb0cKuGoZRKI+JGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mOVBr6An;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D0D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mOVBr6An
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 9B3771A19FE;
	Mon, 14 Dec 2026 11:44:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FF9D60223;
	Mon, 14 Dec 2026 11:44:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A4B011ED2D76;
	Mon, 14 Dec 2026 12:43:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797248637; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=lSgRenJ6iqFhxRLb94DPYDeI7M6NcSsrOx2tmgBFqKE=;
	b=mOVBr6An/RSwNNtPhGiXB8ADXiJ/GFbCbEpKtXUYL3OJXaez0VozMiJw2ieYOj5yLSeGMs
	dWMCQycXDy5RaE4ePD7gWHStGqq0olh7acmIml+2Bya3fxi7poKWsA8UCx90Q3in7H8hCp
	F9qI5rB5akRuQCmkG6YcWHY2K3ZnHppVnyn34ygusq59d/rKUiRNEMZVyO98l7n6+G6MtF
	oX3Frtl/QQjqKvOC1OBEHcTaLy9+wod42hVwbvwQiKOCgg0eP17R/nrubTLIkUn/C0OqK9
	SoIAPcsdMx4u2Qldinr+UE2Szm2XeoFbYpcTinXKj9WYsU6tFvdlo9ztUI85HQ==
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Sunil Kovvuri Goutham <sgoutham@marvell.com>,
	gregory.clement@bootlin.com,
	maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	George Cherian <gcherian@marvell.com>,
	Sujeet Baranwal <sbaranwal@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v9 1/2] dt-bindings: mailbox: add Marvell MHU
Date: Mon, 14 Dec 2026 12:43:38 +0100
Message-ID: <20261214114339.83862-1-paul.cercueil@bootlin.com>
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
---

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

