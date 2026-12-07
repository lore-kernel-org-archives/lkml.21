Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659907;
	b=q4DfbTDWdbiU0Zqm5EVmC5/aJ6Ijr6wCuWhvo4jUbZnd+aP0HEuWII11+NOrP9Ujr1Qs
	 TnCjek38qH8a8pFIXzIwjsL7suUv2tLoysXt8ktvcj57nVVomjJt9yIqqVZLFqQGJAMkm
	 oGbkljjiq6QJHiaFfvLKjSxEZYkvjBACoVKM+wwAmDz6nFdnVMr8/qs7xH6Drfhw/3oOG
	 hC3xnF7FiJpZNUmr7vGZlWwUn0gd4wxUP9Zsn4+SomuiNvfQ+g7TZYIwRvC1pWJwYIwea
	 4JnUcWd9l7nd75gWQkr5a9y3SS56TEtKi6Fc1enERPF+hN/B6N+I5W1Za030aCKC7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
	b=A375G31DearmhYMvMTjsMnqizvAPTaI3VPr/G5pBsQ9gxrfNLzORv+BBOzgoR7Ep5A4+
	 Uct1tp66/4Gm7XnujmkNJE4YjcsrqoInWxTgJTXjro38o173L9/g+nLmRoGvTNTy2K6Z/
	 y6+LM74BtQoyfme4WlawxGdKUF1t14ytb/FOTLsts6cjd38gYue6scj5b+UJ1JPzYi1Nk
	 EwHIEjI8QWLSPd5UAF5H8Ap/lv7azP+yFOE81FEd30wy/E38cKIFfNM3jthkZ3hVJVSnp
	 OU/pDt1xzWwqvwI5jDDhk/7pWUHdJlP0uhNSMIPT3bglxlDBjKwlsAygYzAOmm4QGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=czJbKZ0e;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA2D606CC6E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA2D606CC6E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=czJbKZ0e
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso40837565e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659905; x=1797264705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
        b=czJbKZ0efvYdldhpAVkBFhYsu0PtEOjMorfqHpczBAXhCxR448EM3+/iVuAITXo0jQ
         xn0YPS8s40FU1wPj0WPlo8HEcxk7WlZmZVNDPOvRoTqndzq4mjILXsJSsb5q5r4ZhhT8
         dqBou1gGk/1yy8RnSy9JTvKXs/FSdwtDIrHAClQ6NauIjU4YwEDCmWRg5i8diek48+3p
         KLDROWulRn0w5MnowNhR9AX5bzQy49u/0e7U/qFJ0gYsfSjpwFJMy8HeCYpiVyKuq2pb
         X76P/GX8gLcVOaCvYwE07TtMl9Q5PpvkGwpkIN86DfGmcrhHWX4AUTW7CQUCs5U378xR
         Rxew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659905; x=1797264705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
        b=vNdRzd3/iodHdPxx2zu4K0uL74l8UgCg5BSwfNLZ3NoiieulFR7T3/orq08Z9F7rft
         HPKi7OmtgnDNXAXlxjvqMMivsBJpojz2An4IFePwDFEWulWfZLbLVYF0zXuU2FkSchns
         uHC8HQEE5AshJaibWxhP4I+1smTqWsw6JujaTjI2YElfTUu2Yr3N7vyTian08ohwmoVA
         67aTtvn9MYC+OonIt77MS6CLBowZQ9kituvZcrxypDPz5zrImk9WFEhowYI9hKNNpHIl
         ib+N5VJbq8BcRqQKYI5IhDqS9c+VEoQT90fKJ0CnjX6EOJzBla+S8gQ5E5VQDBcCwTZO
         ezmg==
X-Forwarded-Encrypted: i=1; AL+hErEZcjIXiFl5MXRzMiP0vl7QJ4A65ZZcvReFnlv8l/ok/ih97w/25btAYznxrfMECCQ7mc+BiD/1VQx6wps=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6/y06Xf6Hy26RgSkOoM4JmuallelnASDTYND/NJQiUyanpobo
	4JlnHTwJgpgtLnZX4yW62isbgMyBI9XITFqh7X69VWlWsyHCWap+aKvPN0PqCLep3p0=
X-Gm-Gg: AZFdTZdFVUbKfsCW/uI3curb/cwHqeCF4kAt6MpW8fQHAGeaS0dV9P/Z5CZEHqsVFml
	BkRqlZlsyRMOaacax7LWdfwKC0RaA1pib6rzTsqLH3gcKmup/pNr+3i0up+E2BZM2axcIeFVLck
	TgAI+CSxK75yETSdOHv7MPvTcWkzHalqVHt5R9YMsmKV2Xa2P56MlH1LzDcg4wMkt8JTAQ/HLel
	1t4SanBRZLvaOvH6ucXVcnx8Q3ytnpU3Cyf2vVv6KVi0JiE846uKQcNJ3LdkzRvaF2aasDA0iHd
	YdLOrXlo2IK96cJy3W7zCWbjln+gtJ1GRpFU0yc5USdy8/DypeK9MbsB1qnvEKUnXFUrwAw3Rmz
	dt/u+Q4e4VfQHHrZUj2BulgWthp0JvTHxMTT++6o7frIHBbOVjPH5QZHpW7ROHWa84WA57Jt6FB
	LvfMwZIPHlw3A9kCE5yofu84BY18u+ArLAhQ4P1NUveG3e+lizTnIPnv51iZUSwKkFgBQTsuwYR
	igdGFqXrK68xfkbpxgKCR1cqOc78yvZYSApsJBvZTcZ3MXjNBhhGIgMdDnovyARBUiSL585/wEd
	Ypiu5u2paP8fx/YzZbZJc+59dQuisI5/nEhphYSMhStFWKrwe3M=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr214696205e9.26.1796659904733;
        Mon, 07 Dec 2026 08:11:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Date: Mon, 07 Dec 2026 17:10:44 +0100
Message-Id: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAIzaFmsC/4XQ3U4DIRAF4FdpuBaFAXa3XvkejRf8TLsYFxrYk
 jbNvrtQNRq3iXccMnw5w5VkTB4zed5cScLis4+hBvWwIXbU4YDUu5oJMOg4B0knzDHQAwdNY3Z
 AQRo+aGE5swOpr44J9/58E3evnzmfzBvauTFtwuiM1CQd7NiuXJro5LN9+j7QgOe5DY4+zzFdb
 t0Kb+BXDcFWNQqnjGq9HUAwZoHhi9GXd28SPto4kdakwA8BTKwJqMSgpVa9E4DA7hDiH0JUAuy
 +73rYGuXUHUL+Jtb/WWRbxAnVCcmccd0fYlmWD45c7aS1AQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4204;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=7/jd2EXE2ZhmYjhtNYxlWoZaXGCzRkgZ2zjJY6ybf/Y=;
 b=4+EqG/kqsPUakWO03/3+8QrcnKT6QcUTOUfLxAtJYdOSf81Ljtjnd1O4mO5yCDYQS2vuAOU/Y
 4kt5EB1rrfUC+ESYufvEXwUzIW8yCLzJwT4Ix2J/VQFeL6dIi+iLOo1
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

Based on drm-misc-next at b5a1ab58fb65.
Built for arm64 with Clang and W=1.

---
Changes in v5:
- Sashiko found an early canvas release on unbind (patch 9) and a clipping
  overflow at INT_MIN (patch 10) during local runs.
- Check OSD1 address alignment even when the plane is fully clipped.
- Check the AFBC offset and size at framebuffer creation. Use the
  superblock-aligned height for the G12A decoder.
- Send the flip event after the OSD and VD1 updates. Keep the old
  framebuffer until that flip completes.
- Stop ENCI on CVBS disable.
- Set up the OSD2 canvas before enabling the plane.
- Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com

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
Guillaume La Roque (11):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending plane updates with the flip event
      drm/meson: release canvas slots after stopping scanout
      drm/rect: avoid overflow when clipping distant rectangles
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
 drivers/gpu/drm/drm_rect.c                   |  19 +-
 drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
 drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
 drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
 drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
 drivers/gpu/drm/meson/meson_plane.h          |   2 +-
 drivers/gpu/drm/meson/meson_registers.h      |   5 +
 drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
 drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
 drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
 include/drm/drm_gem_framebuffer_helper.h     |   3 +
 16 files changed, 743 insertions(+), 335 deletions(-)
---
base-commit: 215a33db83473a5e9826301b7648084d1568092d
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

