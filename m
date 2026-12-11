Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957969;
	b=RnlmtICFJkG5Oomj5n2h8Wz2kly11TrQtIZ+Aqbs8ZMVEtHPHA6nYixA2OZjJuwrrNcI
	 VokWj6cAMs1E9aCpjMPR0TOH4AwF3YEGwx8d5zxFL1ZFONpw0QfzbX2ztEDCYnFONAvtD
	 wvy4ksF1JSh7BPBwAP1cufR7YiLLKAcYJo2LavbQTTgZhx5QwN5mufn2iOPgNZU2MgRC/
	 rskLIlWIjqhw65iSiWdPV0PPhsVNK4AldmCAZMucVl51b5hl2N0W23KE/k/XKi7VolIxt
	 obH/XRgpkHQqjSCklB86R+RUhaEVAU19ckx9oW5avt8aNUj8oXKp3QzIS/d26sXbrvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NrgsYm6sDETp6zs6RhWgRiC953KqF5a1rfr79b4/3sQ=;
	b=2lZEDOJawDTH4ZXbYQ17R0pkJazRVT4QO6eY611WM9H+U5g7uhuggPgO5y4fuvfyFT+p
	 xYh9oA5K29zhNuz1FFm4ROYOGk0DmqJJWDz0aUTZ+ZtHdBJ5qztre+yAanPecC6OAn6NG
	 UIt3ExAbLg8VJxyetiaLI5iC1t/JVSa5PsXkqg2+Z2ikcnqLlGRoXPISxDT0CTQHA5O5d
	 sZzS/nPaY9hoDFbOlgnWuwqHbM4c39BaHjI3JiM8lx+UEVwyBjLipRDcI7DXqmKnjTt9E
	 +5RiCV1kYPewgbgMYJ20xVS0KDeIFtHVp2C8M8zh9M0ybkp9hsA7Q2SDGuCaxME4x2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZsQEtC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D3B606A684
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D3B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGZsQEtC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba85ac95b7so62068a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957968; x=1797562768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NrgsYm6sDETp6zs6RhWgRiC953KqF5a1rfr79b4/3sQ=;
        b=JGZsQEtCKs75YPcWxwheHjbhnUH9/A5LmSYgA5iwu0Ju8UTNEJ0lLsCI62qOFhScHf
         2OXgdLdKCDunvqMvkot7JQpdNRR3eEtAx35iCcAlYijxWzbpYSNAmvHsYvliPw90DRfF
         iWY+wPMZtvdloDqrWi4LgjOem4W2svmitYS+zXgEUQvyLnctLZad1jvtlVVYSBUHMDBX
         6P0SyV4uRy8l6Mv9lgCYalYMyAPaH7+bkz/J1teLzy9/j47ZQaFFCHm329EEfjHb+0ub
         q0Shg5rX99z8ezJcQcsPQGJ0VbyG6RnHvVZVwBBjCwK42Yq0CVAWk6aDWk+dIsVWF6Pe
         SarA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957968; x=1797562768;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NrgsYm6sDETp6zs6RhWgRiC953KqF5a1rfr79b4/3sQ=;
        b=nV7ff8OT795E/BtdQfC3TcyutI2ALFLRnP2nBk4R0f6WnhnKpKrkfI960pywF8yvkE
         qq1x/5mpL3nyNsiGp0+GHzEa+DTCRmbuBbF93dohtJTPYLm01fAWyMhg9bV2u2yBblpr
         rP2tTpsIxs2IsRAatSx/L4Tv7H9SmeSQXaYgYio1B7qCDBUuK/4sbQ7wm+c8PS+nWUa6
         ySSh0J/e0u02L8WyiUNnLRnac8Eylvz/4g5DMGPj9QyZ8ZkwyBK0Q9KDZAwLuSFM421l
         a4x3JVyVU1oWd/Pxapb2BtR3Zhv7wC+NIif8K2T3qRzOsYDiuys2drWcEReOvLx3wX5e
         WBWg==
X-Forwarded-Encrypted: i=1; AL+hErGW7ZUtcvxhnYsdtiqpjW2TMB3cxMY1wywm0j4ZVUk97yDzrFJLXylSMEU7YVWuYxdSpXxmb8WO0MUEx/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmKLQFEAyKgSFTHxTQ1EsVkGJsfbHPRfP5MX6rayGMRwX70an7
	tv0XrK997ULgPDDbc7XeT6figm64ZEBIXK2Lulpd0mpXIx/gg7jJVhUO
X-Gm-Gg: AZFdTZfmCPzLekKsjV84gmbOV+sr6yaTbba1FwjwPP89/iN78YJeyUms8Xyofhr8ZH1
	MD68Yl5nYbpUd3gQNzn3umpAzIpvXQvJm+hymwNcDhVv8y5Q2sqjXS96j643jQUn9J6Vrpe4/nU
	7xhzEE9xEszuz4MqxfuaUCzbMh2ivt0Qy7+hot4EYke5VnYJvmLcLKPcgyQ0b3JDAihZs8OughV
	9dQqfKGv871yeFMSFzgMJG1dIBN99VfSIv0nuoCovh8s6XA5zaX6vrhnyo7ieCfIA2jx3NQgaA7
	g6gvR1aYO/xH+Pb4u/FyFKCnZDDi1PaySleXZXUAdxKvFIDx+B6nm7+NRmqoxx6PXFr3V99uVrX
	PVNeDux41WNWYNvO8NanuvvZgQyVvVb0T8u/FOsyQ9g7CzN1H5OVZKqife6WGBzB6YyH+Z/Xs6L
	88kRIT+33Bz39UEdaym0DZjMDNwnPhKDDUzIVijrea8r3wU+pe6gZE1HeVZ2hnaff9gJ4fqe2Z/
	/mMGI0/fX8pbQmS3ppSg4ny8hhICur5W++snAAO1WAUMi1aqZLLoDsAyO53BS5C2bFjb9OiwEqt
	4Te/Zo4cTMmhhC0IpEMZnQOJ7tnCK79FrPakLM5kNMKQP9lVVmCorjqWJAbccW1f5wM25ZY4J0h
	B+PxvLzE=
X-Received: by 2002:a17:907:fdc9:b0:c55:957b:a57 with SMTP id a640c23a62f3a-c55d10ad198mr77278066b.3.1796957967489;
        Thu, 10 Dec 2026 18:59:27 -0800 (PST)
Received: from laptok.lan (87-205-5-123.static.ip.netia.com.pl. [87.205.5.123])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa4e47sm36767766b.49.2026.12.10.18.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:59:27 -0800 (PST)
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
Subject: [PATCH 03/44] HID: pidff: bound the unit exponent rescaling loop
Date: Fri, 11 Dec 2026 03:58:36 +0100
Message-ID: <20261211025917.2662277-4-tomasz.pakula.oficjalny@gmail.com>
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

pidff_rescale_time() walks the device-provided unit exponent one step
at a time, allowing extreme values to cause billions of iterations
while ff->mutex is held. In a UHID test with an INT_MIN exponent,
EVIOCSFF took 3.1 to 4.3 seconds to upload a finite-duration effect.

Stop rescaling once scaled_time becomes zero, since further
multiplication or division by 10 cannot change the result. The u32
value becomes zero within 32 multiplications by 10, and the u16
input within 5 divisions. This bounds the loops while preserving
their results for all exponents, including wraparound.

Also warn during initialization if the duration field's unit exponent
is outside the range -8 to 0. This helps identify unusual device
descriptors without logging on every effect upload or changing the
rescaling result.

Fixes: 8713107221a8 ("HID: pidff: Rescale time values to match field units")
Cc: stable@vger.kernel.org
Signed-off-by: Shengzhuo Wei <me@cherr.cc>
Reviewed-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Tomasz Pakuła <tomasz.pakula.oficjalny@gmail.com>
---
 drivers/hid/usbhid/hid-pidff.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 856e49249936..d0638f6b5a78 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -354,9 +354,9 @@ static u32 pidff_rescale_time(u16 time, struct hid_field *field)
 	int exponent = field->unit_exponent;
 
 	pr_debug("time field exponent: %d\n", exponent);
-	for (; exponent < FF_TIME_EXPONENT; exponent++)
+	for (; scaled_time && exponent < FF_TIME_EXPONENT; exponent++)
 		scaled_time *= 10;
-	for (; exponent > FF_TIME_EXPONENT; exponent--)
+	for (; scaled_time && exponent > FF_TIME_EXPONENT; exponent--)
 		scaled_time /= 10;
 
 	pr_debug("time calculated from %d to %d\n", time, scaled_time);
@@ -1442,6 +1442,13 @@ static int pidff_init_fields(struct pidff_device *pidff, struct input_dev *dev)
 		return -ENODEV;
 	}
 
+	int exp = pidff->set_effect[PID_DURATION].field->unit_exponent;
+
+	if (exp < -8 || exp > 0)
+		hid_warn(pidff->hid,
+			 "duration field has unusual time unit exponent %d\n",
+			 exp);
+
 	PIDFF_FIND_FIELDS(block_load, PID_BLOCK_LOAD, 0);
 	if (!pidff->block_load[PID_EFFECT_BLOCK_INDEX].value) {
 		hid_err(pidff->hid, "unknown pid_block_load report layout\n");
-- 
2.56.1

