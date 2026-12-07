Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649318;
	b=UwTo2cIz8hD5XczZWaX8OU3zXiEV98/lk1J/hq0OuvNfb2Ua6yevJsO1pMJk06rZfZ45
	 ZY3bxfsmmC4r30THDDfaaCZfBi5zl1RGIe3pfU5314vsYf8Oexu2xXJGsp4V1AoG2GMmj
	 zrn9J6mq/OoHesObMBbnFVXWw+FAhpJB9/FTiwBYNEBFe3WQNpRoW6BWC8mX7sOl6fol9
	 +CuBuZOOVDX45xE0skmBwJJKSdrpVhMyJmIi/aaAOa7TVXtITqj7iWTMSv9HwW07Gohb3
	 9htpq4sWl2iY0booL76YI+Il9FfCgbvnNAyfk3v5AxpeRBaOsCgEk6aW6h0KQhadY1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
	b=WOEVawYI4+EPOE3pNkMAwsHGGq1Yn1hXBLPEPylUOmOLG7XBGImYzAy82ePNrJfgm2Ee
	 +ze89D+VT7hwEk7xTyJ8ByfLOE1cv0eFGH6nJea/x0bF2Z9Dau5HJzY33mlidmy8W1exQ
	 ms7GtTVHeIvtBPVFXq2VeOIwffUowGCUR5rUhaqO/AoSGWStrfM5a6X+XIe1Dwz4r3Zd3
	 NbAuXErQXpEyCRj7id7OOLRQeQe7zBAU7G1knsBBNg4ExrdDKLOg+W1GiIw1+OcbQDAc5
	 Q3dpW7J8oknY6iWh9GaHArjpB9QjQk0JzeLjLSY0I14Gy1UoQkzkluoVmhE8cWvD93Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3HPwdLi;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C19606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C19606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3HPwdLi
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so5311065eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796649317; x=1797254117; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
        b=z3HPwdLi7xPVZ0rIBADogaLwXqqOLlXoXbG2jfi3+mK03+zl4YriNgkSz2Pjq+aMVu
         UuyrxeG9L76d7CnJcCFzenb5IMo8If80mWG64JtpuB2umUvRgMwqYC9z2k3oWS6rGoIz
         HBJqPR9JXMLwcBZXbuSmNwv0VtB//qQTMnhZj0rLjugmfhSUSmhYCAVOhxUtKF2vnHgK
         pPxRx2LWzK/onbboeTQ+xkg972yUkHfO4ZxxjiUfYxZDJxSv7puCyW2BEQtIxK5riNvE
         jE1GbfLzI6JwRD2iWu/kBmIQ8WjTzB0gT1Aq5bwAllxqis4vr7qYofxqFQP2q7Cso0do
         7X5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649317; x=1797254117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=68knkD4+Wa4RCjO9Un9F3DdztrFBtUfsmBZOyTlulxc=;
        b=AXgJSb6Sn6hzKIzXDRiReUpKKKilniCUfLI09Ojm/iZxmCvnjoVAJrkV/PFlnUG6zO
         TARQHryNrQoVdCpLcTJp7O76KRJxTwSwUqRqEVVXR2VrtVLSr3TwA+g8nVT9IaG0VR1e
         XwkYaYdHDvJh+P/i2oMuHAEHIHStqGndnR2n0smi2ch42+OC3RVqRRNceKCCvH/IknMY
         TkwKWm21f3NWU93+sLWfUARUozVb2SdYbodOgJ8CmaiP4TWCJrTiEY36tz9y26bZX66I
         ZL9vr3nbmWAXPcGcvMF96QwkzGRn9yw2+RvQ/nfCy3WnY06hlkzEpGObBsFUBPTKkgVk
         lKNA==
X-Forwarded-Encrypted: i=1; AL+hErGbo5yPSblI1+TjnQEFLYgaqk2UICKRMOho4vDvdeO+0UvL9UTgisAgrQusrnV94rNpH2XK5RNQ7RTsmY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRDEclIYQxOQGxQAPoJ9WvqlXZfJ9Ffj0HeG9CFK4Kqj0mAqcp
	w3pZFo73tsL+beGYJZMd1El5f1Abh0Fax+1TCVIt4Uwy75h25mqiyPAg
X-Gm-Gg: AZFdTZdKAd3OAU8tN6cZmTvfUorzUdpX73Wd+s2QBGH4yeW0TpHyc3Qu9x/rR82QvxZ
	40JQkzvembuY4SgHCUngqnA/jcBJFXC70bOfysM5rmkDOJAEoaeuPU7dGruvCk9Rk71lV6BJwTm
	E15MZQN79VCC1iGKrXTEbw7OnJnIn09oFTnMnKYmvN9l/DhVHkbfUOXFPyGTfq9mlMNhNa8fqGE
	os0C0afXizNUg+6yjB0rr9EYxaIu+zQLaLlUJ8fbeMgGH9aEUbbeOpJubowkPva45nIbi6RU/ae
	z6+MfWJPIGx/OX/6w4F6lbyUaNNjd1FJ+8m4GIGAHr/pQ8Vvg9E3o/muuK5OpIP+Hzhb2d7CX8R
	Lmpgx1y+vkvVH5r+BRvrmke4up203Vzwrkl3G14jdCB6NZJRROVorUz6Q6DFSfznznsy9xAVei2
	3EDPew3vC1sTcpsbEuejMT2V9n/GTh4x1LW438maw4rLo3acPw1Wx01/LfsQkhSwBXFzTn3SDLy
	sHq6hx6HRai5hhvFln4VzlzuPJGeWXJtXoFtBD2aYOVvLINJN7wQqBy/QuSN1gP9ww5xWi0b9/0
	BuAcjI8s6bxWU5pMTgs1Gxb2KlIQWA146kmKOIHmAxSdPMdQeTX7ZjFgqOdAOINYhsQQYMsdRU/
	S
X-Received: by 2002:a05:7300:df04:b0:386:b070:6f1c with SMTP id 5a478bee46e88-387521080eemr15858900eec.21.1796649316928;
        Mon, 07 Dec 2026 05:15:16 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e559:6ee9:ddba:455e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm49476066eec.21.2026.12.07.05.15.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:15:16 -0800 (PST)
From: pg.radadia@gmail.com
To: stable@vger.kernel.org
Cc: Greg KH <greg@kroah.com>,
	Sasha Levin <sashal@kernel.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	pragnesh <pg.radadia@gmail.com>
Subject: [PATCH v4 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 18:44:56 +0530
Message-ID: <20261207131456.18658-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120753-purse-grandson-76e2@gregkh>
References: <2026120753-purse-grandson-76e2@gregkh>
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

commit ec963d04ca8651cc3738bc8e013b3ab7fdb95e3d upstream.

Currently the pinctrl GPIO helpers all take a number from the global
GPIO numberspace - of which we're trying to get rid of as argument.

These helpers are almost universally called from GPIOLIB driver
callbacks which take a pointer to the backing gpio_chip and the
controller-relative offset as arguments.

Let's provide improved variants of these functions that match the
GPIOLIB signatures as the first step in removing the older flavor.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
[pragnesh: Backport only the <linux/gpio/driver.h> include hunk.
The 6.6.y GPIO direction helpers dereference struct gpio_chip, but its
definition was only included indirectly when CONFIG_GPIOLIB=y. This
fixes the build with CONFIG_PINCTRL=y and CONFIG_GPIOLIB=n; the GPIO
helper rework in the rest of the upstream commit is not backported.]
Fixes: f53dd26462b8 ("pinctrl: remove pinctrl_gpio_direction_output()")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222122
Cc: stable@vger.kernel.org
Signed-off-by: pragnesh <pg.radadia@gmail.com>
---
Changes in v4:
- Preserve the original upstream commit message and trailers, as Greg
  confirmed in reply to v3.
- Use the standard "commit <sha1> upstream." marker.
- Explain the include-only partial backport in a bracketed note.
- No code changes from v3.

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
