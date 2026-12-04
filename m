Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356675;
	b=SIO1RxK5ukUWLiLJgH8UAUzHudA2SJZWmYDT4cu5H/gclFRFEdsE4tk6hue6aTHmNmln
	 ggdcFyLbfav8i/Ra67nr6f4AHrxa4XXXVPBCSFQrVKIKKm1rB5h2vUbW8cmWxTpn0JMB0
	 5h0e89YA6+dwoSKQ6pBk0FDkRnxJ0FWKC1+0SMjlo78KqUEwV8U1OnPyA22D4XAn6SGOc
	 SYd1edxvckrtEE9IXNVuIXkC16+c5OQ7k4O8UT9fUAyhJiIZw82xR3iD2Cdamj2DbePLf
	 C8LcfdNM+ctPGlpYe3OSwDUFvxNDu6xSThfeO//pa1ru2IKmwkdp7FZJuB0k94M+PUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rX6y7dOQDDL/SQz6/L3HafSZr9NKT1iX/UHO5YdPm8A=;
	b=iGaNUJbn9x/S1oYAblAEgL3K4eEq0TWKk73gzTVBWH2D/CmLhKqVrMKq13dZ+IR0bS62
	 DGXJ7E6Sm1Mrlk6u6m+VoS3e1wRTSPnpol3fB8GvAQBKVhBVd/OJUVToMeBqrgCCNnj+A
	 zEgVTBw6WizHnvQX7vbRFc3Ydh1KOJddfjr/3wrH96PjIHXOCkpI+6MEJBb0On5KkWJ1d
	 ydFzc132wmFMoovgBh0he2mFMfHl5pnHJ6XhT1ubHnbsikKlgZ8bgAUF5jIY1qu8vwBXS
	 xO7sKFRXkGgGVpJSxigk7RFMx7w58ByvmSAbO5a6AVsno7C/l3TgaPHeImpOgmd9aRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNaGH+uq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE88606A322;
	Fri,  4 Dec 2026 03:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNaGH+uq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796356675;
	b=asvYAn0FcEVZyyLj2gxHI5OIfTJI6zvuo7YQpmY9QfTVbJaTuCFZf+qCLFqr7iyp4DpI
	 C60o3ZU8omrOBv2kbfCdv5rcqYMLYrqSqiX7Z+8kg4qcmFjDmAa5jWgq0N+fLPjCZtxxF
	 58y6Jwnv3ogaWVaIdTmM9t0ZJreZ+5qmhRFQ8B8wfLg7oS/fSOsug6TyHFx9K8yce9CmD
	 w/yuHWHFBmdN87SZxS4+qdUT294DC6uA2kU+oc/zrSqJKx1yIHUz13Jo+r4zexj6vrYMB
	 RsaEdX7Pm+gH1u0Nn0xsaS+/vVxsVdK4agO3AzfqTmPmnAdLANSGKh+RczJrEMiSYsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796356675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rX6y7dOQDDL/SQz6/L3HafSZr9NKT1iX/UHO5YdPm8A=;
	b=Z/PDTHCDcwR3qDvswg4cCE0hATBCbIf93AXmvoz5bGpnjX/PuZu6qPTk+J3djxjvg/Ij
	 dEFurK6QBzj1RgVxrJLggX4wanKLq7kAdCiJ5TWpFQ/ux2U7k9ePaOZR5BYmSQ/9wlltg
	 sGdDZGulZNfnpoh6c+11nObLP9C8wgsKY6Ezb6bxMGj/OL4TVa30iht0K0lhDVsEpo4YN
	 LMB+T7TNMWbCMODh+kzeiIS45gNpKPpuUX2SUHZK+l4f1/sODYgH1CCuzNxO/ksJgXqyU
	 +x5i96Bo5WQgrRxTcz+UCqhA+H8V4+BBA4VzroN/LA0JrLr/IuxsoaTJcj66I6UIlqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D03821F000CE;
	Fri,  4 Dec 2026 03:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356675;
	bh=rX6y7dOQDDL/SQz6/L3HafSZr9NKT1iX/UHO5YdPm8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JNaGH+uqpZKRLyYIQM6RLM7Knzcs/Miuj+LhvLbEcSovqYR9sd8pWSCY81gs88Hw+
	 CJjOb5LEGPLLWLgjSkeu/4Z/iw2JC+9bJonoeeo+ZaXKp0IGasdXjM5Ij4Puqe4D8N
	 Ir57meuJTjcnhoCi5RYX8i/+jo5kVsCrwPfWAp+oeyWOhFzVAY7xZvKchnInE/b+yN
	 rEXdBLrgDKh7W3Bbep72nbBjwQX7Z7TO9lSatj7Sf+etM6tWA4OfLybPQhcvs2Xvh2
	 PpQc6xgTG3fpCdjbQhEIpUrNRoNYNg606LQasmFchnSEyHBot18JhxqV4PJFqKyX/B
	 Xj62Nd1nY9fSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5838D4D8D0;
	Fri,  4 Dec 2026 03:57:54 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:57:53 +0300
Subject: [PATCH net-next v5 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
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
Message-Id: <20261204-b4-cs7542-mdio-v5-1-c9b9b51bf58d@gmail.com>
References: <20261204-b4-cs7542-mdio-v5-0-c9b9b51bf58d@gmail.com>
In-Reply-To: <20261204-b4-cs7542-mdio-v5-0-c9b9b51bf58d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796356673; l=1694;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Ex+cO2xBe6P4qcuLZnAvjuQk1q6g+pKzlqCeybmTEi8=;
 b=HJT2R2sH2EIz6K/gPjA56Hssacvk0J6ti2h/jY9vlW0ZP1i0elV8aXupMAXTjCd4kdbYqnc+F
 R/hcOVAMkpOBFh4yvD1mYzUP6WV3PgJDJ0WnMptvzD1ZhwCucza1y1k
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Describe the Clause 22 controller, its MDC prescaler and the devices
on its management bus.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/net/cortina,cs7542-mdio.yaml          | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
new file mode 100644
index 000000000..66b5199c7
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
@@ -0,0 +1,52 @@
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


