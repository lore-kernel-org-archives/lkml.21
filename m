Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842521;
	b=x53PqkpB3OvyX+uG1EVz1SICA5oSiRwlsAcc6/y/VL517kxSxGzSGAvmRqbixXNzqr9O
	 sT/1sdyFxPgW4ZW8Chu6GEFDfGzTVS9MDtA7Fu+9knoIJ/0e3QyH2SkZXDm12ra3d9nQV
	 36UAakeOfNLZxKGqfncWaboc8zntoyjR82lI5lyOTjry18MaZgBkNGCbDbxLgIwxBDceF
	 wXyH+d2Mlz79EYIy3x7YvdRWRffSZyqW60/+V6okF0qPgvVEKYk1BzWtym6YLUcSjmvit
	 fGAVGGw+OgaSreKpvAJbNC39rgc63cLvm1gwiDhLdBPeBjHDzcXJZdJ/3vsDQkoGLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:To:Cc;
	bh=Ztp/L7TIKKZlkQFbiJVgzSoac0wqBi/CNyolmyEYEJw=;
	b=rktu6ISydV3Fi9gNpN7wvrL7VFfurlBG+L65W5NpBr1yXKWFycQYa/PMSsKHv/xVXDcR
	 nerHutRLM49tuSeI8i9E7UMOX62scS9+6f9VpblbK6/+MQKG+KwJNgKLKKVT0WenrgKsg
	 hrN04vNZKczT/oJF/kk2S5oZK4dKtcfNeQsTPYfKCDSMkmKVsPLt8UqCy7DCyKHlmAaPg
	 1VSEvOCo4eL4CSSiFpycTeQ8C7m4T5QXSaTmR8QWMDeExRQcbxjb7W2hI5flC+8WdP/4G
	 TmOrX2+ieGNeY3MAzChnF6FK5YdI22K3dbBw9MUNu8a8HwRQmTzMWmnOr8ufsPbC9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Njzux3bf;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44377606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44377606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Njzux3bf
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso10762411fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842519; x=1797447319; darn=vger.kernel.org;
        h=cc:to:message-id:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztp/L7TIKKZlkQFbiJVgzSoac0wqBi/CNyolmyEYEJw=;
        b=Njzux3bfSg8Ei4nv12JI2s4ELi5LFanBwn8n9nTcRmK35gJF4bN3KcsMv+hHg/umpc
         /aRryHwsy1i0EgJdeMxLhBY0yKvF8+P+Mg6eS6CV/11LmKRe0sqNzOEYUKfIZ2E0/52A
         uSLMxHkuZzTMl9GhvUTAsXi+KHpu/2Wd2I5q9idJlFXb/9JTbS1f8rlZyAFousvKwqkP
         2QctFm/i6oMcNN9atBhHk1jihjeLHNLbuxualBT8910N7GRm7IebERRE6l6pTszkE4iU
         1Lkgk3eGIsEZOnHdW3qvhZKh4whG4/jXp8wpCa+/wGlXdnWdfT/GPIzXgfapfzDR5EoJ
         BTTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842519; x=1797447319;
        h=cc:to:message-id:subject:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ztp/L7TIKKZlkQFbiJVgzSoac0wqBi/CNyolmyEYEJw=;
        b=mWVEPPUw3AO1wmP7sj1XwQBi4qTUL7NISLdj0as2uLUvwd6rdgiet9YuCqmUolPwtf
         gJTcww7zH0JTf6YeTsyHeATjD3FYwvz7zwQ1Qnw2XgU0r/6hOsUmgSZYyLGvIupm5F/3
         Vdyqc1qHvrQ2nEdukhCx6epXJlJI9ql5KcHzKcVYT07/KQ2MdThb322IQ2jXA5/+XrCT
         yETpriV3+gP7Xcujf0NVTTESz8oKmTWXe3lN61qBznY62vSmNK/eg1V/e/bLk/3+fmnm
         Ye2qR2QDqTO4rv2q37gHCuNY4LLQ1TZLPRsA5pE7HBmBFMNginMfWmRC9uEoqrWN5Z0O
         r4Cg==
X-Forwarded-Encrypted: i=1; AL+hErGI83Bj/woj1KxbIDIqJy9faWENDtfkUKt8LSeEzD9j6q+yvm+T7xxhYLx/RJyNQCAWOcU8WMz80RUyQB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXigO4ngcKhIozNGpLOravTdJCWM6f1cO1ITAyXVhCgSOm3Kq9
	UK57wqcofpK7Ch2MtaKU7R7zGOiwwqGh/gfWquQvwQ43jkPz+/4kxIw9
X-Gm-Gg: AZFdTZcEgZEeCLY1kXoUR/qVPezIoYZFH2lnAwkZh/hqm0D7wK+P+rSCX8cfEMxb6Yl
	GZ9PB+o1r/e4H0errFj5wFuVnPP8g37+UjHQ9PTuyJDBz7Bjowipa2TWzCOzgbCn5nSJZZY7KhR
	sqbAj/cAFMNSOvSXKk1W67LDkkTVCsdgHAabskLpqJOABghSPOZ3r6NXtWrAels5kZ5utOuMIB5
	EJKWy5aIlmqcTWKz7Z7nhsq+LsFVVN1JLv9vpFBJPgbIB5xBJ9eGl3EESPBruzBTEzhNO7dT/I7
	gM4FtA+fcAv+n05TrV+9BzIOxAgy0LGf6GSYRJ7I2k1qozsi4UZf4CCaHaxZPTuQtKd+ZpBfoMp
	WG3lV2YiYjvBFIfHyulyIlC07Hhq7gUeBEh7Fw3UMGMoM4Kmq/olkHD12ziYbRNy1Admn1JZCLq
	chEjRVigVGb8kfOdKg3OvwOmPeyNzZbZtQ5SNK5byKLn7uiyim9uV2iv3KOtrUzasoItSBwZU/j
	0aFGeZg+3cyxodMvHPrYpy+amxmp1zusLWKvq8p/dTWQYsQOtOR9lmZuZDdUBI80Vo6Sx/SUF/e
	6BUpeXJfolUfd+Wr3B617kv0eh2pwy4XG3f6uly4movP8X0QZu1Bpx8=
X-Received: by 2002:a05:6512:3a8a:b0:5c3:b437:2925 with SMTP id 2adb3069b0e04-5c3b4c09384mr900161e87.24.1796842519246;
        Wed, 09 Dec 2026 10:55:19 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b459632esm722411e87.13.2026.12.09.10.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:55:18 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Wed, 09 Dec 2026 21:53:56 +0300
Subject: [PATCH] i2c: cs75xx: reject unsupported transfer flags before
 starting
Message-ID: <20261209-cs75xx-i2c-transfer-flags-7ddf9318deae-v1@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The adapter implements seven-bit addressing and fixed-length messages.
The I2C core checks adapter length quirks but does not check all message
flags against the advertised capabilities. For example, a variable-length
SMBus block read is processed as a fixed-length read and is reported as a
successful transfer without receiving the advertised data.

Validate the complete message array before driving the bus so a bad
message cannot cause a truncated combined transfer. Continue to accept
the DMA-safe buffer hint for programmed I/O.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
This applies independently of the earlier IRQ teardown patch. Tested
against i2c/i2c at 8ba659b8abe6. With the driver callback and a mock
bus, invalid flags in the second message cause no bus activity; a
write followed by a DMA-safe read still transfers both messages.
Codex assisted with the review and callback tests.

 drivers/i2c/busses/i2c-cs75xx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/i2c/busses/i2c-cs75xx.c b/drivers/i2c/busses/i2c-cs75xx.c
index c5365448c..18badc0ec 100644
--- a/drivers/i2c/busses/i2c-cs75xx.c
+++ b/drivers/i2c/busses/i2c-cs75xx.c
@@ -253,6 +253,14 @@ static int cs75xx_i2c_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs,
 	u32 val;
 	int i, ret;
 
+	/* Validate every message before starting a combined transfer. */
+	for (i = 0; i < num; i++) {
+		if (msgs[i].flags & ~(I2C_M_RD | I2C_M_DMA_SAFE))
+			return -EOPNOTSUPP;
+		if (msgs[i].addr > 0x7f)
+			return -EINVAL;
+	}
+
 	/* Another master may hold the bus for a whole transfer */
 	if (readl_poll_timeout(i2c->base + CS75XX_I2C_ACK, val,
 			       !(val & CS75XX_I2C_ACK_BUSY), 100,
-- 
2.53.0

