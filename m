Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319902;
	b=GRuzI2sKhFhVyOZnwEUCOUe2cI+XSyXz0Hztiq17fFLRAlDB6LkZ9BL0hF2MCy9+Q8mm
	 b+SlN5stwlCfKXeNwlGxfhQ8snwJVGCSGU7lXQHVK/vuSk2bW/f8dk7ooldft9x3vKMcP
	 gYEndbzOjmdgsSErsssu0C4XZYh8k6HyaYcfTlwGjXe9bq8hxlskyTi//At8c2qpGYfZ9
	 r2DJhbZXMXY5quhPEKuRe026chNOk+lyekh9vJE71ngh3VAzItODa31kbbb0i/22y77A3
	 hZ4vhtEX9UCo647PLV7aIn/ewJQMf6Rv7AvgKMKk/7X8Q/kBIiEkeXJoSLc5hedBENQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
	b=VLW6ZB/aHpQZlZXghuYACUs9/ffbKIovELgAysRIvwp2rB3u3L/5TbxSIzAzv/Bbs7aB
	 OJLzZ1CSszgffK6Vm6g8Cns5bEfIJk2BDHarNbNlg4OLv2ELRbOM1ebj/pZLciONQbWDK
	 TDT0ewf/wJGVj0FzL8ODiO5JGHJqN50VkgBHaI3ESzuGUjKucrVQCK3rRv0FtxdR+Z0xT
	 g/nJVuh2VcYatopJfttWsH/L1X42JBA7nYTUGFcXZGRpwMlVdP1jeaIIKpzlSXmNdjxRG
	 0leJCzLIZ0DNBcDSrc+vAfErL3vFHl+uchpOls4fvhtOi456F0sGS5REputZRs1t3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCXEtHVy;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA42C606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA42C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCXEtHVy
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so887788eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319901; x=1797924701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
        b=FCXEtHVyzTZPhLuSYwV3msZ6iyTMQf1JBJJC2ZhjPBKCthyqAwSI/q0jU/gjKaDP+7
         RoPkyszJIalNyBsyFzNXoEMSkKC+oznPCN1Kpyv68YEkOBuAj4ppQsnKrg23oFeiiMbg
         vfLMz88dA7wvT4CVNxWMnEueoFCmn6s0d/swtJsbC7vbD7SCiLx3eJPB2tVwovRUOzKl
         hOwToVtAJw8cOfnNtaJvN/uGGJ70JYlcLpPEvaRKPYBB11iD0S+5MpDTTx47RW97iOYS
         i3ZtQgoqbXSFHxFzknMi3FUafe7VbOt9+VKwlZnmtrtN2bg1ctmf70rYEpyLMz2a7AJD
         8ZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319901; x=1797924701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djKtrLh/yLHfkCC6/WGzcMUBtGHo7m0Kbla49VYihfE=;
        b=iZj0fPWnhXx+g1mcYyNsaZNC6V0iFSc5uz8myBeozJAqFK9gYLIjEaUEhMGx7qFTDr
         wpo5sciGBnCVadROFvySoPxlbkA3G2KbUlYp46Op0mMOcP+NponTaK+Dbrt/odlXp7lO
         q4YqAIIZuLiklCk9CzcshoMUi+0pGxKRFD5nrIIzqqST61tI6LBkKoXEFodS9BTlic1H
         vywK4XypwX33HuK73OusMR4MvAAOgT82SMF7vgJUGZo/toEFKocFuparbzjx4dbtF1T3
         8CmGM3wa5JnFHPq5vu0WUt9pq+APnv36nqKC3bR5FVPJFk4/SzfiOMPum/g20tkTzstg
         ORHw==
X-Forwarded-Encrypted: i=1; AL+hErGuEAmAkTZpAbUr0infUJ/5RnMZVejahIi26NOukzvWn0cOhVudsucdWvlsFwihxXWxIK19O+3EJgfY4nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPEXW37DaevFScBNzCQZLKNaVd6HnNJ5mN191u1QEAewEJygSh
	/TwFpfSNncTB3fYf65tmfcTFc0oCSTk1wZ76QWgCJNGW1SF073d6/xLp
X-Gm-Gg: AZFdTZcHsIbK9OPlCxdeYIydNpTLouwDvRnb5HiqcjMcgbAt6hHm+VYKFO7WEEdSLDF
	x4R4gf/su4Bth+aPcCFuCGEG3jJm4WSiTtvgPOk4ERyh3d+YLonJbTz0luE1r4HJYfQ4Wz2c6Hy
	7ckgdGsdfA7FzSzeJCS8KcmqhdKCfNjeB1NpWmuByg9VxqsM0nH0hWYod/zlglhpJrw+gz6tEFR
	30Ge8ubaTyDEeopxpMtp949OLvrmqeoZvRjOkzxPql6CoQtfboDP1khv6iSqbyci8f6nanBKApj
	kLNwuwsq3tRHTGag9MBaoc3ItYjVYO8ZnIloMFb1v2n71tKmp6WP0wv0wZojbOUU4beQdvvs/75
	HJA/pbYhq8Eer3XlVKkKA632fTyAR2U5rRscEA0M0CGvIF9PyYax+mRO2WJHu8RjXjBxQYtQE0P
	smXtQiuCA3VjGQm2qAJQofTqmZA4vAR9UGJS9v07h4Fi46XqPe5mFLg0fF8NLuqiErUqFZIZHVu
	k0aCqd+tUmbyT2kIUSeB/1rNeqMkAWn4KePxKSlf6wMEflE0sVSk19e90bZQq39NZvMKIyzlG9J
	GNJgIxkdxUDgjSP8EqQgzRoW+QN3T2bQ+Av9sVx4dTOeNYhUyzkZEI1UcXWoqZxQ2dSZ/Z1ZcfJ
	MYiQ=
X-Received: by 2002:a05:7300:c88:b0:389:e910:b742 with SMTP id 5a478bee46e88-389fc97569bmr10739215eec.32.1797319901072;
        Mon, 14 Dec 2026 23:31:41 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm2667065eec.5.2026.12.14.23.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:31:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] leds: is31fl32xx: Fix undefined register write on is31fl3293 with 22khz-pwm
Date: Tue, 15 Dec 2026 15:31:21 +0800
Message-ID: <20261215073121.565149-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215073121.565149-1-jerrysteve1101@gmail.com>
References: <20261215073121.565149-1-jerrysteve1101@gmail.com>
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
