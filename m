Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957968;
	b=Cx4vIxIXzDEvRK0KMsQ5xhTkwZ77QGSefhq2Xa6yL35xGqsOMfNK+6jicnelD2xbxe0n
	 9J6b9OapNwefS9O6/9tk0iitLM0SQ83dfCzUzBEL4RrmiI31fnjRFUylCxBBnnsD8T1id
	 eI9mLTXK4oO7nWc7OCrK8da/hjox3dGnFufSzuvDtacuR+n2VZ4heB7yIWYC2qvyN4GOk
	 7aC7SYiid2xw0zpRy4H3QRIWD/c7JrQ1SKw/evh8Kfk3WY4vUctZQ4uYdKfxkzv8v3vri
	 FQgJOJS+T5rqU5UVM/+y2aVOgfZG+Et4DEhY/pSXEicf6QyK2bo1kyk8PgkgPT6UGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EK41aU+dfczGDTTyKkV/AlVkIzbgkYEt7s14Aq1z+3Y=;
	b=kG8yq9P6HhOro3D0bqhKbglw17ML9GZoYdMQI7rMTvVsP9ltAfxtIRe7p+5qSPcgBafN
	 qcF1Se95VTmXhObiNEhmzFIjEUpZvIVPRGBBBVkT22+cDZODPmTLbUNCFmGBS2UggTpPq
	 fj6IWlonlp6JUfbduGfUsQn2XBFHvUcseKC+IlNek6VlW7HqbLjCdLEDV/RaR1I2BJjvg
	 37dbdACuEz9AGGvHaAaF0auLk4x9r3IESkvtwBxioMYSmWKpfNoeAYH8/IXg09HowZIxV
	 Lldq97QMf0PA4S2lTrv4xzQOXC2R5emiCneFLh/OU1/RJE1YDA/jnd0tAr28rPLZDqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZvD2+n/4";
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B461D606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B461D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvD2+n/4
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b89399d92cso50278a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957966; x=1797562766; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EK41aU+dfczGDTTyKkV/AlVkIzbgkYEt7s14Aq1z+3Y=;
        b=ZvD2+n/4fLBxDwIOBn3p2Rv54kmyqpyUqj6ZyL6sbEMWIFp8ltn6t/TZCpl4D/kH4B
         HDc+Gc3TEFFL7I/gZTooLoVxybflLioQOCFjXUP44Qe0/gVWTU5Msm4gWxDcSx2YFdWz
         xk0E3JK43X42zcRqLCE9zxEZxavhksPkxcxLy9KxrTbE2OIaTUb4ydhmxiLlOT6HiRZB
         lBwrKA6Fotmq2GnRoHTahPYJLrOAQNI7195wSSKpj8Kgotcy/fYY5dulYetPAL7/trZB
         CaFPcV8BlDz9S4Ot5fw9uB8g+l14FzNDUBPCYR/7+9z64XpQjPj5mmUsRRwJk/BqdNv3
         jCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957966; x=1797562766;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EK41aU+dfczGDTTyKkV/AlVkIzbgkYEt7s14Aq1z+3Y=;
        b=ZkZJ6SiBhTxVUa9LGSQa5D6B8VjaBdgkp8kxj11jMDjOlEB8rFS+IMLNENxq9CzYIj
         07stf+MZDf5WeYJ5bEW3YVD5NMeja4lDI9HDlJwsjT0qYYOJUhyeUqry24JuDjYkG6aJ
         p3iPGXh7QW7a5HjlOaPiPUlMSNytgjFdGdNTxfWu1AJL/CqUFeAg2fAmMCtTbdQYilwO
         j4NE/GckhYWlrRoHZzXfZBKw/3fXAMpKeJBuR7CiD9pJUGxMAW7kD3esABftu+mbGrIV
         ZvUwmAm7akmuIfvfBHRY7xAI5bGNjLNqOsOS1RlHQcFiRT7p5ANYU+jt9Qt7JRhLLiPb
         X5iA==
X-Forwarded-Encrypted: i=1; AL+hErFPxOQTSmZZvsxKzGe13ggesfJ+HkwiUqXeCJ7Wybl5V6IlNylq7lwY2V/h80SSDychuArtLVoUlhEq9l0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpYQkjSVnPIXHY7pz0GTpI352rDORG2igh52tfoSQxwdA5PXBo
	dKLi55UpmHc5vBe+x7YtKri4VwzVULHOxuPFAe36d7LiYa8GMAiJE+j4
X-Gm-Gg: AZFdTZcDmNv31BTEZ6Onfhzy+GhvQBG+EDvIh51PKGcIEybic6U29a5SNMsVllVif9J
	TSN/7afcLQB73yhohoKqndwEa9WabJ+eAxgSLt/B/Vp6tomwtZSfcKHWR9sWiBO10T/HWJcD/cI
	PzSJCmZO4wpI5tTc7cnAWVehz1LdHI0M6amsjlitSG6mlfa67VSiivN8UuDrQ9PO7gYJQ+JUOGb
	P9cnqXmG+tkyAxqItOvWi0FTLkoA61SqGP1IUhxVtrWlHcr6uZKMlhrJpPpI/y/G+SEw2rxNflD
	WqY22/bVf4VFH2GF6Xoulj9+tRvqcSxn7+5AqDr82CWIrcKnX7kU2rfc8GIyVtcbmfU8azD2BY9
	6PrTFXgeoY+PFcKX82XWuFCQ/sOSFiU3rHhXvH0ySume6sOLpkvkR4JOuFkMvP8HknO/u6dCjUP
	T4pjnm4GaKylUzSrbXclHyi/ayo7ycHvHiPPzGKOTM+YG17FXd/sDS4C2jVhB7ow8AFBz6cLFY8
	UGrPIrexj48D4BHCkbx0GOpIX4PulsP9X8vcqVAjwF32PwZfpPSwGkpC5Mkl6SpE6BTyfupauog
	5mliBiUAS7iW8qmfREZ8VrkDY16x4WBdT0fPVF/p5FImZswqFbFC9FDimFZ4CiM1T4/Zz3TAiJ8
	LdSDxJ/UR
X-Received: by 2002:a17:907:ec0e:b0:c51:f757:12ee with SMTP id a640c23a62f3a-c55d1121f73mr79830466b.3.1796957966133;
        Thu, 10 Dec 2026 18:59:26 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:25 -0800 (PST)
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
Subject: [PATCH 02/44] HID: pidff: fix undefined shift for infinite duration
Date: Fri, 11 Dec 2026 03:58:35 +0100
Message-ID: <20261211025917.2662277-3-tomasz.pakula.oficjalny@gmail.com>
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

From: Shengzhuo Wei <me@cherr.cc>

pidff_set_duration() computes the infinite duration as
(1U << report_size) - 1, but report_size comes from the device's
report descriptor and can be 32 or greater. This causes an undefined
shift. A UHID test on x86-64 triggers UBSAN and programs a 32-bit
duration field as zero instead of 0xffffffff.

For report sizes of 32 or more, store -1 in the s32 field value to
set all 32 bits without shifting. Keep the existing calculation for
smaller fields.

Fixes: 1a575044d516 ("HID: pidff: Compute INFINITE value instead of using hardcoded 0xffff")
Cc: stable@vger.kernel.org
Signed-off-by: Shengzhuo Wei <me@cherr.cc>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 5e4a937237d5..856e49249936 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -394,7 +394,9 @@ static void pidff_set_duration(struct pidff_usage *usage, u16 duration)
 {
 	/* PID defines INFINITE as the max possible value for duration field */
 	if (pidff_is_duration_infinite(duration)) {
-		usage->value[0] = (1U << usage->field->report_size) - 1;
+		usage->value[0] = -1;
+		if (usage->field->report_size < 32)
+			usage->value[0] = (1U << usage->field->report_size) - 1;
 		return;
 	}
 
-- 
2.56.1

