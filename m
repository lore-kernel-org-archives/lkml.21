Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584928;
	b=qmB7UGBkBS9TXnQzFsHXTiC3PdewBebBkh0+lxBc5kTUKn8F6z6ig/9JGzAYHn9/78qG
	 TPSxUCMDup2gQQf5WkVpaxre+RooHO2xYYn54OyN5yJBtTLybnCcKFjZNmHPECKpC/FIb
	 PyE+hxJZTo1WGJs3k0ncvXa28/trnpy/SCMp6QJ+V0L8NhOHcQ7Cw0zmgZ2QDlQCaY+Tg
	 O5dNhK9j7KnsmywqwsWQWb/1dm02MMXwWRzPDHFpO7vwZeH59XzQ2H6dlM0SSBwX0+P+N
	 GqFkI55lA6DexjPAeI6bM44u8uz/pO1I68rhWx/KN/mMrUrYKKF720RbFpoyxaXMu3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
	b=IAodDjVCUylnv7elBrSU/ucwM/HmReG77ztwyaaRBi7/0gciWoOXD9rGPp8ncQZGsW6c
	 F17m/e9kBOCFjFfO8IHwP02vx/l0FcurJF9PhcwVFoUWj+h70JC6tnvHem5kVqVuUUjik
	 IyQz/vv8fiKVu+Cw2tMEejMaXPP2LMPpkv2o7pVGdZLrAHEOfpLNiEei/Lczz9pyd450J
	 F2ZHTHezgjACm60/+DMp/QghY4kGb406B3Ik5t9wnpOM0HnM1ycGRJPk3nCL3XkMa5Qhp
	 2U2YUxqyduMpCuP/8Zq8xeXoYBtcYANg8Fj8I6P7xVHRMsozB8+egP/m1nBGP2jcNpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TBLw/t9o";
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0EF606A33C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0EF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBLw/t9o
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so6652071fa.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796584925; x=1797189725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
        b=TBLw/t9oeFIRberi4CLI3VnlFCxru/4skVdgICDmIo+CFKA0EUCkdN7CSyxpe6VZlc
         ALpyiGLx6A3/443SRALUowzYuVYL4U6i8RreQlUgvrqbl4Q9MvxvrgrAajztRVXF5plI
         PDXxN3fbSx6cWCEUKzzUjlnOJ5+FnOIy2ygIACfA7d2CHtOdpNOBV04DYEXimK1Wn9mL
         wUsoi84jgqinSAvzWdFD7+34/P3sfdYU4YbVRuPuidG6sH7xo7bKigJTh7yfXMfMk6kS
         Y3MNzo8TtzpMPgOokDS6TWqfVIntXaiLf4Xy5VINJOnPMWsyoPM41LUpTXT39Xgug49N
         GiOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584925; x=1797189725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TFw35xWbduCPfUTdiLGbNxn3l9+JTDjv+aU/5yo48s=;
        b=sxg/RiAK9FZl3Jqdi9WTbmsKuHP3q4seZY9N8Nb6Pywn62wlGuxoAVBN9xNSIl+m22
         BHCc3FPTK4CrsEgv3XbUEP8RcJ5vzKwk3S19tkv0o1NFl21hCDgT+XgTHUn8lL+xa962
         d3ncd5sik0laDspqtq0HVuiJljxWb1BUolo3ZNAsfzHsPl5m1Vtm2Rv9SS/VId6t9vIB
         iivJrgcp86a3TUvq1f/X/4Cs2iAGSmxktW7D4IWJV9+bZ+RhrQfctVonXIwhBLnxzYyo
         yfrbDT9sazONUPHGhhpbGN9eo03gfWEDinEYNeNWOAt/K8tTnbNkylBS/4dtwDBuhpRc
         /oFg==
X-Forwarded-Encrypted: i=1; AL+hErHOQtC4Cy5kmp/YI3ZKdTqRfniL1VLyy9amVK0aPxsU+LGcp5GRkMv3Sk9NfZYQGgMb8zVzjx+05khA8GQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQQptlVx7tvNqicAlX5stGgYM21hZevDXj0gpcoHmDe794fKZF
	1dShZQxRARnYHed3CsFrECA7fwsIuHQ/AYtvfvrMCwzhmmsLF7i6SWXQ
X-Gm-Gg: AZFdTZfloV+dG4iPJOpqLQK57c+HMQqd4IM1O1EHPU/rhM6205gqdQc3TdVw5u2qhJI
	L80jvO4KNwMpy00S+Dh7q8mRWQ+4OxfPvSecG51LY4MN+cxSS8RVAL8sKw69XpKc0W3OxPe3kqg
	znnp3rDJwJzVFlggW/cwk67Ojwg7z17K+UOdR/uEfBHPTKfA9f9t/cMWA6oj2ou0CsgIOnaxMtf
	xfqjKPg1bwPinyqRsuU2z9mNKp1tliJxIB6sS1jqsL8ZZnc8ch3Yy9fBxlxvznpaVdcgB8f99si
	5+4IhcH8r+KxxZxukWGvGhtOAVaAfTv+z6NBdkawtoJd3Sj7zRccJc2BrwPkMJEc9Mmp9yUkOIX
	IcuBwHeFoqYy0rgq7Kcpwv+Gl51vaWVRzgpc/vGBThfXsz+SS/DDncubM0PtkSBDTzYXDKyeLau
	lHJ2Z7+vX0516RVnNXOzA6+GP8jnoJCON2/0uwmToe+QXUZLU1rultmMuHCh3kujQfQKXWBbHtX
	2s0KqWkRBSb4QtypgXDr/wfT/Q2fM9SxJFNrKJfdQXEIb3GAP4bWWi7h5PibjsvNwyoUkvoybvI
	hHAxNp4F9Iimxtu5ZdEUtWR/zG+gfyZ7YZWD4Fa1pJjgDC+bYYhvpW1JFRZuJYzUuXGEuvHWjZj
	2/w==
X-Received: by 2002:a2e:ae1a:0:b0:3b0:2508:20bc with SMTP id 38308e7fff4ca-3b025082880mr3243971fa.15.1796584925190;
        Sun, 06 Dec 2026 11:22:05 -0800 (PST)
Received: from Thor.lan (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037d8608sm29446781fa.30.2026.12.06.11.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:22:03 -0800 (PST)
From: "Maxin B. John" <maxin.john@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Sun,  6 Dec 2026 21:22:01 +0200
Message-ID: <20261206192201.389134-1-maxin.john@gmail.com>
X-Mailer: git-send-email 2.47.3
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

gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
to allocate memory for a line label.

In for_each_hwgpio_in_range(), the loop increment unconditionally passes
_label to kfree(). When an allocation fails, _label holds an error
pointer, resulting in a crash as the iterator advances. Because
for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
top of this helper, callers of both macro families are affected.

This was reproduced by forcing the kstrdup() to fail with CONFIG_FAILSLAB
while a pinctrl driver using for_each_hwgpio() dumped its GPIO lines.

Commit dae739137441 ("gpiolib: don't report -ENOMEM for a requested line
without a label") fixed the case where unlabelled lines returned an error
pointer, but a genuine kstrdup() failure under memory pressure can still
return -ENOMEM.

Don't pass an error pointer to kfree() in the loop increment.

Fixes: 6fd9c9933475 ("gpiolib: use gpiochip_dup_line_label() in for_each helpers")
Cc: <stable@vger.kernel.org> # v6.8+
Signed-off-by: Maxin B. John <maxin.john@gmail.com>
---
 include/linux/gpio/driver.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 4077dc678cae..dd5a8b9bd3dd 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -556,7 +556,7 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio_in_range(_chip, _i, _base, _size, _label)			\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     _i < _size;								\
-	     _i++, kfree(_label), _label = NULL)					\
+	     _i++, kfree(IS_ERR(_label) ? NULL : _label), _label = NULL)		\
 		for_each_if(!IS_ERR(_label = gpiochip_dup_line_label(_chip, _base + _i)))
 
 /**
-- 
2.47.3

