Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676006;
	b=YYxzmC3g515ohHZLQEmsTJXhNxNnNBbxj83avuRPhCC/prGEVSb9WhkyGptZflVbhiqi
	 VgS8Ry8bMrisjs0K2E+hvVCMWJU/9T9YjLD/aiHT2jKtyVziHr/tHdYfonhGMvwsMQ7wn
	 497HYrL5JamFQi6hAZHJlmbUZ7nqRyj/Q9aU4rHo+qPOJQORMoo0iSPqKci6/9p4/RgR1
	 V1mNoNHJgdC85phkjJt2+gNBdRFVe3MbVCG8vkMSj1gac8XpO/18auiCE+6NRlGEbgaYh
	 xBI0mILtQHojybxRnxs+BovbnM46OjatHrYD2sUd6Zqj7+3Zy5XH4DHyFomtHVtAyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
	b=wMScdITsaQyhRK+Xjnt4VZlSH8jbWcyV3WUNT3S9en1K8A+RRn7Qx3Oiawo8SeKIJ7Lg
	 UwivV3RvmVitXPwL6YOxmbjvRSb236YLzNJEna2sI/DGoP+He7xCBjn5KZNqb1gltMQQP
	 aM8DvRKMvpJGnwjGHqmRxX41YwivsZk9kQmbaufkvt1P9hikOjoBGy+icardZ04JxM5ey
	 sGxmusSaOhRG0J1tV4sU6mxuUCC/Kpl8MKCU9sIhYTJnyikuz5n5qoLbfJZYnCDXIodcX
	 k5r/DN9KtYWcFLl+Gs2xVotEamI33ZQxkqoDt9/Wr2uK2nHn8O50JDG0NYg0fdw0YXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO1eBE+d;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7254606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7254606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO1eBE+d
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1923782a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676005; x=1798280805; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
        b=MO1eBE+dYssR1tQVPGpqFIaEhDnu2pnFbDhmaxlbysNg8Sq4NTRDCgTprVt6RoChP+
         GD/IatKTddY3bknARguWHFBQ9t2kq86CiWZ7EHyizUI3YQ1m8CHloQ4eoiTZ1imuL5Oi
         sPP6S2cq6xSEJL8NX88nM4zRYRkriIQpGZbyQXVB2ZCI72fIEDF3y1uDeCq2Yqq/1coX
         kxosfOI2dFtcZ1rKhFX8pGtIBcOGNUaKvR6rhuWF3JEzwF328R5awMVwcQoh3YnqgCko
         XHbBsmN72rwDZZPkW0EZHmJhdst/lz5huvk422dpcppEfOYKYxcR77IE1tztzhTNNrBp
         Puug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676005; x=1798280805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3fqCqZulj5Q5v2pnYUWU6EI7OU4xbj6PMLK9daKL5TE=;
        b=VLiZwSDCJELHV3VyPq9OWYiPbtigvQGpir1kncrQRUa6PANVu1o/nBWoMi6fT2lCKt
         kELq80QpXkjLYqpVtsuW+eJhndq+lTs7irK4ERi6JrRnxmGoCKTYjgUhq2bySvtDtA0H
         fk8Y2L9AAnwKOBgiHf0Hw4jGHomwGStlY1mlBbJHPB1m7GHQ50ZWPvaRaXaK4VQOwm7S
         azdOxvUByzvxkC6inmkJ37ltdUQLuG4YzUCCVvRd+JMxHR2CiDqN8AT7Kc2m60uMHctJ
         2CYYIcKKZVwo81az4ulDVc7C1YvkLvwT5tJYsmdJsFAYfkzzIkN771B+Jprgtnww6b3l
         KZWA==
X-Forwarded-Encrypted: i=1; AL+hErHQ/Z5Icrq8ziz1U7U3wPa4TUAIrkrsWHzaeTfMCc3keHXtBSpIAZIRZVwLCAoea0MzKO4dUF28FiSy/fQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd87Eg529v/6RQZKQdsIaSOEhGGzJwe/pn1DlMM721nUNmX6r1
	UnhGxMA+enwzUzWDzxr/QwQ/OM5ULINPPaWhtDCf1uze/MqDg17EFG2K
X-Gm-Gg: AZFdTZdBWQtAV2lsGf46M2hhQ2qBC08fXZv94xPVrt6nOWYYGDAMhCYJdCr/jNl6lqH
	ibNm9C/l9rGSfEelwz2HvrMbTprLmLS8EoQV5ZFVtvM1dDRBz19Fa7eY9cSi0YJN7BD3DsC3I8x
	pZe18OythPGSSQRDHZ21ZKOs9Ed18rD1UU0OXcT9/kWxLyYnDUjhC5MQ4pEr5Z752WHG7prWUih
	4UmenfUB4SJz8yzheI8ZVntF8z+V+QrIf8DSXcEFZC6Rk3fl9Wd7W7RkSiXRR2Q1bmUTHMkFkVW
	+sfTLeQ/Y1NHbnBJAlUPlsiy63Y/2v6pJ0oYa4v/FdEqvGCzh0ZLBTyZh6v6/0fx9hBCwRoBQp8
	Sa+lZzRT4neV9r3EQ8LwM+9/0dQRvAogktrZbd59sjcaz/1DyhQkMSq32R+9lVQ4ZMUPkO6pPw7
	jAeWwxFrDl8euBznp5vTPsR9yqx0vwkmD15h5lwnckTk+WcpDdW4UZSN8P4U/pX5eJ+Jq6gOUA1
	JO9de/oYB5XiW34xdqLykdz6muY4+XQfvWrQYn56v/5xJelHXLuixQW/NILrujGoS8O2w9OMuAW
	0FmL9oGyBmZAGV3F1ILzpZdCPFWLW5qlZ6GHYHSxr5qTDFxKmTvDclpl8G3J0Ia+4Dpx8TFglEb
	DBFtUMH4B33/Dz7COoIpc5sxzMAhS+C/WO8EtLEA4Omvz6AHhfShqG8w2UBAyo0BbCPGyia2RjQ
	s=
X-Received: by 2002:a17:90b:3c8e:b0:3ad:a462:f07f with SMTP id 98e67ed59e1d1-3b9b424852bmr1059139a91.45.1797676005036;
        Sat, 19 Dec 2026 02:26:45 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:44 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] leds: is31fl32xx: Fix undefined register write on is31fl3293 with 22khz-pwm
Date: Sat, 19 Dec 2026 18:26:30 +0800
Message-ID: <20261219102632.120327-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

is31fl3293_cdef left output_frequency_setting_reg uninitialized, so it
became 0x00 instead of IS31FL32XX_REG_NONE (0xFF). With issi,22khz-pwm in
the device tree, is31fl32xx_parse_dt() passed the REG_NONE check and wrote
the 22 kHz setting to undefined register 0x00.

Set output_frequency_setting_reg to IS31FL32XX_REG_NONE until output
frequency adjustment is implemented for this chip.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index a07f853c3b0f..934028925cbb 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -555,6 +555,8 @@ static const struct is31fl32xx_chipdef is31fl3293_cdef = {
 	.pwm_update_value			= 0xc5,
 	.global_control_reg			= IS31FL32XX_REG_NONE,
 	.reset_reg				= IS31FL32XX_REG_NONE,
+	/* Output frequency adjustment is not implemented for IS31FL3293 yet */
+	.output_frequency_setting_reg		= IS31FL32XX_REG_NONE,
 	.pwm_register_base			= 0x19,
 	.led_control_register_base		= IS31FL32XX_REG_NONE,
 	.brightness_steps			= 4096,
-- 
2.56.1

