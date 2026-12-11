Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957997;
	b=KOG6zDHYBOyHaK+ShYu/DzUOCPktxQaAmAoNUkz+AelVsGUCaglDKCBlN2R3VkXfpt95
	 XATCXSKD7hiDwKBog3o9yfVQ8S36YRlpKn1OmcLnc6+YIo89SlARQP6nt0KYThLFX6sm+
	 BMs3KthbJ1Ti7ssDJM8YDnaSbu+H/jhL/4V+15D0MOPhPazQKHP+wqc3aBEuLzL5zR0d6
	 +A2EzVV2LpOwxD2PANU7RzuEOYFXA1TpINkdx3huOidPfEDkGCc6y8ed3IqtFjl1f5fCD
	 8GCC6WrzU06FoUjyJ6cEZnQ8TU1GlghB3K7ZYdrh2E2QGAoMRuzDjqi7qEY2yr4z0+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FkNmDVUHGn4RoZCYZkSuGWrEjjSpPJTWo5KsQC7qWXE=;
	b=cIF9Jkh9ydjk1YrB9Ue6vuOss/AEWEAi4T62uk9JgeVs48YvWmqtvpmdyABtMtnsveVt
	 Fdb8FiaB5dCkV3XUYmXEefSt4KbIQHwzpRmibkQw8i2hBV88bKxTyyXf7Brb45+F3V+h4
	 TPy/oMf4ZxVILFL7Yzo54yz7jl3IYs4Vas3iP43dM44a0UvhomKVjZ5K1Rz8YOSRZdqmX
	 RcDoj6lXxMV1OrTOiPuiEl8UtrKRttPlIPSoAlkSiZIPlL9jsM4gjSTCMpH5WPWT+CNXC
	 woTSQ5F0gyM9zY6BVI94bNelG6BI5UWN6Dh6JUI3QBS4z7d3pohkKJtNZnd/+QO2F+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOAiSsrk;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4952C60A3832
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4952C60A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOAiSsrk
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6aa77d4d968so72976a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957996; x=1797562796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FkNmDVUHGn4RoZCYZkSuGWrEjjSpPJTWo5KsQC7qWXE=;
        b=ZOAiSsrkCK1qpLeOthok2CW4/1PWpxRgL+aZjaMFvkHgGtMs6J/+7BQh0k6zA2ztJL
         xp9/iwkb90LqDoajYyxAkNi1xUfsvkiL8EZsk9wjPpZazOsbKStLU7wFjHT11wobiSsg
         TothJyrUHggMzjDlUzsIzJfFgei4C+vV6RkavH/dM5wvOHQ8eZ6I2SzsQCX2MVYGG4jO
         PUGwJ2s10Gu+EE8hVs4C6yaV8WgXuJ0mYQYWSD8qcuNaIcxsA5AFw1hdz6wCZe3BSoYY
         WDy9w5hBZHLPknQEb4JRCKss3+k/wGzNfVEq1Fq9miR9gNaFLq+GedAohS4oaA2/Xpd2
         yJ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957996; x=1797562796;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkNmDVUHGn4RoZCYZkSuGWrEjjSpPJTWo5KsQC7qWXE=;
        b=BD9RHIKwq1h8gX1tNK7LFE93uef8fkag1P/Whf77TbPn/NZzuIPff9UT8udY6GHLgm
         WVEgrdWFF/QDBqaoRWta3yR4OKZ4y41sIrnGk7Nkjbme4oH7xpCMNFtEmWKLDC+5qF14
         pp9Jsd4Il1aXqMUEM/xH8dEHNE8+Kty9IqT8UgirpXAybIiptsYDWPYy643zrAAJasR4
         IEWDDjGQDD6Gne28tICF/IKXwACA6aBtr0kqE7HuuRYgSQ4146PS/agaoLGD1mSQOSII
         707Rj44X1ZTAM6wyNM7GC+DByT5z72quc/IpC4Wr+JbPYikpTY+DguDm4aXMurgs+F/Z
         jH5w==
X-Forwarded-Encrypted: i=1; AL+hErFfPHD6gMO3sN79Gkl3e/mg2rSdfKDm71+KeHX8WVED4iuPs/dzJuyWT0xaQtl9eYjjpzrWe2StTkBP/Eo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+evQfGe8YME7OQQY+zbzMWreBofevsqrLnAald0dRBSAU4Vv1R
	A9qUFMNaJKryJwuVXBoEzXia/INKUbgm/GZJsDSc+uWCzf3NYIn7U9IV
X-Gm-Gg: AZFdTZewgSbS4r1r9OqBAq+6HYGT+UTa3xt5AXvbXn+++T2bQh9U07ffzRd4XO3+D4G
	CCYI1jXweBVZQrVGTKHnHQ/t+HyMCnh7mf94Z1TD7eb1Tp8/pJd/gNJxTIHRNtEP7s5e39iwBB7
	BnEp82FH88rX3O93TPDbZgQkFTdnjgjEJ787mmIRp8thoyq2AOvvxBHc818TgPCGoV9FsO9K/p4
	OGAYwixEt1UedhQsrTSCYlxjacb4EDUi5qWtdobGnhYxAAztq8IhphhAB/nY5SEkwuScfkncNej
	908B6eDWRpdHOyRQJgjl4zL17xJQYfaVRH1lJAj5qp1Uv3d972xtFo1Fn7KWhseNmbgG+akVr71
	1TBGyqQrpgd5ev9fINCu96MDkCcrkHr/vHxGlDg/0HkfeF8TukwceS2YhMJSUzvFlyXVBIVJGhp
	XGKx5hURhyEj+UxqQrnoL4dj0fI/7ijXfgtpPKDvaEu7tZhWv+UlFF0OLKz8kLrJW2gAGKsfPFd
	R0JXOWM+3yNqXT3HcreWRdMLcCjN17wlC8BBizQKljm3m/Xd6GXZPDzk1bvKY3k96iyPAu5qcx+
	FJ5SPTPksobTVUQdvZmV3mGp8NGITyzolf915PBaAwG0KtJ2CUBvy2ewiEGBC2mOZ6dU6XUuGvf
	qIgn6AZI=
X-Received: by 2002:a17:906:5946:b0:c55:8aca:1aff with SMTP id a640c23a62f3a-c55d1deb1a7mr57578866b.0.1796957995699;
        Thu, 10 Dec 2026 18:59:55 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:55 -0800 (PST)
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
Subject: [PATCH 26/44] HID: pidff: Refactor set_effect_report
Date: Fri, 11 Dec 2026 03:58:59 +0100
Message-ID: <20261211025917.2662277-27-tomasz.pakula.oficjalny@gmail.com>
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

Use helpers to clean up the code.
Use the same order of values as in ff api.

There's no harm in setting repeat interval for trigger button
if it was invalid. It's omission was purely vibes-based and only lead
to mentally cluttering the code here.

One of the biggest readability gains of the whole rework. It was
starting to get very messy in here, especially the mental load of
traversing all the pointers and arrays.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 51 ++++++++++++----------------------
 1 file changed, 18 insertions(+), 33 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index ac87d71e0a65..e0cd47897631 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -722,39 +722,24 @@ static bool pidff_needs_set_constant(struct ff_effect *effect,
 static void pidff_set_effect_report(struct pidff_device *pidff,
 				    struct ff_effect *effect)
 {
-	pidff->set_effect[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff->set_effect_type.field->value[0] =
-		pidff_get_effect_type_id(pidff, effect);
+	struct pidff_usage *se = pidff->set_effect;
 
-	pidff_set_duration(&pidff->set_effect[PID_DURATION],
-			   effect->replay.length);
-
-	/* Some games set this to random values that can be out of range */
-	s32 trigger_button_max =
-		pidff->set_effect[PID_TRIGGER_BUTTON].field->logical_maximum;
-	if (effect->trigger.button <= trigger_button_max) {
-		pidff->set_effect[PID_TRIGGER_BUTTON].value[0] =
-			effect->trigger.button;
-		pidff_set_time(&pidff->set_effect[PID_TRIGGER_REPEAT_INT],
-			       effect->trigger.interval);
-	} else {
-		pidff->set_effect[PID_TRIGGER_BUTTON].value[0] = 0;
-		pidff->set_effect[PID_TRIGGER_REPEAT_INT].value[0] = 0;
-	}
-
-	pidff->set_effect[PID_GAIN].value[0] =
-		pidff->set_effect[PID_GAIN].field->logical_maximum;
+	pidff_copy_effect_block_index(pidff, se);
+	pidff_set_effect_type(pidff, effect, 0);
 
+	/* Linux FF api doesn't support per-effect gain */
+	pidff_set_max(&se[PID_GAIN]);
 	pidff_set_effect_direction(pidff, effect);
 
-	/* Omit setting delay field if it's missing */
-	if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DELAY))
-		pidff_set_time(&pidff->set_effect[PID_START_DELAY],
-			       effect->replay.delay);
+	/* Some games set this to random values that can be out of range */
+	pidff_set_valid(&se[PID_TRIGGER_BUTTON], effect->trigger.button);
+	pidff_set_time(&se[PID_TRIGGER_REPEAT_INT], effect->trigger.interval);
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_EFFECT],
-		       HID_REQ_SET_REPORT);
+	pidff_set_duration(&se[PID_DURATION], effect->replay.length);
+	PIDFF_SET_IF_EXISTS(DELAY, pidff_set_time, &se[PID_START_DELAY],
+			    effect->replay.delay);
+
+	pidff_hw_set(pidff, PID_SET_EFFECT, false);
 }
 
 /*
@@ -763,11 +748,11 @@ static void pidff_set_effect_report(struct pidff_device *pidff,
 static bool pidff_needs_set_effect(struct ff_effect *effect,
 				   struct ff_effect *old)
 {
-	return effect->replay.length != old->replay.length ||
-	       effect->trigger.interval != old->trigger.interval ||
-	       effect->trigger.button != old->trigger.button ||
-	       effect->direction != old->direction ||
-	       effect->replay.delay != old->replay.delay;
+	return  effect->direction        != old->direction        ||
+		effect->trigger.button   != old->trigger.button   ||
+		effect->trigger.interval != old->trigger.interval ||
+		effect->replay.length    != old->replay.length    ||
+		effect->replay.delay     != old->replay.delay;
 }
 
 /*
-- 
2.56.1

