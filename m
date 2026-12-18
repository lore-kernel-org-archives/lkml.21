Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624499;
	b=Rsq1BdFjy4kdxknn9DPt2HadE+1OV8+cc0L7y4n0kUctzak0ghM6ik+oZU48lypUMqB0
	 eMdQqv3iPE1VBQEa3QxGO9fTiG9Eol3kx5AFYWz9KKkH5wZLTw2Y7dxMmdxBnVUebt5Jo
	 n1h8yUHdqed5l3psnrkYKdJXIhDYNBGzU8rLVpRG+huUGjyIrRdPGdz3o4nDvVqZGrolD
	 wu/G/UPU+UAy8xEt/oeBPUzGEfsHfNZVhOVGNoiuFNJX1gtRSs3sKgrZs5TpPdt5x7QPb
	 J2vGYfdx05pMlKMkHeDNchc8OcwtP9lHct8x877yvS01lVyymbxDSxM5CGoiJNGmYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=K5NfGW9YC4RLywjqR0AdCrjKXIH3l083eMgDRcHXVh8=;
	b=T8BSFQgtg7JXpxagfbqipVA1SbYKbsVV2VN4+l81lBv5qQwnMxzcFw6YNj6mAGDIvpa+
	 h2/OPKoT6WFl7rGK6mzh1pjDB6TQiBD583awHKOr9jp1IIXWYNVcW1Yqde/2H02uxfCAi
	 90OBoEeMXHU+MAu34ZIEfNon1C8AQWPqVyZjT0CY8je4gke1dp//tWtfT4ROo6C1E2ku0
	 8FhPba2UxBADG0EecKBx5JxNjRbcXNkjSfQYXIaLpgHPtZ0CZMNn+OdIoqP8Y7WXdKGep
	 jAFCnZ82lgv9ZdIIV5XerJZ7EyEBm+EqDGHzipKUNiOBl67C1+5yKbk0YTzv1vayZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2EUcL5V;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79371606A6A9
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79371606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B2EUcL5V
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd999df950so17448185e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624497; x=1798229297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5NfGW9YC4RLywjqR0AdCrjKXIH3l083eMgDRcHXVh8=;
        b=B2EUcL5VHcsQ4tWrIMF+0CpO57qFj6coIEgmUAphet2apdWThgKdFN/rNl/bXZ3ti2
         7inCZfxynMZHT45OCiegYvEav8/+jA7m1sUSb/vuYexXQmNzDvkIaOXykcrmZqd1kp8G
         l45HJw1bfIz8NnNed4qBP7sAJMFl6P3YBiXfBSnvkdgPcVwOWr7gdz7lEA3vbUIvJgvi
         WxBdrjwLQvY71Q6s2EAt4gfrU07pMQnLCySLqqb+bP5x5Q6fhbrwK1SLsEhG0RSkqREX
         UE624N+XxWyX+SN7t3OOjFVkYebpZqBbyCgyKpxlnZHRnP3bOftlDZaip70MaGR1j0uh
         BvDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624497; x=1798229297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K5NfGW9YC4RLywjqR0AdCrjKXIH3l083eMgDRcHXVh8=;
        b=o0ViHF9E+762P+2+ESfWWBmDETxjdRi+d18DnU2BoikLsqV6F6yLAWzR/5FLEGHbX2
         hHdm17cQBxwgufOHwjXdVtLq7Q4w1ITN6DOCw4WWUS7o+FKS6GR1AZNhO8U5nRMFVRx5
         Wtx/Ejmw0j05A8KoaKzjyCXb9TWhjsw2/WM0GvkL5pVfzDpdNzKLztS3R8ISby35fPRj
         P5waiyFFg1qz+Z7ctF8fE14HU7f4yxpx9jMrLfCwVSUYRBCGbqIk6OQeH7/BvbB6uZun
         pnfnRr+XmvzzDkfO/0AMHE1j6DKPivLBTy1aO1w/oFRDTMuGAoBxYbTLg+0UCNE2Wez5
         dYzg==
X-Forwarded-Encrypted: i=1; AL+hErGTB1OcL0pJ9QigrDv8oXeRd2yR7SIUEq4INVXIMcILLc0lvgJsg7o2zxjsSYB0HHfAotdXU52uRqMA/fY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvwUeYYIVjZXO/2iTwb+9JWdTmhSfjRSwPoNTW91ad6boexxYq
	NdTatLjWtOF1AJL34KIKvonc6Jx+hnrERr4fAeKXsmAx7MZzx5fTvLRT
X-Gm-Gg: AZFdTZedkBSMRcpXpxuYIhFBrUlY8J8dI6Tn8tVpU1U3DYtoZP/FPdW9MQsYk5+R7TT
	JEeuaTwWWCnfw1r4p3eSVhm3LCzhQzZG9ysnEcddsMW4k6nikJxGHn9MDdwqJ95BK+WWq3UYFck
	crjScyX0kEhsQaRySoY1S5YIxzcLn30KGDUQM9chW8o+PHI60nJv0/sN59dGAO3K5rOPqOPYOaz
	IoZ5Exy076YIyu+qmLDJr2DFS5qUtMBu94aNPlYxuCUiHgwndIFuOWhKVSFB+f+iW8Vt49sbAdQ
	ABkkUbNpxjhvjsjJYv8JWQsEuzFzd2iyHH9rbPyjrqoBGMF9kgwNWUIyCrkVwL1iqLqzkkuTsh/
	tuzNLQVFiVthFom8SW7+UXrylD2tlnbuz/jCrK6HLc4lossHLB9Xpp5TFUY/vyLF1Amljo4cqXu
	YAZvC06pFXsFik1myAjHrKwkzS3EtvaMmmJsnAr5K8v/2udSsWyfKXjYquB9gCOQLZ+zQEgAb7C
	j4bOnAOojG+fnKbfcNmuvfRpURr4wbVDNqy63Yp2IeU/TGqwUK38YShLwP3ZkJc1fxaXLwVDT7R
	ZipVJLzQz8f77QWquihALORSXoU4RvlQs1Xx221egfIlKCmsuDSqFIBO7gQo8MUYgQu4ejv2faW
	FCc13vA54A9Y=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr111192555e9.18.1797624496779;
        Fri, 18 Dec 2026 12:08:16 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm21946571f8f.8.2026.12.18.12.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:08:16 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 20:08:13 +0000
Subject: [PATCH v2 4/9] dt-bindings: clock: renesas,cpg-mssr: Document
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
Message-Id: <20261218-t2n_bringup-v2-4-ffed55f99d27@bp.renesas.com>
References: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
In-Reply-To: <20261218-t2n_bringup-v2-0-ffed55f99d27@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797624491; l=4116;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=50OCmZUST4Fn3SBNVMtTpZ3PitJDOwOAHgdDRNbsLIs=;
 b=18MEEGunp9KJ0UxCyJVv4GYu4apTO5cHU+mcF6Pp4mtCf+qD5svw7b447GrjyEzeXwMHhSHKW
 BEaQ3dfZInUC+jVmgH/hQUI4yme9bh0v2vP7EvYpiIAczd5T67Lil3Q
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
v2
- Updated commit description
- Added missing tck
- Fixed the header with *_CPG_MSSR_H__
- Replaced the macro R9A07G076_CLK_CR52_CPU{0,1}->R9A07G076_CLK_CR52C{0,1}
- Collected tag
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 36 ++++++++++++++++++++--
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 +++++++++++++++
 2 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..7693bceadf3d 100644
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
@@ -119,10 +138,21 @@ allOf:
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

