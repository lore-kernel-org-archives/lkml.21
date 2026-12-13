Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161684;
	b=oHIYC8uuwZ+fYO7CkWgFJZZ02y+5CmugJ5u9DzEtwlyuqINGvC5q861UGuGFu5A5gHPW
	 vnA9uOb8tjNdVHc0zBAd0+9lcU/bu2fsFL9sIvGPSxjCZBjI5/UFjBO+x/VpJkmblzFJG
	 /U1loT6VLBFBlb0Jv6A1KtzipVfX5YvfnJVoq112VcFde4SmtbP8DPelUovoQvQkVe8KV
	 ZRiDcVgHdBFhBDfNK7DsjnzJdznCInQolKCJVDxDbliLlFCLorOCFU8NMnS1/tXgTPJAw
	 HyTHZ4otkKnpWWJXKdc0SpUYxu7g1irtHhj7kZ8gfNbh/wUCYULaan9IlwoOzGfsfJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
	b=ePp79VHa0hvtweYoDRRi61b052CaMxVwqCII3ruviBrnlCDoFF25fQA9Twt6xT1W7Yjd
	 2gPndhc4Dnxx1VzZGFDK8+wGmabpBjTq98RQNkXVixylfxKg3yXKeUs2baW2N81An2lSF
	 6FYJgxNqQmH+wVp4oi6ca3j/fqsr59V9WwfWqis+823gjvOSA1Nk4VKyTGThEnAdPhvS4
	 PBgPShQoFNrBd0InaqTUMO9i3EPD23QjZBtCDUQ/xpP07b15WJB9wVJGv38tka1voC1ww
	 hbnshgc7LGtk1IGCz7cDxZozRXXDXbr+quFMD9sTr6kICaBXl0TLruWPt48YKtTzQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DCB606A69E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DCB606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV2s3YS4
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2584062a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161683; x=1797766483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=UV2s3YS4LhU1pFv2O/t+9Yze3kE+VcuiO/ypcWsZgTs9sj3rcQNp05nNSXVllgJ5OE
         AhZGzyGr8f+klqmnwkJx7nNWHh+XdiDzEvHXMvC6+M4Fxo6GiRIDRvcCqzBbku+4n93Z
         y0QjLQWZhtG8KgQP5UK4h8paPD3K555+PYqN8PmAFc27PEw5/rxtObnYrb35s1FmAH4B
         xdR5dgZ1QgXdnIL1QJCD8N6mPESqJ+dR3ft3ghW2KSCthniW7scwuxcWof4bQGBX/lSw
         gBnusD3akLOuZzogCFZvTpwrBNn6LmJ0mchR9pCRnG9oSOyQylM3SFAkVZoBJxUV9rf4
         Q9Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161683; x=1797766483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rm2vUZYUbbDq0xIdEa9a5cZPLdakHwk1IPtw8k63DHw=;
        b=bXOCwZzSIeN05DYEW7qZk2r/JS4h2YnzfrXQJkd2WCzkS2Cj0m5lHQQ6P6YjtuCCr3
         /cdOn+ffh/FNArUPWYHQccC7Hez9/ZfTSkFOj7ItDMvn5hNxxdHbOW2B9N7OqWRuBcy6
         8AB8GrUPZ+TQtqARqhnjbQBH/JHul5V16Sj7K78GYOskDsgmlrKMnznH95euyQTxxoxf
         ZcKhHMnZdANnod5SFo4OkU+dhAR8z/OLwTqxhrlZMIe1FHR70aA4AaF/Brl240UpCsXg
         2u4tGbekh6PGfs0BfNXAZSMDwUMMNzmCQPLmyqYqwmlljgXaupcwQSTyFH21FIQgTKlu
         VZ/g==
X-Forwarded-Encrypted: i=1; AL+hErEo1o0n8zOr4+jQ+X3UI1u7mq8jxIdjM+dhaZraAadDhkoHB/qQI1bwaBrRq2yndqDvWc3WGCreZ/0qBW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ZMT5EludGe50h2ERLfwBjOcIryNt0qpLxQQrutS1Edftp4uv
	SeTj/aUaGbQeJ0x8bdb+NwD5+oztAsh1onJk16wX4WrqCX+F8AOqywg0
X-Gm-Gg: AZFdTZfrt7ZVIw+t6FSfHNIvL+Wkh1CCnS1o7ryDwMhKZGK6lLRHLiS59SXvQ2jKDeg
	8uyDycQc+NiBaoVZcghIsqJfCNWSLZxGHo2lYFqr/JbB5WR25ybS+OpFyCgzFsM5iNrvi4QSOwG
	gIhiX2kEmEfkeM8Z7fa93bXFeVYZy/hc0uhsenpU45ZSrF4aIsrN2ApxQUqgSjwAQq+6sOv2f5d
	qKp5F2B2Sf/se94hC1qDQaqKrJI3/x74jA1YQa8KAG8VRxKhNyhD23k1CyWL6UO6/Vleu2KWZC6
	a5AyCult5ywAZKqhA/w5j/f0QQRiqBCkHN3RYSeIXPkZFBg4aWqwhi1iLoNc7l/qddF6N/hm7S9
	O4fgcFoUfF7O+D3RY401p3Z6DrQJVkmrc2jyzLm9hMNcbP44b1oYm3WL/nIl1/mAZJwfpvgY2g7
	+NK77JL4+mFJyz82k1DxOkp3mHXM7v4poyaP93kGkCYjuOkfgpV7fFXRl4D+UrG9dTyq7FLZFfy
	RK7J6x0g13bQVIA8Il17ODk6yU8pnfomLof2+Fiw7Y9pe4VZe9GT50kKDSy81p11XAsPVqfdz2w
	eZ8X2hTy5+Ou5TBMi5Yi3+yUSpKaTGAgCT3aQzkDHZx0dok=
X-Received: by 2002:a05:6402:4596:b0:6bc:5423:2976 with SMTP id 4fb4d7f45d1cf-6c36887845amr1723780a12.2.1797161682496;
        Sun, 13 Dec 2026 03:34:42 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036535a12.19.2026.12.13.03.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 14/25] ARM: dts: broadcom: bcm47622: Add #address-cells to the GIC
Date: Sun, 13 Dec 2026 12:33:49 +0100
Message-ID: <20261213113411.2139181-15-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

An interrupt-map that points to the GIC needs #address-cells in the
GIC node. Set it to 0, as the other GIC nodes do. A following patch
adds the first interrupt-map on this SoC.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index acaa19bc858d..4e9fc2a85b26 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -119,6 +119,7 @@ axi@81000000 {
 		gic: interrupt-controller@1000 {
 			compatible = "arm,cortex-a7-gic";
 			#interrupt-cells = <3>;
+			#address-cells = <0>;
 			interrupt-controller;
 			interrupts = <GIC_PPI 9 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
 			reg = <0x1000 0x1000>,
-- 
2.56.1

