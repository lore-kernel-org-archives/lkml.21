Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790102;
	b=yJStwOyhm6MK68SVqpi/MqKhsjYyzq6cbbrOcBKgYLHtjmYUxOzIe9YGy/swMi4xvkbt
	 Lr5gKOXvmJzcVjF/3UuL9eHC1sBRzJgXoT7Hr23CttdpD/TY21D735KchXW51M6y+pPP2
	 pk9cVcrClIjeOxLE6QlPVqbq5psV6Bnpm4Typg/NlGqeAilNUbvGXfX+a+D1TB7CKTFD/
	 wkdHz6OkmTscBv1nNy/bOPECA2+r1nTw6cVGsiZF51uHAwF2oda5DjVhdIdJuIjQwMAf0
	 jGjRjQ2IzkHniEmpfgFH4VfXSxOkOjrpg0Ey+GyIw6z5TML/LFM/un9s8FqoObO7ztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1hMa2BBNG7R1DZq9X64pBGKQxWXGB18RzmNEIvg4sVc=;
	b=Vz/T5SMHil5FnID+cfPWjjfQg0J6iGHhjHyGo0IM9GGUCZUAoRNNEA4OpUzDmDuvy2ML
	 Ejba1+WZ2ZV7ep3bcZniJOQs7WqjYUDMrd6nrcHG0haM1PaBqUMQAT7T77xSpVaNz37JT
	 0DAGv23vOrD1k9cB4bwTvNBxuzY4NX6L04lYOSBRIPMmC70zBGMg1Vr/plsQpwT8JFyRT
	 2XtzcB/1d/mFgeBT88DbZls1zPZPLU8wXiWPs6JTD9rkURT9C2MxKkeWhwiTCeZex4att
	 FF+Ri6YKhiVHql9DpdTKphFkcw5E22dsdBVZ44wIer4REqwcfz9hfPc1G/XIHb4i9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pejy+QDQ;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E46606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pejy+QDQ
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3bca49451cdso75026811fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790100; x=1799394900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hMa2BBNG7R1DZq9X64pBGKQxWXGB18RzmNEIvg4sVc=;
        b=pejy+QDQHBfxAigiv8+DiMGQXI9IR3Vb/tJ0TEnpKoWDMXNrvr0G+3Luf2U2ZKXiIa
         4yxf/qHK9KmK7DgC2Kg5B82RXe6xnb+B/CD4EqpOtoT4FpvCWEIPNpWUuV2Zn7WdALkj
         ca996YrcajBq2FP+AIObaLrCRkUXlm8FkQnvRjrP8ks7+CQDfi+JBF80FHk7atlJAV+d
         60H6z5qI1xKnytsaz6Z4we3mI/fjhkdeSD3azO71DDojfHm3/6/7Dq6xOorRNshE05Pu
         n1hCkxIgkuv2PbdrlP7+siJBLjMj+1w8UioItY2YAM06UUZIqKnsHLELwgBcEXokxFQG
         twnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790100; x=1799394900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hMa2BBNG7R1DZq9X64pBGKQxWXGB18RzmNEIvg4sVc=;
        b=IZnRKbx2v21NnVlTqhbZCDIWNQaYJXofmxkM+K58MArYd0Qw6eObprJSjU2J0uFnqs
         ARriOYarl7gNMaF+w8JneSTeB2L21M2LmDSi/DoDQx3Mg9cCQwzUA+/V/dtKhQTEriNP
         i6Y0KcaQ4eR/VCVd2GUu3604jiy4jljs7H8/k4zID06o0yvCfm/taY+YIYt6dlXL1w92
         SdexglPRTULva4dkEN+JWB7g1jyd51TJ3tida7t1qGaGTH9Kq+yqJXUABe9z42D7lQcX
         gLsuyWLXOqIJ14n6PADKdi27TJ/pz1qoLfvIE/YPoYBDT5eyXMrGaKYW10lFFgkBKXbF
         P9/g==
X-Forwarded-Encrypted: i=1; AL+hErEBik+mqJg+0deT/cIDqJyGweH4coMOhGINIJH/X3+SiCN+szgRyvV3x33+sffAxzLkV+mLTj6zLHmpw5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1rc+88A6v6quZWFzwWbR5xJZXQVjcZaf+0LAT47jse7xVn5sU
	lORyaCdRjiNRHjOPzaVLyQrKALGD6W6y1uAYkBc5fUSeA+n4HciP3HKvm5SI5PnQKkUOyg==
X-Gm-Gg: AZFdTZeeUe0XwvfxfyHkNPalqrFQ0TYooecMVwbi5pEV/AjDImmF/HILXBtyIvw3QrS
	ssp3luIKyUhkp1X4et+KxEo57YnGgyfznorJXGZhH0Mp6ICfEkQA8m6jkQ6eHXZur/GC5YsXOle
	16kZG2i3rVwJKHKaI8ai9Kbg80s0mbztQa7LYRfvxrLvfQGMQIV9wHbwVjbSKVkMdqmEOo4u0YS
	WrbK8P3DBzgug9+QzhdidqI70b7blHooXFmoDgH+TRx7GUWUDeC6L5J2grOWqbkncycIy92tMzR
	qBOisQa5KUuMMchTsiYbPus7Y9kp2cGdieB43hSgsm/MAnJDQymZ4i3bx9VBv8OH9cuv+ooC48X
	2uc81emwlxGga9Tg1clGYOKkyaoj/ETItur0npYDugqMtleXNxFy+0Ye8mZxv2rW+pnEADUNw0D
	m0zVGYaqzboYg0h7zKehLUKMhwDkHiyvSiBDRbQ1WsADXBTAms1mTSy6aWeKRkUpS/0qsrguqcx
	NRLYokHVSnxP1jK/urfS+SoSsvttVacaPm7HdQzeak4+bHQoa3IQdF2sDMcIUDqVBdD8tVgf7T8
	rjJ3bPVGv8xlcvwraisVPvCuOxGJO5sm1cAkK+5G54ZV6hAaVE4=
X-Received: by 2002:a2e:a98b:0:b0:3ce:5ca1:c55d with SMTP id 38308e7fff4ca-3ce5ca1ca66mr15169091fa.20.1798790100187;
        Thu, 31 Dec 2026 23:55:00 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:54:59 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] regulator: cpcap: return invalid mode on read error
Date: Fri,  1 Jan 2027 11:45:54 +0400
Message-Id: <20270101074555.88-2-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101074555.88-1-liu1298662399@gmail.com>
References: <20270101074555.88-1-liu1298662399@gmail.com>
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

CPCAP's get_mode() uses value after a failed SPI-backed regmap
read. It can report NORMAL or STANDBY although the mode is unknown.
Return REGULATOR_MODE_INVALID when the read fails.

AI helped review and draft the changes. QEMU injected a regmap read
error without CPCAP hardware.

Fixes: 0ad4c07edd41 ("regulator: cpcap: Add basic regulator support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/regulator/cpcap-regulator.c b/drivers/regulator/cpcap-regulator.c
index de34f73dcc32..ea78e0a2111e 100644
--- a/drivers/regulator/cpcap-regulator.c
+++ b/drivers/regulator/cpcap-regulator.c
@@ -220,7 +220,8 @@ static unsigned int cpcap_regulator_get_mode(struct regulator_dev *rdev)
 {
 	int value;
 
-	regmap_read(rdev->regmap, rdev->desc->enable_reg, &value);
+	if (regmap_read(rdev->regmap, rdev->desc->enable_reg, &value))
+		return REGULATOR_MODE_INVALID;
 
 	if (value & CPCAP_BIT_AUDIO_LOW_PWR)
 		return REGULATOR_MODE_STANDBY;

