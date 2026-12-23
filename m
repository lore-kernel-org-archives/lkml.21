Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798012352;
	b=Mr+wGZawVUsOISFSWv9JFedvY9IYtJSg5DAy8qOR7ufrjDdt65pkFwWVvM+QC+uluW/O
	 E2qSAkbXrKUMU5c31tc37mHy8KIM3OrmjnbqhCH0IsV+NfzBBIE9kgI1vfaRS9emPHfbd
	 iU1HXQycDb+VJYboNiiANzgsI+nldrEp7LF/bmsLVOjthR9os3wZc23kbRlYPrxOl6mhf
	 +emIx1daMWn/jdMoYobAjLxvqjW+gxn4iq4q05tFmsIdqC3TfT7wfDUtEsWXS0xHxlyuk
	 Tbv2XKYixBx/vGPEV/rDWKnxa7NASXboYzh8o+TpltgYt8ruew7BcCNF/hwb8YigTZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012352;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VChhfg/qpm1UB4tsuXHk5HlhAzYQktkZiSneozsetxo=;
	b=MfAU8pzo/GlntEd+oMIctSB8e5b/CZy5o3id9YiVXoBqBTRRejWCq/HoHRh6kUZtf2MV
	 V2UEnaBTVVRqu/Q55y1ETO3iLjHn8ebXLSL5/YNbVxc0b5Bft7BCrE59qAU8uQfB9uANj
	 dZTlR86/TvOI3eya0kP/sRTI0rBgx+/rM9g8qHWROB5qYrFUjVuvuIqrBjnQ0VLB3z+gP
	 8mUk73IAlo2HNQGKc2jFl1noON8kB+uSyJ5YyxlSWTv8SMJvNNgGkw3Xoe9cilIFxboPW
	 3GxVILyA6WYjKNCQ7MmmmZN+ZAiZSOkSU2XBby9PQe2wzeYsCC+ZtY3Z5lRBJJ1JNew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgLu7BLg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0082C606A334;
	Wed, 23 Dec 2026 07:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgLu7BLg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798012351;
	b=g/X2xOIWKLJDIshtSvzDnw68+kGGDxVn4soRkCq8M/LPIYepwTUYyOxAA5aa4SBUe/zk
	 fyISCZgQJWORQCV6YluMqbZdwKAeqn5+4mj8lRiScW2j+6INRnoTuLGVWmsCxUcFtn0Zm
	 qoELU6R/8eLeY6ZyIFO13mwlTO9V1dwL6cEqAmVa/Rm/M0gaS6+gmB1b6U6lzJXQCKYZG
	 WM5Hg5f7HazGFE0Fsyh2ZU0/2pyIXAFINvW2Sc1e4GAiCYMGKIw/o0NElk7qulm0daspK
	 NUhmj+OeZcCO1do9EO36aieVP9mq/U2kwg9glu586uVidWb9n5IVaUS6Ma/aZtBUH7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798012351;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VChhfg/qpm1UB4tsuXHk5HlhAzYQktkZiSneozsetxo=;
	b=VK4E9Sqj42a3/qAwtoZDSRdbG7xW2+qOmv3WZ8g1+UD63/0bGrZJjmAN4L367VAdeWxM
	 MSK8bXX3SgkoWWkCZguZdHinVXhDTbCk3Vp+PauDe84+TsVpMt1h/wgs0BcwLkKs3REeC
	 fltSivViTvxQs9li6TMAgCfQ2ErgYy7Kl19b62UTSBEvpov8HYKkYtU/YrsPt80CFs4H+
	 yorkNjfK1tFAAkMl+ri0CRB0T8F0xD93QtS4wsrF+m5VgblZFCpDYtXdVIkutEhK7bvA+
	 b8ooe9LRdb7c3Cf4el03TUwHbnJRPkquuT7hhhK+29NySiY2jgurQOMek7QF8KclQSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E67AD1F000D9;
	Wed, 23 Dec 2026 07:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012351;
	bh=VChhfg/qpm1UB4tsuXHk5HlhAzYQktkZiSneozsetxo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NgLu7BLg72qlRwcbO3BaxCZNS2ZUOrRYAqZWXOXmJsrhSji1X/Lw/GDnp1kZBomBi
	 n4VHwY/5TXI/ugrpTY4UDYOFn3QVrET6mLeOBFqCWRkTypQgbJ0+npvWNc3vrkorkH
	 SzPV8oTITvWy8PSVXJ8j9Fy2pcukSC9sochsMEQN2EmnHyErSt3n/vDLflcMAGNZWX
	 4NW4o1pOl1p6N1SiNsV0FcJZ6m1aC3JrV2xHXtF79xBDVVKz7uKtd0su2UJ9i1WhMn
	 XecqnlOsc4dsmcaTGWlVJJVQO41z76EBySBs4975xOxhTCbhc+sfMxjYSel2jPPCWj
	 iHmBvWVOC1p9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D0B756E77;
	Wed, 23 Dec 2026 07:52:30 +0000 (UTC)
From: Wenjie Qiao via B4 Relay <devnull+wenjie.qiao.amlogic.com@kernel.org>
Subject: [PATCH 0/3] drm: meson: Add IVCS HDMI TX bridge support
Date: Wed, 23 Dec 2026 07:52:23 +0000
Message-Id: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIALd9K2sC/yXMyw5AMBCF4VeRWWtSI66vIhZag7FAOjQS8e6K5
 ZeT818g5JgE6ugCR56F1yUgiSOwU7eMpLgPBtSYJ4ipYm9FGcd9mCosCySrM6MzCI/N0cDnV2v
 a33KYmez+JuC+H1VSBzZvAAAA
X-Change-ID: 20261223-ivcs-bridge-92872ec05b05
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, Wenjie Qiao <wenjie.qiao@amlogic.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798012348; l=2958;
 i=wenjie.qiao@amlogic.com; s=20261223; h=from:subject:message-id;
 bh=2kUqx1SgBFZmo9myKSK5K6KRwU99s1s+Dmaoa4PcjH8=;
 b=kh+jEVEYbTl64aYpOjkRwN02yEMOIavOFlUdCVRVoAPaE2aDOB4yr5GybSZxmqT4fJTc1zPUy
 1AY9OeNqM2dDZSZsbQUzw5pVrHR3oMa+rerCRCE7LiiR2cSOja6uuui
X-Developer-Key: i=wenjie.qiao@amlogic.com; a=ed25519;
 pk=cuwaEIAXbeUkQh9w+f/oJ9ZCei1JcBeA854qs492Ab0=
X-Endpoint-Received: by B4 Relay for wenjie.qiao@amlogic.com/20261223 with
 auth_id=1974
X-Original-From: Wenjie Qiao <wenjie.qiao@amlogic.com>
Reply-To: wenjie.qiao@amlogic.com

This series adds support for the Amlogic IVCS HDMI 2.x transmitter found
on the T7C, S7D and A9 SoCs.

The IVCS HDMI TX block is split into two register regions:

 - TOP: interrupt handling and HPD signal management
 - CORE: DDC master, HDCP and infoframe engines

Pixel data is fed from the VENC block in 4:4:4 format, and the TMDS
output is driven by an external HDMI PHY. The HPD and DDC pins are
muxed through a pinctrl state named "default".

The driver is implemented as a DRM bridge and hooks into the DRM HDMI
bridge API. It provides:

 - HPD detection and EDID read through the hardware DDC master
 - TMDS character rate validation up to 600MHz, with SCDC scrambling
   enabled above 3.4GHz
 - AVI, SPD, Audio, Vendor and DRM infoframe generation
 - HDMI audio through the bridge audio API, supporting I2S up to
   8 channels and S/PDIF

Design notes:

 - The driver uses the DRM HDMI bridge API rather than a standalone
   HDMI helper, so it can be chained with the VENC and PHY bridges on
   the Amlogic display pipeline.
 - SCDC scrambling is enabled based on the TMDS character rate, with
   the threshold set at 3.4GHz as required by the HDMI 2.0 spec.
 - Infoframe handling is delegated to the DRM HDMI infoframe helpers;
   the driver only programs the hardware registers.
 - Audio is handled through the bridge audio API, keeping the ASoC
   integration out of the display driver.

Scope and follow-up work:

This series covers only the HDMI TX bridge core. PHY, clock integration
are not yet implemented and will be added incrementally once this base
lands, each step kept compilable and testable.

Follow-up:
- PHY: configure the external IVCS PHY via the generic PHY API or regmap;
  pass TMDS character rate and bpc through phy_configure(), handle reset
  and initial state restore in phy_power_on()/phy_power_off().
- CLK: enable TMDS, pixel and CTS clocks in order in atomic_enable() with
  rollback on failure, disable symmetrically in atomic_disable(), and make
  any cts_encp-style clock ready before vblank is enabled.

Signed-off-by: Wenjie Qiao <wenjie.qiao@amlogic.com>
---
Wenjie Qiao (3):
      drm/meson: add IVCS HDMI TX bridge support [1/3]
      arm64: dts: amlogic: add IVCS HDMI TX nodes on A9 [2/3]
      dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]

 .../bindings/display/amlogic,ivcs-hdmi-tx.yaml     |   98 +
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi        |   28 +
 drivers/gpu/drm/meson/Kconfig                      |   19 +
 drivers/gpu/drm/meson/Makefile                     |    1 +
 drivers/gpu/drm/meson/meson_ivcs_hdmi.c            | 2114 ++++++++++++++++++++
 drivers/gpu/drm/meson/meson_ivcs_hdmi.h            |  977 +++++++++
 6 files changed, 3237 insertions(+)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261223-ivcs-bridge-92872ec05b05

Best regards,
--  
Wenjie Qiao <wenjie.qiao@amlogic.com>


