Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136324;
	b=Mh5eiV6TyAVpA15i1nXjrEvAhKx5+KGGrKzytRFEOBq0zD6G7LEYC9HJB4N7mUHTTW9/
	 IxKQAK3zvHEE59B8Cktda8kLWlQLhVGtVxseBOiYE+gxmWYGKmK29xMSSfUwb3HYzNLfe
	 5se5fn7R0aDA72fYfStrlDqv209m5dlVUQXPup6AdmakmeRTyaouPzLkVCK0ddL/Hv01p
	 OhroZK6fa30+rghhwnH08Q9QQwbMUOlv+/FNgjPaYhZyV3PM6TV/beNqqAAe9038eeYV/
	 WzKLrGl7OHhSiyGPlMBxBVrTlDHAF1XXXSfT12x1LBQPpkl5QTbTPAkrfAEOqXJsxUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136324;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=TPl/knaFi4644LB6Gjx30pLUxyJQv1gGfs1BVpPM2K8=;
	b=azVZzNYgW3WVF21/ok9zTpHyld1Oa0Pb6RCefbVq/Vwj3bFsPttaa7e8HpmKCJdSBjLO
	 9htUieMtXzdbHdGqs8jeV0iaHCIL8dnhYObH4BQ5tG+UqZ6axGhLoFkeXeMy3kxmHDlRM
	 QkOiV+6Tx5j3wqdrIWDqHsTnsIbITu4MO22EmrSmuKfUnUzNDMpr31IL0xBtKtSha5TJO
	 cky6sRr7iEtW8ReX1a5Js41MPujpf4OLiHnihlRJW9u3edXiJ9K/N3Fnja/rr+7x8a36m
	 9Cq9XSITxbxppXNIiv4IhsfE68CX6fR7kjb1DCZCS4lMYS2WDNNq1bPUfsDIVvPp4lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Zb0r6zue;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E21A606A691;
	Tue,  1 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E21A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Zb0r6zue
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::54])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8AEE22024B9;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TPl/knaFi4644LB6Gjx30pLUxyJQv1gGfs1BVpPM2K8=;
	b=Zb0r6zue2xWuWorb7xvyJCs96W9nKv3SG1gJVSaDRO4mkSLtQzQ4wrHzd+NkluMhZr4vHu
	nAtTpItVR21ckl0PBKWnsUiNn4cJaG8J6N7ZdfEbPJF/Keilt3rtdQf37mi6yFtzC2t7Gk
	QDbD9NlyP6nkPaJ4qFNjlMXM0cPDwg34S85oRwWiVNW5YYHoPdq28CxTZWP1ziQlcCnrGy
	wivsyhIIwz0/biIMRVGr4XBlCdmS+2NA+hKEfilZkRMFRfq8COAH2tBwTpzcweJ/XS2yv9
	cnt+n8x4xn0fOgCE0s+BRpqc8L7ATIKMEkEr2JVEdws6irv2rou3vBVGdRkUbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TPl/knaFi4644LB6Gjx30pLUxyJQv1gGfs1BVpPM2K8=;
	b=XhuJYSJ/SRjq8ssG6v7xpbzJnly6/QeP2lJEzFUSiwGNwan8dNbkVAtEDO9cOHV8GNz9ho
	/5rI98JeWTEjxaGqKHXFn+nufocEmODcpAhpIHyzPMnSDd35zIXkiYh6npXG5cZ1SkOICl
	++pE46k7BmqgkDwl8wYVGT6bvuVbpQKZRsx3qPVhVNhHZHCgCxzxzRob1o9c7UPdN9RDOl
	xCqBBbtP+0aeXvup0cEtSsaVvKSk0SU6zbhiOd38SEmPDh5WvBWu4FMKHR9eM+5PSwGJrX
	ogl91Vhm/ITVjgBcmKTr7A2g4xvKjpQzIxvZ8hsn7i2kUco0T3VZDKS4gaa6Zw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=RaSD2cKTUfO7nqb8DmjllH4MdAL0NaoOQDpRu5kPt2XX4vgUclYlxSLsPGNKjDD+byBgfV
	c5DXHGShog09j4frgJ6UbrEO8fYdqna9bPa9xnESXwyTR5ajKTiL5KO7OFUPv1vaY2LZJJ
	wN6k8mgpE75qq2+ObK6FbsK6FRj8M7KqPr+tVEJGvz7tcKVUTEevzTRJdwXZUZGWdjkPJ/
	HBH1rgdo2XueHDpWHbgGO6AhqnH2jKz/iVikfTDhdYPkytSK+Ql7Lzr68SKMx5m1Pq/DFw
	TDuCl6sQGMLIGrMaNkg0mwJuOBopf1PF+TweABfmyMhDHijwHQU2yk3Q6jZnJg==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 73B12740C96;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Date: Tue, 01 Dec 2026 15:45:18 +0100
Subject: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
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
Message-Id: <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
In-Reply-To: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 kernel@pengutronix.de, f.diener@pengutronix.de, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
configuration that the mask ROM evaluates to select the boot medium.
Software can rewrite it prior to a warm reset to boot from a
different medium next time, e.g. SD or USB DFU.

This readily matches syscon-reboot-mode, but lacks a binding for
its parent syscon.

Add a dedicated binding for the register with an optional reboot-mode
child. syscon.yaml isn't extended instead, because it allows neither
simple-mfd nor child nodes. The AM62L gets its own compatible, because
its ROM supports a different set of boot devices.

[1] https://www.ti.com/lit/pdf/spruiv7
[2] https://www.ti.com/lit/pdf/sprujb4

Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
---
 .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
new file mode 100644
index 000000000000..1a9b5d2fc68e
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
@@ -0,0 +1,54 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Texas Instruments AM62 DEVSTAT Syscon
+
+maintainers:
+  - Ahmad Fatoum <a.fatoum@pengutronix.de>
+
+description:
+  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
+  boot mode configuration that the mask ROM evaluates to select the boot
+  medium. Software can rewrite it prior to a warm reset to boot from a
+  different medium next time.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - ti,am62-devstat
+          - ti,am62l-devstat
+      - const: syscon
+      - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  reboot-mode:
+    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
+    description:
+      Reboot modes selecting the boot medium for the next warm boot
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    syscon@30 {
+        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
+        reg = <0x30 0x4>;
+
+        reboot-mode {
+            compatible = "syscon-reboot-mode";
+            offset = <0x0>;
+            mask = <0x3f8>;
+            mode-emmc = <0x48>;
+            mode-usbdfu = <0x250>;
+        };
+    };

-- 
2.47.3

