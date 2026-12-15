Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308852;
	b=qY5tB0oVPiKTlr3B0fUYEM6zPZ3nnPfK6HZA89DYUJ+QhUMSO2kEJ/Qa5FvSgBxYaBTC
	 4TM9EJyTRIzPDzGObrHtVhPJIGUgI9xx5h2lNvijnZzE3oxZkTmv1vRqVXxP7EzXMjmER
	 zXkEhj2yijkwV9rr4uwlgo6jAZrpnXdpHOlEGPtqswu/SU568GTJH9ycKqukqUagxymju
	 uoBtXhlB363fB0CA5BdaFyPrE7EKCfVVjg3PDhTrd85xuVP4bXDurYagtRwVdaKcGDZbk
	 6cXEQSOQv8MsOmLSDDk607HtjIY7CMFlbkB4TUBPDimGr05COmbt0T4zcG+1umXGgcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
	b=uZc/XvEN3HPjIQfyWjilh45jfSfP2vq9TcXyICTVB60bYARxuaJmd0VkfNYQ3+bstbbR
	 bPqZ2cmauHJWlaPcvfQk/BsmJj/7agn3QPoVAlTwJ0j65HJAj2FXYK6mDNs3W7UkZf5MR
	 FCn8HFO1E+CEaErb0eFREd5cuRBBrZozFuXwZjR8L9lobeTYMaZp4TwKcr5/a5X23BfFY
	 swIEe7aHkJpYk4AQZ3x3XCPwW5MbSeSWjA+QiG7xTppW0ylmig6Hftn+havWOOHO3wNQi
	 0wARktGqxY9c4eg6k5a3CM1JwQgCx8sSIJvRzO+vQrXcZqFs9fsYKr3t1Ez1UZ5bd4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oK/u/1YD";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7599D606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7599D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK/u/1YD
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a358881793so156141f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308850; x=1797913650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
        b=oK/u/1YDWgvQG4wXRIsCcJoLsF5TJ5iax8RPE7HEs5ra0Yjykf64ss4CQBGFOdI5hP
         CijMw+wGRkqlbHceN/MecWmxdVnQ05+BJMJyEF+e7x26UQke+jOhS8efDwf6l76bsIFd
         3Sz58cYPrRgFu+a04si5Qwx9aHyjAF5FebBHxxQoJNlACu4y+5pVemRtlkYnZSKOQE6u
         nRiIfLowM+/RAaBhK67LJcQvEPbeItwureYy3CZry/KgTyix4mTOsBUbU7uANRQWU6SV
         /M/CXsO6vCS9aVSPUhOOXMGMyQkgyZni9ZFPDOP5eFjG8Za/0kVij7OOC4RbrafPkv+c
         Tbmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308850; x=1797913650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ODlT1w5E1Stu9eQGU19puzwOcpcW4QRj/jSiIiRZrwc=;
        b=n7bYwYGL13tS9x7l8C4yJRHCCult3MrUwpqtHKC7Eo3ukZeNzrkWx5Va79TcGFH2TK
         OXDCeZeX1T+WnUXn7l2emCPmKUVurOz7NXI2mMj4C1uVB+UfLToowrfspUJMFrFbcSa+
         /GzXoWhq8saG+Tqd7c7v1nCtwjpIRRjFe6xX33No1PGHpfkzYqe9YeU6R83yMrtoVXu1
         tN3ygo+yIS5RmJCLHt9OinVXRrYTvuZ5DYV6tqcY4Ttzzd+XW73BsNLP1ySPp/v/5Mmc
         LdfIpZTzmgfGrCx6hjyS6JQW25DclX93FrssZibKwqtsL1iQ3JqlNwPPU4z+veOlaw34
         TDMg==
X-Forwarded-Encrypted: i=1; AL+hErG6WdtCXEvlejNTBPzCfNtBJaPXTFBkRe8r1cWrbMeyLbIn+taHMnG7hVirER0WPt+DpxRvtglKWAqL2t0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDZPB49bD7b4zTxosMhJwpE4hYg4p+ofQo4dccP7OwLbFitySE
	Q9eeFHPGSJCAn1HJO6PGb3nbIFWHg2RtL6twnuj8XiRLgsG9C5HjYu3X
X-Gm-Gg: AZFdTZdXcG3iFmjorF0udgwMUJ8dVeqQn7j27SvPSgN3AgCgacAsxZQCGaBEdKYLLix
	IELdxg7lZ7iJ5dip1jYtOOCTpMvXkiSIck8QjDcCqrn4vHxPl1FSzLt0EmutZQ6RPN+vhc4Uimu
	ezqYvQGipNoubxgQNuhSoYCp0PFqyioOEwZ9EX3wbOEHUNYWojqZ9fTdEmRK+YnnXuU5fiLHgT2
	Vr4l4meX7ZVEnB2Ugkwg8/3FVRBZhB+7qlO8PQQ+lNzi4XxdzBoUb/llOyqqbThOK3NYZ5JishE
	bA+A+Pf2Ubb2HyQMAZvsVL2mKpN4ptCILOE5MSYE8e5/98jEhw6RLAFvkeN1wK9TDae5Mi0cnok
	pCdX+E3VNpDfBvbX9aw8/QtfrnJ5WCks+XQUjNO4YI8EG3hLw7LjYPnQgWLcsS+ZE0xdwRYhZX3
	+1BdKCo1Ihy/CQg2GEUyduf18e67xPmm0UiZMrY5ZTPuxy4MZ7nr63EmvUvlvK4wRJEfsPd8y+3
	8vd6vz2587xBu56UAt6Mic9lHBy5Gt+wj9g4v6svVzG8WUl+WzvHOccBA73wRueNcnFCuUOFSp1
	oS5rIzlYJBP8vHGcWExtSnzAH2pjtDCiGAm3Z+SW5aP4D59+Yk5mglQhbb5qEKwuwGkIKDAQqpM
	tqNmK3RitsvgfFUwrjGeX3Kje
X-Received: by 2002:a05:6000:420c:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4e923634116mr1203378f8f.11.1797308849677;
        Mon, 14 Dec 2026 20:27:29 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:28 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v8 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Tue, 15 Dec 2026 05:27:20 +0100
Message-Id: <20261215042726.73674-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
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

This series adds initial mainline device tree and driver support for the
Qualcomm SM8250-based LG V60 ThinQ 5G (timelm / LM-V600) smartphone.

Hardware features supported in this stage:
- Base board devicetree (sm8250-lg-timelm.dts)
- PM8150, PM8150B, PM8150L, and PM8009 PMICs and regulators
- UFS 3.0 storage and MicroSD card slot
- GPIO keys (Volume Down, Assistant) and PON keys (Power, Volume Up)
- Simple framebuffer (continuous splash handed off from bootloader)
- Adreno 650 GPU with GMU and zap shader
- LG SW43103 1080x2460 DSI command mode AMOLED panel with DSC
- LG SW42902 I2C touchscreen controller
- PM8150B USB Type-C controller in dual-role mode with USB-PD and
  orientation switch
- QCA6390 Bluetooth HCI controller on UART6

Changes in v8:
- drm/panel (lg,sw43103):
  - Return 0 from ->disable(). drm_panel_disable() only clears
    panel->enabled when the callback succeeds, so a single transient DSI
    error could leave the panel marked enabled and turn every later
    drm_panel_enable() into a no-op.
  - Populate the DSC configuration before publishing the panel with
    drm_panel_add(), so a host that resolves the bridge without going
    through mipi_dsi_attach() cannot run sw43103_program() with a NULL
    dsi->dsc.
- Input (lg,sw42902):
  - Do not keep the i2c transfer count in a variable named 'error'.
    Use 'ret' for the count, return -EIO explicitly on a short transfer,
    and end on an explicit return 0.
- Base board DTS:
  - Describe the display clocks and the MDSS power domain for the
    simple-framebuffer node. Without them clk_disable_unused() gates the
    bootloader-programmed display clocks and the splash freezes once the
    unused clock cleanup runs.

Changes in v7:
- Rebase onto v7.4-rc6.
- Pick up Reviewed-by tags from Rob Herring on the two new bindings.
- Base board DTS, per Konrad Dybcio's review:
  - Type-C: use dual-role for both power and data, enable the PM8150B VBUS
    regulator, and switch the DWC3 controller to OTG with role switching so
    source mode is actually usable.
  - Touchscreen: move pinctrl-0 ahead of pinctrl-names, keep status last.
  - QCA6390 PMU: match the property order used by glymur-crd.dtsi.
  - Bluetooth and WLAN enable pinctrl states: drop output-low, the PMU
    driver drives those lines itself.

Changes in v6:
- Series structure & DTS:
  - Squash all board DTS additions (base board, panel, touchscreen,
    USB Type-C, Bluetooth) into a single commit per review feedback.
  - Reorder series so DT bindings and drivers precede the board DTS.
  - Sort root and &tlmm child nodes alphabetically in sm8250-lg-timelm.dts.
- Board binding (Documentation/devicetree/bindings/arm/qcom.yaml):
  - Collect Acked-by from Krzysztof Kozlowski.
- MAINTAINERS:
  - Drop the individual board entry for LG V60 ThinQ 5G (timelm).
  - Rename the touchscreen entry to LG SW42902 TOUCHSCREEN DRIVER and
    order entries alphabetically.
- Panel binding & driver (lg,sw43103):
  - Drop redundant literal block indicator '|' from description in
    lg,sw43103.yaml.
  - Clarify vendor as LG only: drop boe,sw43103 compatible and "LG / BOE"
    wording across binding, driver, and Kconfig.
- Touchscreen binding & driver (lg,sw42902):
  - Rename schema title, description, Kconfig text, input device name,
    and MODULE_DESCRIPTION from Silicon Works SW42902 to LG SW42902 for
    vendor consistency.
  - Drop redundant literal block indicator '|' from description in
    lg,sw42902.yaml.

Link: https://lore.kernel.org/r/20261212033807.32422-1-rofikcoga@gmail.com

Abdur Rofik (6):
  dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
  dt-bindings: display: panel: add LG SW43103
  drm/panel: add LG SW43103 panel driver
  dt-bindings: input: touchscreen: add LG SW42902
  Input: touchscreen: add LG SW42902 support
  arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../bindings/display/panel/lg,sw43103.yaml    |  67 ++
 .../input/touchscreen/lg,sw42902.yaml         |  72 ++
 MAINTAINERS                                   |  13 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 844 ++++++++++++++++++
 drivers/gpu/drm/panel/Kconfig                 |  13 +
 drivers/gpu/drm/panel/Makefile                |   1 +
 drivers/gpu/drm/panel/panel-lg-sw43103.c      | 596 +++++++++++++
 drivers/input/touchscreen/Kconfig             |  13 +
 drivers/input/touchscreen/Makefile            |   1 +
 drivers/input/touchscreen/sw42902.c           | 366 ++++++++
 12 files changed, 1988 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
 create mode 100644 arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
 create mode 100644 drivers/gpu/drm/panel/panel-lg-sw43103.c
 create mode 100644 drivers/input/touchscreen/sw42902.c

-- 
2.39.5

