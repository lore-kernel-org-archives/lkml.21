Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207948;
	b=HmwrOqAIytGh+Wh8nMgiEpMnx+2zrBs2Toi0Z4N07bzoQ03l+cbnGDOB1hTyf2J5la0R
	 9uSyksS0oAEgnnC2ZyXWSX3oz2VQ/3wUGy+gnpEbJ//ITCSluMUWji5XIvzBZHUrvnUv7
	 GqqqL06P6ahOGs088JnDFkomQNqpOCVvsfGlLu79gjZCAQdxo5sey46EI7lGWeBot5hq1
	 oKorgNXE8WvCAlt4TcbCj+mzIFqXixW57GRJAVvfqXO85Iyspn+2/CJtZ2QovlE/CafKq
	 w+H00sVPyz9YmWD8klKMQMsLiDVL4PaPbJjWfKoe+dtM935UWW4o/NRA58g+X+Ysaig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
	b=RDBEgpgWq+YJLWmy7o8Pv7JwhLT72Q9JIT9+m2aNzPo7kY1aXUnH74tQ7wQt/DHLwr9Y
	 61tEiaJXF0EBdpV2n8ciUqNFF7WG4CFEsDbD0Ab8rAOyS3bZmRiDi9pweLE0o46+vzzll
	 IDRgwdrSgddpnSJ1JUhGBcVGr7/e2rDKbQ83QeHpJJnriDwKK7NnCN+4SCxAXHltnoVqa
	 1ajYMT71j4mly65N2ssYVMIHz7YWHvAY6FyvTXE6KJA7qFJCFdjIhzyqdslWqjwXDUKW5
	 2TpbCRlRtto7daRcd4cV2Yw9EKlBAlJDaMZaiLptmQlYl1Nw5rCKtoysZvJGObwENYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cyZkwxvj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96115606A680
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96115606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=cyZkwxvj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso11287509f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207946; x=1796812746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
        b=cyZkwxvjrIe+F3/UkafBRC+SH3a8S4jbG3eKsEMbuLuy+Co3g156cCI66XpzBeDjGs
         LHCyJjsm4JGj+TZtCCuzUYpRkgHtjLeJtARBGnzx6m20zO+gWNUt1MRwSfrozWhs59Rb
         BVk/PE5eSd3GTQbut9rMNZ6BmDyxSpaK0NZM8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207946; x=1796812746;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rKph0XKl+t9ze7ghSBfw7wG9WizEyddx/TTc9h5GTLo=;
        b=2uwLIGwPMIvQCPb0q+0A/SKu7VLyJ553hHUeWIYryRd1VZbXSHncvJiQy5m4uOoa/z
         ucdttFuCl5zh+7AjbpfP4Cl9egu6meRCTt6yWleMN9cenBHYAPzzPuoEV1PpwJoLL55M
         t9Sq27SRVRNb0FzUURFDKOz7g01LsehR9P+yOKW2K/HG2Hfcy7B+rcG9Zm1Qz4s1ttCM
         80GOtTAk2xqBPbSEzb3xSPUo96E3j2hZ+V+CjHsvc2ZIx23m6UVDBBzuR2rSOzLy7ymI
         5yD/iey02BltcGZICHOxMUdexEo6O0gEasrIVegpiqdvSAd9LHnD9bwxfL+diu+c8TC8
         THWg==
X-Forwarded-Encrypted: i=1; AL+hErFyq/oUvI9yDWYGJcw/Ws8woynJrR1amZC4fcksHkWzUHMWf269rTmiun9kocQu3M7l8NuHC6GiJZZPkyw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+26FtGBmmQDDF4zLN5d50VQoP0SjUo5nC0AfcUmiO8R49CDhZT
	TmqAbRLhxSw7T3xbT8u0FvYGqQjmYMdO28JDOScmepHkHvfehw8yePm7cNsz0cxZf+s=
X-Gm-Gg: AZFdTZcqMTMr9aKFeOmi9M8ZboRhUhOHQp9CqxNdr42AW1WdSdIFcdmhfZw8Bx+gAJb
	K7HxwPzaxyTuWWdRcCA1aRy1HkO9XaU7Z8n8jq4qEzSEbrzIBLCITW5Sg17lmIfQgloTsTIH76C
	Bxb53zvpuAcTpPnnrfs47bpXwm6xXUgtcphWqH6m8l6bm4eCmwOGNAgfEI3Aub0r/nL9mJ+qc+J
	F5lRs/kcsGBeAbegGW+shshLtXeJGsagOhgNtqjRWn/LIoShJgK0R2GfWEFC7EbfjptNn96EeDr
	nWbem5hGaC0fC8zliU++y47ozxfLKOFk5kflc8umH3HXV0klUXvbbX6P3XfTNB1wk+SDbUrEY4A
	Hnmu670U3P2BUItupnZM73T6v4f+RlUofO4Uh1rcK/44P2KMLqcZzCyg0LkyDa9WT+E3cD4icOO
	u8c5NvDycyN0LSrxe/jAq/rQSVrxGus+oAs9FFDsrj67MpJf194mA5J/th8IxK6JD98ZuVVflJF
	L67d8CiWxNqEXqhlkHzyNJWRocL+sipI73HT9O8NK5m2KdNAaIGlJ+eEz9vk36NfOyfaC0rf9Zz
	UsK/EdnkAgVrE7Y51lE37gDNHbtgmwvFfn617gHqy9sb8tQu/HJo64fk/MJYjtCiZyyIDxu5c0x
	hHAwdTQ/dLvlQ3ka7Dgnj
X-Received: by 2002:a05:6000:4b19:b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4abb3678d71mr72459466f8f.33.1796207945973;
        Wed, 02 Dec 2026 02:39:05 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:05 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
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
Subject: [RFC PATCH v2 0/6] drm: State readout for the i.MX8MN display pipeline
Date: Wed,  2 Dec 2026 11:38:48 +0100
Message-ID: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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
It is a proposal for the panel takeover left open by the last patch
of [1].

The series is based on [1] and on the panel fixes [2]. It needs [3]
to keep the power domains of the display on, and a bootloader that
sets up the pipeline as Linux does [4].

Tested on i.MX8MN (BSH SMM S2 PRO).

[1] https://lore.kernel.org/r/20261127-drm-state-readout-v10-0-0259582d45a8@kernel.org
[2] https://lore.kernel.org/r/20261202100443.565075-1-dario.binacchi@amarulasolutions.com
[3] https://lore.kernel.org/r/20261122205136.138173-1-dario.binacchi@amarulasolutions.com
[4] https://lore.kernel.org/r/20261202102716.572884-1-dario.binacchi@amarulasolutions.com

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
  drm/panel: Add sro_enable_resources hook
  drm/mxsfb: Use the bridge connector
  drm/mxsfb: Stop the controller in hw_reset
  drm/mxsfb: Implement hw state readout
  drm/bridge: samsung-dsim: Implement hw state readout
  drm/panel: synaptics-r63353: Support hw state readout

 drivers/gpu/drm/bridge/samsung-dsim.c         | 130 +++++-
 drivers/gpu/drm/drm_panel.c                   |   8 +
 drivers/gpu/drm/mxsfb/Kconfig                 |   2 +
 drivers/gpu/drm/mxsfb/mxsfb_drv.c             |  26 +-
 drivers/gpu/drm/mxsfb/mxsfb_kms.c             | 369 +++++++++++++++++-
 drivers/gpu/drm/mxsfb/mxsfb_regs.h            |   3 +
 .../gpu/drm/panel/panel-synaptics-r63353.c    |  33 +-
 include/drm/drm_panel.h                       |  10 +
 8 files changed, 552 insertions(+), 29 deletions(-)

---
base-commit: d323a163981f3e3b1b8c40bd2aa0c416d0d9c7d8
branch: drm-sro-rfc-v2-send

-- 
2.43.0

