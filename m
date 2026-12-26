Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272275;
	b=QQmPbzcsrCd+zzDCNQ++J3WfHJunJ8vNZIla+DVK5dzNKWFlYVt9FT+ZXnbPiaowiiEk
	 DHh35PkAREGfZ3VPfXxNhj8xGMmzPHKEe9ZPqZDktxGgONaNMc2dLm69pIxn6oGphdGCK
	 56VkcuDs3yUxs8pZbHTddaR6LzAHaRVKE5WRxpqHm7PyxGfsgC9u6TYQEjdyoANggvESE
	 IHbijLCSR0fjo4el3ZW3MwW1kRooaKd55zdgcBS2K8j3atbBEiNzBtQ4rcbj2Sct7KUkO
	 3Y/axlYiZCsrdWAEbHJtuU3NW6hWvSb/sOgzQ/ZFBtYcbcZcvSb/KSU9d1mbaompZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
	b=Ijjj8SEmDgtrGBwt3KOaJ93DqM9VLbSZ89FAeI+BFQiKqS9B7Yp2pPc6x5ZAOuKZXbgf
	 Z45hMm9WcTJ0ofWCNb9DCt595E4RhHrdMu8ey4wVtHGLI6Ni6FtR+HM0exv//ezmQ4lDm
	 GkB2es+BrwNvasysemG9UKCSZAwziUW8ankE02la+XFFxfAjQlS6ww20ELlIuonB0WcjG
	 3u5Z2dPXlH7+/NF8/zmF5ZvHJJLNuRAzp71bZa0Yy4wSUH1A41REDjnO161omo/Ak2TCg
	 469h/g0HIYgstOUEKft2HjN7lp+2q7YegqgNTonDvkDUDzj7D0fQnr6UW7hOxLYJNFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbrIzzFH;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49AD606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbrIzzFH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so27512445e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 00:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272273; x=1798877073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
        b=cbrIzzFHWV4BM+iAStENErhwsBuakYuMLuASZMtIwzitHsgsG1GsLtcJl8KImqgYkj
         xzzTddPkXyIqQKhuOSRkIo9EgE2zQhQQNjnL6vdWms5inJN6I+F41xT5gn7XwRDfSmnI
         EIkv4ioGUiJoY9gWE4ejsnf6uZiucNMDP5z/fdSvJFDugrTdGHd1+Fl3LzTWNChMGz1R
         X6xlrBZF53iTzLApBDLrM3VlZdaqfyL0Y0eTOiR+mXXR4kwbR6vCw1qBZ9Kc93owK0Uj
         Jg6gucO+FzfLDyMXWbVtc8bMnfMJgfH3s2bDivxTc8QNcTdPJSGWI53qqY8VZ0aY47NK
         p6+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272273; x=1798877073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5OdW0cBPLdPBb5O23Wdy1bN2Wx3Vd+6LMZjf35u+yFU=;
        b=GjlwDrSbCUqD0ewls/fk5UwJ3p8ILaOv6KwyiCkN00M+ewoMbSmWZF2G1GOElj1PrQ
         fRNm2tJpY0PkMKgXq38Kw0larlU0hVT97wuM+4dvKthza3Amu5sk4jRu4vXq4T9U27ZR
         Chod8mM9C9nlnXbpvvUj6kY0HvSeeq5JulKiSnczJmzwxBrz8iAW72C1caFP332AmPsh
         cOBCP382xYeVkz+6B5oT4KI5MjbKwlKYxB4lb8HbhJdUc3OHixvPXf8W1k/x/aKBWHcT
         qQ+WpAg17wtKOvTkKWkWmF7+KyzJIENGexhbc+mu2fcWvor8WS3yWxdLtbUewKKvPy2m
         hC7w==
X-Forwarded-Encrypted: i=1; AL+hErETTq+BDH6ryILX3tUn9NeqtjCjGmzw2IvwOBBWnBm62hRBML8RpS00RFsq++YsdDuaaJuzSyysyZu9nP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi3raCTDcHVrtT7RiEALrsr4j2b53ZHFB4r1lloxaItQQ5tIGo
	t2cs7P/XgaLxA+RI8chtMJjgmGfKhFIoY+x82RLBN2bBxDIQPV3yRXE=
X-Gm-Gg: AZFdTZdKNL+qGIQt4+9Da4G/UfRSiVpG83fgd0MrTidU7ZyX9m76eSlL/5fFJPlJe5L
	HLJkg8RhFz+f0ztsnni+FKDFoqLw58UK89q+y9dqTIZFwYAF10tkehJIfpqDDmLrC2Dgg3I5xD4
	lT5/Srlvxo74CAj8KC9+PXuPBfrjLJJRpxIv4M01rcH/6/ZK7pQrF3KPnh3LNCkKPZh1ISql6FN
	7XvaR5Zry2RoSrgEYRBA80wuXS+baIS4C34nn1sVNbfZa92lMgSO/q8NAAv3Udt7/6HB3da7sKe
	OeGXi38j8j0ikiF5I2k+LvzARhD/GVs0zvFnzQVdk7ijqyyu40bP6q0I9dtDaDi9ZPCIkzjxQS/
	RSPXRr1mHwlXPnzELpgkWg5KelVv13f0rP2b+1vQxLngxo6ECsN2Caba2w6C3lfgvgc+US81pQ5
	IEAr9qHz8FfrLmNB008xajydvAo3OS/h937HR209/U2JDOJZB+nSBl8PCZ6eOQV9kN3mKMtY7SE
	vOfYnSgreXP/WgMmJzV5jr03d//8cIXNcWddONRt5ydJFy9gO29xk5r6kE0pIXBmPKHZ2PGWI5o
	ysYGwimFtTXVdAgmwUgUD7f0JVRYtcSKmDSjNYub9zoWKSr8DjEPYeTcGsaXe11YMf2LQYn/Wj+
	oXKyLpbXTwVuzrHEpon3PWv95zOx78Q==
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr166942135e9.22.1798272272849;
        Sat, 26 Dec 2026 00:04:32 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm507405395e9.4.2026.12.26.00.04.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:04:31 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 16/27] drm/rockchip: dw_hdmi_qp: Wire up FRL operating mode
Date: Sat, 26 Dec 2026 09:04:09 +0100
Message-ID: <20261226080411.59917-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-16-ec4c74878c2e@collabora.com>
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

Hi Cristian,

On 2026-12-23, Cristian Ciocaltea wrote:
> +	if (conn_state->hdmi.frl_rate_per_lane) {
> +		s->frl_enabled = true;
> +		mode = PHY_HDMI_MODE_FRL;

On a ROCK 5B+ with an LG C1, sway going from 2560x1440@120 (TMDS) to
3840x2160@120 (FRL) failed every time I tried:

  FRL LTS:3 timed out
  POST_BUF_EMPTY irq err at vp0

I tested your branch of 12 December, not v1, but this function is the
same in both.

wlroots tests a mode with DRM_MODE_ATOMIC_TEST_ONLY before it commits
it. The test switches the PHY to FRL and updates hdmi->tmds_char_rate,
but frl_enabled is set in a state that is thrown away. The real commit
then finds the same rate, takes the early return above this hunk, and
keeps the old frl_enabled. So the frl-enable GPIO stayed off, and
ACLK_VOP stayed at 500 MHz.

What works for me is to fill in the CRTC state on every check, only call
phy_validate() there, and move phy_set_mode_ext() and phy_configure() to
atomic_mode_set(). With that, the same switch trains at 10 Gbps on 4
lanes and runs at 120 Hz:

https://github.com/beryllium-org/linux-beryllium/commit/49cdc635ea37

It needs a small fix in the PHY driver, where validate() ignores
submode. I'll send that one separately.

sashiko pointed at the same code [1]. This is how it shows up on
hardware.

The early return and the phy_configure() in atomic_check() are already in
7.4. Would you rather fold this into v2, or should I send a TMDS-only
version first?

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/sashiko-outbox-286167@kernel.org/

Regards,
Francesco
