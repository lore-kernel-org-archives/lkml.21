Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648982;
	b=NLYbPCCwauWa3zwbogMvjfZ8bsHT+3iScHgIwiuzHkToLzKzv1YtrPWuFXhPnPVQ8Z6G
	 aD/SB6ZRtyqyVmxOkzqe0VuOXYnroZRksTBosOmaTZUA51fWAr9JdHLr0mJsrUaM04c9Q
	 68pmUaSQQdRzcgsqmGO7ck0DJg0pp1D+I9QIPdOIm5wNkDkXCozOR4zPFIzGXlFygVnnd
	 uuIo4/jpofQ3+08zhdCCfJCCARvJ/vMv3NpZVXGsUMTfPPnXCOhEjs8BzhUf9RLuFl5uL
	 bR1TDC7Ievi6MT0+enjZ0FpV3J/949h8sUS7Gw23yjxO/iyNJgk4fE4QK5Gt1mftMGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648982;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=WTFHGV1BF5sOrJAe9J2WWAa5MivOfoiMqubwJzOMtuI=;
	b=PaNv9o5cmPy1jACB3sJ00aaFoy22Eq+mTsIb6bP4bCzYMtbgyqfogDnigcZG9uphDxu4
	 WIaogRpmltfHnPSuMiei9y/dHKdkb4ZYCIVNyX+aDzmH6vB2k5moIL4S+irl9u1It7553
	 lyRcDLzLKhIIHf9AfI0RyQm5gJ+qHTSSSFjyK8Fc8C5Fu4utJJrgVHrhmdni6C0k/j2D7
	 dZ5osLncotMZMc0VnY9tgKIpvyXQZ7OBVAEXy2YKhOekrz+lghJePD/H/EqC5TQC7JHGt
	 NKb0bMsFgI6hRRjWwHYfB1cPhaydfucv4jyN5vj0buBdU6CH38xBYHFu/snqD+Ulsfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sCOFBikS;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA26606A32D;
	Mon,  7 Dec 2026 13:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=sCOFBikS
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 48CB54E418EA;
	Mon,  7 Dec 2026 13:09:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 14FDE602E2;
	Mon,  7 Dec 2026 13:09:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8689D11EA15D9;
	Mon, 07 Dec 2026 14:09:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796648975; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WTFHGV1BF5sOrJAe9J2WWAa5MivOfoiMqubwJzOMtuI=;
	b=sCOFBikSto6w1+rSm7Gyx2X+OZs08K/kgvDmqJAdYQGZnEay9BbUIM1VQHeF9YU52U+oUr
	xL9iDrJtE+ZgIID0XNagBqZo2weW6l1Zsr3rIYvLRml9IAUiGlOipyjitmPcT3z72x0sVL
	RfgAt6CJPIu36qWnKPzqDGO2R8IrQmGXVAzf682PT8KmdC4PNX8iCynykR7Hpui8ysSoci
	Ec+GGll2AYICKepV6EsP2/M7BcnxicoCA2+Q5vlSjbXvjjv6wGNL2t3fOAhA7Ode8MsuuU
	KeAn/0e7GnvmhFEMwV8Gb7JJjFhUYzAWhp8i3GVQxxy8rlfy0IZnxY7UtAo/1w==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Mon, 07 Dec 2026 14:08:43 +0100
Subject: [PATCH net-next v2 1/8] dt-bindings: pse-pd: ti,tps23881: Add VDD
 and VPWR regulator supply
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
Message-Id: <20261207-feat_tps23861-v2-1-56cd36af4767@bootlin.com>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
In-Reply-To: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: roman@damex.org, maxime.chevallier@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com, 
 devicetree@vger.kernel.org, 
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

The TPS23881 takes a 3.3V power supply on VDD and a 54V supply on VPWR.
Document the VDD and VPWR supply properties.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
---
Change in v2:
- Extend the vpwr supply description
- Modify the vpwr supply devicetree example.
---
 .../devicetree/bindings/net/pse-pd/ti,tps23881.yaml     | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
index 0b3803f647b7b..0c7427335c988 100644
--- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
+++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
@@ -30,6 +30,18 @@ properties:
   reset-gpios:
     maxItems: 1
 
+  vdd-supply:
+    description: Regulator that provides 3.3V VDD power supply.
+
+  vpwr-supply:
+    description: |
+      Regulator that provides 54V VPWR power supply. This supply powers
+      the controller and is also the source of the power delivered to the
+      PSE PIs, therefore the vpwr-supply property of the PIs references
+      the same regulator. This is why the same vpwr naming is used.
+      Describe the supply both at the controller and PSE PI levels to
+      keep the power topology explicit.
+
   channels:
     description: |
       Defines the 8 physical delivery channels on the controller that can
@@ -83,6 +95,7 @@ examples:
         reg = <0x20>;
         interrupts = <8 IRQ_TYPE_LEVEL_HIGH>;
         interrupt-parent = <&gpiog>;
+        vpwr-supply = <&vpwr>;
 
         channels {
           #address-cells = <1>;
@@ -111,7 +124,7 @@ examples:
             pairset-names = "alternative-a", "alternative-b";
             pairsets = <&phys0>, <&phys1>;
             polarity-supported = "MDI", "S";
-            vpwr-supply = <&vpwr1>;
+            vpwr-supply = <&vpwr>;
           };
 
           pse_pi1: pse-pi@1 {
@@ -120,7 +133,7 @@ examples:
             pairset-names = "alternative-a";
             pairsets = <&phys2>;
             polarity-supported = "MDI";
-            vpwr-supply = <&vpwr2>;
+            vpwr-supply = <&vpwr>;
           };
         };
       };

-- 
2.43.0

