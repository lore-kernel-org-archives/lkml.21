Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391731;
	b=LN7T9kpszgdi4x3ex428LFlIWeOMpp3LINHJKSDkfO9fmLrgRrBTTkl1+4cC1GOuiJ8V
	 447aiqHsXfp4X0ZlDSyB2pl2u+JRUDhonPlhdD3ZxB+GtIyqCbntg89T0J67sSrIUXXmh
	 iZaMimv1Sc3BQzeIlmiq58ODYGSJ0FfL107r0F6RIbkyJwVbU3mCD3FmGPx8K2BfRH0YE
	 NCofeC4Rd63gZeUA9polTXYIMoEVDEH85wUsc9vnPFGb0xwBJbQpWjWMGOyLsCoxyt5wZ
	 T8GKFENtYb8CVq9Kn6rpH8t0w6ha0YRMO74xHkXZEPoo7Tzj6pujilKw5/nBDiZPZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
	b=fydGabaGjLBPnxHxf2cxtF7aYXjWUk7onHpsOO6PQX2GDH2EFQs31uVF3zxn/aXaDpn6
	 1bOPFxY2vd6FF6bBwjspkXyQm+mwSulREO5lBYuF72r6Ms7GR7QXp/UnHSLV1Z+zQVbde
	 VO3JXw1Z6lAC1UfmRLQrdFAduo0lTds31nVeaGksAofZ/n59b2HJv/Zg7ZCdk8PGiMyI6
	 2rISvWPoPxILkRZx+rL8zDIbK0Fn5e7n2Xr3Jp4WIxnQrmiidlHpn9sRA/A+u5Y93h2Dw
	 CuiC9arGDrpN+f9JQFueqkHkQUhvqaI1oWk7HP2WOnEpHtoldvsrYdxwm31sBzUOlNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAtlgkvG;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54634606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54634606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAtlgkvG
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so767618a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391731; x=1797996531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=AAtlgkvGQiq3k6fLTdFDiIvZw5gaxp9OAjHtArSLKsat8/Y/TXi2s2/QEuidEVmCY9
         07GO90qwbuiOjc/rceKP2/yQquxf+n6bdCYTiSOZC6+HafY+3fnYNB4NkiJ+IM3qvImL
         5PW5VCISu0LRC49mqAu+Xlo7KiMMohhZAmbacjChzleZ6JFqxHNzaTitYTvBdzBrRMol
         m02mjt6fnwIln21SZYOSF7r7tYyb8Z7txbfevuhB+LyYptw7nMFw2mtYHYVdV4CUYkCk
         H3W8L06W2pEKg6qkxTvIELs7J1jy/CX2Db9fz35/ERI437QBvwhU8iX10SyFiYWJdDVX
         OMaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391731; x=1797996531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=GQaLFagHGZ8UctYmrhRo8QPOxq3bGALqMYfjBu21Lu9Yf2ZA2zdZlt8CINczqgJuJb
         tByONKdm6GLsSWHAJ6n7KNvAUztIA/uuFhuffHLjDITzDTWCxVhcCCdpSH4UXGGESG9+
         x8DWTpQEmuMikyrelQ6zhajAshzgrVs0FRTTTRgpBO9a/qDuzk5UTRO6ggirjrJg9LTg
         zz/NY/z2puKRn7l0bYFlg4oILL0IP065nZXYWp8+bQhymdVaWSAvoOYVMokGDlIuyCz7
         zcNE8QH73DR6XHjXHEVHf9fjfR46uGlUy718ljNS8lTwVqb+E3SYXbwcodDSaN7/+0Am
         7+Nw==
X-Forwarded-Encrypted: i=1; AL+hErF4DG74HXeyZTxsHlvfpLxB+9rPiDTsGPE/r7VOAD0rw2uIp5vM2Gacb2KLebxu8Mt5DhkhE7Csrolkck8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsVqZEnizRaCc1egABUfPv+re9MKgZzTR/PflxDBgYN2lSjhI0
	EkLlN6BPjwpLYvf7RdYFaRr56ncwq6aKAOoTJIEBGIGBE88ZhsZm8JJL
X-Gm-Gg: AZFdTZfq2mxY+goVFbbRunnW/5TdwCLD2GCYhfwWFh4KXrHpfej6LlykUcHiM+JU8eI
	p/VeVqJcvwTX73XejpXHlBAYH8vzFp3wabh7NXsqRREOrtRX1WuUDou5hQexZVhrZjs47lvczdw
	vgK86AvFV8XWDoeDWpC5aYrmxnfAxruBCJVlyA4Odz48hehFCAa1GHKxwKtyIOoyWXi4riUoDNY
	rt5yaWkVlJTKaUdbyq5EeG8e9Gu7U0oMGCm6usGHyDhDyJFeNS/cwfm3VF7MWbgeofHX3Mvhtgc
	seRboUoTFQg9i3kc4yVCFs87jEatYOh6+awwB41f1i8gk5JbuJzieeLHZd9qF0wHk4y1vH6sAig
	IAXEmUb7M+d+7QCouVPtYwyqQOi/j+zI/I2MCR1DDARqAmjprDZQMolYhOj8bJkWdeq2Pr3WYrW
	rNGWtp4a45FlX2JPAKn3I++/6s0YdJSRNN2XMK4wPZremGT8cxUg9IJvHPwgk6SXRh2Rcuz/2Is
	3KjOBfxpRQn+tKOzBX4GEAtSq6w+XwWe8T1cO1uof4YINVkufPtG+jghUd0YRZZn70xHQwd1uoF
	GoO32O2K899v80k5krIrFj0jPW4MSBm6F2UnjW2OoNZiNMjP4VH/JjpwIdmbY/avwfHV
X-Received: by 2002:a17:90b:268c:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b94c9eaa8dmr551501a91.61.1797391730376;
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Date: Wed, 16 Dec 2026 08:58:17 +0530
Message-ID: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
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

AST2600 provides fifteen bidirectional software interrupts between its
Cortex-A7 and Cortex-M3. The A7 receives each channel on a separate
interrupt. Use a channel index to describe both directions of a doorbell
to the mailbox framework.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../mailbox/aspeed,ast2600-swvic.yaml         | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
new file mode 100644
index 000000000000..db815696c0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/aspeed,ast2600-swvic.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 software interrupt mailbox
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The software interrupt controller provides 15 bidirectional doorbells
+  between the Cortex-A7 and Cortex-M3. Each Cortex-A7 receive channel has
+  its own interrupt, listed in channel order from 0 to 14.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-swvic
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 15
+    maxItems: 15
+
+  "#mbox-cells":
+    const: 1
+    description: Zero-based bidirectional channel number, from 0 to 14.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - "#mbox-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3

