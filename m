Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668323;
	b=h5ceKc5AFsnoBMGKzWk1lcF94ck9x9teK19axY+PBC4fNsK7nrK2FW2DM+z3l4JsNEVe
	 cNSUClsqFh0XGmWMCdUhDWpLCL3Nkpx6sxt4HFVSwPShllVqmeF+a8seW9VFnhYHlG0uy
	 DmyFPlBO7WLNrawtz5Hf6HRAWYmdYg3qzGXcGdDds+dO6hG7wpzAKxAqouXafrs8PtAUq
	 QrFKEyuqMCv3g9wQbhWglOVZmyFc1JFuSIhSItHYejkounnPAPUM4PcUE4MtFAzcAY5ee
	 WCw4tCpgGW6RKoHoFEEZh/bX8iZSfSjYKlOlKbNL5PpXVy27rbzm/c0ce7xRBZPYBaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
	b=Q8TcLTrgu9hAnTIIfTjLGs6vWiifEj/eH5v923gwoqgnyEOZ2Sisa4ZjcfTe5PmsJN/f
	 y5FUh1GpqHqu8W3pkmhmg/AtFp/3dgoP6/xdkE/bHF5KjJDzAmK+C0vT70SxAoELZjIv5
	 kjH8LUJgaRvKsw0pb/03Qt4fujEbiu136m4C6hStCJsTIj9HOneYNSuffhMzwjy283cJF
	 SJVssojRoUyUavL2RaSYRSFMIF+Ea/5yVlY9SQ0db0WgcPXHZY8Tut/yPjUicexk+kMIB
	 Fng0ccedwnS9JgYEznKn+LpiGkvBMP3O2sN/+bl7lN8GljfBDlKQ0yp73SPlYbNNE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrRr6X0X;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51482606A6B3
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51482606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrRr6X0X
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3100343f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668321; x=1797273121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
        b=VrRr6X0X/x7Esi/QRGEoxiBLVIteG7OUhBR9EMosxb0V43BVbLiyvzHeS+hTTjVv3J
         GkggirkLr2Ez2f89n3IuEYUWawClE6ZCrCU7QhK5OKEEB3G4yCtB7zc8zHrdWDvuHyQN
         5XfBR2MbnoqPBIdZK2VrGXNXX05ukl774dL4j28lXl1loL3lbCKMXRnlbR6gLdHHNRFf
         VwTkYOYpuKbdUHS+gGnwS29psb2uIDUIVPh69shUWER6ei7KC6LtQPTc6HJCTZHdNKGU
         SE1wAHmD9jnc/qLpDG8cNg8ZEFW8vaXYm9mOy8HfWEYZrkapydlcMQF4MzcQpfbzjZt3
         T79A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668321; x=1797273121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhlfBwvc4Egv2BGtn/0jmo5dcQL20Wsbloo17YTw7Kc=;
        b=OWD0lDTy/jfU327p/aWyuc79JH/7rC0JvHyEjxH80sF+edjZHTHUmC7XnG0+iKvLGi
         Xd+9zQTlsm3y60tNu793MtNRoJCV6C5Tw7PHdaGMtp1U8SjxJRFTb4HyWBhb3AVNb3ji
         46LmqsJQ5CQQ08o2nj7FJQLdqMnmigCMq0w5gisZWugqe8PxVaTbuYeDFO2JZeXe6xDR
         KAIrsfqshY9iR53bmeqoxZuh/+1e6AARYdbWyJo480SuFu62+mNpovqFZ/2ojuOLwEqC
         c6LbOvj6iZhrDe8qQHThC3SVmSwa8AhnWDZp9enI8JWCh77813TI+zdIxWpZS5EWcpMs
         io/g==
X-Forwarded-Encrypted: i=1; AL+hErE8c3GkGc1tsu6mU5NijJEkjleNDDrUAQJVo19/86HGwE0T0SQOd/jJP+YFjoXOSBM7c0qm6b0LJx6J2gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjAtuInJBe4+5b7IZtdhKKKw409ZP4whY4LaNd49j045k8M5Ar
	p6CiFeo0uLn2cDi6tpq1GKFbwDE8Qw9KKxT7Q9OeOplL9rXG8d4vdvV5Q0MMhg==
X-Gm-Gg: AZFdTZfYkc5vP/eWjkWr80op7hdAsx3JRFk3YoRlz+t+GdrUBgxKMkMRhl5ExKpABLW
	v8XGOjZlGayhYF6D/3d2uFQ0vRgdyzi+GtCGaf6z4BJaW1yyqKTZ9KVFHdmGEJ7DCQGqr/GNtRj
	IYLQVkeGtK54kIOimZlIOzq/wdeM/uBhwx63UQpOnTDi/SjCZksf8cb90KATcEKSTvlETzaiplo
	iV2j2WZ0NZZTATrencT0xurZrbu+FHpC4WNxnEM9n3xqlYm/SsLpBQYlhESa0Ph6orfNZfeV9Ro
	tfEi/Jbc2eThobbnP/r3391Tgu/QVpg1SCPZ6iHgobgEXm39DClYqYTP/f8h3S9Q9nJISQKN3C2
	Id7P4lmRAuinHPf7UlkYK+iDdMrDUV0W3AsoqemwEjPFjypNocAiN8bBL9oyg5fCuNZdijzbrxH
	DIgLh2n6tUQXNJc9xmpFAEs0jJx7+sD/8Nrl3cQH0RBuKO58mLr+knsKAqG7yMvtNFELk8vXTz1
	LKHK7Sv27eWk6PzlD3pvtirHQp6N6HHyGb1WBe7m3h+DW6KvGvyLBP/kujVFHGDa5AA8iT+23wx
	HjIEMUEJ5zehTI0cwEDFfEd/pi/S0EZedhfvVCjZKrys4JaP4X7/8FPnUb+AD5VJ
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr20412827f8f.44.1796668320599;
        Mon, 07 Dec 2026 10:32:00 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:32:00 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:58 +0000
Subject: [PATCH 3/8] dt-bindings: clock: renesas,cpg-mssr: Document RZ/T2N
 support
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
Message-Id: <20261207-t2n_bringup-v1-3-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=3283;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=Yg9fFwclZyxHo6LDje29mC4I0wH49wwPY9oeyyzu4cU=;
 b=syUPh9QF+xkBMJ2vXulYQ8Dt0cOYKd4rdAj1l5XBBgawoYMhFNMTxYw46b4rVPTdqE9pZS3w7
 Jbe37ncxgVLAYA0yeIB+npfyyaPy+9Se0+7KtqhSqcweFEEsc22XWsJ
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document RZ/T2N (a.k.a. r9a07g076) cpg-mssr (Clock Pulse Generator)
binding.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 .../bindings/clock/renesas,cpg-mssr.yaml           | 30 +++++++++++++++++++++-
 .../dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 24 +++++++++++++++++
 2 files changed, 53 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
index 655154534c0f..1db1d1c70229 100644
--- a/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
+++ b/Documentation/devicetree/bindings/clock/renesas,cpg-mssr.yaml
@@ -52,6 +52,7 @@ properties:
       - renesas,r8a779f0-cpg-mssr # R-Car S4-8
       - renesas,r8a779g0-cpg-mssr # R-Car V4H
       - renesas,r8a779h0-cpg-mssr # R-Car V4M
+      - renesas,r9a07g076-cpg-mssr # RZ/T2N
       - renesas,r9a09g077-cpg-mssr # RZ/T2H
       - renesas,r9a09g087-cpg-mssr # RZ/N2H
 
@@ -75,6 +76,7 @@ properties:
         - extal     # All
         - extalr    # Most R-Car Gen3 and RZ/G2
         - usb_extal # Most R-Car Gen2 and RZ/G1
+        - sciextclk # RZ/T2N
 
   '#clock-cells':
     description: |
@@ -108,6 +110,21 @@ required:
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
+          minItems: 2
+        clock-names:
+          items:
+            - const: extal
+            - const: sciextclk
   - if:
       properties:
         compatible:
@@ -119,10 +136,21 @@ allOf:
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
index 000000000000..d554106dec23
--- /dev/null
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#ifndef __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
+#define __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__
+
+#include <dt-bindings/clock/renesas-cpg-mssr.h>
+
+/* R9A07G076 CPG Core Clocks */
+#define R9A07G076_CLK_CA55C0		0
+#define R9A07G076_CLK_CA55C1		1
+#define R9A07G076_CLK_CA55S		2
+#define R9A07G076_CLK_CR52_CPU0		3
+#define R9A07G076_CLK_CR52_CPU1		4
+#define R9A07G076_CLK_CKIO		5
+#define R9A07G076_CLK_PCLKAH		6
+#define R9A07G076_CLK_PCLKAM		7
+#define R9A07G076_CLK_PCLKAL		8
+#define R9A07G076_CLK_PCLKH		9
+#define R9A07G076_CLK_PCLKM		10
+
+#endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

-- 
2.43.0

