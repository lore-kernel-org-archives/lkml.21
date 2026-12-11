Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957996;
	b=0ORdI1GZzEZ/pz96cOtmecoRqKZnIbmFYHqwlTih3kFwxnOn2aJe1g2gxe0MTHkNPK+x
	 la2M5dQoHGfu0GN1PaP2rxvbE6923WlrT7HKoi4iNs3reSxYuWXMHTY2rzgvmJ4IW1Nq1
	 slmA/xHN6tnR47JlExq3TfsuBOZiaj8xcUosV543fzkPJmGu+/lHwr1qFeapgDAFg416H
	 sFM38Q5gvqVm/Ie0qRZp+mZXBiQr3b9+3n4M1/rQnfXN+oDxlVp5ufVoCXY8pxLIafkmX
	 bOOHl6J+0Uk+bQkpZ2hiyczSY1cmw2M6gWDOyGqXEhUTJJJKt58siF3KyAlTcMOKJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZdBB011v9SVd8yPq62L5GM9TX3mK1GnC9F1ewYefwn4=;
	b=ngURTddtwH58a6ObRVaDAjGLRf0oFbAh1Vnbk1qowJI5TbLIRiMzcPw/phOTsF/2p/UQ
	 Vjd1qiK73uwRTk9O0H0O53GtoszN+C6JQQZgvyoyHwMmj3adCyvffjVNRMmqYDJp5Zr96
	 8eaoOMfmJtUnfVMGBs+myUwbF3BF+oCBMBHVB3hs6VUsO2n60qRUMLU74BJrCtcPxCOC+
	 leeNM0MyfCH6O8iYeKmpWN+3NCN7dZVBb1K81Mk0bIYE35Yhjx7s1LDrvbZKE6DFUONak
	 +nuK8qyoEn5QBelXMUoh5iin3TwswRrkF96RpgLQuGmj1lpge/acoR0xJYbTRXyEfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqXDiWx8;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A9460A3827
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A9460A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqXDiWx8
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b75c0f5fe8so41201a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957994; x=1797562794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdBB011v9SVd8yPq62L5GM9TX3mK1GnC9F1ewYefwn4=;
        b=yqXDiWx83pjSIQXG8JgJUsBq7tjW629gGl0nCgYNSSyj7WipylXH1skOsDWyNiaH8y
         dTJc2/wbAUVO2tTztK3wJoHlC7zaY2x2dtDrmaEx41EXJERmDkX8a/L03jcUgD18TluQ
         Wmr5aluSIuZAcuzpxjZLotm6Zl2U3W8nKxAy26kWlrmXhKfwudkTVqPBC/pa8J+QxCsL
         IwY4QcuQ/QWqEETfX+HnaEFjVAxC+bN4YgjAYf51FtzBzjYMXwg7GPKQ4ucjm/+CY1nP
         R5ehZSWWpcdsZD53smaR7aXg9KfBYEDmd0gf+Rt8h2CkVtBYh4PSd+euMPk16cRmGyO5
         ZRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957994; x=1797562794;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdBB011v9SVd8yPq62L5GM9TX3mK1GnC9F1ewYefwn4=;
        b=ZlnBzN0qNvMl7urcpZ8HH8UtKoBr7CRkyv6V77MyoV6LnJaywCjjogDheNlfYt9I4f
         lF5/irswLMU3vTUc/qr1sedDg3V/zMs+8VgHuaCcajqqB6eRBxfmNXR4IF4dryY2DRU8
         52QXAenq9C36AJlE61ThmEmT5GktLttr0zEpmrJ0OtHFzy9BqV/swfTCbaff39hEsynf
         eARzELp1aGKlnN0rSbhHPhvSXGc0EdDJoBk9gKd2+kLaWYL23cvRYMInOCCKjS4KoQQE
         gT+fceu1RGI13rHaF1rfg6uWqImgVLHus+icNgC0GryjohWyidTLeyfKZkYmwZae9LB8
         HvVQ==
X-Forwarded-Encrypted: i=1; AL+hErEHmzdMjVXKXTEgMwMiPUeKKd0V/6x4IeTciIGpmFafb35j7nB/GJeSir0SMLAW0c7ZV/JgpdOTo3kgj80=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZX0PFzixXGpCzpo9GZEjgHDFpsoY5AZLhcZ23kk25848xVcND
	Yi1woPuS1aH67Bj8GTFk5iWeZ/xHx6DijMJm95m6lFMOl+VE8U0pKBrB
X-Gm-Gg: AZFdTZdDkOw1r9OuDedbdyavny1l5ILwQ2bBhh57+/Gz5tYLNd1t/rbMADEUpqXeYvP
	COHTTcIs8Pz9PRyiFKuaUYkR5N5qLyoVutVrQiMEadvDBgsSHya6MtTWWtvhARJk39fQbtDemnv
	FGiBtwNlcZDW87VgPqsB0YvpvodtMcgMKUjIaM6/4uebBZ42ZwdLp1/ZA9LJPH3gjKVGCPrjOdx
	FW8mWi0g/R2UBzwNnh0P7rVXMfQMWdCHm2oTf6+mEEpHd/NkQBMLYHDXg2jXuR2Z8xqjucJdz4E
	FqCAG+dGwRy0xSLCr6GiK2yrF0Gn4zFJ3FqsoG4Eeoca1wQOA1QRK9kKoAHtC2A8lajWK3vn+dv
	NUF5Sy2ch0SSIv9IFVPH7kUxyX6B/RSHbJ4AtuxG/qpoGToqxzPPLI3l7EC06lZBCnyixmWqqqz
	J+177KsDfB6+LfK5bq8aQdRB3g00qUV1+bWTQcLNVm6xULiuoRZrrWt6jhW18fyEAOFo/fTfxJM
	SJQ+eZw0SFsgbrye6dV7N4AoOhMsCv5qA/DaQiPVV3izeUNuwwIywiTiNmlC7VKt87zUYQ0zM4w
	HYPEZUDT6+cl3UeubwHiVBMVUpqZmsoezSBkR6WRXbltP9hiF36sMlQdHosuoGioB0lU8HFEhzl
	myLjiK1EK
X-Received: by 2002:a17:907:a812:b0:c55:8557:5a7d with SMTP id a640c23a62f3a-c55d0da652cmr79525866b.1.1796957994330;
        Thu, 10 Dec 2026 18:59:54 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:54 -0800 (PST)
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
Subject: [PATCH 25/44] HID: pidff: Refactor set_constant_report
Date: Fri, 11 Dec 2026 03:58:58 +0100
Message-ID: <20261211025917.2662277-26-tomasz.pakula.oficjalny@gmail.com>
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

Small function yet big gains in readability.

Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 002731fb443e..ac87d71e0a65 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -700,13 +700,11 @@ static bool pidff_needs_set_envelope(struct ff_envelope *envelope,
 static void pidff_set_constant_report(struct pidff_device *pidff,
 				      struct ff_effect *effect)
 {
-	pidff->set_constant[PID_EFFECT_BLOCK_INDEX].value[0] =
-		pidff->block_load[PID_EFFECT_BLOCK_INDEX].value[0];
-	pidff_set_signed(&pidff->set_constant[PID_MAGNITUDE],
-			 effect->u.constant.level);
+	struct pidff_usage *sc = pidff->set_constant;
 
-	hid_hw_request(pidff->hid, pidff->reports[PID_SET_CONSTANT],
-		       HID_REQ_SET_REPORT);
+	pidff_copy_effect_block_index(pidff, sc);
+	pidff_set_signed(&sc[PID_MAGNITUDE], effect->u.constant.level);
+	pidff_hw_set(pidff, PID_SET_CONSTANT, false);
 }
 
 /*
-- 
2.56.1

