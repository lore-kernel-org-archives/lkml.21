Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853733;
	b=PRY8yiORkXGZ6N7Cj0y7uc9PhWv6wIoms7xedyD1WUsB6oZ6ml3Bpo+n52HBoHs8MwZi
	 BVPsdq/kPZUcrEe8tSlRoALEu03mOYeiK+w7ldG0DflbxMagj748WxB4VIljRKwIQ1+HR
	 hhDbX+3ou2PoSsaMH1g5wwkOQl92VQLuXzfK64/ElxRajva1Z9pOZMnIKKly5AjVJG25G
	 m6SmPtHcXqL51r0vghw3zDf2qBJuuuIsckCwQhGml/tV9/huaHLKalhSFQIxuaArBoe2C
	 +cNc9iDawOGraOLoJ1KOng3tCUzVLXY40IzEMQwVLV6Ld3UdDIe1OV/jQJU85AqPKcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
	b=0xi6jI8nWVto0OgMpSYj16sQRAV3zJy1bNr2cmNfNx6dqFSqLe35c+pXxxpG3hWACvVt
	 4rHuLqHNkhWv4A8R224uX23be663H/Kg9QOEw3vDnefoonCslXWbn0IQPlpn5jchs7yZB
	 gYm47OtiYU2ZJGTCMVGPhHfRQQJhopAersUqpyXUxnAtncV/Gb8ZA7+aphqiAHVIHDlB9
	 i6sC9M+9yBgw2wEG/zcbheL7oxTIoGoq0LZt7mL1Nm1W/KKFIv1ztKR1rkHhUU0Erprw0
	 TLb/QBzWg55w5heL5CCDFsYMzb2BYXBitnfAhEX/WGdf8wcl9L4lXSKKClqGbzXi+aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nsczE/Ue";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A0E606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A0E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsczE/Ue
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1705036a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853732; x=1798458532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=nsczE/UefO0qIrZiHuTJHHjMaZzsdg+hjiGVz4KwP0yd3lDGyX8j4WCnorNjR4ICf7
         2wM0vIkZX1+fNINZGvR08FfedSseymcbQe/nbb+uoNtjM42keZqaMS+qAlOgMhpC6WO/
         yCk1ECGmGKPi6aGxwt7oqGqxm1D7ldmbBRYl9S5ovhqxqi40fgLKuhWGyQx/r/1YptbA
         4UlAcW5PF6RjdoBUIabZRWZ8a2BSj0GSLI/G/n2D6u/3fmBLJG6oWEF8rufWjH4VbYr6
         OwEdENucGdsiTCNxHEyPoG+49IxhAfciKcyHAfarX0JRxsH2mq+g7UCScCtutEJw0Xr8
         B03A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853732; x=1798458532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=Rl5fTzDl5wdMpNG0+Z6R9780UDJhfSpBWxvWEtXtCIfd1ensWtCCdZR6LDI6BWK1Kq
         5FhdKhzrj4VjxW1KVfh2aJySuTUdzZlgV6JGXDUpEPlhNYJt2X95KcnRBE9NGUXUg/+R
         bVBp2fZpN0/Qy5y/0sMz32fyfYmSc6yjSMqPrLfde5/kbTDSWMQdVvj5TW1Ep/aPJZi1
         DNGwl6oZ7JQZeGBsEE0vo/hvZrlc0DM9bEdTmZ4isbHHU4nTPaBZOaGujjgNjT5rCk10
         b/1dnOFqpIx66g6EKv8IcET3gtKAQJdS+qbvnAT7syFwx6Qnkmwd/IOH8zsBtK5U11Mn
         d/KA==
X-Forwarded-Encrypted: i=1; AL+hErEN0jqaLhSeD+75DAh+9XRHkZUZzK7o4AyrG2Mon4KKji1ZFr6Hrig96GpRQExj4QHJAO9Rks+L3hr6luo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdhhCacv78PKOTMrcfLzEqrdwLHL3OTe5I/aNcSy+7dPWrwU/q
	o7fHnBBL9m4wbbIQ6CUfYBhgR4p2WrZM65IY1U+IBT1upCmS0sH7akg=
X-Gm-Gg: AZFdTZdbyBksU8z+lLbd1J0jZvWaDooccXMPIes6P335p6MjyxrpK/S9slF3svmzkx5
	hFewTpuVv8nrqL3VB7FJt17eOY3MO7hJOIb7rrWJh0ZpHdD+Ob4so5n3hC1anmzr2CUXHAzH3xQ
	r3MvLrsRvV2OF0/BxexodCgYLj+g0XUiwzslva5020yiu3f2PByqBS0I1wR8Jkcq+IxCyyBbP+3
	ZHYh20eRJ4bmx8lkh+DzV4u86EX5u5/W0yC7J46ZjdZqFmfbKIQl0HIob8zxZKmQMYvZQjOVZGL
	mKhbY1gtMcQwkxPAYeWgyz2rc2fYZy1R9YJVmiLbEL2qOXkLUN3wPz7rpd3vpUHtOj2pHVtPeXs
	B57+cGsOKurdYyxAasHyDrgMQInzucpZeYJhRShkiI85AdAbGk94XTKH7nq5nUQokoTy1xSDyCS
	yV0eA17mjo1Oz0JjAj+zCY14NeMaTyb+mSZ/v4ejhnKbW0qspKaPECqCQdl6OGLVfBq8xASk64y
	X+bN9IX3L9G/WaSbGOOISsWRZe+FfwrXyvJTD0x27qllGf0ZQTbeN582nvSKSb4t7IAuAh5gNw5
	kV+DknLEegM+/5aX1E4wlXxiUh970803AlxgVEafQpJ0AtkFSF237lMGltoF/Qix39efLI4VGD1
	9etl8aZGlBvkzHcf3B0C+WbJL3ZT4V4uqI6w=
X-Received: by 2002:a05:6a20:7f9e:b0:41c:2370:1961 with SMTP id adf61e73a8af0-42cb797ea14mr5334097637.75.1797853731900;
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fbcfsm5604312a12.25.2026.12.21.03.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Sen Wang <sen@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: ti: omap-dmic: Don't put the clock returned by clk_get_parent()
Date: Mon, 21 Dec 2026 19:48:45 +0800
Message-ID: <rc-900-20261201-vc-412-4fdd91e4168d@gmail.com>
X-Mailer: git-send-email 2.50.1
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

omap_dmic_select_fclk() gets the fck mux with clk_get_parent(), which
takes no reference and returns the parent's own struct clk, and then
calls clk_put() on it. This drops a clk_core reference the driver never
took and frees the struct clk that the mux's clk_hw still points to.
It happens on the first DMIC capture after probe on omap-abe-twl6040
boards, which any user who can open the capture PCM can start. After
root unbinds and rebinds omap-dmic, the next re-parent passes the freed
clk to clk_set_parent() and puts it again: a use-after-free and a
double free.

Remove the clk_put(mux). The mux is only borrowed for clk_set_parent(),
and the !mux error path already does not put it.

Fixes: 573eda59c772 ("ASoC: dmic: Fix clock parenting")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_OMAP_DMIC=m (object only, no new warnings).
Not runtime-tested.
Trigger: the first DMIC capture hw_params() after probe on an OMAP4 omap-abe-twl6040 board (any user who can open the capture PCM); the use-after-free needs a second re-parent after root unbinds and rebinds omap-dmic.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/ti/omap-dmic.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/ti/omap-dmic.c b/sound/soc/ti/omap-dmic.c
index dc54162f2d6b..12ac311ee970 100644
--- a/sound/soc/ti/omap-dmic.c
+++ b/sound/soc/ti/omap-dmic.c
@@ -345,7 +345,6 @@ static int omap_dmic_select_fclk(struct omap_dmic *dmic, int clk_id,
 		dmic->fclk_freq = freq;
 	}
 
-	clk_put(mux);
 	clk_put(parent_clk);
 
 	return ret;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
