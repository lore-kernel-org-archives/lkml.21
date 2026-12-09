Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842602;
	b=FQQinqvYnVZhQYD3zEoXd7q9Ukm0+R69oHf1ks3X7SJ8cpUkpaf8BcJv/OsyVaHkK8Lx
	 EMrM5nYXYncIALnvt+Mhg5S4Uc2v3wPzk37nsFiHd/Jf73FHccW6xsydq491JDmPOu+xP
	 UpcrFeNpeepMAuy5dWOXIhOX7MAbl+k/4I/QnaIb5/9/ssWur+ZCEqubAXB1L8+Qy8XNL
	 ispmK3kVg9uurzFwpDJe0HtGTvYFZzqYmVm/7f0kN0PiUND4wHfpHdyJzWGwe8X70aa9P
	 V3Yfu+o3FamVsT6MUzmP+RPowWsRYrBOQxUUl+aSlKyXqjoEC3i/lYV0yjNkssfJRBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842602;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6u3XbTP1ay8XBQ5X5OpLSFrLafwKpgV+41WOVHn6VuA=;
	b=cJrJaS2qsLnC5DOdkbTAZXf1biMjxuwugwPqBFanWYB7uJ36CQbsKlFb7jyxvmR/+Q4w
	 hwFySu8axOkQP9l+QfEdq5gPzFNSSAcE3ATi/1hL4Ew7g58LLqrvYJqQxg/qOqqBSHMY+
	 VK8rzDPYGja0HsQFsUTSaAyUSMpeHqfWhVHW8psLJpKJZ+oElOreg8PsG7M98KfFpRmrl
	 QsH3QUY/tpJci9NaM6WS67qvMeOgckC4MyFsTElbnB+ETRKRYwvijT2ebxQ3DSnaOB/L2
	 +nODqdjQjmdd4L0EKwCfGphis+TfWKapjbupcNT/BmekgsNktlCqDkr4LTQl8eQC21Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hewp/XU+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5D0606A339;
	Wed,  9 Dec 2026 18:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hewp/XU+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796842602;
	b=bB0Wukw5IpB5VZQi2xYqtCfebh1kYCC6LERX+g4M9D0GboUom3h8ohvYPB8UPBjB2/0M
	 TeUpmU3HYlfhxMhc4tKsoGE4SQe75gyFCgFjAkhLv+K5pKpeO5b+M7zrA1KRK7fHkIsvA
	 zEVgZ5qR9EzPCGUEXO5S5YUZRPiS/Rd4421aeB+bgXyEyAyfehwonq1t23zWNywi7qxYg
	 ldsoVAfj1vFfLE+jbfBYJ6AUIxBOL0wspwWARiNEt1Y64+1zFXUXgEdrq/a8GwkDUoW/0
	 go9Y71tD1GTse8P2Ao/m19wLp0i9OGQF18wg4W1rPnaGl26m6Mz+S+nHFcBQcqb5ZQQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6u3XbTP1ay8XBQ5X5OpLSFrLafwKpgV+41WOVHn6VuA=;
	b=vhj2iSV8PPxCKf9L1aJ3EksLZiSGnr9XOtSJUFWsKfdQYmjVACr/fQfp7wlvZrQkLcza
	 qaCemgu7saii6SbMW6tqmJ7a4WO6qB/HftTHS42CbJdaFkdVT6FKccIYogggPxcNULDco
	 JDfmf5Q+YwilcLiYN3iWLJ1z10qbLf5PIMWaRxhlfd8p8vNxGeq0AxYzK5ARCCV3/GCue
	 nlZ+KhUh51TbgZqFiPYFcGTcj4c0affyrgB1LXksytTi1Yoq4aBmdPvSN664Ygw1aX6Dl
	 bJuKTrtrrFahTseG6ToKVWS0P5PZZgNODOqjTPSMfLhXaFS5VxdQmTEXOfrMplVdK+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A38271F00ADB;
	Wed,  9 Dec 2026 18:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842602;
	bh=6u3XbTP1ay8XBQ5X5OpLSFrLafwKpgV+41WOVHn6VuA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hewp/XU+Q9FY3t21LbrpaeUpX3p9wkYjBdLmFAzJet+UuKa5+wBOe3osZB7IMMK2q
	 wHiy7Ob10eeVybfzB9o3oVLlq1T/tfBhU0VTVWakqgQBhY0ximXmi5IFyX54KPcWzq
	 vFBqMrLjKffXk/uXnhBcDLZv8eLc28VDliY7Av2IpiDCACdZfz5T3Me1K1Sf0n2Q/G
	 /hNDPQ0ydNarkddCdevyB99+XGuNJrEdj9HbM1THVgHREOJZS2D41U4/30668yg/m6
	 dxUdZoECv4ds8mYyMCSB1ZlpMKLF9C/T5zArCjwxOp//SqUO2Ib/eg52Zlkq1umubJ
	 GlA1Is2dG3vEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2F70251B1C;
	Wed,  9 Dec 2026 18:56:41 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 21:56:40 +0300
Subject: [PATCH net-next v8 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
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
Message-Id: <20261209-b4-cs7542-mdio-v8-1-d94db449281a@gmail.com>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
In-Reply-To: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796842599; l=1858;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=WhDSJ9fsPBOsP5MaYYkzSfgrX017lF5wQ7SED1GEURM=;
 b=0vg4HTumPFGvXYUw9z8BNSV9HaL+xXlfnTwnLBBZlmZeUDWvoojx4I2tbROOgJuQgJZLwbKXs
 TkXEntN6V4eCKOjlFVTWiCnnzyiABLDQRA6XVrvL595SO769nbGw91F
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the CS7542 MDIO controller and the APB input to its
16-bit MDC divider. Accept the common clock-frequency property. The
controller has no preamble suppression setting.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/net/cortina,cs7542-mdio.yaml          | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
new file mode 100644
index 000000000000..e8d435191416
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
@@ -0,0 +1,56 @@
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


