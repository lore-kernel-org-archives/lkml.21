Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984139;
	b=0F7gUUN73aC7thhjJA1pm+6dPmoO8zavHu3xRGVdPHNt9b6b05tECubpvoeZAh1dvMt0
	 moRHUiumCnAz2CDwsZE6xiVJmn5bIBYYsHU8i0LefbdWF/1x2lQPpSGY83DxGZYiE8dnH
	 /KFqyfrhwqr+MYHKAkYgiYQ1EOCEnY8bGQ9nNC8e/MUKAOrctumC4f9mixmMZfp6IaZ60
	 Hzr1PcE4vnt9jsewI70LNCz2Ld39kcA62OesVyYtsbFkRjGJRgJWDBkpLeQ34ss81WwzC
	 hSYXfEBBza9j+lXyE3uwvNZkzsZ0DUNut8iNHk0Jebf1GcrLRotPaOEx9W5qnDKMAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
	b=Ax7ea8HlF/ewoD122UZ/ajXNQbiRUfkS0txkP6m0dfF0SPMUgWbCaQrmX/YV8W6Z8dI4
	 Snk2nCpaTpGcJCwhvTdCq5OFW6QMiiSCrWoaNTTml9b/8QzsEGppDuVgw9yBSblc3vkSE
	 NcIO0BIedgcHwXp778T2vNmpazDKH1w5fcQzdUPzzbPnIgIn96W7FP/txzy9X+h/TvHwV
	 ciUird4WbXq/2cwck3VfuOP1Z0E1ECeShPvNj2+F0LNchMlS4GRBen9yDmQWIVANwPKg/
	 /jRnooVSBf9a5UFmUZZybk7KQqjTka09AbmnW4XDvDhDlgPKn92e+pG421a8JmvQhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=ibKNZmo0;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD961606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD961606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=ibKNZmo0
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-cdd88425f5dso15880a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1796984138; x=1797588938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
        b=ibKNZmo0Nzw9OGFJrWsFy0hXguYMgn70UKXNuGr5Bfcf0MjVjwT0D/y+7UViZ5aAqS
         r/WTsIZTty6Q6bPd40/h26QUMhPA96U/t5Rr5HmxlBwTvTGbptyz/O31E6/CYHvplnDn
         2CMdIxQNjW/ZpvU15X3zerjP4FAYnGBSMyG7rPjKCdAI8tYmzyybQsU9wz8FvbQXemkQ
         AxMqI0T56mQPWt3Lh5Su89kggHN9cv3Q35mOqdmGOeDiPlR8bRVKVhp3Bd27quJFrPAZ
         /DihewQAFRkxSgFjHmWyCq2cE4LMvqUAK+ANufNEOwJNlDma6KougOpjgGsAEkGl4csR
         gZKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984138; x=1797588938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Jaw906u06wTU0shvbYGOaZYhxAf+U2tN2KckBSOdVM=;
        b=yYfkRGNZyoseYqgiZgb4yzu+uOrHcZltySsS94Jw2e8gZyh07slU3FD3laptwl59bz
         W+bDKHGgC6PK4EKThlrCbktUxVusUmvodvsDNAIEIt15YzrqeR+KaFI/tv1J70DDfLIc
         bBmF9tpaT2Du/JsuB8Rcbh6cgAx9onox35h/TdpJ2cSHvHP2dZz1y7kHq/AsflX32kKx
         5+mT0qcCEbijO4VlzH9KZrcplA2i35LYI/h+NKTHIeXCdajG1a5+YTTdxYwWw2t7ncT0
         XbqJY9sRco+fumYe+xtiTW2tHivtmCYXG8FxXP66kuzNnBDDV+7Z8IkpU0tmxZDGG9Gw
         LXRA==
X-Forwarded-Encrypted: i=1; AL+hErHMEH6/DR1QgdMuTRVJfQZMKYmvRo+6qQkoAgg0CuIV2WMyfE9g61doqbTeWhIQGLwHHE+V0YwrHLCdt7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGevyD9OyfJhyYLNu2+n545XRrZLAbd4rJ0aUhvGugjUJC6DCsd
	Mmzp238nqTlCTMVBmpIXXi8HvDDdfwxQ+TVNwfYy5XIUPtgy3wsw93deQ/uquk7Vwo4=
X-Gm-Gg: AZFdTZcy2G0RW+cdknljcbyORqgb6uOcWFmzP/Lq/TCF7QM6ZYHt7eEEUqPAeboiArb
	ZL69mYtwdGyLqSYlIXa3Y+ybpdzgF6QmlC9wWZ8PiVdl7e4RvOf/kpKFz6Qe4yWX0gkeaRAjiVF
	VhImJ4M+LzXYSIsTqwSG5MOg2CxaXUuPaUF+ZA+UMhMvd79SEQELCM6zuQd2HM4HEWEVOgbk98I
	TQqSACnERoRrkhL/d8OuEpKj8kJo0amdsSo0Mu/HwcRBElAyFeMId1LYLHaSgKgdBM6a3EQRTQ6
	IZqdaDySwqAjl3Sal2kmFJeKaV6ZgHG6xn661tQsVCQSHI2y7+chPkyGjxpejX2hGp0MJzWTEI0
	DTBo0FSfUlgnpwpJs2VxJDzAVm8/pMBVSQRYOC4DlJirzVPCikxnaRV43BZeiU6FHkDnnSWxxYX
	mx/L3XFQHp9v30J9ORU7+r61nfLFESJjmnizUkQhHzyFhoJW5oEYxrojsjPE3q5QzwYekzhkQHT
	27aKlSHos5hHslEdXFpX6eD8U8Lrsxq0BqH9Ik1/KW8V4K4mWj6KKZKdhzIZtdQvFDHv8dK5HV3
	9UeJZIuQfg8dMiMGDShKCh4CQCs+NwMkcBwZ4+5h03vqzljMAUROQdAtZl80ViFV+9uAg70=
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr745153a91.29.1796984137964;
        Fri, 11 Dec 2026 02:15:37 -0800 (PST)
Received: from fedora.taild9c4b8.ts.net ([49.36.103.94])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bededf1fsm3010858a91.1.2026.12.11.02.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:15:37 -0800 (PST)
From: Advait Dhamorikar <advaitd@mechasystems.com>
To: Marek Vasut <marex@denx.de>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Mufeed Ali <mufeeda@mechasystems.com>,
	Advait Dhamorikar <advaitd@mechasystems.com>
Subject: [PATCH] drm/lcdif: remove generic graphics drivers during probe
Date: Fri, 11 Dec 2026 15:44:53 +0530
Message-ID: <20261211101453.146516-1-advaitd@mechasystems.com>
X-Mailer: git-send-email 2.56.1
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

A generic driver such as efifb binds early in boot to a framebuffer
left by the bootloader. imx-lcdif later takes over and reprograms the
display controller, but never removes the firmware framebuffer driver,
so it stays bound for the lifetime of the system.

Use aperture helpers to remove all generic graphics drivers before
loading imx-lcdif, as done for mxsfb.

Co-developed-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Mufeed Ali <mufeeda@mechasystems.com>
Signed-off-by: Advait Dhamorikar <advaitd@mechasystems.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index e2173c4d6fc2..c4215edd4663 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -5,6 +5,7 @@
  * This code is based on drivers/gpu/drm/mxsfb/mxsfb*
  */
 
+#include <linux/aperture.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -267,6 +268,13 @@ static int lcdif_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_free;
 
+	ret = aperture_remove_all_conflicting_devices(lcdif_driver.name);
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret,
+			      "can't kick out existing framebuffers\n");
+		goto err_unload;
+	}
+
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto err_unload;
-- 
2.56.1

