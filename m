Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957970;
	b=qrucuy8nDK1mKBN28x1KWVs3Nki3bp+97QXe2Wicc0Rqj71MrA5h57smDN5OPWxu33bE
	 fQLu21YkXYYmjOnbPyw0NkmyPF/y0WKpqTvU2GZxbZNe/TjlrjyxpXte7LkZqOBSxH70T
	 YYwDpeY2CvqbHIZp95OV62PgiG+f1VIjYJ4DxQt88JXjPEb5cbowxc2IPiE3Y9SYssddh
	 4TM+8jnt5rMIjyr+er0GXZdIK49pG38dS814LYJra58RqYLsBhXavfokPLcX1wTDGDjgD
	 LX7GNAAZ+Cvop3XikQOpDqVV6r/+Z7qa/cZGPL4cX4RU99XCBConzzRIX2merN0kzZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w/IPF9SwGvGbw+HN8pVLLPwWK23qUob7kxPvm4r19yk=;
	b=SvXpIzicqgDLZD5oDY7BjwM0OPQ1r9/fsR9W1YeequU/mLoFOLP9YSseDSTTceY4ncB7
	 xCwR5AMtYlWzjrFG2Ua4LMqjVqQmQfyjGOciOmcVqCRoDLHaAT3X3FqV0sNspFyjFI0gx
	 KmmkyHCZCo6ucLmGCxx1FXYs2gZDfku7Y/GX0dnqa/+7qDjtQ4BmmGeBDXdlz9VpU/AEY
	 jFd3a0oSl0XD+3TKhIoVuq44qqmw4wpm1x8WhbvjEXdU+oJiURsgVG6GKvOqzpMd5StPN
	 Jm/H8373cUWbDtd3Rd6cAHMC++5amm5qQH3azbOsaZHkdIL0LhJkMSm57xPU+kw30Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzMiH+Ym;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7730E606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7730E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mzMiH+Ym
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c52b17b9a08so4904166b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957969; x=1797562769; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w/IPF9SwGvGbw+HN8pVLLPwWK23qUob7kxPvm4r19yk=;
        b=mzMiH+YmarxKBJHTbb2LF0T7VAMW2+9o01qlyrn58+iOI2NqxUgU+AVUtMUfK+a7IG
         2SvascjF35Ho/diwt8+a8f7j4EsY0JYAqnEfaY5s/jW4xTujZcoK06XJjUYtLJs159jT
         QuLZZxbv6262Yxa1sCrmsuwGESv6y9JKjFhKueYkpjbUXY/018nLrESNhZh4Fq/DTfU6
         j+qXy6odEzD1V3Ei3C7Ys2MTMOg2h5hrwMYWl8TOG+1lrzjK1e9ZxQHMFYMgsvXoqZfr
         4X8UCCCWTBEXDEBxoSer2eqMVZOtTeOQP2SsoS8ayvrsk/3s0MHSP5E9AMUKpwHzRtiJ
         B00A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957969; x=1797562769;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/IPF9SwGvGbw+HN8pVLLPwWK23qUob7kxPvm4r19yk=;
        b=ovtEy3pnckyJGyJqxuFMyYKXK8zer638VxXIpTGs0XMcVxN6YRVWexbhJQ7ujVEoCz
         S6kyXZnJTMptPnDV0eWv1eNWGTLiDX5xeEpNXooHX2gMu0V2rPQjYLQIiHG2S4M5en+w
         WcBTB/jI2aGkwRRrsJw1ln0zk5tLmz7Dq/ky/Xh2+p0w7Gyk5jSdfefR4lJW+PQgw0Tj
         xeK3uSwqeiEqnSam1JjPCyexUulrII46km3t7cHq5O/XhTZ2g2outPV7GeS9HzTuv0qW
         6KsRjIxe7d7KyL/XQs7s8wZOP7Ubjyjz+rQTk6G6XQi6Iaka9l0rAg0+fJWlVD4dhSwj
         l13A==
X-Forwarded-Encrypted: i=1; AL+hErEdnIGXUnoaMmmNA9thCFcr7E9XglXil/BtCSEESbESlIQKPVe/NyxhzYguYERET7c0fFDsKMV71l6aly8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxD7qFDQjXXFOwJvCMKv+FkhGPu6Ssm7T4NoSEyCIoRGBRDoFp
	Ycu0QneG0pxonVf0QY59fUSku9T5xwAT4Vx32ADiYTHJ6P9BcYqj7SWP
X-Gm-Gg: AZFdTZdLwhuJjz3uZDO+R/0SLM1pld2hlrI9vcOjJnphNqcp8gToWr0Pzpr9XvywgIE
	ulr+cJ2kSG29XXVSz515mcV9DMtIYqwEJJRAfJMVa50YR/ievB0zYP3OLifqv1do626OycdNm9q
	KsgR2OiJ6sr8lLZ5D/sJ3EIjq18L4vc2wOLxAj5grEvo8G+j8MzyMA4wJcz9ofUn5B22uZi8emY
	Enq4j0dgTp32eEeLlv0/ZR3o6Xg1pHY+wtBgXLpPIoMM1LTuip+kiVBBZlQSQef7RLAij8Xjalt
	3I0B28DbkeIY9wTsqpWt+WUYvexRXnBfiYg9b09MaMVq39M26TusaKNDHYaHpN91MGQUkCPk5Ta
	5oMWlThUHqP5vboT+6HAuBU7JELH7gaMLwPUc/bbjmcfbqVD6zbZYMkgViCEBrd3wKv+mzPzZIA
	XFQvwUqIBoXvrD0GsiC8MPn+CvEZEH4dQSeutd4XKYd5fFdLZx6gBWzqTIz8GDzFCRNmHNwLMw2
	mofy5822vMFiEnQZqEBxJ4E/3F6HST5LVc1enfoqZbw7VcYMCPKrNFGRnpsWQFODeVUobLtP7R1
	3aYP9m8vYQC6K/we9gCyJhi86cVYXhFM2Dz9ql/gw6D+x5LTniC56GuIIgZvGaQqfzvmGro7GAA
	9wlrve0l7
X-Received: by 2002:a17:907:7e66:b0:c51:356c:2657 with SMTP id a640c23a62f3a-c55d21e489bmr64963466b.3.1796957968853;
        Thu, 10 Dec 2026 18:59:28 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:28 -0800 (PST)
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
Subject: [PATCH 04/44] HID: pidff: Fix negative saturation scaling
Date: Fri, 11 Dec 2026 03:58:37 +0100
Message-ID: <20261211025917.2662277-5-tomasz.pakula.oficjalny@gmail.com>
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

From: William Valzelli <info@w-valzelli.dev>

Negative Saturation is an unsigned magnitude like Positive Saturation,
but since the MISSING_NEG_SATURATION quirk was added it has been set
with pidff_set_signed() on the __u16 left_saturation. Values above
0x7FFF wrap negative, so the common full-range 0xFFFF becomes ~0, and
values up to 0x7FFF are scaled twice as large as intended.

Set it with pidff_set() again, the same as Positive Saturation.

Seen on a VNM Elite wheelbase: with Assetto Corsa Competizione the
device received 0 for negative and 10000 for positive saturation of the
same effect. After this change both are 10000.

Fixes: d9cef0989ace ("HID: pidff: Add MISSING_NEG_SATURATION quirk")
Signed-off-by: William Valzelli <info@w-valzelli.dev>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index d0638f6b5a78..54ad6c8b8508 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -634,8 +634,8 @@ static void pidff_set_condition_report(struct pidff_device *pidff,
 
 		/* Omit Negative Saturation if missing */
 		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_NEG_SATURATION))
-			pidff_set_signed(&pidff->set_condition[PID_NEG_SATURATION],
-					effect->u.condition[i].left_saturation);
+			pidff_set(&pidff->set_condition[PID_NEG_SATURATION],
+				  effect->u.condition[i].left_saturation);
 
 		/* Omit Deadband field if missing */
 		if (!(pidff->quirks & HID_PIDFF_QUIRK_MISSING_DEADBAND))
-- 
2.56.1

