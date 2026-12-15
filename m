Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328225;
	b=fbJrhGqUZ89D0CLGkVUEJERgHmQE1YBHcVXRuXOCCpJTkrvZzYtUOr63KWAMELnrf1M3
	 Xlmej58gWfxElaKbeu6V23zR++xWnRuSXmYH7yuawLB/+tKYjhCXPQDpaMkuunL/T3YAt
	 bdfiQYFXTF55UVz++QxXoTj4mQxHr1NbsEkO+1qnsWPbBsXu3kwEBPKB+Kpp5Hag0bkIU
	 6nTRZW7SkVO+uwXbr3jUwNiVrIHPYEYUWrgEriC6rLr4nTLBn/yA3gyLv+iU72r/9NPQj
	 gWo/bM6VMvqqWJYEi7PMIAAmEbXK+MQQ65sbJHjW2cggYZTqNW4Vju53QduJ5PWux9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328225;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=O2Ye25I1lebcX3rvwKtc97coonvhDSH6BFDyaDQ4qNU=;
	b=cInJjXWjUp91hGSVbB1IfHP6ZcCjrzFD3y9ejynus+r83QGj7e8Lr/FaETbUVFhB/FDN
	 jNejfJU9MOMxbEAgMee0dDR7m5OXhyFH+o0x3iWJwsgyKBxR8QtYtg3lPYeYpukpWTpoL
	 bGlis8QP7ipBE/u9MWGz2ir3U/KSdgqf0EpZjoweM6bSAqbk1fTxytpL4BY/cwXHHQQGL
	 kbmRYB8xp0O6NuwskYGU5wyjhFXaK5VnvNiGV0NobXz3zkfmE16Um2OXTvQC8W7nf0/ej
	 cxfiIPEWPlE3jpQhZE86r9OuCnZIGj5gMbSp0rwELEHOBoxNNDpJCpCRwfst53be4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m1JpsRoY;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A492C606A32D;
	Tue, 15 Dec 2026 09:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A492C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=m1JpsRoY
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 41EB54E419C8;
	Tue, 15 Dec 2026 09:50:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C63560080;
	Tue, 15 Dec 2026 09:50:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E6C3103C1CB3;
	Tue, 15 Dec 2026 10:50:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797328221; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=O2Ye25I1lebcX3rvwKtc97coonvhDSH6BFDyaDQ4qNU=;
	b=m1JpsRoYwIOxs1q2ea03gDc2+kg5ix4cyY8DY3pDgdVwSaEm8QnZIHR82csw2Hr/0Ke/YH
	GCun5LV4WrEB+LBsHTfSKdCtJv5uCdxHu/ngIPQijOkwcPcl+4Zw8/aVzlbvM6R+x28cmt
	T2rsisvfbMio1kk2ChMqcC8/JN0rqI0+iVLUuCVEvCKwtO2u+QYg4JkkTvzp6nMlpnTiK9
	8N7KElbo3EWEjkqoDgbSsU/u01CeaPdRlrTbpkI/I7aOT1gMuOncYy+mSMqV7/plPsadf8
	siliR6crAE2Hr/u9ssM492ok8FnZtlKIaMat73ZLZyet2/Ez+DDzrnpMfgxZtw==
From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 10:49:56 +0100
Subject: [PATCH net-next v3 01/10] dt-bindings: pse-pd: ti,tps23881: Add
 VDD and VPWR regulator supply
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
Message-Id: <20261215-feat_tps23861-v3-1-a6c9edeaf9e8@bootlin.com>
References: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
In-Reply-To: <20261215-feat_tps23861-v3-0-a6c9edeaf9e8@bootlin.com>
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
 "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.1-dev-17221
X-Last-TLS-Session-Version: TLSv1.3

The TPS23881 takes a 3.3V power supply on VDD and a 54V supply on VPWR.
Document the VDD and VPWR supply properties.

Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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

