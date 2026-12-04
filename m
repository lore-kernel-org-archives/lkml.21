Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388345;
	b=LvMlXFR4il8E+dKXMvZt0JP+C7kC2OppzgQ0nCneE8+9VNf98IxTus2v7Hxx+fH+DwHO
	 MEafXarFpFSMq+pjms4/Vs/inIyqMyhDRu9wDFRhQHfUwVlCm29+lT2nGN94+Lm0WshbD
	 SDW4vUyA7zroZsV7RpjEeU5VkwMPlm8jre0Zqs9iDyfHaN8ZwaYKVVIwObs9A+byaD9E9
	 frob4ZeZHI8+i1+T3rNozLr2VZAX+j2FOlNQ1pCd7GSD3/57oCCPqdzkaTDZ+SnAoTcsd
	 zXfol/JUUnYOsp4squRIgZsS31/m+evbiq5fX44MuYP3xpEdWIIpFl4hUCsKs8+Yo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
	b=4G8mutGAE6/J3RprBhzc8f0JXg1rKELJi3GrDg+ws+pDGuJjiCB3VSzclf9D4vbQiZvh
	 lEUCjGP4QdRIGQuI5olqs7FXoAQ2ZcXrZ/GqRqRrkiECGvNyAuz++2crBtI1nZIMmUwDQ
	 y0I/cx8aKxyKEpdW/d5vvbrS6YBLziFxFD+8mKT2ubzGb2+gQ2+QiYcheSfQptcQGHz+0
	 JGrf/0elUjdydHfoon9+TzjFKXkeV27tRltZs71yLXbdevvVfyceAhCoAPM3NU4af4NHz
	 c9zVflloYuyoBb8+hEbBBvq/lSGdcVU/EUokGneEfHwKW27vJgN6GWfyBQun0ImsgdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9VNFeof;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9C3606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A9C3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9VNFeof
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so472359a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388344; x=1796993144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
        b=M9VNFeof51ANd0g9t2iElZMqaAxJqiLzjOogikSdnGohheOui4+gSm5fouLilFwQPy
         0s+3OI2Vl0D0J6PFA8a8NeyU/PrY5DOjs6eb0oNMrL6OtAx7KQTFmhzzzNN7H+WZXkp/
         2+dfHljblCcuyKR/KjxMQPOTw0DHyKYGC1rPepqnjdVgHM0/YIPeKFjJ2747Sh9qyO/k
         qs3O7t3eSlJYnu0/BNqA8rDZLTJpS0/IRE+auuVTiOhGdwatFWAfJHhMINKHaCHjta3L
         1wOjw8mjnthYyR74pFF7s6kNFaaE/78QbXWM2AC08pRB8YVF4So2onbgiBQRRRIJBXx9
         /4EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388344; x=1796993144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvS+k6KCeaCdXvPIF2HMussHaR8nvI8YBNmUKTSLD1Q=;
        b=JrI12q4BXo/YxNrEGpd3BapbevsqFQuIMyVPhtP1j3Gv2PdVtZYvgqfzk7UIu8apg2
         hyW0t+djaILuTEhqlUqFH8YuPemypMtKrZ7KcQj67cmyOyBkJEb6KbqNVC2YK7/s82TD
         yV8W1LV3QDuz9qzBjKsBIE+K4So5uoAgCyofx6nsF78kz8bUkVkLT2enB6pbrtpjLIMy
         0/v4WMdAh0538EyFE69He+MMdHDv27QZkTNXIyhLgbjWUTs6xdvFThsvLrIHCS8bEJGD
         6Q5F2DbVZMDpvukTKVocAI//w2SH9VPdZmmkP8e2d3CL9qJ9WTlLQBNrirE/x39FKRse
         QffQ==
X-Forwarded-Encrypted: i=1; AL+hErEd5VvEaImYgqncBgSyfNOaP78202gFbEgSrQxKToYLHhuhEd+WWbzeuA3xjD4oVXy37ffnRqUlo19gF2k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ7GvMwg+2tCseRpd6tRgA1Tw2kVAsqs03SGjYncAvP3Y/vTd5
	fIgY+USSBnEXCUp3JKDpmgfi0HMTgfoTyVslCBkJVxYKb3GldebB15SV
X-Gm-Gg: AZFdTZfHAUeYAu/xLwvDxLuHK6lUN2j36lDbSt00/Dt5twOxVwMqtG/ZCeXx6bXXOol
	YKhUkv+c5PwlouoOdzOZ3DUK/oGp9sL9973rCIGgmq0BVY1pc04JYZQv4yjWpjI+mefXUsWcajo
	rTayGHhzLaeaXzSEb3vbZHxt1osubf18aKUrotib3KkF6xZXSfurFsERvgrFoZc4FUlLHrM29y8
	JzyyABZ6cqbJAe3ILe/d40wq6VnZTv8Royi3K89SWpS8Vcha1PnX8mTWyYXZTHv6oSdlYco03ck
	HBa9Kth78KqutOTAIDKoaVQbgiaRwV6BY+Panj5QhIP/wVCO52hhUW2lnVH/gaOunZy7neG9sPi
	xQJzrOiIpLpkPmRYQZvMI9Q+B8ds4TAvF9gHBuENSVKrGZ2//LdgOBTLJRoWAJyH+4q/jIgEW4+
	r7pLHoX5mtYvBSK0IcEc0y7ATEgaU/I6omSRJtg4FQYT109gMULSoEx8m/vz/sNKBf+aizW8/aM
	Ul32byNU/1QW8wr9EzO3iaygDi5dIsRgi1qhDvd4p++C0nwLkZ1LhYXhL/mZdivWLZkCLh7jkmB
	Y69dJmvtJBM3C8/JK7+tt1lnWBNpXHxF0AIsyJDCLd5E7aO2AVwgHLkwS/1o9msUCoNMxVxg9C+
	XQw==
X-Received: by 2002:a17:90b:3881:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b5e064f71emr1351394a91.55.1796388344087;
        Fri, 04 Dec 2026 04:45:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
Date: Fri,  4 Dec 2026 20:45:30 +0800
Message-ID: <20261204124531.80365-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204124531.80365-1-zhiqizhangg@gmail.com>
References: <20261204124531.80365-1-zhiqizhangg@gmail.com>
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

Each JH7100 pin group is documented as using either "pins" or
"pinmux", but the schema only described that rule in prose.

Encode the rule with oneOf so binding validation rejects groups that
provide both properties or neither property.

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../bindings/pinctrl/starfive,jh7100-pinctrl.yaml           | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
index 3f14eab01c..f70e2e5fbd 100644
--- a/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/starfive,jh7100-pinctrl.yaml
@@ -154,6 +154,12 @@ patternProperties:
             description: enable strong pull-up.
             type: boolean
 
+        oneOf:
+          - required:
+              - pins
+          - required:
+              - pinmux
+
         additionalProperties: false
 
     additionalProperties: false
-- 
2.54.0 (Apple Git-157)

