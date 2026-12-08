Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733711;
	b=cEP2QMuw33/vfR/WlcWAqA6nM5TDlRZN+U2OyxLMDjNU7yydEuHlwObMZii6aVS6S/Q7
	 bLihF4aFmP1WlsagTbPkNghyv4InuLAd9BwhBJlT5TR9vQc7k2qA39FO+XpbExm6R1vLb
	 PC5UmwSEcQNgAofqmOhB4gVseCJDDz0tST7st/JLJdtUJeMKKnQLfk77CAmxTIIcymi4w
	 6WT+h6fF+utkbI0IlOzy3sa8x74RrKt5tGrn2EEsXEOMiLSawTtlFP53Xmjmt6J0IYY7g
	 URG1NDJVEetb2hlUP6B5/p0bnNUzlSItlEuOMZ9FDOw3h8MgHRm3W5nOdpcS7MdGuwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eC/Wu63LEHoOrR1rhl2nwv/hq7CZhKJUG+jufkpztU4=;
	b=EwSmmFk0xgVeaBrD1OVdVwJYL+G8hlVyyYpTJ/zhwrh98YoaSSfXIgX5SY+jVK3ZpBpo
	 L/tEhjiUbLATRRRaIpKMA9hhyMhKTtLcZ6RIbNEdN1l1v5e196JtL80uvHlJay4W9186T
	 l2Km8Zk5VxevlmBcIF7xxZy70OIG5MjcSdlUoD5G4MYq39At4e8FrzpcLpZPNTUxi+6q1
	 u0nqWM3jjTCJ1+TaNW3T1zrj5fC1Zgfl7KYFpXwLedJTYzdOR3TIwg6U4PayVZBc9uXc1
	 KMQtR9WQs1yMx6bhgEYNRoK1rRTdB6Pn8AZTZimICblIucDvjpyl7VnKQghL9zb6/Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfpCyZhc;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A713606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A713606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VfpCyZhc
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5572d0ab22so160359366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733709; x=1797338509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eC/Wu63LEHoOrR1rhl2nwv/hq7CZhKJUG+jufkpztU4=;
        b=VfpCyZhc3Kjyi7liDNb4wFda6WXFEHZg4bEp4kcPUQN4SKVruQiHNtjDocEYG1tGxu
         u/26eLqtcWGQfUlgd1Rpd0ZkI9k0RRFp7gZVjBi33JCENiwp1zroofbszbi+P8s6qu3a
         01n+h6GRG097pUXE1XmKkPRb2E3kRM5kfZje6ePXKnhJ/o2RVavzNb/3LTRPFvN5YLWY
         nwmOkthBWx8hQNYRKPFluOIF9Fc7HV7anoTWdRCZrzLeG5i2qfSTwLoJsgWV0BtXtLt9
         0nEqk743KxE7Q+R6VHeYdNbmHi9oS4qbww1JwQi4DO7sdW1/+XAUeVlP/S75dMP1AdK4
         4ofA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733709; x=1797338509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eC/Wu63LEHoOrR1rhl2nwv/hq7CZhKJUG+jufkpztU4=;
        b=gr7GxoGb5V63ZrTzwA3Loek4VjW23RFWWYsutZ+/ARq7q7JV+EKYeShg2i2A1qQGPK
         BEpURh9ZT5ZQTcap+7ZRwcvFwJ1oxFMHtU6AywFB+R1b9feD46hYhpI63nYp9XI32g23
         C7THnGLR1ziwkRuNv1JCuSfjwSagIGwr86h93b5nmMy9o37TU2+pQT6gfva/T4BsYYyZ
         bZftuMQ6VURIIx7SYIdGXhARALKPcGclF75i1Uf/uwaixrjETEVM00DulbgMYB9H61UF
         C10ITMp9I8zCIA0TWQLH3QP1PDJ5kue00FUiqNPrlk7R1r+3AsQpXgv47kI6+mYBBIFg
         ciBg==
X-Forwarded-Encrypted: i=1; AL+hErFfR9SUgTrHmR5wJ1fXVQH47crw/DpM8IGJJtT0ADCtnySVSIdMO5Gz2SF3BAFMvcncOLAbyEZliE4UvP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u/+uzt8eYzbxW0uQPNgo9jJOg7betMJbRQV/MFCfGDrHf6nkB
	z7g2l3Dd/WbCXNAFqygZhngGveSkexsWFYZxrtlSUPcpNlDXL548LBvB
X-Gm-Gg: AZFdTZc3H5QPDLAXRPMVUay94Zf7FrGQBT0a5Oz3klPHzA4BusFUIovnPIVOuKFpCHr
	XiWvlCkCrWWvTDTDTG19uLnD3I/6dMr7R/lPxsv51OiKWAVZFplCp29a1TNYqYC+Qot1un/s1xx
	Fm8JWhXdupGlsf13WSH4rhRuYiVbS/T2xTcrYgzADPBkQM1GquT6Ygj+EN8RbqHPwKaFtBBZQpy
	X0WHCFCloPBWRgqLmG3k3M9I6VgDiBoRN3d2fhij0AWh3L9MyfCf8B1AKGe56ex8Uu6eGFZN1xj
	zODJRzLGBmLRJhnQnwLUoJ49/OKF1bxAUAfj35C+AilwwpptjPNZCS2sSmOeTcYfcUZG9OLZvN2
	TCeedPBwMAw8Tug+H3NM0q7gAffxeYoqwdesoMp0GGgPH+KugSA54nrzoGzXww/VfIvHiZEWqja
	JdYOLFmVGMG8VyBJ0zdWlWu/ODKxGUzOTJcedbZeQwCiZOSR40KTIddfA/4ntCY31e3acbZZstm
	etnEQ1JWs2cJvWniGjb/TnLcO/aAlZm1/lnWfBhDtJxds7u7xrSNY3SJCyo9h8gvKsw7lhhy1ZT
	XapufbdsURKOSTUn4ahpc6f7bWXPnGg4ASdL/plXmAFkBq3wqp3gHxkzOoukE+kiDYTUOgId0CN
	A94R2BjvqHw==
X-Received: by 2002:a17:907:2d24:b0:c55:699c:f193 with SMTP id a640c23a62f3a-c55699cf69bmr380510166b.48.1796733708497;
        Tue, 08 Dec 2026 04:41:48 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:47 -0800 (PST)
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
Subject: [PATCH v10 00/12] drm/tegra: Add support for Tegra20/Tegra30 8-bit CPU interface
Date: Tue,  8 Dec 2026 14:41:29 +0200
Message-ID: <20261208124141.181932-1-clamor95@gmail.com>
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
---

Svyatoslav Ryhel (12):
  drm: Add MIPI DBI bus support for MIPI DBI Type A and B
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to use MIPI DBI bus
  drm/panel: panel-hitachi-tx10d07vm0baa: Convert to
    mipi_dbi_write_seq_multi()
  drm/panel: panel-lg-lh400wv3: Convert to use MIPI DBI bus
  drm/panel: panel-lg-lh400wv3: Convert to mipi_dbi_write_seq_multi()
  drm/tegra: dc: Add elements required by Tegra MIPI DBI
  dt-bindings: display: tegra: Document Tegra20 DSI port
  drm/tegra: output: Make panel parsing configurable
  drm/tegra: Convert to use atomic versions of drm_encoder_helper_funcs
  drm/tegra: rgb: Parameterize configuration based on bus flags
  dt-bindings: display: tegra: Document 8-bit CPU parallel interface
  drm/tegra: Add support for 8-bit CPU interface

 .../display/tegra/nvidia,tegra20-dbi.yaml     | 108 ++++
 .../display/tegra/nvidia,tegra20-dc.yaml      |  15 +
 .../display/tegra/nvidia,tegra20-dsi.yaml     |   6 +
 drivers/gpu/drm/Makefile                      |   2 +-
 drivers/gpu/drm/drm_mipi_dbi_bus.c            | 270 +++++++++
 .../drm/panel/panel-hitachi-tx10d07vm0baa.c   | 241 ++++----
 drivers/gpu/drm/panel/panel-lg-lh400wv3.c     | 121 ++--
 drivers/gpu/drm/tegra/Kconfig                 |   1 +
 drivers/gpu/drm/tegra/Makefile                |   1 +
 drivers/gpu/drm/tegra/dbi.c                   | 569 ++++++++++++++++++
 drivers/gpu/drm/tegra/dc.c                    |   4 +
 drivers/gpu/drm/tegra/dc.h                    | 129 +++-
 drivers/gpu/drm/tegra/drm.h                   |   2 +-
 drivers/gpu/drm/tegra/dsi.c                   |  57 +-
 drivers/gpu/drm/tegra/hdmi.c                  |  33 +-
 drivers/gpu/drm/tegra/output.c                |  52 +-
 drivers/gpu/drm/tegra/rgb.c                   |  74 ++-
 drivers/gpu/drm/tegra/sor.c                   |  64 +-
 include/drm/drm_mipi_dbi_bus.h                | 148 +++++
 19 files changed, 1614 insertions(+), 283 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.yaml
 create mode 100644 drivers/gpu/drm/drm_mipi_dbi_bus.c
 create mode 100644 drivers/gpu/drm/tegra/dbi.c
 create mode 100644 include/drm/drm_mipi_dbi_bus.h

-- 
2.53.0

