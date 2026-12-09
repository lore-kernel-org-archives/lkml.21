Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843927;
	b=VVK7MXsJii++sUzur9Th+Aib4VBpwCAHDTdAZG+FEXaKkW0uK4jcOVJyY/YJWDhChUo9
	 Qs4RqY/nm/p/RWPTgNDv/DIRI4bDbYWiujPKY6uJm/CJS1f2Ewua8G/yuvbukR8xZrtfW
	 GZqrOJSjeNAh4rkkXpwIWJvBqMmT01WHrpEOwKlZPe57qrXzInJ3BUQCfGz2QQ3wjOhmz
	 mnRo+F2CJrMiGVE4qr30qH0SKY9vT4oFs+qTwy1GmH7Wq4uHF6pkGmbrpM8fR4279PfrS
	 q+pkV/K01gtdJt6EQ694qi9PSXeSxR52vx6EKNKgA10gaU/gV3g9VfU1z2gqyfqmf7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
	b=yTKN3kg69esMdz4YAcwHc0/tCJyxoFYAyUqVIpcrYKT9y7iairCBizM0OzkSGtlIqbkC
	 X4Bn0M4eaXWpVKzZSZ6/TOUhJeyIGA3DX591EItsh3DCtGvU17fFVe9XCnFKtbqqoeS2j
	 9glDQTE2Z+GuaMKsEGEfstxxj5hiq+1MF91Vr8v+qOc4juvdbXeXOizvKp7Q44pmvK6et
	 WE74qhGsUpFQJuvymdEqUQwYaoAhlKM9HdXYX7K1PAfePxuRpGpGmYwd+gj4vAxZy7sTh
	 mFx+Vi2ga6gT2D7zRGCk6wl7H06wVM0/y20XJB1vt4LtvlD0hEjsjJRyIjfepvhgf7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV7qHca+;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9068606A68F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9068606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wV7qHca+
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so12315771fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843925; x=1797448725; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=wV7qHca+5HJsFFLkXqchU2gLk5Z0F2L2KFnzsfIuZV1mn1L7WGgMKTbJ1JPsf3x0Lo
         TG5muM5i8KiXonpKwYpi7J6ZipIlQK2Nn7vbzGldCcpaa07daU1dZq9Ul8BDI3i/29X+
         C9QnCHZd/15QjmIJFSYH6eUQkEftkWzX8RjBIyRHFKofDQ7weGPJ4IER5wDv7HFKYCyE
         QG4/anvwaLSv1Wo2hx9YL0V3ZL/QIQI5m2lAAiP69nb6T72208JPDGuicR7z94ATu6uD
         WLOv4TW9A9QCNN0JF/Ry2aBX4/4QjwjFJ+rzaKccs7VBoE0ja2fyP7Sf/U09qocVEq2L
         O+xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843925; x=1797448725;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=BN1rTYieFdLyalqiPtPrPdDdY+AvL3yBdRf0e3WF5GZ01ZjUhWk1DjkzFyhyVZhvME
         Ni6qlgLYAA+AF9SgbzI9htkxk/cSZ6yy6o46detA59UUnVsivC6jIqaXDRHiPk0oX0tM
         kjBHYBFpAmm+QI/k/3qbKUMV2ALs/5W7UUnIkV/8KVjKFoYT1aJfOl1d++wInZ3eZnJ5
         ja65f/0ib+79I6Kgi4VL/tNjiEZ6dkDSDX1811pxHy9swanT9amZxspd87FAM9n2hHEq
         zAcC2tsstN3b8TZ6GEunc7qFPy8V8vlrNyPkMBSZVT6UlJWYkgk4mjfKTzazwjB7lcYz
         vvdQ==
X-Forwarded-Encrypted: i=1; AL+hErG3xFf9pO72dl5LejLMqqT+7DnHGD+BFj5ACoISZSSRn5z/awUOxbjdkC83loyaC3cthDRHMpHoVpQBKMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMsybshce71fSvtnRlyTT27zeRQn+B75BD3ThdjeddmcbPCPA7
	cwoG/kjm+iGbM7JM2lbRnidOl8ul6poA14+scmkpYrpsKOEbB8dOAhSU
X-Gm-Gg: AZFdTZciuc3Y0GnwcXRfTVogz6MrICq00sF3IpALTpqiNlmS507MiGB5FfRD/OuMgEN
	pSAuguZcX37pm8zJTWWQFCUOvhwPN8Rd7HUOCErnkOc57fulh6D9YJwy0UVX8JpkGnRezHqKeOn
	+pLYUpldwCYwdSIX+r/D4nokSm1CiftM2QAgAzRvsXFArRzLxD3YhmlLRtxDqyOom909614/XUv
	d+5KxWfgD6Ux6VvTi9Ats5ADBOy1POj3JRbWb/+38EVMaICX49L+EN+P29oM+xpbSm6lrZ4vd7Y
	KgdmmVWQatBfUI2Jy3F73lYtqZ/d2bD97Ai3CyDeIGk4WqlqgqRY5iR0xuspsIadC8S6zHoAFix
	1MfbsTtOzxuq2k8hjyvTA4Iq5bAMYEIF1mC6eePPaBFJqEJJ+S+ErL8XUuG7M/AZ5limAfmMaEx
	+AePJJHbiK6M+GCnRnmtuE1dJ7dXU1LrgVPdQD51dBr8Ky2xScNfFVGz99kZ7Dh/Sxb27kjTzhb
	vWJaSryccwqFzaRTIL9Nrpx3aaFiObyMOFWt6kQOvpu8NVJV5das+7Mul0pUr45a6xiTdYC/pCU
	8fj5/qwu1S+QW/hNqzYmJ4+DZnZSKDI96M33VkHr6Wda0t0pnevp4Fc=
X-Received: by 2002:a05:6512:1103:b0:5c3:9c93:4a2d with SMTP id 2adb3069b0e04-5c3b4bdf961mr885113e87.19.1796843925155;
        Wed, 09 Dec 2026 11:18:45 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1e9sm719681e87.83.2026.12.09.11.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:44 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject:
 [PATCH v10 06/10] dt-bindings: serial: Add Cortina Systems CS7542 UART
Message-ID: <20261209-cs75xx-platform-v10-6-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add the binding for the UART found in the Cortina Systems CS75xx
(Goldengate G2) SoCs such as the CS7542.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/serial/cortina,cs7542-uart.yaml  | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml

diff --git a/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
new file mode 100644
index 000000000000..62f80d7220b1
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/cortina,cs7542-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina UART
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The UART found in the Cortina Systems CS7542 (Goldengate G2) SoC. It has
+  transmit and receive FIFOs and a 24-bit baud rate divider running from the
+  peripheral (APB) clock. Other SoCs with the same block, the rest of the
+  CS75xx family and the Cortina Access parts, are to be added with their own
+  compatible string and "cortina,cs7542-uart" as the fallback.
+
+allOf:
+  - $ref: serial.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-uart
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    serial@f0070110 {
+        compatible = "cortina,cs7542-uart";
+        reg = <0xf0070110 0x30>;
+        clocks = <&apb_clk>;
+        interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+    };
