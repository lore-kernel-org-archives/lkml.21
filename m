Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436219;
	b=c/snqLUEo12hbtjbC4+dSSwCuaIxXUV2/cSRxXUM7M3+PMOMlT1UO6jJkDI/aCcJzUuc
	 Jm1TmMnySE6/shF4YxW2WEDBRu0EpciA51HftWZ8Z6ii81kO9IpLuZySdG0P3IVffSoZB
	 GxOTEyJTY0qh33AiZOtxZw614kSLMa7cGKUhvN7BkTJGhLTYEHdWkw1jGWhLJv+3PwXo7
	 ySYc4OdojIwpHxjG9Xkv5LxNlSc4DoeJdGVqrB5a+au/eXqJ0SfUdUmPcA2lucbvX7F8D
	 rSJJhhaNXQraHgHtV0sGSFMc6Ycc3jk8faQuZrqu8WbJcuegAk55tMPLqfHKsTXKy3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UiglAVVlMLdCcxaiO+pmmizbUOTVL2ydM2fe9O1bee4=;
	b=k5qN4kM+xKVBy9WdyqyKk1+5CJYyHQGL435yYTzn9lOgUNhkYmZX7X8im0h0eBS56bfp
	 GMsP+ITE5aby0TkOP+2c/3/+hRiK++mO8dIKTDzwIess+YhpJHFCIyrWUmaTZxsSTQ/Xj
	 XJZNtwxXdSwN0cPNdBdXUjat0ItAPbGTjfCeSo6mGwDnEHD06iUCou7MriiPaJzchv+vF
	 J8/lxOdYB9htN/DYbOcdeM5mdbREgEdRgcNqgDZCv4RdEeqpOY4LVuAcF2L52XmzKkYtb
	 VDC+cte4nbWYUThHZfGyWaXnNdFjT4KIuP0dVfDO3MvXXjf5fWLKU0Ta87R0WWMemRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXpUzKw0;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CD8606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CD8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mXpUzKw0
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1540829e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436216; x=1798041016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UiglAVVlMLdCcxaiO+pmmizbUOTVL2ydM2fe9O1bee4=;
        b=mXpUzKw0Ko7Niv9umMyCE6guWDn5jL2QN5rjvRzk0p1CTsN/mLKfN44PRQWprywg2f
         3H0vB/jo+Y8NEjBxeu+NiWeIfBq+plQ2hxaqtIejHP8N5KorIeDsnJDQTSknmWfMFpmg
         OX+Ve8scjnhdeDZ51Xvboq4TDgIIe9nB1hkyjWeh/YUseXb+clp1sAJs73/K7qZtVxfh
         SSxsnCwMXAb9OOckDug2WDyaMnLVM17X5uSb59ZXKww44ZWTK/2SMuFWhuHmOkSPu1nM
         kvh2/+kG9LjptpGqtARQ8WqDy7k/AWu6D9oYqJzXI8c4gSgPjPySg9SZ6Gbifupw9MB7
         l0Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436216; x=1798041016;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiglAVVlMLdCcxaiO+pmmizbUOTVL2ydM2fe9O1bee4=;
        b=Ce9SftoSeaAQDpa21RwmmlaAll95KnZI8zoAW3SQKaVhI0LQinl2rAmVwkit2ctVPt
         v103JGOF8Pr92pC8RaN8HiMcj3i9ofaU2qezCK2d3FsBzPj9EdpXDt02gR3kF8pceZKI
         mSeWeOGk/+4/OppHkbR2uT18meWBE7aamv3eZcjG1EUY2cJTlL7Ar4kTdSVMsRtXoFk5
         hrhl+I45QguyTUPeLWZlT4TUCu1x0HYMLmVIdX/mEqiSJZQwWwqEYHirQd3S4JRVXBLm
         2e4OERY+i2sEKnwGigWS+X+kXyHqG7KNgTPXWw8Pf6L9X6uigAcrpuSiVIbENzSAzyDL
         36Pg==
X-Forwarded-Encrypted: i=1; AL+hErGg4S67M8RGxq+CrZHlxAFFAWU8UVoVrmR9Ebl97VjusdTrs1ZpnNk5Nezk1d09iOTutuq3/JHmU1CGr9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaVj1k3iFufO2VLQjmAqWfbcOgwWrgrBtPvF3GKrCYZK3DSkuh
	o7uZKif56hcxk33Scu3kNvHF9rEtEIsmHch7UFy2hKZK9oi3b78R2srY
X-Gm-Gg: AZFdTZcjgmiviDa0OKPpa0AFzPCjuHM7jfMycEBwOb5v+0ZQGWLKHHK+tBOh/hjFw5R
	lWe8Am7N4suO63VSTox5iNirPLUB6dTMm51ubCu+AK/QOjYfd6O4VxygmNSMOr978sDUdd+wrmE
	IQC/3Wngw207MkDIp5NMvrMVz2udaWLSnUJ0HQ1duZ6d1yqC2Cr1lU6qv2BdHYWJiSfPO7PISxv
	VIJp1N23ySdaFJcspDgk+QjYYp6QjjnoFQSJ6jMQIwy/1yF5aqaRdY/CKo2UNYua+ITZdMIYqpr
	GIZyrO0O8EwMoHqME2+h7BLI1CE6UYPiwt4wQeXic3wm8XYoYpMrJE+NzfQKL9ly7zTk/hVPmZD
	2a78hzXZtZALAFjvsLO6PIZ7En1foA6DBDSeTreVZASQchTDnNMnFauEcFnB9pD260gmJtFR0K8
	pmfLtR0yA1XabaCGOmFtG5dhU9Ce226LEddb6G7w2AXnKWQaE6HB+y3RMFahGUj2ojwnP5CZWhz
	xo++iiu5kuuD0kUwipBcZc74lscs8609+rxQmCAFOldxJogOmE8akHrZOEesk3BQyhni+4RGaO0
	kQLkyq03mnXfRSbAQZImwY6MlsvmZpuAnZRkl8o/4mUdVP98gcwdfBrd2zPig4EXY7pdGtw4Wru
	YRfvu/9lrfv9/jzlKzHK1czDJWR0chq4=
X-Received: by 2002:a05:6512:1148:b0:5c1:b29a:1ba3 with SMTP id 2adb3069b0e04-5c54dd1ead9mr927689e87.29.1797436216081;
        Wed, 16 Dec 2026 07:50:16 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:50:14 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 00/13] drm/tegra: Add support for Tegra20/Tegra30 8-bit CPU interface
Date: Wed, 16 Dec 2026 17:49:43 +0200
Message-ID: <20261216154956.405944-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The display controller in Tegra20/30 SoCs features an 8-bit SPI interface
that closely resembles the MIPI DBI Type B protocol and is referred to as
'8-bit CPU'.

Add MIPI DBI bus support along with 2 DBI Type B panels used in
LG Optimus 2X which work with the 8-bit CPU interface.

Convert rgb, dsi, hdmi and sor to use atomic versions of
drm_encoder_helper_funcs needed for bridge state requesting.
Refactor and expand DC header. Add DC parametrization options
needed for fine tuning by bridges. Make panel parsing by
tegra_output_probe() optional and document optional DSI port. 
Add 8-bit CPU interface in form of a bridge linking to RGB port.

---
Changes in v2:
- convert enums in the dc header into definitions list
- add check in RGB if bridge_state is not NULL, if yes, use default flags
- inverted FLAG_PIXDATA_SAMPLE flag setup logic since default value is set to
  be on NEGEDGE while v1 set default to be on POSEDGE
- 8bit-cpu schema renamed to dbi, removed compaible and set as DC child
- expanded list of required properties
- 8bit-cpu bridge remodelled into dbi interface as DC child
- improve gpio handling
- rework attach to get drvdata from parent
- add panel supplies description
- split panel driver into per-panel drivers
- get DBI interface from the patent directly

I have deliberately left GPIO parsing from device tree since it seems to
be the most convenient and mainstream method of working with GPIOs.

Changes in v3:
- rgb: fix default bus_flags to match original behavior
- dbi-schema: remove compatible from required props
  remove dc@54200000 wrapper from example
  restrict dbi nodes for tegra20/tegra30 only
- dbi: remove unused idx from tegra_dbi_priv
  wrap dbi registration in dc with devm_add_action_or_reset()
  separate dbi into separate object
  export tegra_dc_commit() and trace_dc_readl()/dc_readl()

Changes in v4:
- reorder patches to avoid errors on checking dbi schema
- dbi schema renamed to nvidia,tegra20-dbi for consistency
- fix DC_DISP_V_PULSE0_POSITION_* > DC_DISP_V_PULSE1_POSITION_*
- add MODULE_ALIAS
- swap width and height in panels
- dropped use of init-sequence and gpios
- dbi driver reworked to use only DC to operate pins

Changes in v5:
- added commit modelling DBI bus (suggested by Mikko Perttunen)
- hitachi and lg panels converted to mipi_dbi_driver
- dc header refactored and completed
- added commit documenting DSI controller port
- added commit which converts drm_encoder_helper_funcs to use atomic
  enable/disable
- added commit which makes panel parsing in tegra_output_probe() optional
- dbi command/data converted to enum
- dc com pins are now backed up into drivers private structure
- magic numbers replaced with pin defines
- dropped tegra_dc_readl() from tegra_dbi_pin_set
- tegra_dbi_pin_set() accepts boolean third argument
- tegra_dbi_write() second argument converted to use tegra_dbi_dc_signal enum
- used field_get() to extract pin value
- extended comment regarding init sequence
- nvidia,index > generic reg property
- adjusted tegra_dbi_atomic_enable() to properly handle shadowed registers
- switched to use of_drm_get_bridge_by_endpoint() since panels are auto-wrapped
  into bridge now
- added support for mipi_dbi_host_ops
- added resource managed helper to register DBI device and provided to DC via
  header
- dbi.o built with all other tegra drm files

Changes in v6:
- improved descriptions of new framework
- mipi dbi bus commit authorship was changed with Mikko's permission
- panel commits swapped with mipi dbi panel conversion commits
- fixed tegra_output_probe() for hdmi
- added CONFIG_DRM_MIPI_DBI select into CONFIG_DRM_TEGRA
- devm_drm_bridge_add() moved into bridge probe to avoid possible issues with
  deferred panel probing
- setting LDC pin to V Pulse 1 moved before GPIO pin reconfiguration
- DC_CMD_STATE_ACCESS is set to read and write in tegra_dbi_atomic_disable()
- platform_driver_register() does not error out if driver is registered

Changes in v7:
- reduce changes in the panels when converting to mipi dbi
- dropped of_node_get() in devm_mipi_dbi_device_register
- remove enable()/disable() operations and add prep prev bridge flag
- drop add DC header changes, add only strictly needed by the dbi
- dropped tegra_dbi_iface and reg_entry enums
- dropped reg from struct tegra_dbi_priv, com_pin_backup converted to u32
- interface dropped from struct tegra_dbi_interface and init call added
- BIT macro converted to PIN_UNMASK in the tegra_dbi_pin_set()
- init functions and tegra_dbi_interface structure moved before probe
- tegra_dbi_atomic_enable() split into pre_enable() and enable() phases
  to squeeze interface into existing framework
- DC_CMD_STATE_ACCESS and setting active true moved into init functions
- reg reading moved before bridge allocation
- reg renamed to nvidia,interface

Changes in v8:
- return of_node_get() in devm_mipi_dbi_device_register
- add mipi_dbi_write_buffer_multi() and mipi_dbi_write_seq_multi()
- remove return doc from void function
- replace disable() removal in panel with mipi_dbi_write_seq_multi() conversion
- removed of_node_get() in tegra_dc_dbi_probe() for dbi node
- switch to drm_bridge_clear_and_put() in tegra_dbi_host_detach()
- add check if DC is idle before reconfiguring pins
- restored original tegra_dbi_atomic_disable() operation from v5

Changes in v9:
- store dbi node pointed in the driver's private structure
- add tegra_dbi_stop_dc() helper
- clarify "Set LDC pin to V Pulse 1" comment
- add check for next_bridge != NULL in enable and disable 
- add probe, remove and shutdown directly into mipi_dbi_device_pm_ops
- removed match and uevent wrappers
- fixed function documentation
- switched to imroved PIN macros (suggested by Mikko Perttunen)
- switched encoder->crtc into conn_state->crtc
- switched struct tegra_dbi_pin to plain u32
- added unified tegra_dbi_init_interface()
- added and documented nvidia,contiguous-rgb-pins property

Changes in v10:
- added driver check into mipi_dbi_bus_shutdown()
- switched to PIN_VALUE_BIT and PIN_UNMASK_BIT macros
- fixed drm helpers in encoder_disable calls of dsi, hdmi and sor
- DISP_ALIGNMENT configuration moved into DBI bridge
- added bus flag checks into rgb atomic_check()
- in dbi base_color_size and disp_data_alignment are determined in
  the attach callback based on bus_width
- dropped nvidia,contiguous-rgb-pins property

Changes in v11:
- tegra_dsi_get_state() dropped, tegra_dsi_state is passed directly to
  tegra_dsi_configure() with co-responding adjustments
- fixed mixing of clock and data polarity
- tegra_dc_stop() and tegra_dc_wait_idle() add to dc.h
- tegra_dbi_stop_dc() dropped
- disp_data_alignment hardcoded to LSB for DBI
- move BASE_COLOR configuration into RGB
- documented port property of RGB
---

Svyatoslav Ryhel (13):
  drm: Add MIPI DBI bus support for MIPI DBI Type A and B
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
    mipi_dbi_write_seq_multi()
  drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
  drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
  drm/tegra: dc: Add elements required by Tegra MIPI DBI
  dt-bindings: display: tegra: Document Tegra20 DSI port
  dt-bindings: display: tegra: Document Tegra20 RGB port
  drm/tegra: output: Make panel parsing configurable
  drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
  drm/tegra: rgb: Parameterize configuration based on bus flags and bus
    width
  dt-bindings: display: tegra: Document 8-bit CPU parallel interface
  drm/tegra: Add support for 8-bit CPU interface

 .../display/tegra/nvidia,tegra20-dbi.yaml     |  97 ++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  29 +
 .../display/tegra/nvidia,tegra20-dsi.yaml     |   6 +
 drivers/gpu/drm/Makefile                      |   2 +-
 drivers/gpu/drm/drm_mipi_dbi_bus.c            | 270 ++++++++++
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 241 ++++-----
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c     | 121 ++---
 drivers/gpu/drm/tegra/Kconfig                 |   1 +
 drivers/gpu/drm/tegra/Makefile                |   1 +
 drivers/gpu/drm/tegra/dbi.c                   | 508 ++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c                    |   8 +-
 drivers/gpu/drm/tegra/dc.h                    | 131 ++++-
 drivers/gpu/drm/tegra/drm.h                   |   2 +-
 drivers/gpu/drm/tegra/dsi.c                   |  54 +-
 drivers/gpu/drm/tegra/hdmi.c                  |  33 +-
 drivers/gpu/drm/tegra/output.c                |  52 +-
 drivers/gpu/drm/tegra/rgb.c                   |  95 +++-
 drivers/gpu/drm/tegra/sor.c                   |  64 ++-
 include/drm/drm_mipi_dbi_bus.h                | 148 +++++
 19 files changed, 1570 insertions(+), 293 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
 create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
 create mode 100644 drivers/gpu/drm/tegra/dbi.c
 create mode 100644 include/drm/drm_mipi_dbi_bus.h

-- 
2.53.0

