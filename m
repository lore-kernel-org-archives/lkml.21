Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092918;
	b=yTc/QtEYDc7CCKuCghZ2noF2WjlOUtmQKhrgJcpPAgzCF8g0YBDZDS6AOXw/J5tEjZfK
	 RgQM0ea7bZ2v21y/XLkqaKMsdnJh6k41L2fALOOLdAlyn5DwaUeimIdkbiDJLDBX0It0U
	 Jw+v4xNRGiJDZANuLtm/eHgm1qe/ldU2qLrAZaIFuhQmOO/sgSr9EhIXVQ0UmkFjx1ZI+
	 MbuWignQEFKUsbxaUBZMsJQSq/bVVWYJcFmg5HzPHLhEaHPoUx6CeUj1IwJ5zCTibOCMe
	 mDxbqiN+wOqL/LDfELEJpV5GWP87oO+vS0JZBhQu1ylntbKnYN70a4S2OjslF/tqHuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
	b=Ec1jPRFY4Ufl7b0cjhUDPuei0utKZjXwm5kB9EFmwD4FcEFMdE78/gK2vb5ht1SEGaLb
	 tUoOMRWq6iq/Who1tLLaQHKWGoKdImhlSy71cjIfjcIr+5XryymP2rMRASblTyy8kaprs
	 hKA4BqnUjYSiULQKjIn7mUrJnie4Cf3g/y2FozfvpzH3ynk8PHkfMESZYTeOPFXwscrxF
	 B8M4fJbRTDV5JrM5n/xvRfsAL4VVaql/36utoZfw3ARvHWh/v6bVakdLf+PfWwuRBy6VF
	 bE/Cc06z/cuLAH6VGFCKZ6OpiWMJ9bO6Cl5bjh5BZ59QzrvStmwELaJJ7O1difTYFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tq+loVJq;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB62606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB62606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tq+loVJq
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2211487a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092917; x=1796697717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
        b=Tq+loVJqq0caP83/tJ3bS7Y44ISJieha/yHbBtoeILLJcTjFAmTWOhlbdELLj8d/Wb
         y36zdsAIOnTQuC/zsM7eShaUt3tlpdXZ5b6WZpWfrXd+AMGeUwzK9fPp1oI118I/KDxO
         JRPWn6LfvF61UXqdLy2+gYUFZajgQ64Jwzb1+SGRr3ZIzf6tVAhTId2BemQ5oQCYHZSb
         eq9q4WTge28ce5Z+V/lMPjpLDQ60zU/V6PY0kzsDJLAsy5XOQ439KSBhZkfrnshRXjM6
         FkdIq5HoqEGHuJwmXXcXiZC4fyYxEV2cD1iHJnbgSePArfZH9ZdAusR1YKhLknWIgtfL
         5wqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092917; x=1796697717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwYN8bpxIx6MVNJh/HlVJZxTwVsHRagj8MAt4RDS1g=;
        b=A3EF1iUTET1cR8DMEi3OP51wBMUTq+d/SGQm9wsIHZfLysY/LJ7wq6IVpJyLyLT9sK
         3FLClaBvFaSUDsF9EkLyvmOF+p6JbFiuo/BYWvHsQVBvZIB1uUDtqYSUGEJ3VibK5XRt
         doLk8VMr6UEOLfMWUfY9YXhYBAmdWp9v1MLduJ7Y0KEKspLJZWxaLSyZ2knQu5FxDhPl
         lYOZatiRW1bXdI9LO3Oo/+OlK1OEff8SdorcEHK1bCp9S5vwwOCcZ++Tk6pPbEsrEcum
         ERfKkFZ+1tu49H+MGGUNLY+YGWKt9DDTelISJsfZGiSxbbh35IE8yVtikO20sYQ2gBQU
         uY5Q==
X-Forwarded-Encrypted: i=1; AL+hErEFZkuOg4EnxQ/nU5Kbu37Lb8IuuAtWKT9dL/eiW+AY74j3uoO1xSHcT7Qn9mZ8YMNt2esxQNHfEvm6OS8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZSOv6SqYVrTCsyP2qgsFxAbCfFBO1wlec1Qqw/Iz7N2OFYaff
	kGeQyE2U7A+kX3jdaa4kOjoZEnPLF5iuvzzPpDabisWkYyMuHytP6KSS
X-Gm-Gg: AZFdTZccDI0sbfEt2VA64DM7AlMDeCZfCTWXDUKPAuZZlDTQ8t5VtHdNuEwygSFUGTB
	55kPPm4+UswqYi5OwJgG6+qZjsCeqsDSXnoRmJRUdyjIOqqu9kO58XlO995T9keTvCl7v9nmkdN
	TStQQ3yfo/s8JMQFyn6xpxNwbAcqVgBm0Eq4IjoenEen4y2jGqa5zmwTCdcrUmhdEXovqLowxY5
	zj8TwbWQBZ+x+VH3MP7hLZahPWmR1ZOMmgnwHzsSYApqN1hDW0y6RP1vakLzR7DQJ3cNofgvo/P
	Rdq1pKcM5hdxCQxTJRg6Fh8k1HWM8lit4x3Crw58rgdsCRjRfMLlvu1U2NUJ12eWdghjEQaw/KU
	ozZc0Wfio5EyyJZ4QO4kd8uNN2Jca2uiqT3bBu3xSzcphb5JkOyMaxBbs/C5fNpVVRQgK5czKWH
	xDEByMAIWvii6QRQ6VgXkBqGohI0Uvy5X0SfJNj76yhQ4ySjfyuJ1EO8nftKdqvrl4PRtkYdKSv
	QEGxZzdeRapq4C4yIQvgwMv7nG1sVELZG0q4ope+ou/G36SIqdKp9RxLqGHv043Ze3TCchfLpz5
	qHGXA0Lwg/rtgX0HQcuhNxlc35e9nFY4GuAlrgwyz2HFc/QLqkDHZ7LJq3NNyI0iYFBd+llKvqN
	dXQDsHHTPTzla3p2R6iyisijk2+J5
X-Received: by 2002:a17:90b:3e81:b0:3b3:ff66:4097 with SMTP id 98e67ed59e1d1-3b41c92a1cdmr32636251a91.26.1796092916895;
        Mon, 30 Nov 2026 18:41:56 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm16106124a12.27.2026.11.30.18.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:41:56 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Tue,  1 Dec 2026 10:41:51 +0800
Message-ID: <20261201024151.872725-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

The key attribute of a lookup entry is a configfs simple attribute, so
its store callback accepts up to 4095 bytes and keeps them in
entry->key. The show callback then prints it with

	sprintf(page, "%s\n", entry->key ?: "");

With a 4095-byte key this writes 4095 characters, the newline and the
terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
attribute is read back.

Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
is truncated in the output instead of overflowing the buffer.

Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
writing a 4095-byte key and reading it back triggers the KASAN report;
with it, the read returns 4095 bytes and there is no report. Normal
keys and the other entry attributes read back unchanged.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small configfs fuzzing script and the fix
was written with AI assistance (Claude); I reviewed and tested it.

 drivers/gpio/gpio-virtuser.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtuser.c b/drivers/gpio/gpio-virtuser.c
index 5bf5d891c4..6e244982a6 100644
--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1082,7 +1082,7 @@ gpio_virtuser_lookup_entry_config_key_show(struct config_item *item, char *page)
 
 	guard(mutex)(&dev->lock);
 
-	return sprintf(page, "%s\n", entry->key ?: "");
+	return sysfs_emit(page, "%s\n", entry->key ?: "");
 }
 
 static ssize_t
-- 
2.47.3

