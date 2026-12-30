Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642993;
	b=3KOsKbcB78eToGtzp2Cf/7UlJgQPmL5GzdZfPayWHUN5yE8GGul2CAxtxbYNHEOyltfX
	 V8CtPGlvr0uj4B0vtMxFKWQ1rTN20OAIPUu+nt2zsyzgJSI8lD4c2Z688h81QkD8/aaNu
	 5p8W0gL0HUAkWQKhPKBSm6Du23vnmcG2Z8Y1nPQPt3ebnuxlTO4UjWwULHfaUuW/XAYON
	 I9W2zE5LTifB/zrEw/e8QEkTT2UH/US/iu4H/epNQVmI10rPnfXvOkYEp1l0AMEqBoUHq
	 JFhvXFWwfzMzj8Sud0Pe5DRDbXAu/vBpYbJb0IEtnD1pidCENKYnGJTjjcUgmsq9/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jPum0bKkQpwrRDHvgsrhfxi8w6jxAcfrWqjqX+oVdWA=;
	b=I3OWnBy+AhQ+BbH/yVMyR578n4yhbnAxu1upcjP7HJ1r9+qVpAsGFSukHmcr42fIkBCR
	 C+1nsqqE1SPGV/nvoJ5joxWqhEG3FA40pz+z47SZxdBPy9l54YLMtomzfwvE9EAU7EXzo
	 rd/ggdIzTXzPKqsb4cC6XB0P4NBvILMDG2mv9tdkpbtmRw0jMN4e+5dFVy5E+1JivzrHC
	 4m9RBP3y1hG4NBNQfhatKqtRrFui0SrZGGUDqOVpiPUWrJi01cJQkYjFnXov4prLX+jRA
	 KgCZRP5R7XVADk2CSZi7sGH3LAPtDcOzzAlw6peb5aNRxxpdFi3d8L2enf9E6bRRR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXvIYDEH;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20382606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20382606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXvIYDEH
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso13901984eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:03:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798642992; x=1799247792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPum0bKkQpwrRDHvgsrhfxi8w6jxAcfrWqjqX+oVdWA=;
        b=hXvIYDEHdqcT4UgFXjuVWovanVk94X+CbbhYV7aLIfuEm8LLahUtvQdZ38WYvguz8K
         re8MuIzOMdAdvgDex5DGZyVQyNU92Y51zTp564A6cKPPfsW0uVEG8MMSbfOPf7iLM4LR
         VN3lLJeFJ++4uhPJMqobK7HEi0F+ucsmizd8TyYoA4zSvQofV3nwKar5Ch16+1E2Yw/+
         YvSxqAXn7HX8mcAVXfjxJUii19c1waG919q2T1LDtuOb5k8b+Szvy3HPgeIT9nXrDkGw
         Msyl+sXzv+1HC1KPZ628naXu6hes5bveyjeSzlarGLY7P+pqcaxXWAaFtadrT4at0cbV
         xrDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642992; x=1799247792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPum0bKkQpwrRDHvgsrhfxi8w6jxAcfrWqjqX+oVdWA=;
        b=iFHy4ImtwopQczWYKYyWoUqSBTDxW3n4WulSvbY+9iLik6P4KHxEawJDZWUsYjME0V
         uKKZJZZVzuul7wNKpXb375F/9rY7TYB7QCLIPcUagA4MH9WaUI/UZYggSMmeYU5lWCLY
         b+8Sz4IR7qkUpoFY1E3PAmGUYuEDInqhDKU99U9vY8mQBtaNfrLaBPwYzp2OCR/ngsK+
         U/4K+nrY1XQkqVpoYYWNahBY97hZXM45wZ6dOH0jzVEnGL5oARYD1mqXhwFvXfYGFXLU
         s0nRWqFJkWcKOVqF2VOlje0xWSfXrDgV9CSuzpkRyLdNbWUUMHwXAiYPokhqTkTrRCa7
         uPgQ==
X-Forwarded-Encrypted: i=1; AL+hErG19ALMZbrmNVF5I8EO8R7wJTkFVBq2hDCMrZ2tqsfjnd1m9q2358G1k3XLqR6YTVMH76SpxNdQ0mP+fL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAu+7tZEoKsLBcdm7SKKqYs07RxVFlKTRLciw7PT0njZNRUBXx
	o2Qf53F5mIjWjoliRhhJ+p7uLedCNzvFNsbAHEhJClboGXVdhRWSyo5HjmFwBlCyFg0=
X-Gm-Gg: AZFdTZdwBbrAuDXRgBi3JWDlsSCxiOj9VW28L+KjfFZRDm69ei0XFTICQf6uGPUwHd0
	/x9wmg0+ZgVb1HJsI7nbI49WGSkOwaC8aIB3EoqJSsGEz4esoiWj/MxlXrdiqC65kSDyXAJF8I0
	WH4iJ9AAMgFqBylaWOBoNxHZJP0oFD10Qy0wxCd3Jv1kJvcxzr6ErXpRen2lv2iCZo7xKK/lXpP
	rMlnJf4YyzL/dAVCdyR8l0TkRf+XrkebTf9elYBwOOCDVe8rGlO9S9q1KSzBw6VC+xJtHXkScUw
	FNfVIFb6QJ0vp+sAetZ7fJ8zCyvjLCX/IxwVdiD6Jcs/lpa2qkXowPuDOA2BQU1Um1HTDX5o0eh
	yQAEHiS6entE2liQik7YYeD5vhu+G6RnyngoHXcrCKzSifznloNgfUtsmDoJbNNizerg/rn5ILh
	nvztJHQfcwaImqtSdDFmFZ6LmkVmE4yT1YUN1mK6T9OwAcuIBcS1x36wdtcfTDfG1gFY+1BZRkn
	8WnZ9/crksuG4UhFb5ztsDS2bYxp7tQLIkroeGxioZJvg1xvEainZvV9LTs7NEHrEtX8uydxZ+I
	AC0pfB2QImEz7Wmp7C+UM/Kab8Unh+pyMRxd9w7jZcx8O2/m2oByVB+5xKdTNO3irsFLjexsUOT
	ad1c+67pdKNRxRESs
X-Received: by 2002:a05:693c:8806:10b0:38d:6618:3a with SMTP id 5a478bee46e88-38d661800a0mr6395601eec.13.1798642991978;
        Wed, 30 Dec 2026 07:03:11 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm107405196eec.4.2026.12.30.07.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:03:11 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	greybus-dev@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	syzbot+31934356515f5c9788c5@syzkaller.appspotmail.com
Subject: [PATCH] greybus: fix uninitialized priority in svc watchdog pm notifier
Date: Wed, 30 Dec 2026 23:03:03 +0800
Message-ID: <20261230150303.70389-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The svc watchdog's struct notifier_block is allocated with kmalloc_obj()
and only its notifier_call field is assigned before register_pm_notifier()
is called. notifier_chain_register() inserts notifiers into the chain by
comparing nb->priority, so the watchdog's ordering with respect to other
PM notifiers is nondeterministic and depends on whatever garbage the
allocation returned (as reported by KMSAN).

Set the priority explicitly to 0 as the watchdog does not care about its
position in the PM notifier chain.

Fixes: 192c70dcf6c6 ("greybus: svc watchdog: Disable watchdog upon entering suspend")
Reported-by: syzbot+31934356515f5c9788c5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=31934356515f5c9788c5
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 drivers/greybus/svc_watchdog.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/greybus/svc_watchdog.c b/drivers/greybus/svc_watchdog.c
index b318eb34bcca..25231847a564 100644
--- a/drivers/greybus/svc_watchdog.c
+++ b/drivers/greybus/svc_watchdog.c
@@ -123,6 +123,7 @@ int gb_svc_watchdog_create(struct gb_svc *svc)
 	svc->watchdog = watchdog;
 
 	watchdog->pm_notifier.notifier_call = svc_watchdog_pm_notifier;
+	watchdog->pm_notifier.priority = 0;
 	retval = register_pm_notifier(&watchdog->pm_notifier);
 	if (retval) {
 		dev_err(&svc->dev, "error registering pm notifier(%d)\n",
-- 
2.98.0

