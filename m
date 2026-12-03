Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327915;
	b=qfQYAMm13TEQWfjqI/g74mlQnV0O6J5Xj1VBFMc3wGkI5FYZq13fLo1tWi8qy3bFF8rl
	 5rqj+yKjsa7ekQf6zvAlxIUDqTZA6eF9LM0DztO5CeEjGQ5r3H4fsOI2GV4RP/wPCCHOm
	 10tAM3bCilBqQNcxpTwfxvyeR/YW4EzWyeqeiDGMGUKmqupTpfLBVgIRyh2qxPffxP+FP
	 wTZhtgST7/ZFaB8Wm+7BKd5hOQnHMbdCs2/agTWsd2p10Si6SJHB4qQD40oFiBDi0CWj3
	 w3sPvN8QW2XM/mX67hNHjji1aH9FczagYlNf39lAn5s6q1arTT/7pLF7NoVEwtQXwmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
	b=GHdkmCMg2IZFX0/7xn2cNDH93zRgitb5qYAj1mp1CJgmgJXFO/FSXZgYo/p+YO0YFsCc
	 tAhMta7DaSPHPztEZ4jkm01wm2iYVN8lcQYtrD/XudCKHSayTq2YxXkftGKp5F1DUGYEf
	 rVIHnyfRdeyN7La2nNjsdWNOkmdBBdXmhnZEAXR8VNdbK8VR80OywcnIyxqFw+foFg2mF
	 2MyIauAAOWc5/whdxr52UCwHVlO74ErtdmadtoeRRrg+juBax6QtLdrLmyW7PtyjQ2qNY
	 H8J3b6A0/MNonu0CjvXisF36e8Vq/iz4NIaO0SwyNhbJpMqoXxcZBHmei7Z4uMFiXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Yry2OvTd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F3A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F3A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Yry2OvTd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so1264315e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327912; x=1796932712; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
        b=Yry2OvTdGPmBJzGoMR+ZnB8z1gwZKQM7TE+YcXRuvxDZ3hxR/Gb+IwvxDc9pANSume
         U/o0c1xZGa3ChaGh5UIOf3bAs9aqdVfBw80EpdSM4V6vnIT2sKnJ+qAlmP3RkDEiw7y7
         jVETx464kCbR1Xm3dm+4sRU8qDw2SXx9wLkG1vnYxyXT2oMsvW6mF77YNOj1gvEJAMk7
         /ZsDk/fSpIFA1U7y51rvqmFmTCYwjwPUOem3fOaggdWQSrg0vhuiEfmSZ9A6nrk8Q+fg
         QaArbrNwdicRh6LA60+ahVhz6dsti0Ni5o97sdj783na69fw0Kq/D+306ex3V8UhL/tb
         SAnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327912; x=1796932712;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
        b=nFCspEMHoDbRdNdg9+Wdy9o4wEpyxnI82HiPGpEPgNDxvPMMuD8B9u7D6z/d+/x/DF
         1MPgunj17XiaqstIWDrrVSRlbzI8xNRWkav/ifFF1pNg0YvixvPj2D8yw+HNB3zhBiJ0
         gtwLvz3w1XLS6m50yPP6q4EMHW+xUWFGSt8ILfm73VtWwuRUeM16HzXseh+xiW6xuod/
         8+Qm3srbqEocMdugT1ZODille3h5JFYrpmUclfaIqtZQRvAYJxVVDlMww6F9UqyS5GFg
         3JF5PmO46Ar/76ZFLREVgJF++0XGKbC+Q6wMtJjRR7efTmAGtj+RVq8ZAeE2R/QYZrfs
         rKXQ==
X-Forwarded-Encrypted: i=1; AL+hErH80zEHAY0u7dl5xZLb7ekY48NCh1AN2ulnczUS8DKaNqkHBJA36r4MlHRn3GYqG3W4tuKs/94tTNRbScQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zkJSsngPQy7qSCtN6kRxUuC7Yo89cfOexe93+taVQ9oW9YrEc
	9fxD4yropkScRuIH1TombSDM8Kt/QFxYgw0XdrEV+SmqKH0GwzFt0Pc4nEYUSwyiQuw=
X-Gm-Gg: AZFdTZemD8bVgeMMZn1Jsmt/muekihk9XfiXlCJf+I8/0DzyXvOP4f9ULGdNwJQEWMT
	22DGoalMm+4iXlUA3280qIC2kACg/a18+u4fOKWgEVr+MNt7xzNAL+fSPov+JY6xpqLdbMFqDtZ
	v6OHEpkr0FCfSj8crWN736daeaCofxlQTnkrArWlx6W3mqgzGRBXJwtLyYyssQIE3icEG6V4pHD
	U7H81KDfaE9ccT8Ds4JToVtTT3jz0U7UrpOOBj4JzJSLY8GLMWQejRdIoTdI106vzWNkNDr9l9p
	/uIO+zqOA9oVe/scXuvxFgDsdCMMMX+83L6dXPcizLftyiwDqzOpvuP1+apB3U2nRePlNQaWO5t
	Ks7uGcf5f/7onCkatdDlZWkkBDfZeYa4JV+9G1hqaF21hzCfMH0hGbLQL6YhpHGORjPojq8Ti0h
	6u6IXEuyWhTVx8ehlXSZ/Fg/3U5mWJOpsshIacdw4s5rcUhtHFGepwTfdX99cjchZluJgD57AGE
	kYiyvV83RB6MojrggNJLr8n0iCpM/+1igNR19HQWUJvlCD3ey0MryGMipt1B65yPXx4xIffQ41w
	zQNtbJZRDnfVwjGtbvLuixQQOkz+YThrfF2UYCIzcQnG4V8XdZc=
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bb887c994cmr829703345e9.2.1796327912566;
        Thu, 03 Dec 2026 11:58:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:32 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v3 0/9] drm/meson: add a second RGB plane on G12A
Date: Thu, 03 Dec 2026 20:55:48 +0100
Message-Id: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAE3JEWsC/2WO0W7CMAxFfwXlGQ/H6Ua3p/3HtAcn9WgQTaa4q
 0Co/76GgSbBm69179E5G5USRc3b6myKTFFjTktw65UJPaedQOyWbAjpxVpqYBDNCXaWGLJ2BNR
 427ILFkNrltV3ka94vBA/Pv+y/vi9hLFiasOzCvjCKfT11ZUBhqhhczsgyXGsxT7qmMvp4jbZC
 rxqOHzQmCwgML+25BADobx7Ph2iL/IU8mCqyUT/CEL3iKAF0XLDz9vOkRDeIeZ5/gWl7/Q8LwE
 AAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=2744;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=uLZNhfk0AeAcLfj+jfqDFd4DpRz9n3+p+CGe9kgpOPA=;
 b=9chJ+aVnHVJ/7ToJUYpn7naBpK37LWFfBAeWHJCxX550+HZOIHr1wwwVyk9b7AzgFyh9fY1oF
 JG/UaELQJW9CAt2+jFfj4tCbIBJHS64tf47fy2zdMvQcO/wMkym7ocP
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
      drm/meson: clear pending primary updates while disabled
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 ++--
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 397 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 472 insertions(+), 235 deletions(-)
---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

