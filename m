Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417658;
	b=hRi+FBRwfSuWOQ7Iv6s0psNnm3j+TeIPyBXZUFu7F5oBZ7ptoaLvuTsaoBVZCnixdl6r
	 6F4KzIGVf693b1dNqnwd9SAevuRGM0kGFiomwNDFw3rxEnZoFIn2vPQKt47IHqm3Vew1/
	 faeC8dsk6o8e/VRx6C8CtC0zH8bbdOdjUvaEuZV2fJZdDoFD3Wp7VxWi9x5NpqL5thWQw
	 bUJqTn4IiZh7JTr/KMZG3XYtuzC96SH5WTm3suFuZEM3PHyudoPHw86NQepwntW6+cVC5
	 5d7GmodmvlXaBojj26LAK/+ty8akOVm0nBV55+DRh34AtkIMfDyPIrp59SDK7BJLipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ivir3f3m+WYjk3iz5af0kaIKLPYGUqH6xNX7qsRMEhg=;
	b=R/voagXswzAST7jD11CO2zIQtWZzdiITkOSXFCVmH92NPleaQ1pvwB1kVTEsnrNtmlyv
	 6Q8xqBofYSjgV+iRhRRz8ec3Wr+Iz/ZVMuFeNB63dHhz/lKAJJCTA2w09dQc67VVfWw3k
	 MDEgpHNNzofZM0+xQZ8fpJ/Rwe0w3bpcNYQkSPkSW/S7Tb0GnmXYS0jFagFuEZIMBT7vz
	 lZ/mV9fspQ4nuHih55b/OQufClJpJeYW14IrJf6Az13CQJdjK+rGS5cz5PFgTekTEt2cC
	 o/J0xul2U1sDwhP2ZKHgFbiD52aqhHz7pyFlzHE5oAeWHTxsGpwx2swa4zLGpPlBTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEqZ2XuO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC3F606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC3F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GEqZ2XuO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1320005f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417656; x=1798022456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivir3f3m+WYjk3iz5af0kaIKLPYGUqH6xNX7qsRMEhg=;
        b=GEqZ2XuOC4KetDjZ6sJYhDxG6LpfZ33eyNIKNhgVfTP3hfcKGQk1T4ldo/Uh3+e7ZW
         OSXfCYDIlcu3I2eeQUkS4KmG4LdD8YxawjmaYz9C2/K4mvOVfLzEE8/J/M7SeHxFLH0J
         IYM+GuG59MjBom7HhBr/JkejznzS9SXg9MHCQhhxbj1wBgv/X76vs44aJ2wr0gL100PE
         yyqMwwuVrs3y54RawvJwAKLf+2sq1+WZpjawLVu6j+12KLhT4RY6WxDpHbBrDD7h4RKH
         cMIBod4BO6K1N2b5iBGU2KimDwvI4OMXvQyAsZvcPFp3oRnDDAXNR+qxQKw9ffpdRvVt
         mvAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417656; x=1798022456;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivir3f3m+WYjk3iz5af0kaIKLPYGUqH6xNX7qsRMEhg=;
        b=rfVtiCk9qDWeP2xqX+uDsj0s3GA+WwDk62Ud0P9OobMAjMVSEpSJictik7ZUMIEATd
         aHULRI5pwLFzCvXO9qD/bY5BcHQxSEdY4TjZdD7m/taEZu9qY5Z63Wr10yKsTn1MI5Po
         6Sl9foYgXEKa4tjijbZxdKVn5ywPq4KaD+d0TpI09jX1UfGZiiYgjoi1QTxKiUITg+hM
         4hq9lV5eB0bSdH8/BfWyEQxkq9eeXQFlrZdrMp1jG/mcwkqDXn8sEybZI7w17Tcpvtu8
         9TIrFppvTnXVZyxt6fRkEC6+mkiUx8i64pP7VQUPa6FBTXSWVx74EtMZBBoww+sgLuzM
         qQ5g==
X-Forwarded-Encrypted: i=1; AL+hErECe0CNUJS1RP94uIv8X3m9+dCCFbDh30D33AysGbhwSYPiFg5j3FDjqz44NEcGGFaKXmMUtlHAO7ymmOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXw6bYoO91Aojm9kKtwcSiIC9BdElCsHI6/+u7vDbOWkG6ehX1
	KINe7wezoJi6dOLnZvJWebNg9a4JLXRVPINi5qMEFtzdkobWmGQvMxUI
X-Gm-Gg: AZFdTZfurGgxIESVWyZpi6bL3Xl2zp9cISHJoJSdkuhTgrqzBpSmEdNfcgbHzbB9oPS
	CgjVgigeAjCTTrz/r/xXqBtSK36rCHTxxihIXACk3HwtYjunWT3SYMltMTu/nrOygauagS77lZ0
	GppXEHDahV/XUdwZ0KejeXRF0ChzlB40lTM4+5Btp+zF3tkVvhmuUdjqBITlbjfw1m1vzUuTL+m
	F+mQrLhpDuqDjXAQjY5Nb3ltmquLJnAGImyk7bsuTXilTJpgEyUcdFHCNpd5cyNqVwxIJ7aistd
	WtARiBhtaK7jiTQ8mtXzUBsSXnM8RHloQ7ZnxX9BUNh/DDrK+L8HEQhxIGzqJQsnkES9rvKaEtn
	7J+pe2Jk0GhK+XQIB+BzJ+3qrwuphCla2zigAjKqZ+LlWqAadG4ctFIhJf9sXiE4DVXMXSnjUJB
	EbBLa5u6mf6TAIrXZPQhk46RuEL9nk4nDOV58l+PEqlHeb2pJqL5CN2iiDSBgfMN4ca6pXJpWXt
	axQpqkKjjf0fyYY6sy71DaeyZ1QotSXPkzQtx8k5EtP1xh3GHfv/ApNBWC9tlj/FpgvYKEnWz9x
	jHTa5AIGZbXw8qIIrKL1lNg7ogcHG4hsODdgsAxK8ZF601PiP79qz2SeRIoT47yjHFRGUt8gSxh
	u+kY=
X-Received: by 2002:a05:6000:481c:b0:4eb:3f78:5dac with SMTP id ffacd0b85a97d-4eb3f785e10mr570381f8f.56.1797417655672;
        Wed, 16 Dec 2026 02:40:55 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm4784380f8f.16.2026.12.16.02.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:40:55 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 0/3] drm/tilcdc: Implement state readout
Date: Wed, 16 Dec 2026 11:40:50 +0100
Message-Id: <20261216104053.3457080-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This implements hardware state readout for tilcdc, so that the kernel
takes over the display as the bootloader left it and a boot logo stays on
screen, with no blanking or flicker, until userspace replaces it.

It applies on top of Maxime's state readout series v11 and his patch
switching tilcdc to drm_mode_config_create_initial_state(), from the
no-more-config-reset series:

https://lore.kernel.org/r/20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org
https://lore.kernel.org/r/20261116-drm-no-more-config-reset-v2-43-0bb471f4d1e0@kernel.org

Patch 1 stops tilcdc from using the legacy crtc->mode and crtc->hwmode,
which the readout no longer fills in. Patch 2 is the tilcdc readout
itself. Patch 3 keeps panel-simple from turning the panel off at probe by
driving its enable GPIO low.

For the backlight, the pwm-tiecap .get_state() is in Uwe's pwm/for-next.

Tested on an AM335x board (out-of-tree DT) with U-Boot leaving an 800x480
RGB565 logo, programmed with the panel mode from the DT at exactly 60 Hz
(33.264 MHz):
- The logo stays on screen, untouched, from U-Boot to userspace, and the
  mode is read back exactly, with no state comparison warning and no WARN
  or oops.
- First commits from userspace: a framebuffer flip without modeset, a
  commit with the panel mode that doesn't trigger a modeset, and ACTIVE=0
  then 1, which scans the adopted framebuffer out again.
- Without video set up by U-Boot nothing is adopted, and the first commit
  does a regular modeset.
- Suspend and resume with pm_test=devices bring the adopted logo back.
  This needs Markus' tilcdc fix, unrelated to this series:
  https://lore.kernel.org/r/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com

When the bootloader runs the panel at a rate that isn't close enough to a
standard one, drm_atomic_helper_sro_find_refresh_rate() finds no match and
nothing is adopted: the first commit then does a regular modeset.

The DT needs a reserved-memory node for the U-Boot framebuffer, and
ti,no-reset-on-init on the GPIO banks and the PWMSS so that ti-sysc doesn't
reset the panel enable and backlight lines. The panel timings must describe
the VSYNC polarity, and a panel needing an active low HSYNC has to leave
hsync-active out, because of tilcdc_crtc_mode_fixup().

Changes in v4:
- Rebase on v11, and use drm_atomic_helper_sro_find_refresh_rate().
- New patch 1, switching tilcdc to the CRTC state instead of crtc->mode
  and crtc->hwmode (Maxime).
- Don't round the pixel clock read back (Maxime).
- Don't set crtc->mode, crtc->hwmode and crtc->enabled when installing the
  adopted state, and use a scoped guard for the enable lock (Maxime).
- Have tilcdc_encoder_get_current_crtc() return the tilcdc CRTC (Maxime),
  or NULL when the raster is off, as documented for the hook (sashiko).
- Set last_vblank under irq_lock when installing the adopted state, as
  tilcdc_crtc_enable() does (sashiko).
- Add Maxime's Reviewed-by to patch 3.
- Link to v3: https://lore.kernel.org/r/20261201092651.240295-1-maximpedraza@gmail.com

Changes in v3:
- Rebase on v10.
- Read the pixel clock back with
  drm_atomic_helper_sro_find_refresh_from_clk(), and drop the custom state
  comparison with a 1% pixel clock tolerance.
- Back the adopted framebuffer with a GEM object from
  drm_atomic_helper_sro_create_gem_dma_object(), since v10 drops
  framebuffers without one.
- Initialize the adopted mode with drm_mode_init(), and shut the adopted
  CRTC down if the probe fails after the readout (sashiko).
- Link to v2: https://lore.kernel.org/r/20261124141908.443764-1-maximpedraza@gmail.com

Thanks,
Màxim

Màxim Pedraza Padilla (3):
  drm/tilcdc: Use the CRTC state instead of the legacy modes
  drm/tilcdc: Implement state readout support
  drm/panel: simple: Keep the enable GPIO as left by the bootloader

 drivers/gpu/drm/panel/panel-simple.c    |   4 +-
 drivers/gpu/drm/tilcdc/tilcdc_crtc.c    | 193 +++++++++++++++++++++++-
 drivers/gpu/drm/tilcdc/tilcdc_drv.c     |  12 ++
 drivers/gpu/drm/tilcdc/tilcdc_encoder.c |  33 +++-
 drivers/gpu/drm/tilcdc/tilcdc_plane.c   | 133 ++++++++++++++++
 5 files changed, 363 insertions(+), 12 deletions(-)


base-commit: a9083f011185065cf8a5118ee16750175cf130a3
prerequisite-patch-id: 81f93bf511a83182db2358e0779ab6f455cd4f8a
prerequisite-patch-id: e55453981968570dc5994174f615f0996ad7adf0
prerequisite-patch-id: e89c26a662f6fa1996675b0e40e27be09fce9ddf
prerequisite-patch-id: 8d11298411f0ac5aac955e01a94ec127d29dbdc1
prerequisite-patch-id: 91a42599fcc7bdb50016e3e91352ac7b5d14bdc3
prerequisite-patch-id: 1716daf9dc8d149ad5286246f824c6344bc8b1ed
prerequisite-patch-id: 66401c55db179f93e984def54cf3de9fbe9f8511
prerequisite-patch-id: 35c9c7542539785b25e5aaa1c31eef7900aee4c7
prerequisite-patch-id: a6261679a50cb9f18f0a47d8f519939e1a414acb
prerequisite-patch-id: d4425072933d272b80572f5309851afcbac6f984
prerequisite-patch-id: d6183f3072cf0c3886c21ae37ecbf1fe1676893f
prerequisite-patch-id: fa9e31271f79e3e9103135bc2e8efd252e18af99
prerequisite-patch-id: 563c77055b805b0d640cd8517627a8c491bce385
prerequisite-patch-id: e3362ce0dbcc48a39f1cc14de6098d8ac68431c7
prerequisite-patch-id: 4fafee08b92675ea8a6f7fb5e27ff5a769325208
prerequisite-patch-id: 58f9e6bc536d88cb2ff9cf15e6ace64470f11a16
prerequisite-patch-id: c2ac26af16bce3d138ec2946ddaa0e57d53b529a
prerequisite-patch-id: 51c938db1712cba3f5c3f200b68ee354dddcb48b
prerequisite-patch-id: 52f7fe449e4812a1aef27bd1182e537002e1f9b4
prerequisite-patch-id: 883e75da8c737e2ad6571fc8fd30a10e80ff465b
prerequisite-patch-id: ab15a09bb9e176330cd6f9991e841513315f07dc
prerequisite-patch-id: 402669fd5f97dfc3c3577a104cd8fdb14462cc90
prerequisite-patch-id: e0eb2c02c507fffa786135636227a5cda60f9d3d
prerequisite-patch-id: 19ae36e5a132726669496c36f11d22ab2cd677da
prerequisite-patch-id: 0c8a54b1f9bf053b817e949eb82538e7a0630d01
prerequisite-patch-id: ed873cdcbb8a12ab5ea8b33878dd5112d5e284d5
prerequisite-patch-id: 76b67bf5eab8683095aa758a46efbcb4f0be297b
prerequisite-patch-id: b878fee755a682f5af5f89b74f0ef2cd4eeb9ff8
prerequisite-patch-id: 4de5c8ffb89150dc1475f0ad8eb5ba05102d7022
prerequisite-patch-id: b41f34105087422cbb9386e311033b486a66859d
prerequisite-patch-id: 9e54b77c687ec32b156c2af70d62c2ac24859478
-- 
2.39.5

