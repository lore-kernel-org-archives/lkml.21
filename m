Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561094;
	b=u2bi5EdEtTmCArtY0JCm8tQ/NH5FWjM5Q26IrwbEO0zQo1swGaf1JZnh1++MbgGxKEij
	 baUPHViU2OzTDjAbgcSSQ1uYsiQaWGvehck8Ogm1XfQXcw84oSeYnlbSmUx50C1ZUmqSz
	 0kh0rUs4j2aKiD2XLP8dTIkBpRbjCTPTBkNTsAH40z+NxxtL28EsESJA4zLoUNnpCXw8j
	 YsbmoX8y4XZBoa+27Oz8DP9aAyBHLl/9STJHFwCQBEjISGLJu+SGzBdl22o8k24ajAQle
	 QkMebMViS5v6s6rZuv/ORJcUWgnrnWAbKnyAF9v4AVXQ+YQHPuO9NfFISnzX2Dugt/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
	b=GjCBH2T4cpn8LEMAVNuoHejFPMmY/7Iiy6jilgcF/4yLpYoc0WsJtmPjgZTdD8Jb8oHE
	 xuXSJ5Jtul7qZsA9v1W7DNE8t5dz0QSsbYUrAs1PK38lic/nRuBjmrXSE69bTM8pJAbgt
	 eO+ZGvDux32pe1leiGgDaEKSBQcazNSfQwdXvJe1iljYD8vdHZweRELDnxu+TE0NChUNG
	 ZboceLGXa6egyLv/eB2ebCdLSv9jm+1spxRxsHQx4nLTFf+XLmOPqAnTUONO+hBlgFWxY
	 GW7SxrW0qsBG4nwJfM+41RnlZvkfctocajbB0v38cBxZUYf/PDFjTRNEnb3ulAk4cpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=mrnXKmmv;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A39D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A39D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=mrnXKmmv
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so52566945e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798561093; x=1799165893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
        b=mrnXKmmvtBSE19e2Acn8mbuAh1YmW/UF93Gk+mgE3NL189WTVnk9KbimKkSyFZUlf3
         aKbhlwLEafmllfYgmeeTLtF6VSbMbKa9RtwkprJGNW4OUFnSzZldr4ZXzSohwfjtUVVv
         IXj2J73njZ1KgNo2u17qpXXNyHotTeRfCbutY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561093; x=1799165893;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2AatYbfbfVAj1gz38NI+peb181Coh230+GBgZ0jNP8=;
        b=cB7iVJ7wNR+tj3PuJ43urRgOCPM2OMiU+QCOs8hCO49iGheNvfSnkxfYvb31+Qe875
         n0SQeyOBfkxAjqTvD2DzglQC5ljlmMTVVYbddc88J9yIlomkBkrobGKHECiP8FSWPL1N
         Vj4eByuBnwNoCxIQG8+ato/iGvoyb8lrNT/5Y3YhXxGutHVPuW6LfptFoF2ut0AAfduJ
         tWfnrkXEIUzVAYTnvO+IMQIdSRlFsvh/2Dk+DTcHL0xFt8K4sx3EANg8fh/9a+GFzcXi
         es43RO+P8ZdJiKXpWIyI6OFMrgfpCcJAlKQiGrcjls842pjQ3zmYeFghhXRbZRSbwU2R
         wXoA==
X-Forwarded-Encrypted: i=1; AL+hErGm4k9tU48pt4wfGiUtv+UE5Uj6XvaPlJPr86iDaBEE22b3JVPEVdMsTFlcjyasigCBk1JMzAcufOhl9rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVvMaFLE3o7ay7NC8PeqN176n5rnPmjJTnMonttMG1aMhbm0dm
	HHZXehpvQxSM2icPe1btph5vfrth8fCpfDmewt+1JW8fIJtRh6TFN4pOwyMkC4xfwuxLWkHu28t
	axHu2vGs=
X-Gm-Gg: AZFdTZcD6XvbZ+P4lq+Mo1MSmkDq8vvCJpwo4qsBu/Zz/XqM3KtZYNA/kGINQ6BDKLp
	gg1AbFOZms+plgjNxNpjF5An6r+c+eafRIyzYGBD+s5gdnACr3v2pK6q/wDaO4v66g3ODA118MR
	HBsx+572iijYzyKTaVEIfieF/IJB1nwSJH2e/DJcSDQh8fi1xNkMZeb5I9mFTbRy9mkcONJNmcZ
	4rfXAiweDkU1vdUC1gD58vI6oaKW95PnZ5ejsrkbeGnqP2STyz7pzT0WEExE6DG+hC6hx2JeVQL
	h/u4FXtYGMtiS4QpmuDwrLMeumqV/fUptrwCycYWiM7su+gbhZ9V+WZ/D5Ybor9PfhJ4AZBWgZ0
	tcA4SFBqWigIPQW5cpyFMC9Wi2+UfEWBrlVIX+a+Cl3ZtmL6S66gtI/1dafZHxrix25O/J9yWpo
	FzSpTSBhDUzD6pEEnou0Vx9yPcGCLoSkh7ll/pCXzKGs5vC54yaPkLAyn/WpTQdbay7wfAMBtT+
	pM/rMx5dedflYsfkAVmtZQkgdiKwjZzQ2j/90jRH0yGzjS97rIi917wcZSEapn1+nR0Ldg8RVMA
	d5l7KsVASl6qrY8GgGc7kb3qzBuX/20VnTDEfeu6i2ekQOpwnpRpAngEClRfpou6sqNUI/lBC7j
	thqNAa2So6p7bREC7S3Mk97pULUczRhXGi0Gj50YJc39Krp+SVTD6qczgjd+k0wjo7cqCV9oglC
	HK6Ft7pTScj3LIhL1w1bBJtMT/ae03tMF2rBLTPafDNjARnw==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr389606395e9.20.1798561092900;
        Tue, 29 Dec 2026 08:18:12 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:18:12 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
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
Subject: [RFC PATCH v4 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Tue, 29 Dec 2026 17:17:56 +0100
Message-ID: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

The series is based on drm-misc-next and on [1] without its last two
patches, which are not meant to be merged. It needs [2] to keep the
power domains of the display on, and a bootloader that sets up the
pipeline as Linux does [3].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org
[2] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261207165536.1403238-1-dario.binacchi@amarulasolutions.com

Changes in v4:
- Update the note on the bridges used with this driver
- Use drm_atomic_helper_sro_find_refresh_rate(), renamed in v11 of the
  state readout series
- Rebase on v12 of the state readout series
- Drop the dependency on the panel reset polarity fix, merged in
  drm-misc-next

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

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 ++++++-
 drivers/gpu/drm/drm_panel.c                   |  23 ++
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 368 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  23 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 556 insertions(+), 29 deletions(-)

---
base-commit: 2f90014d388a396877f6292c70ddc7d7c3b1e4be
branch: bsh-sro-rfc

-- 
2.43.0

