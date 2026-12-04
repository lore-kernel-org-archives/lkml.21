Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371863;
	b=Yi0yO3ocayTUxTabqFmq+BvTgL4zl+B547U+yQA1FIEan1ZcATP+ALDyn7zXQhnkJP/T
	 P6/c9SQoN04woPeIyCTSLlJD6un5/KaELIF7WKR/kuNlssEYvO7BcLLsWZOc4k7eN2AF5
	 3ibfvLbmxrUSqtSUPAUEm2XKxKuInYktQMKvAE0AIB6S1UEyic/I3b47rH2F6DfoRi3Ii
	 6DsljWhJ0kIr/5QJM9e/OOAkU92s5DfetRgLvlVl5tBVPK8o18ItTWd0kpeE4tLXyPHzi
	 7bLoqBwa0ZDoocH1JRiLI4df9sHs93dJPAHPq529+gk2loKWJWxUKMfTljIkUvkQCwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
	b=opAuosl3SHyJjdt4hSYdf1ZfdKWEGu6TxeSaXamj/cBqg987LXqXWDtyIAhc+o6FboOQ
	 MMyCVC2eWwE+sCC8PzycnL9YR3dbWnCepeOsfeNckG5VkTRmWP4TObYSVUKXttu/DNzrr
	 pkr+u4RiC81KNH5E9jdX2m3KS0oWxPQTqS2T4cgTFfahQa7M2QIr2CgffxJ43iLw8ECsh
	 jq48Vd6NDPL2iUpP6+TCXkMfFdtl5eo9G7hAFJQyLS+8EKOhwvdVzVEJh+0xqDzNGY4Cd
	 wvfwK1SVjue/+EF6JYcTyOpcVtWQI9BcK+U+sSC9yglAz6XGX17Y7DJrzOaPldKTteg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kqFZdbQW;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605DE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kqFZdbQW
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so641362f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371861; x=1796976661; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
        b=kqFZdbQWgoxn4aCP2exrIogBw675zaYZgsWVb8p/4SndC4vyx2bMAC1e5UXDxPEv+F
         feDxxFh4LjVCEomjcBMuRv3hLzEFS1s/M1lVA74Uihh+OXkk0uxl4uQe5v2lDz1xMZuL
         dql7SMjE60G0Xl5fUOFSk3hsblFgD/9XaGsuQTLmaiRpe9yTPegr4Bv36hJed8Qc+POD
         mGDU1Us836pBVex4cBcSbmtokKFkV7fu7LL7Nyh1iw05hrLgqLy3CZ0BDt5WZuEVsRVN
         veQ949LyejaReo0vScLW8o9kGKRdZTp13F+4/F6tpQFQ0wQ1f9lMIogT/esQgorsqjHU
         0hGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371861; x=1796976661;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
        b=LRNrEj6XyN6gw04pfULnvIgausOzGW5b0e8WwcCPpY0uwnZerQdKyBia8Xrrcxrvrr
         2TK6Xqta+XRtzQSr75P+YryZfriH++Gj7n2xisrEIWtHsf+q54yNHnAkJrQwpxY4k835
         Yd6KGmSLMvAoR46xoSrfsvZL+VAabXcTUJUor/b2JL4h5NPf3f21ewXSiFS0ktUy1D9x
         wnA03eNFGtN/Sy5lfejFy/0XOJJ/U3+GAa6EQbSLn0n75zRD5kwdrJW7TIzyZyOvMEKQ
         CkuCEmd7yqJVFAxeJDlDTFH1CVFXXuBIlsnycLwYLMKN+zEfetxTg0VE/ieO4DeNTr7g
         ObWg==
X-Forwarded-Encrypted: i=1; AL+hErEqM2qHsEYCvRZRup/nPclHS5A4aGn+vcfC9KhO2cp2ueoNeBF6qQ76mT2GJLwNMhIHyFWL8BxJfJcKwwk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Z0siCpUDS3AT7CBz4LWmhGGTOYHlWUgw5PS+VeetdpJgfIyy4
	rpxNPGGf2bfZ2utJi8IH8QuNC9mQt/QGHJ2vMEZKhUZ9gihTtC2tE+S/ODile8IxVO4=
X-Gm-Gg: AZFdTZcQlyF8MZymxPmYempAw4As9K3UR09zn/Weg9mNuATQ/9d1G1m5OQAl9uLeqOU
	JdcasDfua0RsKYmPmeyRiJWWd+cCFrZtFGYHYyUr674Ws8dqLhNgSlUTtw5OtWod+jBIy5CkDGY
	Qu3FSEpIHnLedrxROF9HK994gNdmim2d07XcjD3N+sDVhnUkv7B4k010cdJXaJvA3i9iDGKecmo
	wVtA4/Isa826kVAP2DSU1mM8YjjVphTu8muxbUlg4SQ9MLBm/YEBsCUvkHfaQTnrD11FkR17UGB
	3Dcu0c0vIORExZlp3TtWuWoynCDT8oSwI9JV9DMwE+mg7bM45mq0PO/hymsfMYFjctweEJ0WExZ
	0E7PWwXCqae2mj6grlbz9MhXhmyW5cYrEbG2mIvku/FUEWgTEZQddNkDNVeDReG4lPoqzx2g3kO
	f3NdxhDzcgLgHKtVTxqg/g1kYVdBovzjfWxXGZgnoOij6JukbKyeC5P7Dr0+Wej0E8j7mI8+7cP
	dWjj/ty3Dneo/CE4r+y67cI7YItxtXcb7rPbAcFvKPIv00EI41rEhZfyhBCNWRd0Tw25jhSffpO
	N8khKL2Cl32bAIHGLRFirMwUa8b4x2/+KDfgdXija/FCSd2DfHg=
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4d1e909a659mr1606345f8f.18.1796371860846;
        Fri, 04 Dec 2026 00:11:00 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v4 0/9] drm/meson: add a second RGB plane on G12A
Date: Fri, 04 Dec 2026 09:08:01 +0100
Message-Id: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOl0EmsC/4XOwW7CMAwG4FdBOc8scVpadtp7TDs4iaGZ1gQlX
 QVCffclsAkJJu3m37I//WeROXnO4mV1Folnn30MJTRPK2EHCnsG70oWKHGjFDYwco4B9goJYnY
 I2BjVk7ZK2l6Ur0PinT9exLf3a85f5oPtVJl6YSgzmETBDnXl0gijz/b5d4DAx6keDj5PMZ0u3
 WZVwZ8aWj7UmBVIINr2qKW0KPnV0OnTm8RrG0dRm8x4I1DqRwIL0VNDbec0Mso/CP0PoQuBdtd
 tOtya1rV3xLIs31GOK6ZyAQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3024;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=wM2TZD7Q5KNAVapJxSnTjKaTCi0r+askQaA3vrgnlyY=;
 b=qsZm0ipcHqqB1fRMhw4GWqvabEDz7Ynw4nQSrrObdKHAI2jne+x9vDREmdbmcjn30kJgesxhm
 e1ehfV3ivWcA/UOEJPIE6PO2lHdtl+zxEUEDPm1XPD7IlMLbh04TNb7
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
plane at (1000,600) was checked against a border drawn by the primary
plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on drm-misc-next at a5646fb87c1c.
Built for arm64 with Clang and W=1.

---
Changes in v4:
- Reject unaligned OSD1 framebuffer offsets.
- Publish page-flip events with the pending updates and clear pending
  OSD1 updates when the plane is disabled.
- Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com

Changes in v3:
- Rebase onto drm-misc-next.
- Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com

Changes in v2:
- Address Neil's comments and add his Reviewed-by tags.
- Keep the AFBC preparation in the OSD2 patch.
- Lock the legacy CRTC disable path against the IRQ.
- Split out the OSD1 pending-update fix, which also applies to older SoCs.
- Bypass the OSD2 RGB-to-YUV matrix on DSI.
- Flush OSD2 only when its plane is part of the atomic commit.
- Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
- Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com

---
Guillaume La Roque (9):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending OSD updates with the flip event
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 172 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 408 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 495 insertions(+), 252 deletions(-)
---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

