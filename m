Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087492;
	b=SNfoQSVaZb8nxm4ZQL9OouGKhv2PC8BpME1y4ata7aFquXzpgqsPqoJRPxAbrj3M72dk
	 PRcVp7MdTtD82AmOS0xFgqUsvb3YFfecFKfJnaeitxyaH7uFrgdE27Eaibob8yyyfM4zK
	 tVXRypqDkmezN0RPHlQUvDL2vudCRaPKor54PVWWMOGIxcFZ5zgkuHXnBGeOqveJtwir8
	 jnZ65pQuyjS5xAX6FuV5/2UnFeLHqd47nLiG4tTq/paR0wvik0cVMIfqnYRcxnyefQDPe
	 P8d2v4GYD1+nWdckiEC/PebV0WxiphVKEBKrgqngQaBZ1WK080mhYZV22KnNdjltD3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087492;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2WtikeDweeJRIKH7fWD3xhUGM8CNL4wI3Z+shfv6D0=;
	b=gZrSc1dXof2JcfHbpdUvckKm0fQT05YUFMzJakU0Ld8rIeayuUnXD35Ft4ef0rtkw4yR
	 X8wDQPfmCSGPKERCBLdqYfH3iLxfSXTR91/YDAEr7Fcm5tglyyPltqbgC3s0/IWc4BEYt
	 H2XXZKQ17nWt2zoR4qYb42JFbR4x76HUbQc/Mwv3RXXvA9mGsa5lkGDaGomDCDi7Ixk7H
	 QZwv7h0WmuaQ3EBbIh+glUBchztc93nGzcyohp4g56HMCRsEmxBz572X2+zPoY+jI2YhK
	 Xn9eoKoYQ56HQxbi93htiL+VPl6y/SEfK5+r8cuKXFBCCVbfxyHloexuL8fndjVr+oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvJa6X2F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7D7606A327;
	Sat, 12 Dec 2026 14:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvJa6X2F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797087492;
	b=3c5HAdVrGDVpH38OBUkXhTr/YmBKdpa0RR7mj3+ABsb0eJ547joPFR6+SYfUmX6WHFVp
	 UFqDGSS6rsYO0/MtLzqjXYT5pAjli0glEBPm8705jFVoKltGqc7edX0R6w1gEfj+n+FdE
	 DuXbcfuPHs7e8EDOufjnPJoV5PAw3f8QB+uZYKlTSlFs6m2ehYEa++BCFhQnjla+NLAhF
	 MioAUL//VX8L11bBw0zyin9fJnvBJaL9fHj2t4sEokkLjMhOuulNyU9tsB5mTTg8KMEvv
	 vrKYD9j6J7x1lbmjjNx5hjrC2/14b43eC0zJB/75OrSbGGC78xDj1MRkWh9KTazpP6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797087492;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2WtikeDweeJRIKH7fWD3xhUGM8CNL4wI3Z+shfv6D0=;
	b=tNREmlAex2ykOCiFxehHn5CiQYLiNlOm3Sp/e5ZwVXJec3IPjXTOS/Egy9qGS/phfuIN
	 5U+1vm3BNbyzaJPVMwcvspY8NEd1aX/VnrgZtfjf2P/Q1zNfOOQ6QFNaSfrXclXEGKUBS
	 1/qq1tbBn6PrnVPOpFmuks0T0J23xs+enFZYdVF1chOT/jMQqhZOiop4SLUQM/JS7UbO7
	 6zXbIas+DauG3Ep0s6Jbr4RpZK0CidyHPekwhXwXV9N9k1dSA93CizTokBdTtwkcyBBxO
	 3MVkxK40fJSGSAdmi3A+JPIwRFUdgG12BFqQu+fRpUupRxw1rc3+PPrCXJxygbO3+NA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E70C1F0157E;
	Sat, 12 Dec 2026 14:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087492;
	bh=D2WtikeDweeJRIKH7fWD3xhUGM8CNL4wI3Z+shfv6D0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TvJa6X2FMVQsO5CHThp4dGvUOJJpdgmCXpYICuoMUP7BBXNTnYc4QSM/cBP8J1biY
	 40wrwPQ+v/61ekbCc/K60NAPmQgkgx15uejPHyO8hA8blymugTwiTWTauXWGkga9Nu
	 OK5AOPkj2Vf11YH/08YKgB1nqEzsrjj5BH9FGuzP6vrpK6Afe7SEXjdkrqI9LUhR45
	 DJOkPcbb9n+DGRRd/TbfGiK9770fqaaaBmZq7fxjn3N07mWj7GWERXlhhvNGrzlKnm
	 gogz1LGIcmSJ6iX4dOFek2BlUZsMmY3s8ei3XF4Px5tTPyPZovQM4z+Q8pGBGQu5lq
	 +REe3XtNJ573w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E0CC352F43;
	Sat, 12 Dec 2026 14:58:10 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 17:58:10 +0300
Subject: [PATCH net-next v10 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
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
Message-Id: <20261212-b4-cs7542-mdio-v10-1-acff498e6b00@gmail.com>
References: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
In-Reply-To: <20261212-b4-cs7542-mdio-v10-0-acff498e6b00@gmail.com>
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Markus Elfring <Markus.Elfring@web.de>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087489; l=2245;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1SKWIQckq+rz/6JzFT7Dk8AibAaWMGspVquEzh1laMo=;
 b=Nfm2C9kHFgeEi+s1GRThlbmAQGbISlyRn94OgTyyFbljbN/j4996bXcLEpn488GDAon+bFEBS
 XLP0GxMDps7D4FS/ehN/M7QcFvLxgfy7MdyoErv/+wY3EYW/MoCHTAK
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

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-mdio.yaml          | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
new file mode 100644
index 000000000000..f00d3e4943c4
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
@@ -0,0 +1,61 @@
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
+    minimum: 1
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


