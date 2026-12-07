Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615568;
	b=4eZsAQeDlWkfTe/xd0Sl18BDPLbJYQpZBDKA4Mep5lCEPV35nWGwFMz4Wmg0UzrbIJno
	 zahQzFrTql8A2XN0F0ktfoMy8gSWmhodtYyDEZ0686M7/XjnRvdQR/xNATqFgrF3Nr1Ci
	 22C3NfPXeo+B3GFdbJR6C90m7Xrq0dIZwwupfF8XEGwotO2vIzpa2xCAeOj2AQwmvF7d5
	 sCtyweT2iuT1oAwz1Ic1TX1lu7M5nbHqiqMuF+3xUIoLJpY4NkrHnsepJH6k6rYjfGLKp
	 om+e/nKO7J3v3XlUPo7Bo3edFU5A0B5hcBC8hvEToKXieQ78f3DV6a2CeLggl+DTv/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
	b=NXSkcq+nEcFb/R2AHbByo9ulIDZLQSZoztXIukSHSu0SnZWHSwr92Zir+qQGqXnDmGXN
	 fZ9MPjoUNl3Mo6xkwXW3OT+z975BvjlLDosTJ1e6LQDp7xtURNftnEaMRBYslXsOInJQl
	 phQXt6WL4VSOsiN0PJHUSoJf8jzDHCn4fhVzJaiJYp9KwtyrSvYAZ5vuUGO78sAOP+S22
	 9WJNhgF0h3T+QvjDJsm+5Jau9q4S99bRHqZItI/TLEhXDVohxvRTIh68mfxbMYAF1j904
	 dvtUM+aiK0epHnTbyjsdQdwtHMP/5MngtJ1yLVZV4hGVa/TRpcTgpLE/kaafl3FN8nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/lIJIMk";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A93B606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A93B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/lIJIMk
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso3554680eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615567; x=1797220367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
        b=b/lIJIMk2yFjV7qSa9W8BK6KoADQAIMLCjX1E+DI8Ag08lakMTU2+Wz73NcAyQgPOi
         W7L3RqFwJ/MaQJPxr+OIzKp5siBU766HmAo6yIsf5NafUQrb+ryTjkfk84nmcaqBpray
         VvGAadjRbMyodDasNfvQkdX4W22+VQwkS49HhcULjYKYR4PMi13sTn4DWLc47hMgFHkN
         jt6viAmcWYhf4VoUCAu2ogRvlWexHyY9mBSk7Hg3FMBM5qfpZwExxyBnbmu5sCTWQDYS
         UAPjSBiHwb6wA0eLmMI2Qk/WM3iRMACza3YUNNEwyhcsXG62Vi2DMB2sM0UVHIlfHowF
         ZOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615567; x=1797220367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ythTO43ez4Ineb1ZOl1UzT2yCJV4nLclXk7mNvjnc2k=;
        b=Lz8e2ZzCOJ6kdIjvg/QFLwtmIMWDXvjQz7cn8IGO8TSTQgD6GQYFwV/nmWsN5Z3lpO
         j7EpGBAwAbcBBJ6lwisLm4XO4Wg+bKHGYrhYC8aqM+b7+xkkHqvGMReBl4IrLmIiyg5s
         lnDIIhwf+NOMryjiWSlVtkWp5kv3e6fxqHm6QQMGGQbdHzCSs9SCawsAfsjtCfUUQTH9
         QmJy0VlEpaoXbkgI4CHBKs/qkvk2Cz73QIAW03I9XKyz1r8oPcyahMp7Mp4bXo7G1dcZ
         X/ObG2Lyid9rCInWMlkEkGmK/zrKkkvXWDmq5u922WLGKgFvKKno59Z08Q2C7gOgl+QP
         qo7A==
X-Forwarded-Encrypted: i=1; AL+hErFHeUIAi/59i529biWtmVlRi2zFCpDv5a5mYcCe0w7rpmxfy3M3dyINUcuTLJd8wJRU2GyXwpQCqu50BGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLb/eslfRbG2Np53E2UtFCkFmn5xy6i5JHCCgJOlxuYW4GSOj9
	J+Fb4r3+IECqgTrTPuIWkOwoYzjgcxoGoO/HfYSnlMoEPtDZl11Hau/J
X-Gm-Gg: AZFdTZcDy+PfqM9RQGby8qxtYhjVie0AfPRKTV8DriW9inlZwU9/EIP/+IKnyf3vO2/
	YkUY8kNnLKladW4JedzRC/ISB2YAFacTxVF3QIZBqVgO6ODq7Uu2u6xMUa7XRcSZauOwSM/Vwaz
	O4CiNlpQoqG+MfV6ANUw0kzeEuvO6Oxoth9QVsOH5oIRU72/MXL5wnC9z+2ox4DkyJw9iLO2phN
	KRpfmJm/fv6JrIs+HLq6L+XKTGevDc54t0p3HNiWpAYrpwcS/+/+5SpfzA3qufHwWiP22LFoFe+
	r9vRG4hq7rhmUn6MR2IU323hE7dEgYDbRp6Z8ztgPAGZhuEn1QJ1QpYbbbTfUVlikxoqPVcjEfl
	YPQASy8wg6TcRHAeALuWy1X57A8137aFlJrOQF3yqJrw9ivb1BTCHVzOew8Gpwelr3jXJI8euTk
	XUMzScEzj2uyviLvSlZu0WvVWp/xKv178DJuwGfHTRX86ocwqOzcHShtFULuiBz8guK/VREnuan
	fbQ1WBmHzS/kqMkYjHHaIHvwv5kSMgmg6wDrUfER2WXL8Y59JAbUhRxK0MrXCak6Oht08KYG3Zq
	3xd1omr5XXEqWkVyncQmLYKUpbnLsZGyXKXcvbxkA3iSaJxXoCQ1vVXLSFoxCCoA49VxdQLr7IH
	2
X-Received: by 2002:a05:693c:810e:b0:386:b076:a940 with SMTP id 5a478bee46e88-38742e055a2mr13699894eec.26.1796615567423;
        Sun, 06 Dec 2026 19:52:47 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:d2f0:3e7b:2410:a605])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm28360680c88.3.2026.12.06.19.52.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:52:46 -0800 (PST)
From: pg.radadia@gmail.com
To: Linus Walleij <linus.walleij@linaro.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 09:22:20 +0530
Message-ID: <20261207035220.15620-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Bartosz Golaszewski <brgl@kernel.org>

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d ("pinctrl: provide new GPIO-to-pinctrl glue helpers") upstream.

The 6.6.y backport of commit 45d2055b0067 ("pinctrl: remove
pinctrl_gpio_direction_output()") changed pinctrl_gpio_direction_input()
and pinctrl_gpio_direction_output() to take a struct gpio_chip and
access gc->base.  Unlike mainline, it did not include
<linux/gpio/driver.h>, which is where struct gpio_chip is defined.

drivers/pinctrl/core.c only includes ../gpio/gpiolib.h when
CONFIG_GPIOLIB is enabled.  With CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n
the build fails:

  drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_input':
  drivers/pinctrl/core.c:886:41: error: invalid use of undefined type 'struct gpio_chip'
    886 |         return pinctrl_gpio_direction(gc->base + offset, true);
        |                                         ^~
  drivers/pinctrl/core.c: In function 'pinctrl_gpio_direction_output':
  drivers/pinctrl/core.c:901:41: error: invalid use of undefined type 'struct gpio_chip'
    901 |         return pinctrl_gpio_direction(gc->base + offset, false);
        |                                         ^~

Mainline commit ec963d04ca86 ("pinctrl: provide new GPIO-to-pinctrl
glue helpers") added this include as part of a larger rework.  6.6.y
only needs this hunk to fix the build.

Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: pick only the missing include hunk]
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---
 drivers/pinctrl/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/core.c b/drivers/pinctrl/core.c
index f8d084f9f..66dbefcb5 100644
--- a/drivers/pinctrl/core.c
+++ b/drivers/pinctrl/core.c
@@ -23,6 +23,8 @@
 #include <linux/seq_file.h>
 #include <linux/slab.h>
 
+#include <linux/gpio/driver.h>
+
 #include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/devinfo.h>
 #include <linux/pinctrl/machine.h>
-- 
2.43.0

