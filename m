Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273223;
	b=bmKYHE0hMme2Ti8/imBVKe5OPVW87EAQjil6BkHACgxpMR7KfmmYVGUkOFNhQYgmHSFm
	 yhDziTGR5RvnBmg88A2ddseOsOOPnD3gaIE9VLNJQlNUU0U01Qpvl/RPPUKMUNTH4FlUc
	 uLdGSo3PzGhqL8ZmOTO7tPpdWH5ttVnqNxj+oNhGHdc/KzRLUB+Wyl7XJgKliS8REPASG
	 9EMmIhNZREC5S08J7snNJ2UkoLgcuGQAxGGa8EyJg/LQb7DnClFDcRrRGuQAjuUWeFoV0
	 aX7P9zDkXoNm+gI9Pn5iUNKS0SVlax2x7Y/AKCCBRMwyf2SD+sc8EyaNVS1Gxpq5t/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
	b=TQtnqDGJuJylnpvTDCR28U9u2pBAgpRrtCxZr0zwtLYkuOn8lI8aqdIzby7y9VsX9aBq
	 xVzBTXA4jqzIIKSt8CptzEkqyd73zUg9JN55VkZCuhSZ8JOGBmpKZUTtXheIgZNuHQuO/
	 7pLQyHCruMcjOXZwrof8BBfrEwsn83fI99X3wU0ADHMDLA92DfiV94aUUO6UY6lOOsaGb
	 0gW0Ekl4otwSqUWGGMm+XDH0tPZsZis7hfuwRkRvey1XqzadpKADa9k8TXZagPRIV5mfQ
	 xrHi53F44LGoGFEs5xhilsZU0MfpEfGZfAZEpcraikSw1awT+cLy25AMvnoY+u8RQMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpG8GCxF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA091606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:33:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA091606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpG8GCxF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so24226155e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273221; x=1797878021; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
        b=XpG8GCxFSlePXLgaG/luLvaiqrpvdN92hZKodKmg+ZmtrL+BURnKd3N6ZGSqkZgrzq
         b6ENVK3ArmzSSPk9LavxwHPzFR9jb5by+XRp6Q0oUX5/iMsBU+IBZVuF7D35qpzaVMhB
         WHwZz9jMi2EGAqbIsjbUr/T1a40hG4DRAJThdGpEZX1wlc6TwymabubvibZXiD66wKqc
         FEgEZb5w0jxtb+A6ZfI+xoEoqnKuv4PB+eLm5nYTui6NUsvaUtAYj82HtCotJoB6ch5l
         5Ihs1MQ+CBOephbqBtYxe1bl4tP3gxIiw7ihYHp6Dzhwu15Kp492VPIAfkCBnKDWJwXl
         yBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273221; x=1797878021;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+/X0Nz7Rn59eWYcsJOT8KJ+v0ft3K3iSJ8vfrg7QBY=;
        b=aOAs0qeKfyCHAWuTQxn5wwMG6fnQWN6ZIRf3HpbU+3V1ZKppipxmo70u23iO2Ggk8M
         A99mucsSaHOtvF29fAASKcXBAyFgFffWeqh9CoAmxqMEB9MNsmr7tNAVEjksAvQZdkjT
         7dPL6tMCuGSB1AiGcI3bqpmKPipdzit3A2/LAeF0afCvJGP2hWjzkVooMVG/xJopvgtb
         a0maI1kSx+Zjol+2EN2THAL77Bz9f3uNTgWuS1zVnUMWV6Z8jJGESB/ZpoIuO3SMFG8D
         uW9bsBo+SP8xZo0yBVd7uywJmfXKq1EhlwtAhw5M30IkvniedI0jXeSl5CY5e2NPVia5
         Td9A==
X-Forwarded-Encrypted: i=1; AL+hErHqZbAn57ShJa9CguxSl7kUYc1hPZlC4J3uZh7ovLodRy9zBc5soW0dEZn1AIYINb2WJuP6FHvvJJf3s5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tXAIsrQQsM/gVmNVQYzhJx3WfHXxC+1nJLiO5ddX0/buX3ty/
	kkJz/mwzZs3vS3kJ8DNBonvYBO8wh2wT0WT3nen6pxfSrrViRZKq89hBCnHLqtGdEw==
X-Gm-Gg: AZFdTZfbktz07SGiV4dk0GIaKdgCiBlrNf31Vv0GYtyCnK5zs9mf5JMGQSh9SuqIklc
	0uVDTG7i9DQUEqaRF1ArKyH37LrO3nKonwomNjJ4yN80TN9szN4r6ERaSq7/73Mw3S6Tm75T1Rx
	pQ3TKrdCjO/N/rCsFzarPHxrY+Rj4jkodH3QwwntRY7TEdSGhL6zIS83UU0ht5cWnvAqHizOBmq
	MYdtCjEsyKYNiyHyx03yYx0WAAIc9WqYGAumTuGlI6GkPE0ScCO1KqZcPo1NlNLzwUrGKKKQSHG
	Ta3Fyb0WgEaHPZ1m/K547XUGs7JgKqujh6UaRSpLYgNQftcSuGtcmpNgMgf+8Os+wC8FOayXCCO
	RHOm0+6tqlLHn7yQtLqGokap90dSGjifPawHLz7SNa4DzizyDw56BOXuXqD7m3hUmyPX0b5Fmu8
	fXm5Sdr1vKPz97OrkLObJRRIyOb1yNGKvLOuSLcuqDqBc/zxh9mNmqXYUGmudC+G4GWBcA6PqNv
	WUxhNeawmWtqbhBpZcld8BudLan/Q5J4bY1eLf+dEUJ6d9w23HAEjUOr5rgpJIKEnr256lqc8Bl
	u+isN7l3be21oBkAvmbHomPn7BeuvGv6N8EPzAKQLDs5LR6U2C/HKnHBx5JjfWgoGRrfUyjodXH
	mXljdZNM9l1LX4oD/Nw==
X-Received: by 2002:a05:600c:4e54:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bcc059a49bmr101171785e9.7.1797273220934;
        Mon, 14 Dec 2026 10:33:40 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897903dasm16172235e9.6.2026.12.14.10.33.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:33:40 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Heiko Stuebner <heiko@sntech.de>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/2] drm/bridge: Add Rockchip RK628 video interface bridge support
Date: Mon, 14 Dec 2026 19:33:32 +0100
Message-ID: <20261214183334.133780-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series adds device tree bindings for the Rockchip RK628 (RK628D and
RK628F) multi-interface video bridge IC and an atomic DRM bridge driver
implementing HDMI-to-LVDS mode.

The RK628 integrates an HDMI 1.4/2.0 receiver, a bidirectional parallel
RGB/YUV/BT.1120 interface, an internal clock and reset unit (CRU) with
fractional dividers, a line-buffered post-processor (scaler, timing
generator, and CSC), a dual-channel combo TX PHY (LVDS, MIPI DSI, MIPI
CSI-2 TX, or GVI), and an HDMI 1.4/2.0 transmitter.

Patch 1 documents the complete hardware DT binding (port@0..port@4,
supplies, optional reference clock, interrupt, and reset) for
rockchip,rk628d and rockchip,rk628f so future support for the remaining
input/output interfaces can be added without DT ABI changes.

Patch 2 adds the atomic DRM bridge driver (drivers/gpu/drm/bridge/rockchip-rk628.c)
for the HDMI RX (port@0) to single- or dual-link LVDS TX (port@1,
port@2) pipeline, tested on NXP i.MX8MP hardware driving a 1920x1080
dual-link LVDS panel via RK628D.

Hardware note on HDMI RX vs. DVI framing:
Unlike simpler HDMI 1.4/DVI receivers, the RK628 HDMI receiver requires
true HDMI TMDS framing (preambles and guard bands) to lock symbol
alignment and color depth; raw DVI TMDS signalling is not supported.
When chained directly to an upstream HDMI transmitter bridge with
DRM_BRIDGE_ATTACH_NO_CONNECTOR (where no HDMI sink EDID/VSDB is read),
the upstream transmitter must emit HDMI framing rather than defaulting
to DVI mode.

Changes in v2:
- Patch 2: Drop redundant <linux/mod_devicetable.h> include (Uwe
  Kleine-Koenig).
- Patch 2: Document the RK628D GPLL/CPLL/pclk_logic bring-up sequence in
  rk628_cru_init() (Chaoyi Chen).
- Patch 2: Check regmap_read_poll_timeout() return value and log an
  error if CPLL fails to lock in rk628_cru_set_cpll_rate() (Chaoyi
  Chen).
- Patch 2: Clarify RK628F 13-bit signed Q3.10 CSC coefficients comment
  in rk628_post_process_csc() (Chaoyi Chen).
- Patch 2: Switch rk628_parse_dt() to scoped __free(device_node) cleanup
  for OF endpoint and port nodes (Chaoyi Chen).
- Patch 2: Add missing 1 ms settle delay after switching CPLL to normal
  mode in rk628_cru_init() and align RK628F y2r_bt709_dc[] rounding with
  rockchip_calc_post_csc(), spotted while cross-checking Rockchip's
  reference driver.
- Patch 2: Add clarifying comments for RK628F CRU_MODE_CON00 reset
  defaults, COMBRXPHY channel alignment, Q2.14 bilinear downscale mode
  0, and unhalved sclk_vop COMBTXPHY PLL reference scaling in dual-link
  LVDS mode.
- Link to v1: https://lore.kernel.org/r/20261203013324.30650-1-gianfranco.mariotti94@gmail.com

Gianfranco Mariotti (2):
  dt-bindings: display: bridge: Add Rockchip RK628 video interface
    bridge
  drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge driver

 .../display/bridge/rockchip,rk628.yaml        |  253 +++
 MAINTAINERS                                   |    9 +
 drivers/gpu/drm/bridge/Kconfig                |   16 +
 drivers/gpu/drm/bridge/Makefile               |    1 +
 drivers/gpu/drm/bridge/rockchip-rk628.c       | 1938 +++++++++++++++++
 5 files changed, 2217 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/bridge/rockchip,rk628.yaml
 create mode 100644 drivers/gpu/drm/bridge/rockchip-rk628.c

-- 
2.25.1

