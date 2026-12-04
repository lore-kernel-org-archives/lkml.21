Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365016;
	b=BsH1iWl7h2bRu+QGll9rBQlkrDmLstV+Tpq1y1s3lN3t/FQ6RLZNg/eP/dwHDsbhoU7e
	 8g2bdjMbW3Vf4myYQbWZs4a6J1cAMynX9mvtLOGEI83w/46WgcKl4WaiCRfLT9oK4d/SV
	 bkromgCE8WSzHQFqiGbSTDeO2DvaUnlsyJCZkTJvpQE8s4pRh6wKFhWDeLtyyutpXEDb5
	 rfYgeHXxY0kuM0OMjei0PII5SgDNxgG7FJXfUyaxde5hQa9DYEPwFt1VTMYvrtM6LZ4qp
	 0IyRlF+PVCMNYZvMy2mXZiq6vY1u2fz3Ekg6WIL6EOEto4RUbyCfWs7SHdop9ycmNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DEF3O82+spFZnmyStNFODii7iiKhp//NI4/RhF7ulR4=;
	b=bfzad3DwWr9qN4vDwOnb/oOfwOvpDa/020SqgTcPM/W3E3ksp7aWEsrW3UhZ2ab3tSAp
	 6hH1I/lS2XcBmWxIRjZzAcp2UBR6qSEziU0QIvMLWIrgcQBlYMoLz9U3JFe9G6hpYLP6N
	 tutU2T7xqMtLiqaeo5At6ozrvawARYoEfM0PnY67UQvvLlZn3BYnzIvVrqYro3Fk/5EvP
	 5TSxxEiRYy/yJnGxgI/E622AvERX4Y15ZXpLKRDCTL9xoEGtucjRoI0r+svJB6t1hUIL6
	 Ad1TZ7XquuZX97T/gLdodEiXMrZ9GJz4s6831S0CMZJXpY9Av6jJTOBgv4KE+qQOT/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2Hbj5fx;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169B5606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 169B5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2Hbj5fx
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c31369ae36so342320e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365014; x=1796969814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEF3O82+spFZnmyStNFODii7iiKhp//NI4/RhF7ulR4=;
        b=U2Hbj5fxq8OfUv7PYJLuRdEsyKLCTPV4pWhJVbX2qtIwq4ym5fHfHs7k0osuR8xh6H
         F12XkotTQYKldjhO+dIxV0WTMGEuvoWSvvBKSLt+QtB26YPcXVo3FjRvwYhIuTNJRrJs
         V1FNf1bUcZO5fS3uwNSPXl6myIC656GtjL7eEBhgECrjYLrVQMV4DekJLe48RLmLrU6F
         s7BPVfkyfpB/KEi+67mbJbusnE30/yF5YSTu1y5gfq52HbpBA4O67/2UZT1CsL4sM3vc
         /8uMjqmLwD91+GIhJA4cZ/B38Tqz4Ap6atANBT3KTsrkUL3zi9UqsdK2mbInlpE+2KsI
         mAkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365014; x=1796969814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEF3O82+spFZnmyStNFODii7iiKhp//NI4/RhF7ulR4=;
        b=OPZ8cKhH7zruhauMsO31WwZD30bhGU6+GnUkDm9k5NhcRB/BC4S5uHB80oCxdFYC+J
         ImyJQcw+9ZiAfm7oQ+EXpnDEqDcKOEVsJGrC9+x8RizZYvIJ2QYDcZjrh47fxv2No9ks
         b0FXKgR2+ePbdBjF6Xu178EvprBMdJJ0LkrBAK7boPL835Pf9OAdz9eztaY6xuncYBH6
         mDqNMod+LfkhGLrDZKARZ8JzYbIWJaIZSn1CJNEg/5hBM3hdHSAOyMFKc1/yosDxuRPW
         2wp9ZF90fyvJumgtdv0Q53ZEDcmUNwikArcsH78llg1vDbAf/oFIEx+vFVsi8DAJeEPL
         mKoA==
X-Forwarded-Encrypted: i=1; AL+hErF3XrimXYpoM5asuYOv2nPgI2cu/QFPHhtZYcBLm1knwAv+hHvb9CijArvTXafaQ1NZ3WYpYliDIy9E6EY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/inMqBRwJ4CS0DIuerawtwELUHnbsuiVTFTeI5psPXmmQW8uBd
	/8j3E9iI907Srho57h8deVWYyuYJNjU50IiT+lzLj8gSjw/Yzxg0gptg
X-Gm-Gg: AZFdTZf3mTmMCUzEIebguoQZKkAxakMpcgHDcCZezUZe+j94W9MWj0HnXcePA0NGEwX
	vOt2wRl/7SP8y8vNqxWAuFtnv76DvHMXzsVSihmdPlougkQtxVmg4T4Fd0o76ZCdcO6g7T/r4y0
	+7CLpj+tdXXQ6R35iz97T1uOvkLgbKsYpbYn92zaAsjfQ5+mV7o9wtrqEtsYduZyakLLO0aXu7I
	cCb2OEw2+Chx1rBDyE445A6GjLNKsu7b45PQaeZXVaeoHqWh6QlcYH2CNpMmy7thtRBtzJXRPa4
	H3jrIKii4KoUKb1IOJYnE6/KFmXRLvl6D18ep4TbQbRurwGSgeLnN46vPf2Qf+n9zta09HhzfW3
	ous1/Bim99sLkYUlldDRPVXh1WwFgkZsMntyYKhX3bSaCONrG5WjGmSm0v95760ZQN7qYjJ46Ts
	CAU2eUUo7vlj+uJM+aQ7iHmgEsQgacnmdpmuNPaOhZj6lnt7ioDJcP/lcIV8PiEz1LcRIKp417s
	TyAy6gkJnyE821ixJnxGg9JHL1gCQTo7nYy2mDrzdfpCJg6eCep61VRkNrtX5cgwOJMtD1NYkgG
	ZQuzO3U52Rerks0Kc0+vzqvjJqLYFNOy8fQ5+23hxRejTP3OTEGO9oZzpeTh5yCbW1oY3tPxxvF
	50g4HWVaW1w==
X-Received: by 2002:a05:6512:3b86:b0:5c3:2695:e4be with SMTP id 2adb3069b0e04-5c385f34755mr198213e87.8.1796365014181;
        Thu, 03 Dec 2026 22:16:54 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a91aa8sm358569e87.61.2026.12.03.22.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:53 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] leds: lm3533: cleanups and support getting LED sources from DT
Date: Fri,  4 Dec 2026 08:16:40 +0200
Message-ID: <20261204061642.40608-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Refactor probe and switch do managed helpers, add support for configuring
LED sources from DT.

This patchset was derived from
https://lore.kernel.org/lkml/20261112081941.41363-1-clamor95@gmail.com/

---
Changes in v2:
- lm3533_ctrlbank_enable() placed before devm_led_classdev_register() and
  added devm_add_action_or_reset() to auto disable
- dropped remove() callback from platform_driver
- "led-sources" configuration consolidated in lm3533_led_setup()
---

Svyatoslav Ryhel (2):
  leds: lm3533: Clean up probe and use managed helpers
  leds: lm3533: Support getting LED sources from DT

 drivers/leds/leds-lm3533.c | 120 ++++++++++++++++++++++++++-----------
 1 file changed, 84 insertions(+), 36 deletions(-)

-- 
2.53.0

