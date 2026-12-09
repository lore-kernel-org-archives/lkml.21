Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830296;
	b=r5hHxLgsKV9F+xJ6SvhQ0sCVNCPNQhCuTMhmWj60vFpkYDphD+YNXI5+wUEoaGpbIrpd
	 qeFEDW6if5BgXJozNdRLvDtJ0BuHS5QpfvBxBlfeKYJUQcdJqyu4s/7zyhFqcMNM4Vxop
	 z3k/L1Or0Tk+dttQBerlhLWLwOTARbe6eRc2/t3HEMPjvrhO3r0vF4p4I5TBYw9YkVxnI
	 OBJXRO5SVqvnqmFK/PbYJSy1pjQ4xtID590YNwLQ0Lo/zSYknYFfpHnV38IAjTE4iPPdR
	 1Sl8YYccbmbZuaLZS8mHQSoF0FAOQY4d7zvKd0hqjV4qZeCPLaVP2UU3RgjVukVZFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830296;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=SgAHftlUnFGIqgPiosjAHdKsdpW1nPcCEZnA00cyxDI=;
	b=OUbiJzVKdt9Dpn8WoOK6+9OGwcR2Vf6kbVp1jFWgdFhxmtjabL5QkwOmG+44Mw2oK7MV
	 1XFO6DIJ7EqFcdH7iY8xKOnGN6E4uhLhyDD6QJy8KfBZUZBpozAyxthpOWC9RAKMm0D7F
	 Y0pjjRKfuvl4QcujGxlWjR6nOPi+cJdxkMI1+eqc6NWegQSg6oKuQaDbA3NZC3GGQHSup
	 TcycWNearkfWn/+qEf9O410BD44QOycot2lzjlB5QfCFYLb69ZjMN5ym6S5Vb7yTG88G8
	 A2Mc1Ma4jJYVMu39nr/V3XNSIdiC15jVD3e4Bx9kJWViQ6vNVy9RvINCsmapu18BLCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="m+r/A/FZ";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEFC60A2614
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEFC60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m+r/A/FZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 11EFA1A19F2
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:31:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D2593601DE;
	Wed,  9 Dec 2026 15:31:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A88F011ED1BB5;
	Wed, 09 Dec 2026 16:31:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796830294; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SgAHftlUnFGIqgPiosjAHdKsdpW1nPcCEZnA00cyxDI=;
	b=m+r/A/FZ6YasPNrVfBY3X9RMCbEDO77vGwjqvUIhHjsnoTWc/LqhTbgAO8blblCE7lK8xl
	9kiJKBP5jjglSzQZ1tKQn7eiemwSVV3rg0hCX3KISfVnaMzJVggpCXCMvMpqeqcHk/ix+J
	59T97eFLU23Gwrz0f1uvz4hFCa5Mq1PFzMF1pYGHPFVdQMPO6bJr0kT8s8YLe2Y1s+dcvY
	///ozYdU6gEPQnmlU8SoWayaa24mINqgPX0odwPR4nfDml4DXs8vOGIRy5ntNCG6sDiwsu
	Kh13hcCmZ82DyX0XtgDhecmvfp0eQJ41INf3kycB1aL5qaa1xldLKQNYPayjzg==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 09 Dec 2026 16:28:50 +0100
Subject: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
In-Reply-To: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
To: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Document the reset block found in the Metanoia MT2824 SoC.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
new file mode 100644
index 000000000000..a1cbc0829927
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Metanoia Reset Controller
+
+maintainers:
+  - Jun Chang <jun.chang@metanoia-comm.com>
+
+description: |
+  The Metanoia MT2824 reset controller provides two reset functions:
+  a system reset request, used to reboot the SoC, and the individual
+  reset lines of the on-chip controllers.
+
+properties:
+  compatible:
+    const: metanoia,mt2824-reset
+
+  reg:
+    maxItems: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@10000000 {
+        compatible = "metanoia,mt2824-reset";
+        reg = <0x10000000 0x20>;
+        #reset-cells = <1>;
+    };

-- 
2.56.1

