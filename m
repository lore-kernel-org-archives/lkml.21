Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958011;
	b=2fnfuVoigkXetucXf00hIE+bIBXq18ocUzVlxv+T55tTgJjg/sjXC7kHUyV3ccamBIoq
	 kPekbvY0kjuvcB2Ex+u2ULaf/txe00QH9UNYqIepfVkIkkqZzp8SHqEL10RpqQMW7Qlgf
	 of6qcBwEtOeI9xeiOOTHf6Sw/JP/bqidgIQBAB1Nm/QcRvnK61vtWfNpXg7IlJoknM2gQ
	 wHJfRk4jyriRnhur87ohXeYvSYQkOOaaGpYiz+8WtQdCzJjgvgjX++LQ5QHFKg7kq972m
	 jqHLDGaFOvCqIygF+M3DRis9iNiCZGDIPD3GWybZRtA/gsU9csvxVenL9dxsPIp6Dpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OgnvMar0eBtrTW0Sl0b1RlAkYH+9iTVgO4MA3b5ZH2E=;
	b=uDMil97s4cttrtrjDy6aMmHZg/troIetXIhZS7EHSXmZI/0z1OH+hwIsalGdt+qnmXZp
	 uBULN75UCI6UdG9RWBJw9hU4MHWMSdjNIhiG6e9gOVr/66/1S3WHzJ2lRCoFaqG82bWe7
	 BXCABCzKjagOHRMMlOvcFYbhDMEmwB9yc5Vvd8JkVio6ZVEY1GeGmqeee6NvzRNYbVDpe
	 QWOp4RkynTB/KMpT7+zpbR75c+JKEnwvS3hvka6c5W5/IAmTZRaryYC7oIHi4AP2SH15K
	 PrJCd74J3NZvCwbjKA6Fbqx1fb89oJmUyv+gxnlmHQBvbEHrE+/uTL17q9ODOX7qALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6EEBYnR;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A10606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A10606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6EEBYnR
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c524b13b820so4509266b.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958009; x=1797562809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OgnvMar0eBtrTW0Sl0b1RlAkYH+9iTVgO4MA3b5ZH2E=;
        b=p6EEBYnRfLylM7ejOpEaG3v2qwLSTI5IyUGxhvTbTv8/xQ0oWZOSQ/faig0BdF79Cr
         XEP4FEDGx4ojEJDXAiRQAS67VjyJMswT7w7N9qHcIjljYVJWq4gV7/FprsI9ejiYJLaD
         UfJGA5Uh3JGxmH+18q7ZfcPkqzb3KjWV4xHR9jHYntdgM825o2PMWbG65XAiDM340LLw
         HacdtoR7R930ophAeny7bjk/00AKnQxudcWEXxiR1QYcBzAMR0Ege98JZRNlUowYa4Tb
         xLI8cuS1IW/qJW/WhoLvPw0lHtsQbC5I1md93JH7QxYHFaL+/dRzGqzYzy7PncBVEB+2
         2Gog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958009; x=1797562809;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OgnvMar0eBtrTW0Sl0b1RlAkYH+9iTVgO4MA3b5ZH2E=;
        b=D+csw2jzR5blYkIdUy7e5/Dm6TUk0MZKDrRXi+ljuGZrObC80vDXB64iRt9Yk0bXV5
         5EcSMnr3ChkXuRMVyUs2D63urVpah/nhLD9YiLuvcA+7pLTqjRge89RL/aWimOJiUGG6
         rv7PzJSzJweFIE8sukKldMlkYQ96xVnbBW355fMSB5bL3rUVcyBgS6JjmyRJ5VAOq5ha
         xv9viwWYqM3PU+B2q+HodAyCuXJfCjH23FTP2Prfr74McNVsIM8m8dXdyCfPlLUygPuX
         7SmpLh/0tyOyXVwhjkNBGVtCH/Hhk+eyZJ6kpU986p2goDQxTrOlMtIDWKEu94kX5hza
         KFug==
X-Forwarded-Encrypted: i=1; AL+hErFculEWUORe4Zevc1Ye294YE4JEjHlbMnnTEIAPQqF7Z9l4KW5GtoPNomMvLxt79Z5lLAtbJsoRkMVAeEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI4VhcoecctN+NS+8Uj9y1YbF+3cgioti0ghKI/qn562ZoQOao
	aLYR05Dg9U7In9n3HPb2IYM/V4iFsOHFURg7h7Lhj5DpGYQ5bKDQgv+y4qD0bA==
X-Gm-Gg: AZFdTZcIOusabVagf65bXPKCpOhUqJlUzEixjhNR1jJpt19wgyBoBZOefwLrIuqpZ5X
	0PK5oEo/7tfrsR8HlmT9r2DgFDKyHOV9FzIwzYlK7pUfJ40L0Szhz+NYhibmEIN2m7KZqLa2yHp
	8CU0bZQHE4TjxnybMNLavEnB7BB1lTKBJyUmmMVb4GWZ0DuodKTAlXNCvSJsvM0Y5hr+iZWuG5A
	MFVQTzWKv7xAHnLepRlXwGKxuYJ48+mkMUgTKCjkPukOVhqa+lrYLpMRJ8nOptk02nyDWtd2z7M
	xSYhkdYA8HP4AowfNcoBzmz5S8RsP+HL3mOlxfl3sz/bP2B6m+/ktx0n9b6EaZkAPKiF++Ur8E/
	xRM11XkskYlichwS0uUKK9dYi8fKYrpNyn7x8g/FRH/Rhy4T/t0iHRrwq+JAZ0MFQoMYoEAwfkd
	R6E5AQTMpS4F87xy8jHKALggdkNgXBU7crj5Ofhd15TaKW0LWWbEHkZYIWr1J0oW2LrQvqfe9uh
	/IfJwDSmnhKl0A0hrmzqSQ4DH0T+I3cBcpFupIAY1US5jQ9+pv7zY6ioDZubDPRlfWdA3qxyVD7
	kM5Iab0YhVLM0BjOnnA/LFB8rAsIPzArvrwFLmRHWWRKTi4FZ4IExAKv1eEqZdt71EaVBsBv3Mg
	Rv4vPkbI=
X-Received: by 2002:a17:907:a601:b0:c55:85f4:859c with SMTP id a640c23a62f3a-c55d101eea4mr79467266b.2.1796958009259;
        Thu, 10 Dec 2026 19:00:09 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.19.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:08 -0800 (PST)
From: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>
To: jikos@kernel.org
Cc: oleg@makarenk.ooo,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tomasz.pakula.oficjalny@gmail.com,
	yfzhang23@stu.pku.edu.cn,
	me@cherr.cc,
	info@w-valzelli.dev,
	alessandroturnaturi@libero.it,
	lemon.xah@gmail.com
Subject: [PATCH 38/44] HID: pidff: Refactor autocenter
Date: Fri, 11 Dec 2026 03:59:11 +0100
Message-ID: <20261211025917.2662277-39-tomasz.pakula.oficjalny@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 33 ++++++++++++++-------------------
 1 file changed, 14 insertions(+), 19 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 980b124c8f4b..fe14f6c3c0b9 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1179,31 +1179,26 @@ static void pidff_set_gain(struct input_dev *dev, u16 gain)
 
 static void pidff_autocenter(struct pidff_device *pidff, u16 magnitude)
 {
-	struct hid_field *field =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field;
+	struct hid_field *bl = pidff->block_load[PID_EFFECT_BLOCK_INDEX].field;
+	struct pidff_usage *se = pidff->set_effect;
+	bool play = magnitude > 0;
 
-	if (!magnitude) {
-		pidff_playback_pid(pidff, field->logical_minimum, 0, false);
+	pidff_playback_pid(pidff, bl->logical_minimum, play, false);
+	if (!play)
 		return;
-	}
 
-	pidff_playback_pid(pidff, field->logical_minimum, 1, false);
+	pidff_set(&se[PID_EFFECT_BLOCK_INDEX], bl->logical_minimum);
+	pidff_set_effect_type(pidff, NULL, PID_SPRING);
 
-	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum;
-	pidff->set_effect_type.field->value[0] = pidff->type_id[PID_SPRING];
-	pidff->set_effect[PID_DURATION].value[0] = 0;
-	pidff->set_effect[PID_TRIGGER_BUTTON].value[0] = 0;
-	pidff->set_effect[PID_TRIGGER_REPEAT_INT].value[0] = 0;
-	pidff_set_scaled(&pidff->set_effect[PID_GAIN], magnitude);
-	pidff->set_effect[PID_DIRECTION_ENABLE].value[0] = 1;
+	pidff_set(&se[PID_DURATION], 0);
+	pidff_set(&se[PID_TRIGGER_BUTTON], 0);
+	pidff_set(&se[PID_TRIGGER_REPEAT_INT], 0);
+	pidff_set_scaled(&se[PID_GAIN], magnitude);
+	pidff_set(&se[PID_DIRECTION_ENABLE], 1);
 
-	/* Omit setting delay field if it's missing */
-	if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DELAY))
-		pidff->set_effect[PID_START_DELAY].value[0] = 0;
+	PIDFF_SET_IF_EXISTS(DELAY, pidff_set, &se[PID_START_DELAY], 0);
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_EFFECT],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_SET_EFFECT, false);
 }
 
 /*
-- 
2.56.1

