Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824533;
	b=kW9MVu77+jTJwN0XBbf6wax/+wwGhnqB7DZ4xdegIX75Em3ZMM+WpxVvYwyzC1eTaVoc
	 xOQy7wPFg+cstAY7SvyW8KDJF3+ROfcYjtYsSDsoB1byo3PrVlMDh5lzMhNaNt92z9zE/
	 eYyI4FXLS0vx8JDbqmaf8fhwkXI0SVsj4IRkKwM6dI2faTl7CaHSmwTz+Vh3sXBx/OOr4
	 m1BE29QYJ7dTRP3/3GbxPc37Td4An3+4kiel7cBcG56MBaqt9DqC+g1hViEvrmGjGPliT
	 ZURcWpPGkuQ62j3XWLDBZETw9nqh0wjmXHrGY83zJBUshlmeC54b/aopvgp122zcQfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824533;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+g10Q4XiepzZINZpMMu8FAQCeUj+Y0A5fM8VnN+jhGE=;
	b=Jr9K71RW87FNwlVAcmG07Zcc8aQSBCQmuRw2j57oiCHXKOQupRAnjYYr3/5QBcKk8vNj
	 v8NUmfaCqSDQW8ZeKg2jxBxrCRzlcwgDuW/GqCg7ZmpI9IYRyqRsB6n/1yIvnSz5WqNDb
	 ogxDicGlAQLf19o7P/vBpf2PgR59jTIbmV7KXChly4wT/gRJScO2uckhconG2MbPsgwk4
	 748BmTN2Re3KYjnQj471KvxwSz+cHcYk8cFSbpnJYFk1zPw6sEb8FXdN/CtFMmmkcTXfx
	 hnzgqFihbxwxobRJgb+yypinh6Mpd0vjpV6CnrELShvn5eJ7BWF9cp1dhr3irwwxf7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wVpD3hXO;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0FB606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wVpD3hXO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 3FEA84E4192C;
	Wed,  9 Dec 2026 13:55:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 13C91601DE;
	Wed,  9 Dec 2026 13:55:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 263EF11ED1832;
	Wed, 09 Dec 2026 14:55:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824526; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+g10Q4XiepzZINZpMMu8FAQCeUj+Y0A5fM8VnN+jhGE=;
	b=wVpD3hXOcjUhOYe0Cvg1bnEJe/CEZzZckSr4IfuRCqOK5nPAe6FD9ckLFs0ZwSaEqDTs1f
	jUIwXdDMs+O2AwzjkqgznUcr7KU2rsRGna81E2aFmUSniR4AUBun+3DbxpFn3VQPvEnlRa
	utmgCb3gY+C1i49YnQrvSsgKexnmTG1qv8nMJaQ8QfGamvsMLXs2bW75Zhzb2Mli6PZjk8
	BhCNT/Qz1G+DkTt6jyCFvOyhteu2GBgJdKaJNFJO1bnI/mP4UaPHANfg1iW+Tx+5pwvMOp
	mEx3VhDe5IkpIUiBs3sinqrKf0NN4Nig8d0+948ocDCH7ER1bDWIJMmmV6I+Xg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 09 Dec 2026 14:55:09 +0100
Subject: [PATCH v3 1/5] dt-bindings: nuvoton: Add NuMaker compatible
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
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-1-ea3af72cf809@bootlin.com>
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

The NuMaker board is a carrier board on which the MA35D1 SoM may be
connected. It has a lot of available peripherals.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml b/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml
index fb190db61525..972f71a7449c 100644
--- a/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml
+++ b/Documentation/devicetree/bindings/arm/nuvoton/nuvoton,ma35d1.yaml
@@ -18,7 +18,11 @@ properties:
     const: '/'
   compatible:
     oneOf:
-
+      - description: NuMaker carrier board with an MA35D1 SoM
+        items:
+          - const: nuvoton,ma35d1-numaker
+          - const: nuvoton,ma35d1-som
+          - const: nuvoton,ma35d1
       - description: MA35D1 based boards
         items:
           - enum:

-- 
2.56.0

