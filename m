Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429507;
	b=rFfjZM/TO8tzY/ElU22MbG51Epb9ex5gKckcxXl19Zt0VXQnOBEtBWyW+xTBE7+dv74r
	 nwOQynlSjt3Ide/KFLeY6gPcv+O+ylCaBolmsaM6PYurvblgSTbynwy9qs/5CVvAbyIIY
	 undnU5V4RH76g2F5Nx9HUN1fYOmoH7Ba6kAbdQShvmQAW0T1tYAUQzQHszttkY/Vz+U4q
	 /Qgf/i3U2nuwrm209wHH8uFSaEaf4xpLPAbXI5xCXJdkfWwdHK42bTEOHF/ngV2+LYnqv
	 8nEUV39/bn5ZOs6d3Yf6igD7k5Yc9L2QLi0Gw06hRz8sSiLvbDRjBKdVOK6ollbiYZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
	b=lLEKXr+69yCtukJ8vsstp0oaeF7ql70NBO8WR1RUYuuWjX4W7rEnjwELWnJweP/SHz1+
	 Ek7N+cyRgDZF6C/xeL+gTrjaFd0VDN/n3EOJ+YEgMa6yghFKJvw3TqqRYTAEU9sdajrxJ
	 gZfQuaDKM1Ito25R1dJFThLSbmAIUnk93gSANvlwG9lx8WU5Wncm5VV7L8QGuKFvouRtu
	 Fdk7K6zeEIwrIuARMGWP8fPhBQ+tu2YvoZHqTBl5ogNS+uQjg2xTCsCitj+LEMbGYmqIS
	 28Mukd+xd84qPB8elV1AoetuPpTLTaJxs3GYqRu4IC15LESx/00syCVt1JKonsnT1FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOWzk6Wm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9966A606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9966A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOWzk6Wm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so2839381eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429506; x=1798034306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=xOWzk6WmHwpGCDZDRfEj4lXV1DREtjsX5MnKub6DIZpJewiss/q+2fKAh9j++764Zg
         BBhWlM7/lgYFATJYYvG67AGl06xhLflABKDIviJOqZ7+p+7PJjXG6N5fjFffx3BLWNth
         Ff9jy4vq25zOQ3oNFu7C9DCUuNCG9f2KblS78HKtTmMJh9QwGZ/kCVgL76tlxq+u6hSV
         FNVejHb/ibZ+WukDjqy+r3U9yQgojJzG4wLRk87cYOtMeDeH4PFxKrZSjcZfo32oVFFi
         gay48xJdJK8L+tGLy/tZDESWv/7JKxLd+S2JjZs9eyqXF7vInehLY+GiidFFzgqXLVDW
         vFSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429506; x=1798034306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hASlI1oBXe4zVrIAdAuEUFCPHazp9ZNeOlvldk8UsGE=;
        b=aWzdYawXhJ7fQIzuP6samZyq3DHmbU5691g7velhBFCrCPhMfR6a3T8BsCekPTwNPk
         y76e55lMOa1UJVuY4oA0UBRwJHDdZ6w3rIL5dl2DV1MQK6aDR1rnF6lOjwcIQapqyuLX
         U1u/Tt6Zu5Q2N7ixpgoHPVknQNs31YGbrqSBAoaXn/FwFvrqmK1/sHZ8ZhWBuWoissv0
         oPsxRBZ7y5N1jmFEpf/VAhLuVHrQCauJE4HL5AFFFdvrr7J9YUBViYHus4Cia6mIwFMS
         1fPpFtXIfWStLVrEEoyrozxAXMXqRj6HVxavVO7SPtpwDMeIolJxPAuT6HIfVi9TCGUg
         RpDg==
X-Forwarded-Encrypted: i=1; AL+hErEKtwItN9E34Luqga3884U99+O0+iHPtc5MIdQFF13T55g3yRA7kvDtDRgZgmijcJU9FCLgGVdYDkYzAH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxWszROMH0e3/6/Kg/srb+UkxAJl7sATXaNA5sJaGJ7oJcvAR4
	cROejBERzQ78jXo/7mekcxFev5vdRsZj7SjjZVpQ5p35ON0+mW/nheTk
X-Gm-Gg: AZFdTZe1gowmpqVdxXBiHmaYCnFAjp68hGxQm2KA1jZJ/yFXI/qL1VskWWhyMpo4cIm
	i8Px7WYFYuerLvSIeU/HX2SwOJBg4PJMc4q65DygCyw690zhUsfjEMHRVv2wWiiKRou59gJb7F8
	Xua58AUrOQwlic70DQmToiZZGJgb6XzmDd3MmJSfA4Pkc1MlhrpSj2zhcLCdTd8dZNNYtcywLIA
	kiXlZkH3U+dTN9QX85z207bNbB/57DBPj/nBglcskVw5yThXUL6UW27uP4PLKLEs8PYxRECcu51
	BQn5CW1hrgBl/Ev0yX1UhJQ6zksgUQf1h5xORD7MAGfWTTO/3RkT+4EBxhNICH4Kqoq9MZKYQXI
	XW+Oq741D0sDmUpVVfz0OEYbhicbOm9YOKf3jTgQZvphdfPxRgV7bKQTqN91MGf8tzArnPEiNUE
	VvtCL1OXiiFln0wNXvxE7HOzpIa3+9gryQ48HaON/5E6JxagZlYCMDElZiUPT+WM0d3qcgSGUIi
	FrfcpTLeIriGUasZ4qoma7zNexpVdJsDFMyzg3dqpXki0g1HDpLal16f50kp3B86/Ipr/nEDx7r
	TWoGr3l61RwlobF6a85ULZCC1NijyDcdF397oW0uK/erCbQX4rM4TYuGMX1a4u31AVj0i6uTYPx
	eTvM7zQNmUylMLyJSKHqy
X-Received: by 2002:a05:7301:fa06:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a5734c272mr2805557eec.1.1797429505635;
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:25 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 1/4] dt-bindings: vendor-prefixes: Add YourLand
Date: Wed, 16 Dec 2026 13:57:54 +0000
Message-ID: <20261216135757.2179563-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216135757.2179563-1-weihong.guan@gmail.com>
References: <20261216135757.2179563-1-weihong.guan@gmail.com>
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

GEDU Tech (https://www.nanocode.cn) of Shanghai makes the YourLand
CodeBook, a laptop built around the Rockchip RK3588. YourLand is its
brand.

Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 20a3b24319..aacef48553 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1981,6 +1981,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^yourland,.*":
+    description: GEDU Tech (YourLand)
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

