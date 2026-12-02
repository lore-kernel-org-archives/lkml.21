Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245957;
	b=AJDrEHWQeGGZKqX8X2nfdGk6KJFaDn0XjcKlMqLDcLIdYPReTXyJ7G3Px0BBqKXnX++H
	 ynPDRGMsaeEx6pThO+LiNV9zUStPq2Dp2p+wLLij49VXSNbSDme/fFSwzMKaiuPL1DI6A
	 GNUkgMzHan5haJaNHDIIorPsC73Zl2uq1m5okBfPucgu7AFrNuO4zsu45jR2ukCO0NmBo
	 nDWJG9G6SgJ3ieJmNssr+4p8jSj6yixMXBlITjXEHzAUKGCCmossVlBBX+Duk4KctSUu3
	 Ov4KEvg/SonlQA1RV85yLp/nqwT/KhtiM/UQ6y16xZKSvQrF6/h3NaINCR9X4gQj8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
	b=0LcYoUmYlqCVQfMAbVk1wYmyUxX+xgYEtG6aUa2gkz7Scv4YF3WnST43CjjTcjqVImgq
	 acwiLUQJe5tFQFqdqYa40eeHaI1OWr9wG055qc5bSydvzAsLkIowWug3PBhaxLsORdQ/V
	 Gvoeu8Dqec6xBCx4+wuOmElcu1biW+QfksIIc/vtq5xAIykE4SlM/7OfysR1ebldx2NZb
	 zzbdNLBWxtT8A4nSW5pMZoK/bO5Er+0fDcCagKxiWi7E36AAqNE7SWgSaJ4I1Ol+Nb0O4
	 WjGPaOFn4d7gPtdWF/BjUIRtdYxdYowCAiZZFZOTEwHXgaXxapY5zgDUtJ4/6RJOqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTSJz31f;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFA5606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECFA5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTSJz31f
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so123941785e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 13:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245955; x=1796850755; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
        b=lTSJz31fe1FzY4u2HyySlKkTqtaFp1zvUIoZPfALLtYzVHCF/hZWej0zU6pjCytxK4
         7vOtcZYqMQmR60tj2Mkb2sE5ZP2sGpGEILFVji1UBm0B1b/x85VLFFni4qmYCFLjyz/+
         leeLMXWOnDIEShE95tdO/XelAoWm9AGZ4cs1PbiiMuelr6ZhzaDpgI+MpwcLDWQw1ZBB
         4li3V8SP4OvQpSikNQ1hF+Uj0yu2D0DpY4FhHmCjfhjPhpLXHEiWHEfrmfAmeGarAFer
         wW9NAPZ5WpEqtaoA9sWK5jwPzTO0P7T6aSBciMPWyuEfYFMw1Y2NtEHjxV8SU0HtbQB1
         pKng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245955; x=1796850755;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
        b=WEc0Pa2MlBOdremzaVLPhl9xEMUPkghlw/2g0hHyjwzp9cL7+n1VXOHGqEOJ6hWsva
         5eDKl/azMqLm/4AHqSFXaxlVmrZaRmgdKehg6t35i4EH2/jVjZNO6c3LHh35nIbO0Q2N
         75Lqd8qWE0QjjMnUMRgh86bksugTQtpwHi4FNLaf3UdFsOzIUJtbJ8JrpgjNUA4rxJ45
         uQQGNpDOpxgCiP49WJmImb2YjXdOxYG2lP5UVZ0pPjfUrJVoa7OySv8L5Wup/caAVNme
         nYesdx7XaQ5jm7EgG5Fr/AW+yj8qf/9mhiztRtrWaY9Hk2E9jcB9sVQ8P/KGkQuSiqT9
         evFg==
X-Forwarded-Encrypted: i=1; AL+hErFuGiGI+n2bGKZqmeu8BEfWmVHyu2Rx+pF1puN3npx7EIVeMrgySw2EzDOhaxPm1iDQ8VikwIbfg5QNVUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m76gQPf2POXyHNVFn7/d34Qp0OfYli/HwWDOom9hsPpaJf+w2
	sZ1+MfTAu/anC5576V/RHASjbNodjAIfuQffIHMVwbyK9dTVJuJl6wyh
X-Gm-Gg: AZFdTZf22rsDeRIlQfIn/M9jSDFzXyqS7YBw9olbhxhgRN/7TYgZbFPJKgth9h3xEii
	WzdxFPRyMj2Xmw9vxv3WI7xc8TKs4fxJt3XMWA7sitR4RbOKd0NvQAuFxFv23p7ImmSbHbGUuGZ
	F9jFfSb7+GjE30734b/b3OVZ4+SyPrVym7jfdp9los8wtr5/Zy1+amtycA+SHf2IrZT0slWcNsU
	RRnN8z7EjqqkLnfunvbauB4/nUo2dW2s7bseaNk+RVd+hQwi5/0pa/nPcK0kNf40wbqv7gIh59W
	osIqtHKZsNnPZZ2fjZhgw3yt/0+Q2iK0VwtmynB8VQ8RCwqLH0elg2H110JmdZQONWxu2TWibBF
	/sHi2Kbyu+pZGGVpnwk813d1ThujRNRTm+tuar5N6ZRaI6prayipKYpoefNflKR8McVKwZaGJuR
	kCXAWfJM5Z4PM3e5wlDs4kX5oqb9sqozT+GjDXJevOI9XyhQ2yZr3/i+BLwgiq6mSy7k0XepvXh
	Un6NFhnIF4s9tc9pEHiUHeXAPorwZXFF5riLXKphudA9eh+9BV3swQlqV12d6ocnfHOx9uryxHx
	XUFQUQigOoR3uLXw/GoORArl8SQ5Z14ddhk2F3XbOZd0ZJmWbHmJNZXUOA8uymOYyKdQtu6N9Or
	DzgVFjv2hYP0TtxqnRNctMCKPaKAoE1k6uPi4BJFOs3Sg+ndIsPOci+1kZR3qcf55HduFyPXOl9
	ClEy4PXNLvqhjb
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bb8881a2bbmr766483795e9.17.1796245955200;
        Wed, 02 Dec 2026 13:12:35 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:12:34 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pierre-Hugues Husson <phh@phh.me>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: [PATCH 0/3] drm/panel: ilitek-ili9881c: Add the GPD XD panel
Date: Wed,  2 Dec 2026 22:12:30 +0100
Message-ID: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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

The GPD XD is an RK3288 handheld from 2015 with a 5.0" 720x1280 MIPI
DSI panel driven by an ILI9881C. This series adds the gpd vendor
prefix, the panel compatible to the ilitek,ili9881c binding, and the
panel entry to the driver.

The initialization sequence and the timings are the ones of the stock
Android firmware's device tree. Pierre-Hugues Husson first used this
sequence in his RK3288 tree; he is co-author of patch 3.

The board device tree is not upstream yet; it will follow in its own
series. On RK3288 the panel needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (v2, under review):
https://lore.kernel.org/all/20261101143031.880389-1-romain.tisserand@gmail.com/
Without it the DSI line timing is too short in non-burst mode and the
picture breaks up. That is not a build dependency.

Testing: dt_binding_check for both bindings; W=1 builds for arm
(multi_v7, =y and =m) and arm64 (defconfig, =m), no warnings. Tested
live on the GPD XD on 6.18.60 with the same entry backported and the
lbcc v2 patch above: the panel initializes, runs at the 448 Mbps lane
rate the Rockchip glue picks, shows a clean and stable picture in the
UI, and comes back after suspend to RAM. Burst mode was tried again on
the same kernel and gives a striped picture, so the entry stays
non-burst.

Tool disclosure: this series was prepared with Claude Opus 5.5
(Anthropic) as a coding assistant, in an interactive session where I
asked it to prepare the panel for upstream. It regenerated the
initialization table from the stock device tree with a script and
checked it against the table running on the device, and drafted the
patches and the messages. I reviewed and understand them, and tested
them on the GPD XD as described above.

Romain TISSERAND (3):
  dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
  dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
  drm/panel: ilitek-ili9881c: Add GPD XD panel

 .../display/panel/ilitek,ili9881c.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 3 files changed, 219 insertions(+)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

