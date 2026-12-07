Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630085;
	b=zwr0XpJ/IYSgvjXtEBfq1YMNuM/jy1fTDv48l7U2jE/ElX7o2pbUTNC6MKjAcrrnzzdc
	 /M6wMIeU+1MiQkcj3N6kMH/0I/vd8Xc6zgN7RK+w70vM3SKh7qC8GyP+/ibLE4qRZTAfD
	 mf1CS35HVIO1CzccKhG8ilrLn4s4QrF+Sh6S3kjDvREjwpaUDKIMWQQBq5thPU4eFpc1C
	 vYRNGrEbN+5wkcKu2qTrtosdVqHC75CMSzJAqKCfQMneyAGNGCjoxUqcN8T0OpDAd1943
	 cmwgerEwOSzYFBQce8b2q/qEnYQy9k76IJq3sPGrWwWqAogcFuyE4d2UwmmtXSNswow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630085;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q+HuIDr0I/sOtkq3LJmA7Bg5qSUru05baecWKYb0FPE=;
	b=PToq+7lg/CwMIc7QMrvM6uIu3C3UzoBzX2MrY3QBf2XsM1H9c1G0iC0T1QZIHWenbZ2q
	 xt1YhTTmeGXpGUIa/OiWkOEVGR3Wr4RmpIpZKa5Bv0yCR0Qqa32gOStNMac7ySLhsBToa
	 uRvGsc8OzL+tRagKbnl6kVcI+/+/NxuwhMiJkEklpEY3Mk8k3A3KrFpj4CmWcFQ4EDw12
	 KZo8x/RoSqo3t5m0OmY0uvN0YDXQ/VZ6k2wl3JTl2S/jUVrY3ryiRaDZgOyYqtqB7C/hX
	 25pfTsAJ4qeScSrb3rOsELtgHjZ/3TR09jKPRCq4qKJ/rhs5QkWSHwJIGN31vRL4XgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NU52DZ8A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 318AC606A332;
	Mon,  7 Dec 2026 07:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NU52DZ8A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796630084;
	b=rtCe8vnc5xlJ3VBrDiKs5GFyuZ2LIBE98SMnHGYoV3RRSHHqvHIW4ccN73RkmJbpZ2ai
	 L50jmVZym/0dIcudWANY0cUf8F+3rDZ/EuPz5nI0qbPdFVZAA//41ngOtUhOmhLliXOhD
	 dMarCo5tUtaOqm1uvf5XN0bWQPwMNsAiZIdF4MlmZqh3h9932ELQ5E3mb9C2Q9qmLUe9q
	 BeFSZT8lEIXF9BbrC3bvD3P+0YGMWoEbP2v8WhtkCWnva/tPvfc2PULaiNHLes4ruT49j
	 ORuF1AcwCPkYMJ+1SB1CYdZl9p5xegkKUW0X/ToqutBRDc7ZJZ6piRZA7VKfCB+4VZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q+HuIDr0I/sOtkq3LJmA7Bg5qSUru05baecWKYb0FPE=;
	b=rxECB7XcHASBXtIOxY5o803YhgdMabq6+AGf4e3GPWxK/YiLvZwpJB4WtgalPV8KXtJA
	 Vt9WbK+kmnfrN1PY5aE+ffsC373K6GZSHs7i6AmjBb0B8MGPAbJBAWgaivrYQZRPohofd
	 vyVBY8irXhqzuco4yITeQ9vHeQnMsPz9zx86qk0u5VXYfbIZMWXlQ/rGgDUEDluSHanwe
	 gTyj7t8ELu6D9gVVu5p9Zf3SZRyufgV8nkgR3YFqfDlgo45R60MxekZ2WTojGdYfQCCjQ
	 O5+uXgxkQdNRu8LvpLtzH41HON1OaHlmIwh4arjbW8YgaPrqFeXNH2bsZhQgGsDVmCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9729D1F0093B;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796630084;
	bh=Q+HuIDr0I/sOtkq3LJmA7Bg5qSUru05baecWKYb0FPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NU52DZ8AmwzuGCamKIk8JnXR83GevcTy1982OVEw+D3oW2u8961nvVpug338tM8kg
	 Q71PrDq/DEkIAPefn5+RiU1Q+uBpO+j7JwtJoL0BQuOet7nSbKzL7HU5PX/UyJ7SqG
	 fyY2N8pH6c9krfYIX++Z990tTxBsw91T7CPqc+LHlwAlJZWSxFWOdyiipHIY5ke6fp
	 9Nvm+4onbieTXrbH/SnOR0twES2afL0lQKw9sa/x0HaA9KqDwpEAtu5QT66kRKSEYe
	 jECidHKCsFSidLiyT+KFgQhprRzjf3R3OrqoTgrE+/TqJ+Rz1kKa14U8g0Q66wE+rM
	 nKR7WPyFF9G3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2270150B9B;
	Mon,  7 Dec 2026 07:54:43 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 10:54:41 +0300
Subject: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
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
Message-Id: <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
In-Reply-To: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796630080; l=1854;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=/eogktrYnTsSQkJ5BSQjcNmsHGs5esqk9V8PrMeBRKY=;
 b=oflzJHZgPnftL6J4bRaOswnUzpVsJ4REuAYNyKGNM54/tbOPN9n5qbQpItm5RxDAOVqxNorif
 x3xR61NSQJ4BcWbfo/z2/hp3H1uA3fLjtvs007jNQfpp3MYv1tt6Bzw
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the Clause 22 controller, its MDC prescaler and the devices
on its management bus. The driver preserves firmware-assigned MDC,
so exclude the common clock-frequency property.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-mdio.yaml          | 55 ++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
new file mode 100644
index 000000000000..9993c4585731
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
@@ -0,0 +1,55 @@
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
+  clock-frequency: false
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


