Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803596;
	b=3xnH37YuAkHOEIGcgOZxPQi0Lx6FLskoEtn9F9dUTvmeeV/om2fAJ9I2klLwnjCcqqkw
	 TE+uV+d+4AJhQPXN0px1GlyoSsW7EiiGAbEwaNK6xmSaPXtdbD0yS2dKXQHr+qkIE1uy3
	 5RLXQJexGMRRhOc/WhJKtDuQZMbP0rStcUKbw0L+eGeOwawJLxQ7uIEp8msLaUwxCnXgz
	 8SES3sKMVtwC6QTkW+JWo310L3jKunZuFClZlJkCOFJ6mXO4c0m0blBk0R0tHlngYGWC+
	 xajPKswU0vFfzRTw/c5HicfaE0Hmq7tbOsSIO6PrKs/xue0SgKBjtyECcZ9qj2eZERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
	b=eyUp5nonS2Rq5RIem2xHUBzKfekMjIaLAtArd1JX7Hbn2/tCw8FTjLQWZIELOmqTPmIF
	 KCiC6n1Snc9Hhfi+UGb4F9uomfPu4ryGvM2sn91eZIMAGFOoAL3BRuG9oLbx+bBxQ18xH
	 Cgk18zagf2BiGUB1r5ifvdctApPB3LVR4cianZBzpNF147XNstbGzy/I4M7DF1CZf1Jdm
	 6aoynDS3c2ZfNbzLrtaEXFLNQU/zwYkG4K4+A+2ZxnrtwyN6Z7WYE5zFS2qvALUHsDx5I
	 n3pIuu3Lh93XBflokqHa9zJdv63PjN2g/1BCzIRy862XmCnaC5Mi+IYdQvJT+mab/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMWHTOp2;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8920C606A691
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8920C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMWHTOp2
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c527383d51eso106842166b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803595; x=1797408395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=FMWHTOp2syoXmA2PkfUjQ7md2eZ2m74S1+ZsJ49jfp3sLieVAbiEQ6X+NT+jOq2h4j
         /VYRJAy3RD3puWbxDqJ2WcN9Z2dggOLTOxnpbFr518e5Po8GesmpaeRlq61eViUX+kEC
         k+UGzUhc5MyAS53SjFUZJkeaPjlxL11n5wAdkx6rHkJvS54tFdyeL+9hYdGs+ydbuOp5
         jO0pKDhqFEe93QHUCzdjBHwualLyjVkssFhZ7Rhn+xR3aBd6917Dt02DKYa2N3QUStRC
         sLFnl8Lflq0ZN6pe2hagiJqGiF0tZ9ZfvNlv3Oa4Ulm4A90qLacdJ2JkvAKta1A1BG8f
         GHeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803595; x=1797408395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1H4EvSL9a+JfeBc/bEz+Xw4bzSNtz9G9tp3D572R0P0=;
        b=rC+igL2cQO5UcMQB9QMnamRySX0SS0rNZ+pF0HRnj4yBE55oA7pq6dzKXrR4nqTmHK
         htaoslyRDDlB+PGv+LVMZdEvV0cBW1D94mongYc3tHeeq7sQ55sMO5N5szhEl/wKNUZJ
         v32aZIhaRk4TN/hyPDwyP7ZUV6Pv0at5Y9D2cZnYFudju1rzCXTvgQlSTNOvbRwOOt1D
         zf3Jw/KNXMtvpzP1fqSUau2fLfCMzfZr33H2AucN100zgYZEdvqm9U0/tgd/b+V4raLY
         Jrjymlxx+9RAGvCjmUlxoeAIkh0WHEYVqqqjnfIV7Jz6B0adGTUApu/jgRm7eeL2v1ON
         ZP7Q==
X-Forwarded-Encrypted: i=1; AL+hErHaUStEGomokEvh8O+ak+SDINU0PSGFmOf2xedTlrYPokLnXnTcBzDnb09VrsmcSuy0G6X5+9SdOzWB4CQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDJAudb9L+wCc/mZypQjm2rOUtjmLwHgQJDbv6gQGEgWCrIW5n
	3VQgyov6PebCzKr6lH57smFTxG7DuN7mlK11xMYzoESY3hIfDgBIYN8D
X-Gm-Gg: AZFdTZfXQy0kJLuBr+Venw4zUQannQ2jXQdG0C34Pj8bExUQOQzYTaWGAprWxtrfDiP
	p6yCzcd/r8cCrUfMFw+BZnyY7Csa2TW0Nz6ziOBuhHHz8oDgU/pvfKImJmsOGPYacxJFl2GdsOc
	uQvkTF8C7T4kW3xoMpFsD8DuhkF7BBHPw29gc8k3LXx/zPzDtze9DdJEUqcQuKJxQTb4kQJUC+4
	hoGTH+aK7gMAfTdso7MVPQrq/cmYMJIeAbcEHSf3J6aHIxoKekLcpwHqLBj3JupEaLmghzPJaLE
	Yo9Lvhjf4zw4U6JfSafIrq7Yhk/1xEJCeXX0f5OmdPAuQpuHS1hI2kaZ1iezZLrkQ9MtTddH3UW
	f2GtGoUVN6DUF+8TEDeYxbTEYwjJjZ87hYAWpdsk2jCOs/JvC80IfAmH3Qj+bF4oBaOQTNMbKq9
	zyVXv5Nc/o63zddtGm1jfgvSzXECay0j5DUf4/7fttWCUN/nq6UQJ/e0JHGLatpPTQ4x6GEU+sb
	hK/mbS/RuGSI/6ZHw/MLNkPlwTgN7FxUof2Ow+YK9oCu4oWtUv38vgZWR/CsqG2UXCFRXpV9g9i
	4I2Jr6rZJo3j6qHn69BvGAggyg==
X-Received: by 2002:a17:906:cec7:b0:c54:8ef8:123d with SMTP id a640c23a62f3a-c557700a366mr264589266b.20.1796803594833;
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7c19sm57894666b.34.2026.12.09.00.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:34 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 3/4] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:28 +0100
Message-ID: <20261209080629.24676-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

RT-AX56U is based on BCM6755 from the BCM47622 family.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml          | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..10635b056610 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -98,6 +98,14 @@ properties:
           - const: brcm,bcm63178
           - const: brcm,bcmbca
 
+      - description: BCM6755 based boards
+        items:
+          - enum:
+              - asus,rt-ax56u
+          - const: brcm,bcm6755
+          - const: brcm,bcm47622
+          - const: brcm,bcmbca
+
       - description: BCM6756 based boards
         items:
           - enum:
-- 
2.56.1

