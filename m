Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999713;
	b=2JcF4rLmjMLQVNYzWeBtDw2ilcqXQIB8RItfqfpcYtxFtfhfOOcdX0CUoTpHNS5JfNLb
	 73Zx+Du43h/p5ERicyq5QydavfWqXB/mHDhnz9VpIUpJJSjjODTBH1jBkqXvtr655gHgH
	 zfpzLdSyIgfnzxgMU3Kd7VE8A6GtNis/z3DPhBiGp8h3bhClv7xuSYeWZ3wqlDu2Ccif6
	 q9sFYrdT+U7XH3czCGiM4kgDyY7dFDE9UKfQYfvpL4JHHNePglE922hLGlzw1gWoYLpas
	 3dUCvr1UV/gb4b4W5fuApyCy1wMLryMjzRzxOu33KehcoA8nx2ztKDIK5IP9xfp7DMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999713;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZpSXHDVnuvm9LwSTU+txS6MzoVN0ZLoDrvTmFLgen+k=;
	b=aWldYgtxC5vdVAKhvZ3uCYUC0Tonvc8DuASW91U3toOtBug1I0KczBlkvV6kjcLmdjWX
	 riw+mYd4GgpyYav+c7QiiIFc32Q1dGKWLFKMpGsTh0vcuvLcQF8oREV+Mep17i8lMik4o
	 k44zTK7D/tHMDHkdnafalgY8vlLVvqhHJqJ9kqoIVNYJmEnwPBRUJ1jvGCv2oZfUaGosU
	 c8OxMt4BhPr93Q+2QtANloBgJno1LqvyuSezpTWlVMYHuEBV8RzzjdQHCY0CWWFgeMSSL
	 qzFnQ+NXKvH1YhWtFYU9NUlT/AqQPDdt3GqQLCS6q4TW+nFp55HKx4dosNTR4/6oDwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqLPXOQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C73F606A334;
	Fri, 11 Dec 2026 14:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqLPXOQK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796999712;
	b=yI/Vd9AmCqwrBs9JJO4E06gIqafwup7ev8yhWjLk+tI6/LWv79DB1vrbGfFceQAcVPho
	 eAZseqF5TiwwSsQDo3It2HrZnSdlDIoYtTbfQUvdVTAD6cdxwUsi4/s6VPYUvcVSbYCJK
	 PEtQEtUn2IWRABvqmeoCGiuiNT+nxDBltxQ78zlVurHh2KZ+Y64XSWWPZ8PbMTuXwB4iB
	 JyOd9Az3i1mHNztFnjhaJkwEe/mAn7ABHyUnpSXqUOuCB2r3zlAPhuyQG+DZg0MnpV+oj
	 PKlXJYxdcZ2I9sa0gv25He8CUzEqi2EY4JvxBLZDmALh7nKq5Lv+va/cGY2fkJui3dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796999712;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZpSXHDVnuvm9LwSTU+txS6MzoVN0ZLoDrvTmFLgen+k=;
	b=dFPx21on39ZExm6uK+EzuQCWiaXUUPt2RLpN+PV8QlHqJFhkDIksno/1QIlyA5HSSNyK
	 MrcE97A5VGp4+UZ8UpLab+/ORBR2m3Kcqow1+YIQLZA2cxvA8nYUJy19bXULTo8uenzIJ
	 zqasm/3w6ol3Bxo8pAQ/fuVKqgbEwBpSRV1DdxZFFgJfCL6IqHb+nrt3Zy/VWYMgr2TW9
	 /Dl9vhf8Kzcy/bAi29x5dGejyELcRD0TyNssR5ewVTJiKdHXyHGfn9XPmb/U+Kh1xIyma
	 SIsrGpuCA6YLqJASaRLJ/d54wlWekP6l/cMpKJ89+sKAXJelMQgiFKvZxeyCkncwkbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46AC11F01567;
	Fri, 11 Dec 2026 14:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999712;
	bh=ZpSXHDVnuvm9LwSTU+txS6MzoVN0ZLoDrvTmFLgen+k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aqLPXOQKqArk4GnXk+Ma2DM3Yxb3tW7za0Q+nOhLI/sGbzjlmUua/bqHt+BUzG9dK
	 LfM0jYs7Nx0bAmuucHxnLLpekleMH/Q9BjF8YrP6hFIAyeu0Dc4iekPU6qCgFTI96K
	 Fcs8cZ0UewFOelJmVpmA25bJdwwkn8HAR2lneKW+id1Vj6TpW/fDYBiFNKuNwisCRE
	 38u6oAKb+7S+V76yLU7R2QaPX3/xwqFtH9JpjU8MM+kwOb+dBWZ/2R7WdK0gn8TJTG
	 SS7QHVSUYK/hXdRDgiQ2XUmuhgwyrt359r0xl5y1zctusQdTrRJpL4Mpnn51Si3v5T
	 Ik8YJzXhQWWMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA1CE52884;
	Fri, 11 Dec 2026 14:35:11 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 17:35:10 +0300
Subject: [PATCH net-next v9 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
 controller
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
Message-Id: <20261211-b4-cs7542-mdio-v9-1-a51569316896@gmail.com>
References: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
In-Reply-To: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796999710; l=2311;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=zHetpve/L3aXcU+S1WzdX9EsZ0rPdbi4XPI54WZOpnU=;
 b=0c50KSILhewqF2bdczQRYcpiNjouzqY6LS7Pp4msl31AQNPAemTDsDhh5LlpEI2BnSj8h52of
 ollc1IsuYGMCfKoMLHxjYe4LCAdACAvz43QkqOe5GJAx3W/l9Eaom7x
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the CS7542 MDIO controller and the APB input to its
16-bit MDC divider. Document how the optional common clock-frequency
property interacts with the divider left by firmware. The controller
has no preamble suppression setting.

Link: https://lore.kernel.org/all/96af4cef-4028-4681-b7d1-f7874af9c272@lunn.ch/

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-mdio.yaml          | 60 ++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
new file mode 100644
index 000000000000..bdf894170256
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
@@ -0,0 +1,60 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/cortina,cs7542-mdio.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 MDIO controller
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  Clause 22 MDIO controller with a programmable 16-bit MDC prescaler.
+  The MDIO register interface does not provide a preamble suppression setting.
+
+allOf:
+  - $ref: mdio.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-mdio
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: APB input clock
+
+  clock-frequency:
+    description:
+      Desired nonzero MDIO bus clock frequency in Hz. The lowest achievable
+      frequency depends on the APB clock and the 16-bit MDC divider. If
+      omitted, a nonzero divider configured by firmware is retained. If the
+      divider is zero, the default is the fastest rate at or below 2.5 MHz.
+
+  suppress-preamble: false
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - "#address-cells"
+  - "#size-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    mdio@f00700a0 {
+        compatible = "cortina,cs7542-mdio";
+        reg = <0xf00700a0 0x14>;
+        clocks = <&apb_clk>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ethernet-phy@0 {
+            reg = <0>;
+        };
+    };

-- 
2.53.0


