Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528763;
	b=AgLYWx7FEMl96OnT1GBVkW2bEgRKQ4wksnjMP72Lq/d0nDL5cxlN4Pxrb99snYqo2wUT
	 mCjbZDQ4iVFWGxWd2mgac31Z6NXNT+JZBw53oFIymqlbA2iEpDH43BlxNbKxuS9X2pWxT
	 c2D5jKSN/1F2MVddD5PyFZThOAfts1YZ0cd0M8hgDryzNaxT9bF0jHOCj3zB5VXfi21RT
	 HIGIWTW67AsMTzdHGVys/BqVLqpsUuI3Umcxs5qHRwkmqxzNGQxfTtkXA0SxIZxAXrx/J
	 e9doADoMpKwtZKcqCUnEZAzQQdnpVonGDncovKX28ukcH1s8vXJl7tKWsKjAVpPOtGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
	b=3Rglzb0pkvCu1ojLSmK/ykC+TDA6bFQZ+DwS7U3ARTZKfiOAmfPkS0tYrsvx5Kh75PA4
	 FaJMf45oLyApsrzWXhOvN5v9YuMVU0tIEvyJaFZ3hVVtdYx2E3RvKTRY4ajZs5qg5ajbD
	 FKzzH49KrUh6Q7cnM02F3y8hdAUfkSHEa2UAc+pecxN74h9bPiMp3XnTiqP6Nx83kgKlF
	 1vPlbsQWqHj/I3oFFeiYYBsAARdySDKkdgri50vRuYEnyLkjOIMU8soj+veuk1Iq6CQKG
	 yDjvcAK9CF7sFffXKGDUVrZopnqJeowD5EdcWTVqmuqA+eWwIN8T12uj2qOvEdet5vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8rBKg5H;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4049606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4049606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8rBKg5H
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4422272c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528762; x=1797133562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=W8rBKg5HqBB9qFLinMkj+Pwd+9wWIWds+DIz1XCinXw7ajVTStl5Uh1Wac4ZggFuu0
         Gb4eMkjH0WzOAX+te/VPv8O/QgYe6S3ActusZjeqO8BkekAXr1WlpR4W/ragb3d7AzQT
         bglp2gdBGo8a4NV6tlOm+JpT7jfDKQNq4RTyqXEpnrs5/TwMSiqzibrH0suuu9UpUPfr
         Sd5wTVl1HLRsE/V7xDy0qoro2LD/JCdVxkkJBNyRtiaFeqgQ7QeAXWD7TNl6ymtz2pOr
         +f0qG2qsx671TCpNK+RDHPFB1k1GTXKcOvV1v9L0WbitRZcJheVYPcJk5UhhrxyZmcvM
         cy8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528762; x=1797133562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWr5/cRttVksASR5YyVqnw1TbJ600p8ZRKqnN6T3eeg=;
        b=wkX+RtI/1tnpo2iwnkl1I+yf8nl5RwqTxtO9FfjJqIae1VIkxmcvEirhILEnrR8TW7
         YBN8cdn0Z7YEI9YYJpYWX5cw4Rg99bNba5JHrkD2hMk4pcxXrHJwXu+bqxXvNU6uc7dQ
         x4Lnp9IiYFI/ci6QH54KDmnKW2iuGdg4UXvkdtP7Lo3lKpYYip7kz4ncNmUV21DBo6eH
         14W1jQDqpr43x84f0MASlH/MDOI0fcwfvSQ6zdYuS2FuBxWx7/EAfcfm/8b1v85DebDa
         eQfPhB1n8B4eIDWv3wmOmppW3VAuqGE4+Y4Swljb3gK1SgjCRjqIbpbDBZBAUKbsF+eY
         vlaQ==
X-Forwarded-Encrypted: i=1; AL+hErEVxkFdkjjJ7MBxFMGl5lt68/GemNmibCG33Ov3vb6c4dpBhRMTrwZgyMfg0B7bodPOh5dgU4vl2XU5Ya0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QfJOLJmyqkNtqBHMfw+KOtz3Kqgx+hHpRTo3fNicCkh4X0CAf
	B4PyDslYutrcTx001FCnoPH7QSB94cC2mx9qmaE0m0oTkzulBzW6hylL
X-Gm-Gg: AZFdTZf71cXSyNlG7+GvqqiRVkuhlQnAUdnyJSSjPD3SPCPv46OHoECB2JIrX9utAjZ
	yAA7Wj6+UiNM7jsJIFlubsFq3yKSj+D2jynFNnwztGT58rIRZhPy+qaYq22a34ZKwL+Vl6OK6mb
	8Oze86uQVJ4gkcJP+laFvAMUfQnQr9BLElBadSOcBmaKqgd/BzlmveWZh1B6zpkSLyX963sdpBI
	toQgELBS0koCjCNybIQ/ktyrIji5BFOu9PYDhZ0Q2ocZbC+hb9k+sT+su+see+Cyjz6hCNVNx2z
	QK6gw9PREx/JX/AnEJkDqBtRj2KGjLsZAkNoS97ICn04OPPMAn66q2s/yDqDjqmahAS4luLSyHJ
	mjm9OowCoW77PWotVI5RsJAF8MFgRMlivJwm95BMNBQ4QSgKEp1ErD4b1mTeeo/HhbIHACYx7xU
	rf21SmfS4fzaxsxHloI3o4wUsMUrpRMcP/F3xCQQqlliPRXn7lKGvQhRk2HkQOsleeZrQfmpTH2
	du+U6HBGeeRJmO94kmz00hrr4/AbDpG9PwMSlLoD0G/sQQ4INTA5f/dpewCdHKjFjTqexBtHyzl
	pbJiplwEnG87WcZ+FFgSlheFw5Jvs7i6Og+h6Pk=
X-Received: by 2002:a05:7022:f50f:b0:1b5:bdf2:e1b1 with SMTP id a92af1059eb24-1b5d70e8badmr6141574c88.22.1796528761585;
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:46:01 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Sun,  6 Dec 2026 11:45:44 +0800
Message-ID: <20261206034545.183825-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi
