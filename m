Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999740;
	b=tyn/DxIvYEmZa1GkVxoU8Bms7rEHv28okzK+bgWM5FJA8qzQpBgsWAJCG5lwsGPYU5dS
	 in4Nik2Vn4sBuC1KGDqdShcutYufIm2sanK2OEcGyDH2bupIEGtCfOHRNfpvupa08ic2I
	 CgBIvzJC6/3tc1V/Qb16noNljVGGiFHRLZuIS0c4G4lwq19H9Yb1ohKkCKoAsksQ2y1EI
	 Y6c75XbJ/zJK7XRejpAZP3YCPhbD3fh0L0dRYopsDA3TUe3hzzJgp5XzpD4gGWqtM0oEH
	 f8gE7xTEiOSNOCwJ2Dqmy1ocHRZ3WKodx7QFmQvxf58TCENEvONkcIozf3w4zoy8OIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
	b=ZBIDl2sr5ZEC13SczDHktqydXzFr9v3FTNJvPDIsSGISHhIClduGrWMg37WzQ1aontpJ
	 Jf6HUqCzyJVHMT07LKEIeGuUO6snITuvRE0Ls2exkApMO01RxKTztlP4WughsQ80A+bEf
	 PZkBfWjdJ7gu8btoVvL5U4M71f0taMaIjhyHtHOwAMldw296deznGTfoFwIPfDjxYS4ki
	 5pv1DSnINa2sGTJdwDS3IRZyOl4l5dZ2V/Naq5r8rrEJA1DzMXTq1LnB/9XuwpAgBBJiW
	 e61xb5HGyJ1Fx8A6BJaxMm3GZkFxoATQG7ZngWnPiFVIsnzd8ioKgC4ioKGvL9OmO0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rK0WxhIY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E216606A690
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E216606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rK0WxhIY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so704505f8f.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796999738; x=1797604538; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
        b=rK0WxhIY0Owifvuzv3DOlHZsBEcE2O2iM/6NGyzimP8nJfzm5u1kbmJG3D4XFO37zK
         DVXoYULK0wF+sfpMwxGHjI9qOVy9h/zRSmJh6BuDUYMSXHZyio0WidNtpf0wCk3sZHdl
         8uT077/lH9BU+zKtiB1ZQVmCQTxiTGlL48wDk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999738; x=1797604538;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jNUQOj/gNQ9ZcaFMvWgDIYtAvh1gFamRN0aj3XImEJU=;
        b=V+q8JHt9n7XFsOD2GP1MlEQMSIeyQ3IxBWjyyTnwIxzyCXWmrVa4QKa7dHQyrB+Aoy
         wJ1yQKc9sHYact3hT4wkrDchQfIjD5LR2Qi84tiKEBhOXL0u/iDpXGxUKFo+YpIKaEFk
         iMaZt5nNhY2At1eHxuiCKRTQ6lqaib9bH0iqG4LhYvlCaft4yrmgVWvAmCj1qwKQ+pBL
         7tNXry7rUeQ7GGTE+oEnNo1DGo0kYbL00OqvHVcrqCPsDp3Kr8Nf/y9/WBM35f2s2UnU
         HCJrBltzOv6IzjVQA6OhzOPnENvzexgQCXqTr3YZFEk/F173hSwLjM3jztzzCEzp7cj9
         kd+Q==
X-Forwarded-Encrypted: i=1; AL+hErG1+5K4UgLuGCPAJ+FYac9xhtpFkyK04GfB2TeTWCWqgTDK1It7iQQ4IgB+ebGBTuoes+m+1noppXaKgbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBhMcfVUTV68Ep33+ipG2R5N+F9irnhsILP16i9xPytQYMFpP8
	TPB7lOfAwEHiVDhCcgia013OpXxscCyT+T1+6ac+sNF/LtEr1bozr4tdoET6DlQid5o=
X-Gm-Gg: AZFdTZeBwiEm72RAPqnaeqYT+PjOGBNP+qqzH+2zO4gW8uXLLMlhiZ/SQOZXaocdlwg
	MxB3dmSeLTWctZvq0Px6FV8qDFnzB4PEhhrkeTYLNMxmzEti4Su2DKZrYlT2UX2gv7TRrXeibp0
	94MvUc0werDAvCoDYAqWJ7HGv4Y5Y0JRX0f6J+u3QeBffwVvMUDCBivMrgZw2Sy30qm70ZSRbeC
	UOTHxUBqxGiGUCBjb5plpqPzet2NByFl3lkUfXZZfLuo3vT9o+AgJWcTNs2FIrly6Rgl0RAVcAg
	EhQpSp42udm9mGyGxFGDOGfZDEKh2IgwA19Oa/11TPVkgYyBoME7DmlnYtLu2kXxQhsEKBIQuI4
	m4ObN73HqKkvxurh6J5/jWZGONOeueWsYQA9hDyQXlU6hlVrdlDop0hCf3a5mHc/WF7gOp+F8dH
	82YcgMUadvuD+4rTrV1UsmugAhO1sF101MSI2J4PqmVWmNmxvG4zrdR4glikKDz83rig2ma+84l
	RA8LnnGfT8YG5NLjnuwyh2ihQ5FPUYvIUil1RnAsYzKmxdwpkh36KH/bBhSWOgAUnnyX4yFPSl9
	W8LRfW/x00/jkFdyef8Ul17Lyt0dRhb2Ae9gF5NvpZBen18fkGwrwsVmdKclmDRwLaO3D/FDLzZ
	urWJwNm2G5AhbXOsUXjMUh0GfO01Hm5n91cuQwUWa6lCpZDFeZv7G5GFl7HlNdJ+YsdGArNR43I
	hMkejGctjY0j4lXoPOIUORTb7GY5itaw==
X-Received: by 2002:a5d:5958:0:b0:4ad:5e91:8fcb with SMTP id ffacd0b85a97d-4e33dee8194mr3649539f8f.25.1796999737274;
        Fri, 11 Dec 2026 06:35:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:35:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	simon.holesch@bshg.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Inki Dae <inki.dae@samsung.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Marek Vasut <marex@denx.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Robert Foss <rfoss@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Fri, 11 Dec 2026 15:35:05 +0100
Message-ID: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series implements the hardware state readout [1] for the display
pipeline of the i.MX8MN (LCDIF, Samsung DSIM, Synaptics R63353 panel),
so that the splash screen shown by the bootloader stays on, without a
modeset, until a client draws.

The first patch adds the hook a panel needs to acquire its resources
when it is found enabled, without being reset and initialized again.
It is standalone and takes the place of the last patch of [1].

The series is based on [1] without its last patch, and on the fix of
the panel reset polarity [2]. It needs [3] to keep the power domains
of the display on, and a bootloader that sets up the pipeline as
Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261211135659.1610084-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Make the patch standalone. It no longer depends on "drm/panel:
  Prepare and enable panels read out as active"
- Reword the comment on the rate of the clock
- Drop the rounding of the mode clock
- Rename the hook to atomic_sro_enable_resources
- Rebase on the fix of the reset GPIO polarity
- Request the reset GPIO deasserted at probe instead of as is
- Drop the check of the reset line from the hook
- Rebase on drm-misc-next and on the fix of the panel reset polarity
- Make the panel hook patch standalone

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series
- Set the atomic_sro_install_state hook of the mode config helpers
- Use drm_atomic_helper_sro_find_refresh_from_clk() for the mode
  clock
- Use drm_atomic_helper_sro_create_gem_dma_object() for the
  framebuffer read out
- Use drm_atomic_helper_plane_compare_state()
- Update the atomic_sro_install_state hook to its new prototype
- Save the mode read out from the hardware, as no mode_set is run and
  the PLL is configured from it when the bridge is enabled again
- Rename the hook to sro_enable_resources
- Rebase on v10 of the state readout series
- Drop "drm/bridge: Add atomic_sro_install_state hook", part of the
  state readout series
- Drop "drm/mxsfb: Switch to drm_mode_config_create_initial_state()",
  merged in drm-misc-next

Dario Binacchi (6):
  drm/panel: Add atomic_sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 557 insertions(+), 29 deletions(-)

---
base-commit: 973326bb9e75dd0eabf6a860b3eb61c09d50f5e5
branch: bsh-sro-rfc

-- 
2.43.0

