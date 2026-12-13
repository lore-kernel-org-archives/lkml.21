Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797184317;
	b=jnSy5i43niL+gYzXGn/6mqDfoOtklmRQrMxICtzThthAjZbwKonHsgWMXPx0hrBGzlaJ
	 a0pHkNI3FZWMGdvubQxEYxnBYflxY4ck1x+SgGfgkvaMQIc1xCNTlrtvk3wjSELHjz8mc
	 6oxnYfORJmvgDDQSXuVXqe+6J4emr6OA3WWk3lbz1hXGu0yx1JIRxVKNRG8mXOmQK1ml6
	 mvGl4tvhhV91ZE45hKgTGkk98e49doOJOXyRD9qUqGqh8Olkx08CttwNQbo2V9IBYnOl+
	 pX43PbePKXwAuFtgj2+hbBUHO/n3xfLhHuuN4p8u72ZdRpOuzFSEG/A+/XJeWlFR7yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2WtikeDweeJRIKH7fWD3xhUGM8CNL4wI3Z+shfv6D0=;
	b=awuozYCQZDq4/U7J7e6gcPLODV7J9t7h2qS6ivnIK7vDmsgMhCjcWM9++rnOCRlU0mQW
	 EJkFw2tApk76U7t3vcREVGDXPYJLBeeCjovhoH7xyKfio/57zfH/OtVM4goWVILkYgzyL
	 u1lIKtw3ONt48VonqhjzyQGrGCK1M1BfdEMwK3erkTJe7CH1bkseXuz312ben/52vJTkv
	 QmRNBAYT0aEA8WHW5TnC54mxWj376VX1of0Ok8K9ltD2x0t7MD8W4RX+cg4BbSYaNTeYe
	 9JUK9bSzYGcpW/XelDX1JI2EVHjeYppr53rB+VlUCRjfp6Yqova0dmIxMPdZ9KuAvsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3+0z9y5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA62606A327;
	Sun, 13 Dec 2026 17:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3+0z9y5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797184317;
	b=U90cGXO54XyKgI865lnHOHuwrS0RW6f0wWzHtflxjXcd79KchE6yO5N9uMaO1m9Xp92H
	 yqT9n1e1yvGp1CJCZAik3pXrVzqppdRPddgkoRhvdic8Af4qmGqEyPYSAWSUZCQvhhqxe
	 O3uQz+EiLFZ2xoPyxK2p2nLautEC39J7ay+z+mCi2+/pkyFKeJYqEOwgEKC6JmyQFLC6i
	 hQSutb36t+zfKDM0ny4cu3z3tzRqW0p03rrEOQOUyJTkj9biGCEgpySN1t4N7Aag7zNNt
	 K2a3RK1yV6db9Frmcbjof8xUyFWgA1Xmcou0daLRU19rsjKG4u7xze20eniAEce5EqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797184317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D2WtikeDweeJRIKH7fWD3xhUGM8CNL4wI3Z+shfv6D0=;
	b=ppKEDxakTWnW/ve/7vtQeEjfxHi7k6x4J5EOHb4ocycMTBouRs6IHsugyakCGD/O8Tdg
	 XrGjfkDU/ikKY8JjH/cGILO/KBNWyySARX/nKuqrvWuQf2M4xS4ZrZTTK6mcKtKQBZg0Z
	 qfPw0ljUqtxsmyf1Rx1jPVkC/cYbN0wQkOxi365SnfBl/R3z7Eu3lmRIgVVesBt8xVcBo
	 HZEzM2GY2TT8HZ3TtQ25gMCWjecx2plJCpb/zxjst3bq8NPb3T5m9qQkk/dRXFE6wEqMS
	 y19tzQXect1kCdB/43ksj0597204RUZ+Mp19V47C2QpIdbOTFKH98fMZTRSdtrjs/tA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA0921F01562;
	Sun, 13 Dec 2026 17:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184317;
	bh=D2WtikeDweeJRIKH7fWD3xhUGM8CNL4wI3Z+shfv6D0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k3+0z9y52vyzj+MCxsM/W09JBLlXj+LMLkJYJbihXiuxNq+qVQIP608q81YabD3PZ
	 CWsONkNZcyaYrvKnsNef1mtNwR7E/BgACCuz4Kry+QdJM8F6a5FTzIsNC0Hi1jkhVC
	 o+qBej6dy7n7DRfjJtsHRlua0NVuPVxrTF/skI8KXChhzV6nbua8GyN7fmAo1zTKTf
	 O4xIg4NzDfre5idM2mvbfNJMroX8Yx20qTjcpF3eKB1iF+mlMDn8sNmFXdoZ02KDs6
	 thvCrUfRuCvwFlKWhLxSwBWwQuH2u4Jc7NXkb2SPgbE6A++i4tYNfL6UvllXd+8VXA
	 A3i8Nt4/jMtOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59A9F5361E;
	Sun, 13 Dec 2026 17:51:56 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 20:51:55 +0300
Subject: [PATCH net-next v11 1/3] dt-bindings: net: Add Cortina CS7542 MDIO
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
Message-Id: <20261213-b4-cs7542-mdio-v11-1-bf2c61c09dd7@gmail.com>
References: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
In-Reply-To: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797184314; l=2245;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=1SKWIQckq+rz/6JzFT7Dk8AibAaWMGspVquEzh1laMo=;
 b=T8z77kQTL+xGmPXFD/6MglrOZ56pH/d7zRl9doQnlQbXCcPblrKo0FXK63MsC/tmBv++ogklQ
 pGElY12a4OTDTBdxhrhZ5wK6z+POWsgEpqqbC76FxacJ092KPMqdub3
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


