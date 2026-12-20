Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803715;
	b=WfDC+dvlJvSXS3cChEAKo41Hh/owpVZBQhZV+hiWp+TZYx7oVPyONOMPYwnsWumrjwFW
	 6GQ3mbztAICTVphvjVGucktIMbZrbs+JVniO1nF0VJWwlVtKENfhCHOopIrXnAE0rJT56
	 b9jjJVxv9WmjQEn0Le4KxrdweuumV7dFxAR5mqBfc1Ewfj6H7qzH0iu1xxlhPmqCILw2/
	 83dnwy9lwdgDb9j8UuVuKUTU4Ki78tBza6jkHI8Kqd5q+2CKLG88wcAaPqnN4ASSSWchm
	 nVzMLrR40iSa0o4+IHFrtcqpzaiUIxanOCpI3wnLlYqWOOiKYdUo/oEgjyTFcsU6FVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
	b=CVsh1x0Owkwae567q9nX76bzWQjsS4LRcuhouJ0HfwvqLWGpb+GA2o5miAATA4hZ8wlC
	 77ujaHX/Yka1EBURClrTmpFQ1xO0S+ETHYMGaxl+itgtOwVmtRRkI0bBrWDqzFJFoGEf/
	 Mq6UAQuMIz591mFdReVtAu9e5jwcFXoMRAjDJ7RFvcWFakm+wpJyAutnJWP4/wFGtVRI5
	 dxTyKTxQ1nIGVOz4twuN+O2x+a0uUxaLCf4TzqMTFnG7Omv3DO6kL9JiPP6QPonmGHOP3
	 Ceo05w0KotMyv+OREJBoPhYM84oOraA30gpC2Q9J8hmjNyMYeEGpGVcVnKcwHufRjcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0RZY/EfR";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00747606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00747606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RZY/EfR
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso36096215e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797803713; x=1798408513; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
        b=0RZY/EfRamcoPPuWakfbliS9II/ktX7a9Vh3Ssj5ed4evhzr63wrJUEfV7rNk8broo
         EVh4K3uYbu4sKVhlNSQejZQ3JETmGrrhEBHg5OnXBzdR+TwPdF8USVT4uGoSuwJ6ZV+X
         lQdoJEtzi5VVVuAUa5voxDGf4fzConWLD7d9a4yfS5r3XWn7ch8lbxNLul+A61f049HX
         mztjv+z4I0vFu8Tvzjr6kY7w35Msv8wgRBZapCsullKz/H867f1+h/5wuZutJZMTYKRJ
         eN4kne43NKiLRqrGGmDvaqj+RtZ5M1DZDQYGGeagUz+jz0WDdteaaZ2M26hO+USlUuK4
         V1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797803713; x=1798408513;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jDqDg9MykjNiuEluCRF97jAI9NyJUm3Ec9wQsjnInbY=;
        b=yysW0GPgaNSBVQD7sElpE+lUrhJ3b0Sg2xSriNHLm4jXOArialeS/OkvAZTSyBnGvW
         ua/6JrUBLw5pJ+uGTMvGqhg12Ufpcl4M9cIiRuve9nT+wl/nTbzAZF06udDHHYXfKoYk
         KcRFfp7x8ymheV/L1vK0XhEtGQs3WafG6s7t2nbxaYjXzQG9jhSTsiP5KlJgrU/SFXS5
         ivRcOkmSBCHkOwWVbop32jBo9gu2SNTjt6B64+yEA7kxVAzBi4fk6ryHu4FJeC9bunJ4
         8GBrCtvQ2FolTXjWzk70t/udc6lAcxwrk4rGROF8WI4qZa9MCuKm/J04w0WUtxOos1Vu
         fJNA==
X-Forwarded-Encrypted: i=1; AL+hErFeUh4BvuzaVjQ2eKQpmmkMzWJiNqFGxCHAKO1TznfO5bNuJY0jMd1/HNC8dM8IEFRDLkHd6KDS+LXQ3ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uECMtTRCunITWpi53RKhEglVtxZyWmJnpa12AfmTAuE1EYi6Pyf
	p/NE8r2KRqnoPxHkJ4LyHjINxuAVknR9r8FchpzQSqaEOe1fyPTnE+w6
X-Gm-Gg: AZFdTZe3oEVpkZ8ZWD5XU6JEsqu432d0f8VD+9qf/vB26Kqjy0w/7LW61tHNKfi7gMF
	Rnxf4ZoXTlwJFJlkT48crkdHKMIJjB+sUn95RUXDnTDe5tWXwhkpRv2PFjiOhh92dBcYSW0grbe
	FCEE+UhPJHUGogSUaOWZZe1F496dDGdlOX8WCE5hJrfzQzzu5JwskpLNcnA8uc1cNPI5xhA0xt+
	jwOB5SqiOninBHRXQm2u+sl4IxxFqCVCciKn5nakDIJA+8Fv+g2avUEgW0yVaAYFQBrQ8oIkgHS
	2QJx8sFG8xMOtNH7ZcEm3ObsD6FmruzbY0JaEC/ZgjNPJEgQ00ixNety2ofirbjUSL16SEbSOuV
	DZTYsGuO0/uSSCZUlGVbP4QBRUFvpviueRsxiMSX4LJXZhYl5ijhcEmsmzfPFdE+zvPPlTB+GHL
	6L1trHz1nCjm67j5fTmF1SYxOdPn0HcKDK45aZsdXnRQW1mOIpcqMETEOqrL70uotYvXLWVr8sA
	Y+45A+1kzAmtNPeHXzLPYfFHwXy6GIexD/2SIPx5hf9VFic/E2FFvR5R+WrwKjzayh3taogngRI
	RHo7AZRh4emtfyGVRjlB4kOFhhqwbzKrBQ==
X-Received: by 2002:a05:600c:e551:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bdb2590182mr66828715e9.27.1797803713118;
        Sun, 20 Dec 2026 13:55:13 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac1:72a0:20::150:5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm93902175e9.8.2026.12.20.13.55.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:55:12 -0800 (PST)
From: Bartu Alev <bartualev@gmail.com>
Date: Mon, 21 Dec 2026 00:55:01 +0300
Subject: [PATCH] platform/asus: asus-wmi: Move TUF kbd RGB state check out
 of deprecated attrs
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
Message-Id: <20261221-asus-wmi-kbd-rgb-state-fix-v1-1-3c2a02f99c7e@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VEAmXoVVCHODjUrQooDi0S4
 u4EGN8f/grKUVjhUawQ+Scq45BhbgX4lxt6RumywZa2MdYadDor/r+CH+ow9oSaXGIMsqCncA9
 UB3IVQx5MkXM+5+3zss70Zp+OI2zbDoWJwSJ+AAAA
X-Change-ID: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Mario Limonciello <mario.limonciello@amd.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Bartu Alev <bartualev@gmail.com>
X-Mailer: b4 0.15.2

kbd_rgb_state_available was left inside the deprecated #ifdef block,
which causes the kbd_rgb_state and kbd_rgb_state_index sysfs attributes
to disappear when CONFIG_ASUS_WMI_DEPRECATED_ATTRS is disabled.

Move the kbd_rgb_state_available detection outside
the #ifdef block, next to kbd_rgb_dev.

Fixes: c683651b6791 ("platform/x86: asus-wmi: deprecate bios features")
Cc: stable@vger.kernel.org
Signed-off-by: Bartu Alev <bartualev@gmail.com>
---
Hi all,

A few days ago, while I was scanning the codebase with AI,
it reported that there was an issue like this, and since it was a simple
change, I did it without AI. I hope I didn't do anything wrong :-)
---
 drivers/platform/asus/asus-wmi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 8b969115c1335..20329c463b7d4 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -5254,7 +5254,6 @@ static int asus_wmi_add(struct platform_device *pdev)
 
 	asus->egpu_enable_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_EGPU);
 	asus->dgpu_disable_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_DGPU);
-	asus->kbd_rgb_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_CMD);
 
 	if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_MINI_LED_MODE))
 		asus->mini_led_dev_id = ASUS_WMI_DEVID_MINI_LED_MODE;
@@ -5279,6 +5278,8 @@ static int asus_wmi_add(struct platform_device *pdev)
 	else if (asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_MODE2))
 		asus->kbd_rgb_dev = ASUS_WMI_DEVID_TUF_RGB_MODE2;
 
+	asus->kbd_rgb_state_available = asus_wmi_dev_is_present(asus, ASUS_WMI_DEVID_TUF_RGB_CMD);
+
 	err = fan_boost_mode_check_present(asus);
 	if (err)
 		goto fail_fan_boost_mode;

---
base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
change-id: 20261221-asus-wmi-kbd-rgb-state-fix-cbf5fb4fba3e

Best regards,
--  
Bartu Alev <bartualev@gmail.com>

