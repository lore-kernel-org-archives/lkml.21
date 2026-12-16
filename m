Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413550;
	b=AR3WkdhSxubpIrsQj1TiKeQ8LXgP7ytO3uI0TK7YCOhbFi0QZ5MFwhZEF/zG0ZcwMQVL
	 /5LCnjaj/AZGMRm+OgG18VGwU2sTIZN7aqnaCFEcX4+Z6VNqW0lPogOCAYRhGVBL7FgZc
	 bHAt8PuseMbaV1jWXa6h/6pS8M6e/pSH7JKEYnpA5EhYgtucXCRnW72yjb1npOI8KAvBy
	 QzDokn0kqDlLCHG2nPI6Is8FLZzAVZOARAJ+n3dPmCW63EjpSAfd8oDC7cf1i07aJAvg0
	 9Jtn9VL6xM7aPKOycURqqqqsxireuzqudMHNvkrpWJtzTfEpYL1tKj8ooP1PDNYzkHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
	b=FihMh/nh4+TfWNrCySkZ8iS8+lPoFsENJxgZwEITxRQLSgU8zTyoRiQA0E6MaY2OYJBU
	 yXlX8IX68USC5EcJlPAdn7JXZStTQVpzMv/7Wa1SWxiWLrORwGfZRCWiS9tQe4d4Y0lED
	 6jYbwrhlND6NE5WmCVi9/MwWguTTY76EDqi6wmkOfofvNVFxtd9bqMcefVqcd8bxpizIO
	 LFLoxlpEWCg8DgWJW2Wt4Z0wJo3PCptBBxnfNZyKUilhFUYRGT5SSXNGu/AsFoUK7KvMn
	 OKhCk+58mIzlS48Yp+kV2XReba9mM/azDeNfLaFG8V/Zv+5MXQDdSxo4zLrUdSdizew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzzK0v0h;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21129606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21129606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzzK0v0h
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so16300105e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413547; x=1798018347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
        b=XzzK0v0haVvMiRtB9IEeHEuOHU6H4fNQAyOeFQgx1eKydnnpvsKfqqKEhDCVu9LGwN
         VLnEb+YFI9Eo/uzicFQTLSlrsckbhfGbGDh01I/Yng0CoMbRKU/qA8jQ2K12lD3iEvxu
         cSopO/uJQ9MyQA5yt+0Bv1Yq787H1S9MXwBjJaaatrpZKXaqKuXOXXIjWIXtLo7xD4yA
         lpIWt4XfcxBttOORh9ivnlwxRTy7Pnc06EEhAYUpkav60KA4QSCQV1fXUAzqizGoQc7b
         +SUuO12DO/ZvKr4zsW6UyrT6WWe9bmrrEV4eAQwIOLpG4kh3zL9NC/N9CEgrW3FOQjJj
         XERg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413547; x=1798018347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOJG5S9/hrebgMNE386VPM9siIsq9IEbdFcxaH81Uyo=;
        b=mjGQY7TjJ6xJaU5EdhfgwYkoLR09WM1I/SwO1F70q/t8s+PXOmsPsKfjYYiJvpFhyZ
         ePQ8FsorVSE+gvRx3RiFlPBNxNfxmwyX7vUVQsSS48uSFmYdxKAHdOwcenTDlxuMg40A
         5rWYjbGYaIJx7L+Tc6MVNVPrlVdK2Uyz7isFVN0HS8LEIJkLokITMQmgT4Ub3MfX1028
         tNZ4poSatsRYMuqVUwvDdLZXW8Zo59d2rzJx6giHQeSLObQcSeNP1mRiawPv4WUs1m7V
         U9cMWBv94Ncia3tHruGa1z4yM+OFDsrgrtSGn/98pPnJiTZr8lV5yljbVqy82lIcAotM
         eTKA==
X-Forwarded-Encrypted: i=1; AL+hErHJRqJZeXTM1WZ9fVjx5jrxuF2IUZguT6idTU6ASb1q7x2YwbeK1PzncwljuqT1fVsmUkE6EpSWbj6DjJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfk64LeUfkHunAV+4fQGqqN+VnY/FQQeq70oV4VmdgazU6AtXA
	tz2ZA06VzPDNwIyCtqBA+RnPg7bFGBNcJoM747zHvT3E7w+IU79Lv4fw
X-Gm-Gg: AZFdTZeDGipeWZ6N7Ni+d1D8QTzmFAtSQCtq+uJ+n6V1aG7ezPeUoC6w9RScekpv90g
	fp0rIck93aDVlVwJ5UkCdUZJqKxddIry01DjdEKd1+i1rOa6AOdQBrCKtnZmRKk5AyVArtZuLTy
	9A7bb9QqeO2F/64fvaWFRlI/XcwTVk4ntyr3x/vfjXNBBFUUxIZtiRLrobaDi2P8HDWTXqxZhHf
	xYO9Lm71+j4yl3Nu+OJlXQayRVnAw9+T1/sA7X2r4mSRoIczJbgG1eFQ19tmlUNVZNgLTDncdFa
	6Vy2fK7SZLDZ2uMNzFJ3zVoN1RUjfKjmtrVRWcaMBHYjbm1LwCmXrkGmX7xW2XrZgNXkzCSb9TT
	eY8Zo5/rbjIkeEeT89X8QeyZCMgZsvDz6wwTFWklaw4YpiI3zbfZxrsK9z+sGDjMe52JBP6bThZ
	Q+BJWBc5AMKASuRMJ1aFOreVkqnJWangL9SwSrpIxrK9HBj/1xhwHjam0qMdAFAnMiV9WzaJMG2
	xEOMc7etbPK1rwMfDFebTc6Ip2IZ5XPx2IkLLzyLpqnVWZIdkbAjzrrBa791PQfxPWycxblQ/Vv
	VW50NtcEgA7h15qK3GwAubYi7liODttq5bpWa+v8HT6z419bHD5bXrmFsv6Ty5xfroOdShcgFl8
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bd936c779fmr27956995e9.33.1797413546933;
        Wed, 16 Dec 2026 01:32:26 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm45428235e9.6.2026.12.16.01.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:26 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] pinctrl: Add MStar/SigmaStar pin controller
Date: Wed, 16 Dec 2026 10:32:22 +0100
Message-ID: <20261216093224.1123412-1-angelo.compagnucci@gmail.com>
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

I tested v1 on a Purple Pi R1 (SSD202D), with uart1 using "uart1_mode1" and
a hog of "uart2_mode2":
- the bootloader leaves all the mode fields at 0.
- the driver sets UART1_MODE to 1 and UART2_MODE to 2 in the same
  register, and debugfs shows the pads owned by the UART and the hog.
- sending 0x00 at a low baud rate, the uart1_tx and uart2_tx pads read
  low about 90% of the time (start bit and 8 data bits low, stop bit
  high), and uart2_rx does not move. With the mode field set back to 0
  the pads no longer follow the UART.

I tested v2 on the same board. I set conflicting mode fields from U-Boot
(DMIC mode 4 on the uart1 pads, SPI0 mode 5 on the uart2 pads), and the
driver cleared them when it set the UART modes. Requesting a GPIO on a
pad of an unclaimed I2C0 mode cleared that mode, and requesting a GPIO
on a uart1 pad failed while the UART owned it.

The DT nodes will go to the soc tree once the binding is applied.

Changes in v2, after the review of v1 [3]:
- Selecting a group turns off the other functions that hold its pads,
  for example a mode left by the bootloader.
- Requesting a GPIO on a pad turns off the function that holds it
  (gpio_request_enable), and the pinmux is strict.
- Drop <linux/mod_devicetable.h> (Uwe).
- Use devm_kzalloc_obj() and devm_kzalloc_objs().
- Add the files to the ARM/MStar entry of MAINTAINERS.
- Explain the family compatible and mode 0 in the binding commit
  message.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/r/20261211171601.2032235-1-angelo.compagnucci@gmail.com


Angelo Compagnucci (2):
  dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
  pinctrl: Add MStar/SigmaStar pin controller driver

 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        |  88 ++
 MAINTAINERS                                   |   2 +
 drivers/pinctrl/Kconfig                       |  14 +
 drivers/pinctrl/Makefile                      |   1 +
 drivers/pinctrl/pinctrl-msc313.c              | 918 ++++++++++++++++++
 5 files changed, 1023 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
 create mode 100644 drivers/pinctrl/pinctrl-msc313.c


base-commit: 1762b328e8cc2d7a5cebb3162b47ebddb6ceada4
-- 
2.53.0

