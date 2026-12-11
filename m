Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957995;
	b=AAQQgs3irzZZeLzb6cc6Kt/SmTjqTbqYKe/o832k/iCOCxH/TyyA2KGO9d9RG6T6E7Hz
	 yxuJumWXvvVyUmzjairsELx7z6u5U/WqxuBe6qHzmd7ydbEz1E1XAivaojSDvXJyYrZIg
	 WkwH4NL4BPFEJzwinz2sk2ibwwDkd34SwzHbWeMpY8nsdSGNirV3DPPH9TGbjgRNn3s/N
	 2KcF5pxQJ3jwxOqgYcVqvuxbIsWLIdPLtJk6XTetSuUAPtzIFTMIZhWaR1jzvlHe4dl0l
	 VSuQJaFFD5I4NyciJDUaAIn3ji/C52AkCvmCXXtmdpoPfS9M83Xe1D8Suld6EbpKPGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bZeKy+Mr/dvZVvrbDDvHJqcQIYgKOukejjZ851YYA1M=;
	b=SB5NbNhd1Ro9szb+w51mPoFOzH3F9tAxz7r2FYKSr+XhYMc959GnHQbIcXdWnGHwKTlJ
	 /9N0dpQVgWJMeMfrLNMULd14h5pS7sbMpR9Myc2jEcznuGwKWL8th4ecR2ih7TEPlyp58
	 uiRR/RZyYXgYO3gSQDe1pFnyZ0e37/Y3VrIKMhmVr7O1KZIqLtGsWElc/P/zTTqMh2A93
	 3HD4Met4kq0vkBrPkTcARHZH4zTim5RajYdfBD9jESvv4cQUIJ69f2Y2JQzKGYtgPrgxP
	 mBlAHWGKkAXZRmynATq18dAmeuXXx12kiIjnYWPjfLszsBu32K1l/lvZNLPZ6GVea7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7LF1PkC;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAA0606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAA0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s7LF1PkC
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4908766b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957993; x=1797562793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bZeKy+Mr/dvZVvrbDDvHJqcQIYgKOukejjZ851YYA1M=;
        b=s7LF1PkC0tG9YQQ3hXLbYmWcydian7YQ+Km5a/80oKXZRbVjpaH3Z5UOYvbHZBhcdj
         e24z0W85BHahcw9+JMWzWxRcAyOQ7kQvejvYIIBw0YTc/2XszmgkC1k1DJYCl1s9Tkl3
         Q7sgK9cb8YSb586af0iO0a6hNKImnKye0h+NL7jOICqDwb/FCYiaVJD9utYnPr6+BmgX
         Hd+wG9fozxkM77mjieCrb0JooFNeSGQo8IdVyqHYOmGGMrHA+rHf6DnM+7bchwG+3Zsc
         49buU9EWk+rIHfw/XL03fCu5x+DDWK3jxD24wmD/AF+8T5Jxk1/72+N5F48DI/1r/0CP
         bjUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957993; x=1797562793;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bZeKy+Mr/dvZVvrbDDvHJqcQIYgKOukejjZ851YYA1M=;
        b=Q3tG/DNgo3Mc76LMOVIwUrNt6qyeNH2BBYTbEynr3zOymZ2iY4u2QGyUDfjaptI8lp
         JoI78KwW6mj02A4z8stMBWoRAZUSC0w4NdkOzemWxM7EROgc7OO1FGBYjp2jhStGoC1y
         70u+K7cRqDwfg3rLgS3qc/pZt8jkyzBkqU5Aw3PJdmN4WgVzj4FzgSTSte9emz1S9I7F
         gWiTsYD3HD9Aa7CmZm/+yJAFEHy7tW6ZbGxA2G4X8bmxIKOGzjrYsLrx5Y4j3/HS6uwg
         6QtA6O11eVvZ+D2kb5S/3/xi+eEvjNy35ayDkjnMYqpzk7KDNlNu8uvvoxgtBQTBEq9H
         gPCg==
X-Forwarded-Encrypted: i=1; AL+hErF+B45m2Ut/Xo2tZJs0W0XhbP97eLYQQODRMNjOkj2opch19eU1N5tdpEAlYQPK13ggW3h3XGvuCd1QDrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/dfLotD04ejKSbOoTIK3JwMHdKsTdntEIcLG4SjV3jOu3YlUx
	NZv3YyzJVZKMWR3nJGy+b23k3scIcKkjY+1rrBFwyXMpQtuDwvUwtczY
X-Gm-Gg: AZFdTZf7KvSsYsuzFylShp9m6UnyYlaiausraDnYKwQoaB+ti8XCv8+nw3Jy83C94eB
	+9v8wO7qogCGxsZgY/4Nq9MxMKidgNthKMPTF4ygqXREe0H554m0eOQwVpnS9D865GLKkZCfUS2
	9/CTMDCHcs6dPkImW/XbxhScH5Q2NwG+2ZtHuiMZHRpt4NwZHmfw31o7RnYPA5ZFgElFEo3fqev
	Wviz9LB6qGfcZbmWOE3dRr8V4THFJrd57Jgwdkd5N04znsFP6/FObuVu5Ty7G+YVG+4r12gtbYd
	/lOZiZ+x7kBw415d9iml2gDjcUdEysGzL11UAzX21kNB5W//lD9vCaS3N2PCYuTCEMPmAuR4B2l
	UNDXUv8O7LG+2LcqoWzGVgu5BCkbLq1qjjuy+7x+MIOvEo5AA30sRH+xfK0JH9vCvMZf37hVRDc
	sQQDIm2mpgN2oiOgJkp/iqFrn/jtDRpAwKSl/FKuTXS79EBp0KwC11ZVlnLCj4PNh8tRK4E2R66
	x6oCmk9EhWAgB6U3WS11bZXQlpr4XdcdV8gQ/x8kUU1NZ9fYJAExd4ZbPwnlTtJyAbQ+2cy9VRI
	YSyvpvdprOcNBqCXyo6Wy+R4S0UNOTTUYkotcVzGzdVyBUjxFg1tVEF93G0PDe83/FAjr+xb6WE
	KOSvJZCg=
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr65032266b.3.1796957993213;
        Thu, 10 Dec 2026 18:59:53 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:53 -0800 (PST)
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
Subject: [PATCH 24/44] HID: pidff: Refactor set_envelope_report
Date: Fri, 11 Dec 2026 03:58:57 +0100
Message-ID: <20261211025917.2662277-25-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code. Use named values for clamping
attack/fade levels. No functional changes.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index a3a50668b41a..002731fb443e 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -656,25 +656,18 @@ static void pidff_set_effect_direction(struct pidff_device *pidff,
 static void pidff_set_envelope_report(struct pidff_device *pidff,
 				      struct ff_envelope *envelope)
 {
-	pidff->set_envelope[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
+	struct pidff_usage *se = pidff->set_envelope;
+	u16 attack_level = umin(envelope->attack_level, FF_ATTACK_MAX);
+	u16 fade_level = umin(envelope->fade_level, FF_FADE_MAX);
 
-	pidff->set_envelope[PID_ATTACK_LEVEL].value[0] =
-		pidff_rescale(envelope->attack_level >
-			S16_MAX ? S16_MAX : envelope->attack_level, S16_MAX,
-			pidff->set_envelope[PID_ATTACK_LEVEL].field);
-	pidff->set_envelope[PID_FADE_LEVEL].value[0] =
-		pidff_rescale(envelope->fade_level >
-			S16_MAX ? S16_MAX : envelope->fade_level, S16_MAX,
-			pidff->set_envelope[PID_FADE_LEVEL].field);
+	pidff_copy_effect_block_index(pidff, se);
 
-	pidff_set_time(&pidff->set_envelope[PID_ATTACK_TIME],
-		       envelope->attack_length);
-	pidff_set_time(&pidff->set_envelope[PID_FADE_TIME],
-		       envelope->fade_length);
+	pidff_set_scaled_to(&se[PID_ATTACK_LEVEL], attack_level, PID_ATTACK_MAX);
+	pidff_set_scaled_to(&se[PID_FADE_LEVEL], fade_level, PID_FADE_MAX);
+	pidff_set_time(&se[PID_ATTACK_TIME], envelope->attack_length);
+	pidff_set_time(&se[PID_FADE_TIME], envelope->fade_length);
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_ENVELOPE],
-		       HID_REQ_SET_REPORT);
+	pidff_hw_set(pidff, PID_SET_ENVELOPE, false);
 }
 
 /*
-- 
2.56.1

