Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220522;
	b=wvX31QXV+choJIj8rVUxgNoDzTWjtB4mKi/e1Gjg6tCzXiL94k/idtW0MWVyNtPPYxZ7
	 E1CMKFFjYUzmp1SxpEBR/uj5I33nXuYX2YVMyxTJWtaH7jYmt9f+9Pv54J1/EAQXTtZFM
	 1C85Q4T3qTSnpLbBxzWVzcyeI0uIkIT9wcnG7UCg4jqkFlZZKknYzT5KZEVCvLFo9hUyj
	 jrUU2n4RGRleM/FmrHEqBavYNOY6DTS06U3cvlafAAVztnkTLQ0E3VDea4wU99R2FzCoh
	 D1Ha6bx2+6GGZLK/mdZHqDNTaiXhGsbDk/80FjdR7Oh61NmwcE94Lk1AQuBEi6GQHtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220522;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=aXGQljKvxqmIGcZon2u4jcWdA8gzgx9L2sVb1ulyzqI=;
	b=X/i7MM8GH8rbauYGEB2sGJGFLqv9a95nwl3PGVw24c/LqWp3RoEtchDlby9DyKXESfDo
	 bK+ZSyg19boMOWqgYai9AqT0Toi63579USFGm6wOipkY2n0VQi9XW41blyX8/41DjULQa
	 NQAHM0ZATIVDzXS493uJQ01WB1W4ZG6l/pCazoKRKLImm7NWzxDCC+/qPtruoA/6Yc12t
	 ctMldf9CQY1fDwJB0JvcWv7GzAIEVViSuGpXNj/nWOHhHVH4peyD68R4IohVP5ZeyA5N8
	 5IGwBrJGZan/d8d8AjrEkeTqglnFHsOv3tkZova/ikAs5VWyNfPtBEJvx6OcI0glZug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J+NTu6B4;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02972606A325;
	Wed,  2 Dec 2026 14:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02972606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=J+NTu6B4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 303A7C01332;
	Wed,  2 Dec 2026 14:08:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 278736075F;
	Wed,  2 Dec 2026 14:08:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4D24511EA19C0;
	Wed, 02 Dec 2026 15:08:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796220514; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aXGQljKvxqmIGcZon2u4jcWdA8gzgx9L2sVb1ulyzqI=;
	b=J+NTu6B4Cvu03ZFDznPPwBofXgEhEYI+6JVlVnnGuLPJ+zf6arIeJCNza08u8+d/duG+QL
	yvGlzDCsIgjAuaXU6dR35rocSe/bTprfwYc1v9ayZsYhbi+xqRmkXLdQEjhxzxyR+/ocJP
	QzRg9l5E/OzZFcBn/9zQnmnIzST9gKFgmnPvB3yRQWamOqXQgIrvIwrz1UG0aMWwhqCUa8
	A2rKJANQ95V7uO+mT2oHAlcE2i5yzreelu0XXgPZLYSssIbLBhk294Nc1BRPoCVhozxug7
	k+Nwp8nWmCtjaPJ0GftXKujF6V4da+VVFpmWT/Y6lLovvhfgLNsRW+wYCq4AEA==
From: Kory Maincent <kory.maincent@bootlin.com>
Date: Wed, 02 Dec 2026 15:08:08 +0100
Subject: [PATCH net-next 1/8] dt-bindings: pse-pd: ti,tps23881: Add VDD and
 VPWR regulator supply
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
Message-Id: <20261202-feat_tps23861-v1-1-7d8320369817@bootlin.com>
References: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
In-Reply-To: <20261202-feat_tps23861-v1-0-7d8320369817@bootlin.com>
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

Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
---
 Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
index 0b3803f647b7b..6e1438e5eb32a 100644
--- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
+++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
@@ -30,6 +30,12 @@ properties:
   reset-gpios:
     maxItems: 1
 
+  vdd-supply:
+    description: Regulator that provides 3.3V VDD power supply.
+
+  vpwr-supply:
+    description: Regulator that provides 54V VPWR power supply.
+
   channels:
     description: |
       Defines the 8 physical delivery channels on the controller that can

-- 
2.43.0

