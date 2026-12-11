Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009366;
	b=JgrtNniQoCK/IDZpLPYP3L1/M0qh4/mF70EC44BH6Cd6J1IK90Cvg1q01kzAiyG1XDmv
	 zvcn1QSZDqaUyjgSalvql2NmaanzFLABT1hScEi/AavAVYAK+KVG3TUgaXRLZ4658lNyh
	 cIE8b0r7F5uDQyLpf+ZS5SzJnPuZYdWbb+KIqgmhTQ96mFwm3VN5GCDX6bnJ8mCkwYy/Y
	 h1iicmgbn4C7Z/TAYAlKowC7GEA3HQ42MW3Ti+kbzqtnNtyLwL1A9WgEFHL0DrxtSNmiR
	 i49DRwGo1/t3yRCFjs9kdJsUlzZfaUr7f7b2Nvr1mVXieV/YXII2VJoVN8pgqoWaxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
	b=vLkCkksP/mmh4nsDY5b0SdPL5QblFK/QkUmol2DP3p6skoG7izXWBWsJjMOoA4QisJr3
	 IvweKrTG2mE2oiazqptuaFEW0PPN/WtHpCKFNvP4dm+O/6YZdJ3OcposOwBIr8A4TO4yL
	 mxzeMK+w/lK8psMgE+UCzRIOq1jAc83wIWjeRjZZ8Q/gyzsAniYtvUCLRMp3meKyQF1rg
	 MajzSvMJeMDUTBt0hIY63sDQiibIgrlCABT0Pw0OmpJuvSGjJocVcoEE/uSoNRxpg+B75
	 FxDwFfUnHj3HUqjnR5XaeUfM9vj8VHNHeJ0CCTnUB5LLXW/IB78USAt6zfTI7J7ow9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQXiyI1O;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5918F606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5918F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQXiyI1O
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so9463475e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009364; x=1797614164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=kQXiyI1ODhTQf7z/SNOTLUhdupOSOPeudv2BeDYGJ9Hh1/pVTutXfZz5RSEdjEO068
         1kRmketaTitMgXnimwuG4JdWLOCaFSSVm5zoAw4gEoXqRnP3sNLa+EMQEHJO4zptlIKt
         aVaAkTHBp+mTmGCZiTNIZkwMCNcKiPRrolf5tM8K46JPAF9E7N/aPb0Xze4Rm1vMullh
         NXAa7rFWyqw/jek+SKKvnxigZ9w9fUyG+ezmfs+DlDzvMyJt2GFt/35tsM0zKjeP5Z5l
         IXqOobguNyP7AP+bJT8kP/kKXEFcVQ2ZpxtSKuoQ8jiu6iC5PQ1bvR3K2+GDF2Qh6FM9
         YOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009364; x=1797614164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJZMoCppt+2T+l3I5hCWtxUrouqLAW3z68ObKsBVkwg=;
        b=W661LMF3LwId4VLBe/gvWLBY5tOVmXLeuXU7/TCFXruPEdQIMdrP3i4qpu5DdRY20F
         iMgV544RZfpV4CmEThofTbwXcJW+UAjN+bzFI43EiQz5ugj6sdE5SsWZsBAn9YGEUCT9
         u+wEl+gtiqK02KBY4LiFPPenGv986Z8o3Ib1cZL7nuAECuwo4KxUrHax0x/cPLbsUntP
         QeqrudUkxfoiTupp/lONsxcBpjxZehx8poFGzV/I2fu8rgex/QjPnOqDfMUH2L3PzvbB
         A+b4Wk0YfU++5uNaFbtEYxrIjDJH3HL2Eu+OWiqhWtXWaLFF+hyZigJZYXm9zvDi0PAw
         fHgw==
X-Forwarded-Encrypted: i=1; AL+hErFHphXnJIEKuNcirONCCmrb+jK2DB/KNKstIfsbUL2S5vEGdjO4wcyGwkptyJLJYlJzAp2UmX3g/Qz/i6U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Uy8Yx6VMqWMfJlT4wsytmiSY3dt2LOYitWqM7Lddet70IqEbX
	eHYzo71JnE5m0E9JwdnoUcYXMAe5QECLvCzmn26mo7wsOTbSdYfkAt5k
X-Gm-Gg: AZFdTZf7RXGAwKfNPtw8P8bH76n5hDfRszXmHcx5fG9s49ec/YOwXoJSRTPPMIEugpl
	FLBvc+nX7lxdkrfJe0FLIOMMj+r1LD2qhz96Jc/8h46FoZBmo58ydRpH6utJayxWZhD3h1TQJUw
	ol/paBVbYGamc/Q5rKMR4PNro23lq6SCsvk9XlId8Suk9pInWLv5GaHtA0atSWgoYGgNNnob3Zj
	sls/Z8u4mcLTWxJIutMImPJJvxI78QZmzwKbBupbC1DgJ1mbeVTDnk3XlNWEq+kcNLuGnnTUO41
	/3e9D4oLD6hLiOjUCeiI7UmbQW1ADeJIE7ZrF4A6YtqVKdVUCPhz2fgkTcl13UiBY+hfzcVo+ew
	XWK0anTbUCQwKUKTf3X0sAk6LoosAurdOm8sv8t8at/84PC6xg/Ypu6gW874Vd2OzQQYvz0vRrM
	55ehwr+jYaEEDixvmHnp8Q2SwqTUPrEPXaSAP7zp59bXCMY1qpXef3k6//ckJGfgIOkNb82HQs3
	YulHEGVDYZvWMCHI9WNobO5FqfD5xRvTeZTuATqt5HE7iqLiigqJNXxe6rn4JlMxEjfqKL0Iq5Q
	VoXHUJnXwnkDLVTcpQwMQIuF8MRo1aTktK17qCzf5Kf6a6hfDNcUA0d1Cs5AZqvg2k3rzDTi
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr62876745e9.8.1797009363627;
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:03 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Fri, 11 Dec 2026 18:15:59 +0100
Message-ID: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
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

Add a pin controller driver for the CHIPTOP block of the MStar and
SigmaStar ARMv7 SoCs, with the SigmaStar SSD201 and SSD202D as the
first chips.

Each peripheral has a mode field in CHIPTOP that selects one of a few
sets of pads. The driver has one function per peripheral and one group
per value of its mode field.

No pin controller for these SoCs is in mainline or was posted before.
What the driver reuses:
- the pinctrl core: PINCTRL_PINGROUP(), PINCTRL_PINFUNCTION(),
  pinconf_generic_dt_node_to_map_all() and pinctrl-utils.
- the shape of gpio-msc313: one driver for the family, with the chip
  data as match data. Infinity, Infinity3 and Mercury5, already in
  mainline, can be added as tables.

pinctrl-single (bits mode) does not fit: it derives the pins from the
register bits, but here the bits are mode fields, not pads. The core
could then not see two groups claiming the same pad, gpio-ranges could
not map pads, and the DT would carry register values.

Sources:
- the field positions: the SSD202D datasheet [1], table "CHIPTOP
  Register (Bank = 101E)".
- the pads of each mode: the SigmaStar vendor kernel [2],
  drivers/sstar/gpio/infinity2m/padmux_tables.c. Where it disagrees
  with other tables (PWM3 mode 3), the vendor PWM driver of the same
  tree confirms it.
- the bonded pads: the datasheet pin list. The first 58 pins are the
  pads of gpio-msc313 for the SSD20xD, in the same order. The vendor
  names the UART2 pads GPIO8 and GPIO9.

Tested on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

The DT nodes will go to the soc tree once the binding is applied.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m

Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 drivers/pinctrl/Kconfig                       |  11 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 810 ++++++++++++++++++
 4 files changed, 910 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: c0bfcf2e2b6af52df7b28ad3ba5b63b42cddba7d
-- 
2.53.0

