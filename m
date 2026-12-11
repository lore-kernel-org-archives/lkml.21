Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022146;
	b=aMoFg+dsLs5kJCcWx+UX84t+XKQ69tjR65ckBqZrZc+U6tbvuKLbvZmkkI6nEUm1dlaO
	 u2KFxMejREJHlDScuLc8wDGu5hTM+ZSyxP1iJFpFaQxyUXMB1EG6sx7c23Zc5OXxjvM4+
	 YRzhXpomuwR3E69nl/GIm97LRgDJppiUYnHnjiCz1AlEK0ns3w51Y3/Y6ft2yvOXs687A
	 ptUiIOwLvBBigG7nI9hxGf1w9Yt2sBHT/tuFOs/GssdwS8Ee9+XUbk/5Dg+uvTmsiPvJP
	 K/dJ9+qJAT1E8iVkHvsToC44HbIPYUKXqKnw45wANIP/UxrQxQdDhJXTwtF7b/vZZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
	b=jhn16J/uUKznVZSNr9TNm0IWtToSq/toG2ic/T59FocvtcXlNdf+SdaV7emLhZspfECm
	 kqxi9ke9v2RV6MZXX5uzrBtNBHahx6EThH6W9VgjlSIi8hBX7U0tuENQ0xt8YTGo3TUi2
	 Im3XZtoFJ/YZlHC0hud9j7xAE15A9vZ8jx9WyWkY1Hc42DhXmW8iKrK3ftM8tv/fUm7yE
	 XGHCkNZze6Iy8574uazGCksQaXoHAHg019Nasi345FLwQ17u4JMMWLH5tUT77mb0p6IHc
	 DFIJEfGW4dPWWsRickRQbYDDX0j5Gd5/s8C4eSTfs5lYtI7kjhPDmccVkPN4ZBmyx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBDh8Wla;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B684606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B684606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBDh8Wla
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso9984765e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022144; x=1797626944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=jBDh8WlaYPOyo/DRtpEaUY8c5fETbGSBdMWCfFeySZcvDOz2h4RdNCl8hbjM55DaLr
         cZEMP15SHOFSUrWbsuvMcvWEhiSNosShJoYvD/QX16UA+V9TfUxD3SWTCRyRKKCm7fg3
         Vshm+x7mk3ck7un2nqruTbWv4frP9EaDApI8yrmlKex49LzPS90FakYLuY45GVxFHJXy
         xHED8SFLbl+aTPzueCrFqNKpgKCwRxSQGsPWtgCKnFo3JoiugL2RdM7Fey5dL0Hbi8MS
         VtEHL4tlnkNfhu3mh8L1FuyxSe9t29rQH9kb1c4gQ682RoEhgzMWjP+sksFIyDgTAvVK
         t3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022144; x=1797626944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsuZp7u9AnYG/8askYsxv54R5n8vbjaTDLNb5ASvVfA=;
        b=p7Hj6g+iM6Z/hn70Kp8h5bK3LV4Gj3+kaKW8WLk/B1CwJjHy5mbCMmqv614xWZZbMr
         LYU/0KsR8fqA7gLiQ5io48eupLr4y1yFzqE/QwnWdVKzPqCd7Yn9HIMlh2PsJYZBnnBg
         IvvSOLdgxSqNeNJpVCWN6vSM6POsyDvgSjwkS5BBaQMq1+IENSxDmR27oOBO5Q9GJ/ch
         k/mv6h5JTuMBMn3nAdDC0EY2w30Bp3vh3t74Delg50584rxNhyb3uNyI/n2r9hn4Mhh/
         MZ8kUuXIzOpAMd/UQvpJydYEIlO0Mngv4sXAFbuQsPArpEYM16Yi+bPhnaZmhhHvLKDh
         s9Pg==
X-Forwarded-Encrypted: i=1; AL+hErGr/AhZ1r2ndtElsKT3VeSwxtSJO/tfMQstxPpyTbFzUnH/nev4fqrQo8SEVlwCdeQS2YTUu7tnKdWSBRI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g9RjmO9puXduFtu/c9cVUEwAlUjFTkagTSIy89cXzpurkjJDy
	diMYOzaXGBb1KMFwqt6KRBMZEjGi605/qxSwYKqqRYWM4+pzwJ787C7O8RSND6MXVz0=
X-Gm-Gg: AZFdTZeDBtRvGjgjlFSERdr9JZzUi3pm+s7plTvi6Ha2roYScZdMm/z3xfZgMcty5N2
	qdA+ht7KC/IU2jpk+8Ke1FvIDM1ypa7Q4h8xKrLNQIByrHlp/soiuLIskhU6Hvc3yxerWZhi0Pf
	rGvkC9aMLDslq/ieOk74ZyEKeYRm3slQNUZqPOtNuV2hz2JCG8gnkqrwwckomRTJj8AFdezH6nW
	moSqKPJdg/TAtcfBaBgC89mQkJ857MzRkx53aG5HaWCts2picEikxO27tsiSrBxnsQulAvbr7ny
	Ry/5IR1T0lpSzqk9aRd50QS0/1SPhbIK3kAlnPqGpcFMNNRw7h+c5x96Sk3n5vzeq0xLPdT4KLW
	QXOc6CgTHm21rZzeqCnmwpG+8OWbIeLgZFPwTjrOMKYaHyGsvNZ0ty3P9ejm2n9MaYpnLXqZBha
	QAmTy6JR1rNTHKvZ7UOes6JBR4Aefzt5v3xQk6gX5Ii88Y1nlEAf6AmVfHSuH7PUCGy+drmjYEs
	3fy3ck69yVCrlNx7H4C6VfHyanBWFvTL6ZnrD80V4dHk1W46k8WeRu2Z2TFhcx9+mugwLqetBGU
	2hZekaapIk7xp8sljvCTcZc/VkHkuAihvOCt3Uiyr2XpU0XPp20=
X-Received: by 2002:a05:600c:a00b:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc27babde4mr76802355e9.33.1797022144406;
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] spi: Add MStar/SigmaStar SPI flash controller
Date: Fri, 11 Dec 2026 21:49:00 +0100
Message-ID: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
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

This series adds a spi-mem driver for the controller of the boot SPI
flash of the SigmaStar SSD201 and SSD202D. No driver for this
controller is in mainline or was posted before.

The controller has two parts that the driver uses:
- FSP, a command engine: up to 15 bytes out, then up to 10 bytes in,
  per command. The driver uses it on one line.
- A memory-mapped window for reads. The read opcode, the address length
  and the data bus width (1, 2 or 4 lines) are set in the QSPI
  registers.

Commands and writes go through FSP, split to the buffer sizes. The SPI
NAND core already splits page writes into random program loads (84h),
so the small buffer is enough. Reads that fit the window go through it.

The older ISP block of these SoCs, which sends one byte at a time, is
not used. The vendor kernel does not use it either.

Sources:
- The datasheet [1], table "QSPI Register (Bank = 17)", documents the
  read opcodes, the modes and the function settings.
- The FSP registers are not in the datasheet. Their layout comes from
  the SPI NAND driver of the vendor kernel [2].

Tested on the Industio Purple Pi R1 (SSD202D, Foresee FS35ND02G-S3Y2
SPI NAND; the chip entry is in a series sent to linux-mtd [3]):
- The vendor UBI root filesystem attaches read-only (0 corrupted PEBs)
  and mounts read-only. The md5 of several files matches the running
  vendor system.
- Every partition gives the same md5 with spi-rx-bus-width 1, 2 and 4.
  Reading 235 MiB takes 68, 49 and 40 s.
- Erase, write and read back of 13 MiB of free blocks, two passes,
  pseudo-random data: no errors. Write about 1.3 MiB/s, read about
  6.6 MiB/s.
- A warm reboot after quad reads boots normally.

Only SPI NAND was tested. I have no board with SPI NOR on this
controller.

The controller has two clock inputs. I checked each one on the board by
turning it off and by halving its rate:
- The SPI clock, from the PM domain, is the flash clock (SCK). With it
  off, FSP commands time out. At half rate, reads take 44% longer.
- The clock of the read window, from CLKGEN. With it off, FSP commands
  still work, but a read from the window hangs the bus. At half rate,
  reads take 8% longer.

Neither clock has a provider in mainline yet. The DT node will go to the
soc tree together with them.

[1] https://eaw.app/Downloads/SSD202D_Reference_v04.pdf
[2] https://github.com/OpenIPC/linux/tree/sigmastar-infinity2m
[3] https://lore.kernel.org/linux-mtd/20261211103629.353092-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  dt-bindings: spi: Add SigmaStar SSD20xD QSPI
  spi: Add MStar/SigmaStar SPI flash controller driver

 .../bindings/spi/sstar,ssd20xd-qspi.yaml      |  70 ++++
 MAINTAINERS                                   |   2 +
 drivers/spi/Kconfig                           |  11 +
 drivers/spi/Makefile                          |   1 +
 drivers/spi/spi-msc313-qspi.c                 | 391 ++++++++++++++++++
 5 files changed, 475 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 create mode 100644 drivers/spi/spi-msc313-qspi.c


base-commit: 10eb184050eeae1661a69eb59b8094633d1a9e94
-- 
2.53.0

