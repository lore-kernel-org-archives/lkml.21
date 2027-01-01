Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824956;
	b=GJlXRoKwMdZ8P2J10kRbVBX6IkMKuDoWQThKhZPIyJdm4IMchHPJHenM1v6L2Z5iK1ly
	 8pTB/DIB8Eebp/8D1VijZwFhpmoHwtbf4s+bH53LBJ3Umbg+RVEHp8cQSl4J7ohCfCv1X
	 fJLeMnw1kqdsr718su4SwjOjFnl0aBAqAIr4/NaK/1NcAsUuT6rs6NuPIhKtWVdfJFq0k
	 Vwv3rvzTi4Jt7/6lMOxosTfVpBp/9loB1E8FE/zbfCRbg+20IYLgR+WJcvvIEaKsXqlfv
	 5eDYEiIQguRQrLB/njlO8gDv4l/Z4VkGgt0ad2PKfZpKUhJ+sFgqC9OmRRgOMEdnX0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
	b=DpuFhC0tqUNnyPZJv5K37rQQeRDvqY3kpoig03BUlED0Uok/l7OzCj0bYt03W6kdhmzU
	 FPpdHKlGd97NUNn9goJ+/B/9ux5//SEcUL++8SEfsAjeyUZr5L8gz9TrLnL0p8vYgjwqK
	 LyyLTl41LY6P/L0uOO8Qcs/Y6NRvsM280jL9VjnS/4QgVXV+/Nl7SY5z/ybCvVgz88mwI
	 wiyj1isFtXgIUhoaCVQnrKvRe82IXo7B5gamzNokssHL8VkROGbmlJUqrGidTvK2RuTpp
	 oFZpPaP6HXgc+qZ0cqZA05GKDUNI2f4eseBfPR2NV3BS2Wj6zlFjAKe0Zdnwr0jKd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIHGv7Ey;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F44606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F44606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tIHGv7Ey
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f221208eb4so66249f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798824954; x=1799429754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
        b=tIHGv7EyU7sqdi+48aJufNNidBVp/f8mzJohvEazYjCpi4/Muf1Ln7imj7TZi1lkM6
         +/aI/DBM3or/iPDS+Xy6VO330jC/fjuMA5UI4xynPzQI6xAwgWbq24BtmOHhkVox4lsw
         UA9nVxTsjDmVEexdjtzoWhW5p9/g9EO4TRyerwg+qWqCkVS+x0ezDtLu4uZF+82jX1ey
         fkfuhemLbOJ/wA9LXsn+P1+jjbxXe3LFp/oJk3B7SZ1vPAoyPE3fFWmVufVNAVaoATse
         Ta9cJN1ZgJ/otPHuDAt1nAL0R+je31oopN9uxeKAQyYfTxJruvBws4KzFM+Hsn0DxK27
         YoMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798824954; x=1799429754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D8lWwdgtVrWr4YAN23be5n4czkKMk3AruZ20pnX1SMo=;
        b=QziE/QZLFakdI+koOoRTiydkRN35pnEQ3LzpsIPYHbny5jQUNBouilyJih94GAca86
         Ig5lm4u+CFEAWPKuV10U5sBPNePI56y/ymkgOqR+VECUcTr6kBnGvMV4UBUU+Ov/8Gow
         CCo+6ZerjUjRGaXD1Bz21oURyiV4wNF/uKp21apjL1bHl5lUhI89IwfS5wkn3/VGxMY8
         FjbHBHnVFnW3hJoM5xejoxdtY5xqG7cK74NWzH2ojVohHmXUqqnXOvNzUU+muwb68gj9
         ZuyRlUxUHCT+oIxcdBbrtuHYTBxSJg0gZxIL5kNHtmSmu+7NZRDfIn0bze7ydKVq+Dn9
         WINg==
X-Forwarded-Encrypted: i=1; AL+hErFRI1j90TbJSQtM0bTe8TrH5y8xf66YNQALkJKX8AB96Ei0zE/Ynj3DNlNrgG8QRTCdwbX5F0n2Y31qXnc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnulrP7sCgE8yzaE51tivbVyRnIiEBctvqtCGxG/QtoWULK9Tw
	ylhdt5ANVTk8x+1VdmMsubDP8XsA27UjTgyriPkk3nMpl/w9LAoii4o=
X-Gm-Gg: AZFdTZcmDzkrjefajursjx1DNbIwT+X3pAlWg9ScNSQ+JT0F4EwnQRAPJF+u0APGXvh
	D899BsyiznnA58vC+TYrX7ldXtA5fOer9ZTYKYMtb3fUBqTAUpcibEVVs4XcZZVgaZUQIEKQbmR
	vdAskIYV9JLEQPS2BOCzUESfdiDofqsZZwhVJvZjq91OGOChM2VLUi8jESRgDMTn4cZUn0X3uk3
	e1wixYMHGRlEWpT/VxfV5fc1NpQdjjVI6bD2Um7Jq3ZaapDoGXSlpXRnf307eMP+fmpIs7gjdQY
	DMJvsyZkYblT8xL2OC0hk8Bnh8zbNCq5wt8XXk/VW0UI16RrsqdL5oc4QCY7Wx2UWZkWV/1iTvM
	1E4A25CcN7vENe7Ul7aTe81J/qHzTNw8akYP2gix8vCIORdbBccNw5S4XRn2e9bHg+NJEUE+WR8
	XsOjjV5SCsadHeP0Tjq+hQAU44lbppCvm4KRSFaBDW25nOR72RGGO89wkBEzKhGicUH3UiBMd/s
	UrrI68GpjQ/EcCK0dVmp3GZUWrYQD2NywFwFCQ6pcf2WwmxYQslbcqVuIpQi8Plxp1LLAzM5ZMO
	X4LEousnOLaDFA1z0wOepC4r9DMaDWIxizYzKeGnhIGF0QiG2/0pvem1Xpil7+jeoS7715ZjJWO
	9DgoupMlD+yHlx3ePkeAu5BHspDrrZF2PesbzZQ==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr491772335e9.30.1798824953858;
        Fri, 01 Jan 2027 09:35:53 -0800 (PST)
Received: from localhost.localdomain ([151.57.72.156])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm137783105e9.3.2027.01.01.09.35.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 09:35:53 -0800 (PST)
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
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	kernel@collabora.com,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 14/27] drm/rockchip: vop2: Scale ACLK rate up for RK3588 FRL display modes
Date: Fri,  1 Jan 2027 18:35:38 +0100
Message-ID: <20270101173542.32845-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com> <20261223-hdmi21-frl-v1-14-ec4c74878c2e@collabora.com>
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
> At the default 500 MHz ACLK_VOP rate, the VOP2 AXI bus on RK3588 cannot
> sustain the memory bandwidth required by high-resolution FRL modes (e.g.
> 4K@120Hz), leading to rendering artifacts and POST_BUF_EMPTY interrupt
> errors.

On my ROCK 5B+ the boost is enough for linear framebuffers. With an AFBC
one I still get POST_BUF_EMPTY when something else uses the memory, with
ACLK_VOP at 750 MHz. So this is not the problem from my mail on patch 16,
and I'm not asking for a change to this patch. sway gets AFBC from Mesa
by default, so it happens on a normal desktop.

To narrow it down I show a still picture of random noise on Cluster0 (the
only plane, full screen, XRGB8888, no page flips) while CPU threads run
memcpy(). The TV is an LG C1. POST_BUF_EMPTY interrupts per frame, counted
from /proc/interrupts because the kernel message is rate limited:

  mode           ACLK_VOP  buffer  threads  per frame
  3840x2160@120  750 MHz   AFBC    1                0
  3840x2160@120  750 MHz   AFBC    2        180 - 420
  3840x2160@120  750 MHz   AFBC    4        911 - 930
  3840x2160@120  750 MHz   linear  4                0
  3840x2160@100  750 MHz   AFBC    4                0
  3840x2160@60   500 MHz   AFBC    4                0
  2560x1440@120  500 MHz   AFBC    4                0

AFBC here is 16x16 | YTR | SPARSE. Without memcpy() there are no errors
in any of these modes.

All runs copy about 10 GB/s in total, so the number of threads copying at
once seems to matter more than the bandwidth. My guess is that the AFBC
path of the Cluster window tolerates less memory latency, but I can't
confirm that from the driver side.

Andy, Chaoyi, Damon: is there a known limit for this case, or a VOP2
setting that would help? I tried these while the test was running:

- the cluster frame reset bit, which the 6.1 vendor driver sets on RK3588
  and mainline doesn't
- the "dma stride 4k disable" bit, which the vendor driver has only for
  RK3576
- fixed NoC priority 2, 3 and 6 for both VOP ports (I found them in
  regulator mode at 2)

None of them gets rid of the errors. With 4 threads I get 870 to 923 per
frame with these settings and 911 to 930 without.

Starting sway with WLR_DRM_NO_MODIFIERS=1 gives it a linear buffer and
avoids the errors.

The board has LPDDR5 at 2400 MHz with Rockchip's DDR init v1.18. The
v1.21 notes mention POST_BUF_EMPTY on 4K portrait panels. I haven't tried
that version. The kernel is Beryllium's 7.4, which has Collabora's
rockchip-v7.4 and not this v1, plus some patches of mine. Mesa is 26.3.3.
The test program is here:

https://github.com/dongioia/rock5bplus-rkvdec2/blob/a489d9a2fa6e/scripts/vop2-afbc-underrun.c

I can test patches on this board.

I worked on this with the help of an LLM (Claude), which also wrote the
test program and ran the tests on my board.

Regards,
Sav
