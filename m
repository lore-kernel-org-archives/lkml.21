Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803595;
	b=ONnPoMUUOL7jZ9O1GppHr9s/PUjEjbwN9OCR8r7oOIboqOSf21WkuFY45nqSAoGYS4PP
	 mAsC3DTIIxuj7PwUOCT51hzShsEC5WULw++gBjRilBGRz9s711YXqfjA7FCl1ss+c4e0X
	 6XhrOXtZ3mQN5m5os3KUCLLqiN66+irVPIYQ54kkK8RFlIVYgpqsz7R8hs0mUrYZ/xgRN
	 B5MWoCiA7eKaxzMFa1Af8jxnWCTY7HfzmGiPalJhzbO7lq0C177mFjzPlRsUkKOR2A8KJ
	 AOsy3XB4IWvLlS/lpsX3R9FquVRjcU/TOL/L46BlF9ohYCKCGszOVavlBsYIyIsqs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
	b=2V2QFAjMotL+xIVp236hIp5IatCMY89X1R2t7tiaJaWvmUp6tyI1a97jiPsNo2cwc9NN
	 aPTJDm7puy1HL8j+ZPKEjEyqjqrpOmR5SbL9Qd1tJXFeT/ov3C76up9NXbOcVTRNF9qgX
	 TMlq3MoMdjd4rg1BYQOFHqancwarAlFwIbl5mj2WbrlyXpuPmjkytU6j10tN4T5XSfyij
	 2PEjZvNP9XYK3mI8SS88qDbXW7TnHC2NoYYwX99hsOnfXJok4pOtZrZ8FsrcWcVxYSHbn
	 EPo+NPklPrvw1y8OIZt+OcPcF0WLfBIHzZnduHiMaQy3/br5KtENxzp+5Dc+BbK33TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivxa20ET;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD63606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD63606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivxa20ET
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso751510a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803593; x=1797408393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
        b=ivxa20ETRErs/PWpQ10pWGMIotTBxT3q/p6xc+Hr97zVq8CZFPw6Cs6vyvem9745mX
         GGTFqlQFizXY+S50dN5kYnluGui5HVzKH5HddEoFCV1P2LkzRyNBn4hhkEyNhexbofwg
         RuYeRVMoFXYwXzmbLbU1zAUa5v4a8bgun0JjxoSSIWQro3fZ/Voji+UzZ+coR0jlU2fg
         ysU88Yz8WSqU7ZxyxOpCmkw5w0ghxMNHAu0oFfLsC9Vd6j4rY6oGtMBTx2B0eDirvVgP
         cB9zEgLCG33CO+phf90cH39etXt5lCB/XMrfyjZvXTSSLmDzdUWEqdhR4ESFdHchy692
         3hDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803593; x=1797408393;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wqMvfgTgMQN4NgwNhggzns3bLjoj/53H4Juon/HGJhM=;
        b=dG/S3ZjQeSkTle+eiqW0zyVpwpXbW+DkW/5JcKQSQxo8fyyyuNbVBwS0H5RXBqa3XH
         evnN72vXRwKXOeFxRBYXZcDy/AvBDfHVp8pgc8Z4WsGTxp96qV0PmfckeBM6vNEhy1ik
         70/evVRGZ9ZCbpqDgDKKR86hdfZdP85wgD+QBpb/ns7SEdYdrThEvVakFtgvRUMqkBy4
         9Orx+TZKBWi9nxvjn0U3dLipDLXhgQI5cFR7qLNvb4sH7fstwYzmuhrjvqOwJ60yjcAd
         etmaahNnpFD3rrXwSMqmQ9rJ7dnS738Sb9hZgLOkrN4TkxKNpjuT37PIAk++kyNmaEyz
         9KgQ==
X-Forwarded-Encrypted: i=1; AL+hErFePfiWjC/7z9mUhfw6kxgQn76S6MP8qiYgZajHmcVxGCfjZx2yJCluhm+jiQKQN1wMvZupgHYmwlkZ1T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTmBI9lSnlydUEPxLiDKHQkh0ZoJRiFzhhMlkrmmblB2e/DIOZ
	hK8FzuiyBI/dvTcUUzNWnXSzdzSJIdEGNn3bBpb3uCQaWOJuvQQG/qkT
X-Gm-Gg: AZFdTZcuZCNVzsjNlHEvc4JSjlA34w4wK2tVlylTM+7/MovjOxvzsaRwGDCROfMOZ1s
	GIkBBM2iUZIFVHf2YxDmgLEGIKQyWr3bO0HEMuhiNdrwjVZAdRdw0arr0elfCXn3L9mzLHA5ins
	L1STedUG2SyvW4lBk7TzA9LrcWB8Q5wQYWulkmeFT9GXdBEuAhfHtv8s5kpHlw6qxxU8q4+rCsB
	1HU4CBkzYa7/kbkjfm7uN0NVxcOnHnG13v1sr+1Phac91KLZDTS1TTFjohxqtd6znI+0pctV0+v
	G6oapCKXGHeoEZuleRofTlEUjLIjc8cgG7FkIGHoaBYcyqY3gkSun6ze2yqhi8WLLtp/mTGhTqA
	1CcPxrBLaFmPlojXRffOoNyskydzJilD7apXZkwl15qUOt9P+v2ofBcIkPwftJVfT1sdF477Dfa
	Vvbd6gAr3CGOWeGOgLbOHvsJPH7WavS8e9HdF2fuyEdwFlGdAymtH6A/zxSpW2yUFpJ8AyxvRlK
	Bqfi3NRAZvi5PwpGVLOG5WL3E72LdH0P/YEG4RY8Y34raWvyBEicyYdTFaZOYfAU7BqPLQ5GYzr
	tAuUlU7JQ1UX84WT0HjvNLn2QA==
X-Received: by 2002:a05:6402:2747:b0:6bc:5f9e:cf0c with SMTP id 4fb4d7f45d1cf-6be65dfb3e5mr1039569a12.11.1796803593133;
        Wed, 09 Dec 2026 00:06:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662fb56sm499059a12.11.2026.12.09.00.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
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
Subject: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Wed,  9 Dec 2026 09:06:26 +0100
Message-ID: <20261209080629.24676-2-wafgo01@gmail.com>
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

BCM47622 has the same timer/watchdog block as BCM4908 but a larger
register window (0x100 instead of 0x4c), so it cannot fall back to
brcm,bcm4908-twd.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
index e5136a37b0a3..70d034ef2ff4 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,twd.yaml
@@ -19,6 +19,7 @@ properties:
   compatible:
     items:
       - enum:
+          - brcm,bcm47622-twd
           - brcm,bcm4908-twd
           - brcm,bcm7038-twd
       - const: simple-mfd
-- 
2.56.1

