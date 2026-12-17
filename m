Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536566;
	b=Ye1zUgm0hyxoDGb62ASpWoDfWB+u4zsXc9M31YxdQn5NH/9q9Wgv0bUzquxvKWTiR+pg
	 rXAjPM2lRuSE8jY/LekTkFLtTb2mIiBjHNQjBaMRynlAUXVb/enRYWIFgVHHyECpWEV5C
	 NHONdLSO12fK9XzHaaUCxxeMLDE2IAaSMvuEcV91RXN6T7ZuCBLuOSU4TjkKuiDUB4vK2
	 FXeuwWe3yO2UGSySIBfFCthgv9Lltt/baBy1uPmkWr0MlM8+O/2fv03KFw/lXpKsSSmCF
	 1ajQPNPfpZho/4t0GtCx6AmUK+RuaWL8uuHbX7iizoWEva+It8uiMFfdySukrJtTfbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mTK1oUJge9OkVgjOga4T61HPDQjFWlkaH3k4hTsQXaA=;
	b=FDVD6IMO1sPFBIKJ48yDJP5al0aZ+YJ7SkOzcSgmvcrj4qzKd6S7YJVaZuT9IqvQD7Ws
	 mmEcKIJg1YVh5MyUpiLauR5mRmyfX6ec7yiRqJqK/4YdpO/D8it1leDcAXX4wo3+GNrQs
	 qfzLswzsroVykbePFcytoZwJmmrhFHXxL72sVKfSJRcN2fxvYyEpRGAAAL4NSPp3zB0cx
	 2uibe1CoCizx2AuqCkNLFO6GoIvKwHBGsDu26JirfCIHeovGtfUSIedgxEXQIvrlsT4yP
	 vNhgepXTuAl0Y7MQXRHFt5aCw02PY0jPso3VqxGmgknMA+hYd2ZtNWKSwYXacvmoksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vxQuYt/6";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEA9B606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEA9B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxQuYt/6
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so10602115e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536564; x=1798141364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mTK1oUJge9OkVgjOga4T61HPDQjFWlkaH3k4hTsQXaA=;
        b=vxQuYt/6aJcXttee6jsZuTLfrmlYhw3rzZjXkg0qu6owm4IManSyGJ99uT+UJAMeAJ
         v1kn8YBm+ERfjgCmBbM8L8PLUJ65y1Zn3PkO21qxwz7+aBFQ0mFbjNJYy2yHtQXWfTRg
         RECHFJaTP4q3Y+n+7mMluleGF5nhSFhbffFOZqRmkNe+i8mLkt9+tm3CT0gSNwsMmQc7
         /JkbrabJqS4/lHplzWfsODQTHVUOhQcugqLfkrYzH4mUiFp5xtio9KGwLViUqM0fyrtn
         9qgBdXFfiQQmxeSOl2w3UarBKROcTNUfguPKSnw+c+dKQE+OZbL4MCQOx2V8KGTJ5xPQ
         SCSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536564; x=1798141364;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mTK1oUJge9OkVgjOga4T61HPDQjFWlkaH3k4hTsQXaA=;
        b=yA2s99EaGA37Y1jd09XcY65lJuBzvHo+C+DLRztsbK9r+gUVhkHLDLc9g/1u1oWF+2
         wWIzMUAegkPW2CsR+LgvTjT1r7P2OPuskdfmxKTetXhrgydQLqGfwh8/IYOPUTYGQ8U5
         dAIu9NaOK/DdWg9TcAwHPsl0fiYpCSSMjr4PTBawB3sMj5yHw7O4S6KLoQ8kEqTWSxTC
         g4EFFjZSVaZ/QMNKCGG8yaFk+USiF2bYLQLdmgwOuY+uiP6UOAvYxxN+XFPGCSjBO/j3
         iZxBpbvi5fn42B/Kuz+iu6EIyCoiuW9ajjd7Y2JDdyyqRzL96LIKAf4ssex5ZI2gC7fM
         s6hw==
X-Forwarded-Encrypted: i=1; AL+hErFJrnGh5aj2cAjBo9wDvdg5TDsEAhZKJAtdgVynz4WOCCwKXCwTShl2vqzaPnZ7w6tSWs6woDJ6AEPgL44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfT8Xxjkr7yfZtCH/JLRYtVXtArsDarYilABL177+J/d6Ir7dG
	xr97uUCIH/YAFIdNYNEhAAdt49Pt5hov/rjQG4pm2CPIgWvSf0NJEK8T
X-Gm-Gg: AZFdTZdFsJuIx/Z05SKa58Z/TdJuKN/mUwGKY5wV87R+apxf8kUOjoVRFp3VH+0XonI
	LJined8vbrTEgJdySn9fYexpl90wQFF/rDEueJrrvbiZ7fAqoWh1nGtIbUp9ZYp7MiT4H4N0n+A
	MNEYnLp+JlfVZY7ckzFPEG04KwcUc0+591KGAKUX9iH7o6k2jb6eUMazxSAaISXnHYFnN0Mrong
	oJmmEbmw3CrO8av6cPNSRt9gPsFNM6IWrpWiCZKDzgaUkYXbqt1G01vdFMuw/fZojMW4wayVwYR
	+2lxdMDWNaGTdQOmwVxFETYd9N7fTCC5h+6jdJvSrtvO0JY9U0XleziMqz4mYO3TpDofY0edIIt
	ZH3sc8pqHfsOAssl4MaZDq0rEW5yhDtXrqRZUj0Wy/ThQUAIxsUcLZ8zNA7QsDi7f98R9d+Qwbq
	UZbcNYGiqgvzbGv21Vkb/xHbC91bUdeJfu9ARALYTXEm51jCb240vVKMwCBb4Ht1amww4ROF09m
	IgfVOcCIE4BP6xdHv/BV0jKtic9i/7lhIQlyvowQDwbNgJ/qmO5p0GI6DZLyBpibdkSQ6n5KWcI
	omxhNK7I60PGmfRRa6WMH8hgHzGI/bhGgdgSUCKtIGMZWh+nlmFeS0eRpmKEne3MZ0AjzQLdSzD
	zEv/V4ANgomZwCs9RJ6rwy+D0qph0KFPGqy+ykavL+4xz6tyBLWxqVQFo9kPa0UdVgYAjRD3yWq
	0MSHP/DM8SD0QzKL4OuS+U1BrT52FGizpSBUlbscUOEAKSOg==
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id 5b1f17b1804b1-4bd9e0a6029mr55752885e9.7.1797536564385;
        Thu, 17 Dec 2026 11:42:44 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:44 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 5/6] platform/x86: huawei-wmi: Keep the keyboard backlight level on removal
Date: Thu, 17 Dec 2026 20:42:35 +0100
Message-ID: <20261217194236.15777-6-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The LED core turns an LED off when it is unregistered. For the keyboard
backlight this means that it goes dark when the driver is unbound or the
module is removed, although the EC keeps controlling it with Fn+F3.

Set LED_RETAIN_AT_SHUTDOWN, so that the level is left alone.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Split from 2/5, as it also changes the behavior of the MateBook X Pro 2020

On the MateBook 16s without this patch: level 2, rmmod or unbind, and the
backlight is off (\GLIV returns 0x00).  With it the level stays (0x64).

 drivers/platform/x86/huawei-wmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 22c5d7298500..e25cc35c47f2 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -506,6 +506,8 @@ static void huawei_wmi_kbd_backlight_setup(struct device *dev)
 	huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
 	huawei->kbd_cdev.brightness_get = &huawei_wmi_kbd_backlight_get;
 	huawei->kbd_cdev.brightness_set_blocking = &huawei_wmi_kbd_backlight_set;
+	/* The EC keeps the level, so don't turn the backlight off on removal */
+	huawei->kbd_cdev.flags = LED_RETAIN_AT_SHUTDOWN;
 	if (quirks->kbd_backlight_scancode)
 		huawei->kbd_cdev.flags |= LED_BRIGHT_HW_CHANGED;
 
-- 
2.56.1

