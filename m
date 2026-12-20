Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790006;
	b=X3cvRaj9SsZMtoZBmKVGapE60zJUIMXIdWCDNz5dYAHFvENb6ggEpsSVvBJC6dHYc4Uc
	 CdU64MqIAW+MmPFTJUZx/mNU7w+UJQM/HsKlsWaiIhUJ8E1C65773K2JOzBxie7tH3V4H
	 WZDc6k6MK+BdyZlor1AC4fz2xftHK1ijqBYKMV6Qb25SlH5k8AXZMiSXrY5Azt2rGnOgQ
	 LkMZt4jtEemy0YZhbYW0Uc++M39e0G46uXCPLZDpqOAt+zPGwmrzFV/JhirQUYPRe0MMj
	 FgG9PAfkXvPOqH2nTTCPHZPAfEMET4z5r964BZbiLNmpIPD0M9sGYTDuYEcPfytf1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
	b=s9bGwizn1zLNct1yhsfBm1tgDDCvwTro8W/smJrph0eLXr9S0Ad/352Rlk9GSfhDZwxm
	 eDrY+Y8ZABRN1Rj4tT7IhVciAykIz7LN6xsgaI5ttlrhglUq5owJDbPpSSfQV4C5iG95j
	 Ui3yuhSE1tnJSXbuF1/hXvbgNFht9Yjt5aGd4HeOtBT/X2AvptGPqu2viGLIbW9pMxCsa
	 2BzZaPNkwr9Tur58wk1aqxxYKELoq6zODQiN2KMkVJvkiXsjd1/1+LaMqLk/PfWEpiBUw
	 hjpq6EI+b0iGwFXSLI2I6mN7Yp6qZRJATZv4wX7pXOw++QKpRRFKIhHqqtISkeOiOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0XQ6ANz;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01A0606A695
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D01A0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0XQ6ANz
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd81927addso27580205e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790004; x=1798394804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
        b=N0XQ6ANz5E3pXbLEab1AMNt9izWutn+k+gJaFlQ1VtDfuvvNhcpSCtYaauDbVrFIoG
         cUsg1N8hnpAnfZhfy88FzabJttTH9GixvECgeEMwsSAkSg74sXH+oN+99P7WQ6ILc/9L
         dvAj07z0jwXzKtcI1dTcG4WDGSRepfTLTFjWlsLAG/rmUarpG5vEIZQ3p4IAD3ixM0T3
         gUYE6ADpwNvSVBXCjooXypUtCa1Zy5mB+8JDOjagfXehCcvz4SDdHXgrRfhQwNNUKvY8
         rxnLB0k/6qfBke5X7x2I2weO4pZ+QC7/g0cNfGOMWmOhGNpGh30KaNqPWzQhowV6Wqow
         6Nyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790004; x=1798394804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cCZ5ch8AZXoYXs0kzMN7FK+tOdGcv8fiVkaQElOhSg=;
        b=QtLlI3wZgB98he4JG5pxxEEtDT3lLr9IX/ZLqXH/Q1ODDIQutvepCnsDeEOTBt0r+R
         J6O/ohWtJVk0cVdwcZLG1UJnTnkM2nBbPZByc6/TvlmWvRreec3b9gA2cfIk0KthatdQ
         3QKxur9tfIWJqcVpHgj90ZRu0fjhSHft3K8gGTBVpxh+WZMxZKOM7I8kh+r3WHM2aRWL
         Wgz8v3zyz944pV1b/A7NFvvkt2608PwQmokI6EJYY1CiWroxA1KfrLNV8Uf6TG0JaCqR
         gTLTkO4TY9e/2kA6cDCghAwQdMgOqlTARCn4nfI3klqoXamhkLKNQs11ElamrdVxrzeR
         KPPA==
X-Forwarded-Encrypted: i=1; AL+hErFpi9hlo3KTBJ/rALPI26S+YsqC+xOwHNg/aNZMF0k0YAuFYEot7KYeouB8UF0KMbYZaOvhcRikHIDp+9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOBl1LVNFnH9wq1+SPzOGWWCkVFA/OFeTHRufDICx+M76OxzMB
	EgxWc/xBPaNYp17Gq6X+7nRz7kdCEmtjUkXXfR7Dee64gg0PCw2Wy6ZW
X-Gm-Gg: AZFdTZcHEiJCSAqydub0aVoj7WBsjWtymuMZ+2GPnisPZqTARTP25cbXsZ+TGNIRjBv
	pMuZxpbwI5bwwMNqtnzPDIz3ICV5tHY7aDZYGW3lgdbavfTAhINRv9yh/UcvZDjnL30nuL+5xfU
	+0zhzU4ZKZ/Eu2UyphULFkYNrV1YY7qA0Bj/xxuftvyDIh9VuQIM5mrTzEJEDt9MhdIXR0UUjIb
	eDC7nWzVDzE3HMu6g4q8/1c1Nf3HpAtqpIdddOQohv6rTxQuQmi5N39R9ARlf9q1eVcYdQ4xC+v
	/7nRfBHRzqF2qFbF4241Vi6C3mx66uwDu2kyHx4FYLaWaMCVEt9lv5xx6PQ/ha6cTXsPMlV1gqo
	w+RkWN+msexu6aiz3Huuc1Sr/hkK64Id6coyXp/PpD9kUejXUaWe01xlEy3eTSgVjjM2cCrHD4k
	fFxzQgIQO9xZvlZMGKChPcOEI4d0sTBHK5hsB1tpupvazIuQCj3jQpnqOvGMiqtbXwQMAk9ZqVB
	vTe3Jz5uivT2p8RMQjumfy1LiXgSTgjtPsqWywWrGdK6e37XJ0hHS2k2c6F1pIw7LJz1NetbHLF
	j41qFV/lMNDDMr1jo0vj5eBSDS+bDB4lNxhtHWOkcNU0K2W/70BU8uF9RG/j7ht8tAbKbbjoidf
	3nFqiQ9DebE4=
X-Received: by 2002:a05:600c:a0b:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdb254b21emr83391205e9.6.1797790004181;
        Sun, 20 Dec 2026 10:06:44 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:38 +0000
Subject: [PATCH v3 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
 RZ/T2N support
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
Message-Id: <20261220-t2n_bringup-v3-4-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=4529;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=wra4Q3ciFpFjZlFbJwj5/SDF0n+owvfvBmw5W+wpqA0=;
 b=fQFhAVZtinE+qqiYTLdNEFBX6dOPJwIbvUBISUh4o/1VjSB7ZpAHDZopBw8qOD3Zqr+zIBWYw
 S75mApdYgpzBJhE5J3/zR9E6m5Ri4fzJlaghPKcs6MIgTbXIpVIx3sz
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Unlike the RZ/T2H and RZ/N2H, which take a single external clock input
(extal), the RZ/T2N has three clock inputs: extal, sciextclk and tck.
Add a dedicated compatible and constrain clocks/clock-names to these
three inputs for the RZ/T2N, and limit the RZ/T2H and RZ/N2H to a single
clock. The remaining SoCs keep their existing constraints.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- Restore the previous constraints for the remaining SoCs by limiting
  clocks and clock-names to two items, and clock-names to extal, extalr
  and usb_extal.
v2
- Updated commit description
- Added missing tck
- Fixed the header with *_CPG_MSSR_H__
- Replaced the macro R9A07G076_CLK_CR52_CPU{0,1}->R9A07G076_CLK_CR52C{0,1}
- Collected tag
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 45 ++++++++++++++++++++--
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 ++++++++++++
 2 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..26233ec26b06 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -65,16 +66,18 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   clock-names:
     minItems: 1
-    maxItems: 2
+    maxItems: 3
     items:
       enum:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
+        - tck       # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +111,22 @@ required:
   - '#power-domain-cells'
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a07g076-cpg-mssr
+    then:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          minItems: 3
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
+            - const: tck
   - if:
       properties:
         compatible:
@@ -119,13 +138,33 @@ allOf:
       properties:
         reg:
           minItems: 2
+        clocks:
+          maxItems: 1
         clock-names:
           items:
             - const: extal
-    else:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              enum:
+                - renesas,r9a07g076-cpg-mssr
+                - renesas,r9a09g077-cpg-mssr
+                - renesas,r9a09g087-cpg-mssr
+    then:
       properties:
         reg:
           maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+          items:
+            enum:
+              - extal
+              - extalr
+              - usb_extal
   - if:
       not:
         properties:
diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
new file mode 100644
index 000000000000..047a40641a76
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52C0		3
+#define R9A07G076_CLK_CR52C1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_MSSR_H__ */

-- 
2.43.0

