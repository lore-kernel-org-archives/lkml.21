Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901868;
	b=Uzr3KvKOdOMJkvvgF59Lb2LgVx/x7VUdMjc7FiiD9BayuHu/Yun1GDKlQRh5QrNMTiT/
	 vT/32rnMhnLhpu+ycD4grukU29rslIOg6ueLKfdj/XwOmsdNXYME/prC8gfiWdJ86cTrD
	 tKq+TQ4AJyFI56jxTNj8XBQUvLGQy2Sn02DqhavcqYAY/JsvMmkgG5BXReXNQwh+qU3J1
	 kk099Evdck06cxOrqLKu6j7Wx8jGkQgzKStj+6mj3fgUOm7t32qFL5P1CHpE5uQP3RQI+
	 HC3HgaNIW8NMC9qAP/W1ORS+CWCy8j0oCoVhLnfHYArZWPU5JLM6J3OKUHCOEW+9GiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901868;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=zzwlalMWUNlMg3S6+UDIZvJtSnu5kPPwy2ljEiV324o=;
	b=MJ2y1XuN0Hr1XEiOOOFgUUERVRG80nBnSrjWoWlUL56Jw093ZnwrpWhBozenTrzNlUSr
	 rT4leudKHyzRkf8g02a7elnU295oVUZnoh8fXbNNbWpjswW4+tXIRXDQHL5z/w3nJ3iPg
	 uyfIX0izsybuURH2wCrNEq59+gpTvcgRhdWGgeVVhArKP0Hdc9k6uRrCBXvt9rVG8KKEi
	 lqrk46z+8hqiSTvAo7EnJVvuK+jACwYLCo07sYXActHCk2xTnNKdT1jo+dyHjtllrBMVL
	 4n4zWSlxuncDctNVQK5zBBPDNP6j/hBsb5bJ0dRN+XGCWCotILJ0IvUsqfPS/z6SHiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X8ujQ4Bp;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140B1606A325;
	Thu, 10 Dec 2026 11:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140B1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=X8ujQ4Bp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 855D91A1A1A;
	Thu, 10 Dec 2026 11:24:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 50AF0604ED;
	Thu, 10 Dec 2026 11:24:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E53411ED09B9;
	Thu, 10 Dec 2026 12:24:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796901864; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=zzwlalMWUNlMg3S6+UDIZvJtSnu5kPPwy2ljEiV324o=;
	b=X8ujQ4BpidWWF0KnUSgBUTZMGUeijBxmYnP1ip5z/GUUE6V/sB4EUDNcXQyLDvL4qpcLmp
	ce6RabWExj76bpR50Vp7Y8ULgRzkYw//G67bnYvfjSQoiJ7BcscqjlfTh5gx7xVarKgKVv
	X2zev6lI/3joMPwnPsq/YsgrI1CH9ga/4sAKMP0iUMPsrhQZZmgHFEDHorcG65KI8UkS23
	laUNMaOI1gQwf2pyHiL6E6Zq43e8ICkn3t0ReWgsNMsR29u2ttlzTIA9mXLr7JdRHTKaPU
	0VNgFfbQjmhVAuWApLm8XocKecW7nQf0jCivLSX6Ztcm0MWHaPZI9mLWGmenAg==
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
	Paul Cercueil <paul.cercueil@bootlin.com>
Subject: [PATCH v7 1/2] dt-bindings: mailbox: add Marvell MHU
Date: Thu, 10 Dec 2026 12:24:11 +0100
Message-ID: <20261210112412.65012-1-paul.cercueil@bootlin.com>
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
 .../bindings/mailbox/marvell,mhu.yaml         | 67 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 73 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
new file mode 100644
index 000000000000..fdd1ca18f95b
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
@@ -0,0 +1,67 @@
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
+  This driver exposes AP-SCP Message Handling Unit to the system, providing
+  the mailbox communication mechanism to the system, with the intention
+  of plugging into the SCMI framework. It is designed to work with Marvell
+  OcteonTX and OcteonTX2-based platforms.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - marvell,octeontx-mhu
+          - marvell,octeontx2-mhu
+          - marvell,cn10-mhu
+      - const: pci177d,a067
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
+        #address-cells = <3>;
+        #size-cells = <2>;
+        reg = <0x0 0x0>;
+        ranges = <0x03000000 0x0 0x0 0x0 0x0 0x100000>;
+
+        mailbox@1c,0 {
+            compatible = "marvell,cn10-mhu", "pci177d,a067";
+            reg = <0xe000 0x0 0x0 0 0>;
+            #mbox-cells = <1>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 65e8a4b5c90b..8f6f98acc8fc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15825,6 +15825,12 @@ L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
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

