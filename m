Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267973;
	b=Qla9RNkm+U2f3gTeJaPH9G8kwTopq3VRF5qf8BiiVDiaG5ncLJ3DRoMRVWl/9L0HlZ3j
	 cpjbkcyjNImi1SBuJ3zMbmFLKocxh/0Ai2ISJS80R9+Cp3Yxtb89531c3z3MRGTxO1BKd
	 x0stoCKpWpadQjlBuB0IqF7Q34Nw4zmEbyHUuPP+uHb3zBVMgXeLsM7VGqUiPhahjEXdE
	 8HPJorEeNd4+p0XsAbB+iJmJ9tE9jbh6DFNLiCWQOoGy5RdcIKkg9J2VQszb+X/vuVtc1
	 sxYX3E6j5PLmc7Y661de4Ye0TJyTwprT3voE7KBzuACOQvb5ukWWqDvIsFDu00xRaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q2/iDW31MJtq/78bxd5SbtPP7SciDCda1XGrPXmVNn4=;
	b=KVRb+9r74jZhPQGnByxz1gsXY6qNnyklhN4fhn+v73y7Z2jqZUE5/VypLjT4XIWyKaJV
	 0GarKjVPcxfRePfOIoTL2XinupHN7BiitohmI9h1D/9hYmjgQ04vqsXMFD1Yt4t+IcgiB
	 lqTTeFZ6jowxelFf8WLxCXV9u2QunmReA3E636+Do7mh3MTvQ+W+S4CusKLO/ninCCe84
	 FUN9D+bIOdVrN6NhF6D+lLZb4TGA+QAGQ/qTmtvDVOb/HucuQTgwSEXsalf+hrdHQxLCc
	 UEiPrMDeSr5Oox3BysSLHePb5+HPIkIdNlFcq/QzOEkezZgidO7VPHTJOcUbZkDxBNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBNv5bI7;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33260606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33260606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBNv5bI7
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so2624531f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267970; x=1797872770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q2/iDW31MJtq/78bxd5SbtPP7SciDCda1XGrPXmVNn4=;
        b=XBNv5bI7vn497SyqCyFcTp62HJwDi0UBpkOmtm0qOsmoC87XoBYukez0dSrXvWZtd8
         /9Siatl21y1JJ24w9R/T6M536kkNQLxBbEz9rxDs5eqdQvQTKUr1UWueD0V/S5Ng02ql
         9osTgEC2NGT93QJDNiWptDFxoyqbj6gX7tttaNrl7HoAY1ZB2/MmlYvW3vTj1WFazMqa
         HDJStZcraDSMXWAzxgDH0Zxj8AQB9Ik+ajPXhpmBRFpxj8BwOLbOMbKt3S16HkoaVaV9
         OkPromJP32IR85VPupHFkpuJdslac/XPMI3aBfqG8ngg3v+YFh4AnVfaNgZZO4AsZLtu
         zyvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267970; x=1797872770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q2/iDW31MJtq/78bxd5SbtPP7SciDCda1XGrPXmVNn4=;
        b=KlRC+de92UccczjSiNbkfe8KeUzXNRiBxDCJw4jf7o1gPbjDINI1RLe6a7pLj+tFJP
         rrDVurnbTapFIOO0YFsJB1QF2IOBdYBzehItRY9t7SuL0zJY3JaNVKkRQcj2HsDYkPGg
         t18j14Q7BgCzNefqoZPJ5aLlieS8tLDunAG6lIgnUy0dGWt3o3a84pWjHhzxKDJCuZut
         0tSQ5DZ//Iwwr4Zscj1OIwHC9u8ZKlgMhU+UqXh89N/MXi9HUAaYl5QFHYHUp3gOHLti
         fC7XUtOX1iE+M7F3eF8APJX4LnkD18Ne2KdOly/ZqH1vdYrZOjncZiOT+T09dHcp2o4j
         xTwg==
X-Forwarded-Encrypted: i=1; AL+hErHpGtpqF0eR6YtzXI2LD4fYMy2SejxkLnTKX0kPYMZnwUjMDJDhWbBxyD1JLUYZwuzsJJeu44dNFs5BRvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8J8QDU0k8VYOqgHk6223AWX0D+eycByxHJpyOpytfTyyNNrdbk
	qW9vYe9A60950jzhLW8Quh/pa2ZVCfftNtGBYutJH27DzOGWzxrPPVM=
X-Gm-Gg: AZFdTZeBq1Gbd8eZa8c/sYhOIHsaT0auSTM8i79isFKQmPIoCxIBpm2Yf4SjGZgZ08N
	7t61OJyONk5tT65nCf7K+coI0q9NHd/hh2yUwnJj+2OLQ7e7Mk3L/3o/V+oAYdDmMa01poCnZeU
	JDN+FQML0To7G2EVZEotTp92OQvaWRnKEB77UysqbGAzvW1xctR1zNDfD3wk+FKPzbV9y+TarBT
	IZiIiuXe6XmiCkeGaVVP07hAsfu/EXCGfoDdmraeHHqhBBS2oRtuj2uTNA++6aSCLc5Oyvz4kNr
	MloNeCniMPBYcgOIDSYBozGFCDDc69fkWn8d8Up41sYXtc+Q2f8/9piKor28WOQ6knjSbOORldy
	BTzdAAIlnWfcEWyvGAvCNDnvuMR2phh0hHTOhbKaxSY+njcCkJWJH2O0M+ORSFSIWsEbNqdV4Df
	YgyMHryXH955qqspwgkoPvh09CwQdbGl05Bq+Reo2TOfDPeFV1hd2JV57Rd9u+hwOop8+fY8AZy
	tI8svvGGvI5t7OWJDZZrnmS049oyuSFKTmtlxEkuRtI+4f4cgBLHK58cbW9do5b0zHud2J8v5ZX
	qhgtQf1OUvf8WQWg1upL6ovJqAYJ9/KzuqCHk1hGDL2Y6cx4AdM8tGPpDomdFQH3gD1nu0WU
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr131756735e9.28.1797267970374;
        Mon, 14 Dec 2026 09:06:10 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:09 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 0/5] gpio: fxl6408: Fix regmap ranges/bursts and add PI4IOE5V6408, reset, bias, and IRQ support
Date: Mon, 14 Dec 2026 18:05:58 +0100
Message-ID: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

This series fixes regmap range, burst-transfer, and cache-init issues in
gpio-fxl6408 and extends the binding and driver to cover its pin- and
register-compatible second source (Diodes Incorporated PI4IOE5V6408) as
well as the hardware features omitted from the initial minimal driver:

- Patch 1 fixes rd_range/wr_range exposing reserved even register 0x04
  (and omitting readable 0x07), disables unsupported I2C burst transfers
  via use_single_read/use_single_write, and drops num_reg_defaults_raw
  so regcache_hw_init() does not raw-read reserved/clear-on-read
  registers or snapshot pre-cleared values as hardware defaults.
- Patch 2 splits fcs,fxl6408 out of trivial-gpio.yaml into a dedicated
  schema documenting reset-gpios, vcc/vddio supplies, and interrupt
  controller properties, and adds the diodes,pi4ioe5v6408 compatible
  with fallback to fcs,fxl6408.
- Patch 3 adds optional vcc/vddio regulator enablement and reset-gpios
  handling during probe.
- Patch 4 implements pull-up, pull-down, and bias-disable pin
  configuration via gpio-regmap's .set_config hook.
- Patch 5 adds rising/falling edge interrupt controller and PM
  suspend/resume support using an immutable irq_chip and gpio-regmap.

Hardware-tested on a Diodes Incorporated PI4IOE5V6408 (I2C register
access, reset-gpios, pull-up/pull-down/bias-disable configuration,
push-pull output, input status, rising/falling edge interrupts, and
suspend/resume).

Changes in v2:
- Patch 1: Drop num_reg_defaults_raw (priming OUTPUT in probe) to avoid
  raw reads of reserved/precious registers in regcache_hw_init() and
  ensure OUTPUT_HIGH_Z is always synced on resume even if already 0 at
  probe time.
- Patch 2: Drop redundant "#interrupt-cells" dependency enforced by core
  schema and pick "^.+-hog(-[0-9]+)?$" for hog patternProperties to
  align with dtschema's schemas/gpio/gpio-hog.yaml.
- Patch 4: Initialize both enable and pullup to 0 at declaration in
  fxl6408_gpio_set_config() to simplify switch arms.
- Patch 5: Replace regmap-irq with a dedicated immutable irq_chip so
  INPUT_DEFAULT_STATE is updated while masked and INT_STS is cleared
  before unmasking without dropping pending interrupts on other active
  lines; drain INT_STS in a loop in fxl6408_irq_thread(); add
  fxl6408_suspend() and harden fxl6408_resume() against RST_INT IRQ
  storms and transient INT_STS latches; include <linux/device/devres.h>
  (and explicit IWYU headers) instead of <linux/slab.h>.

Gianfranco Mariotti (5):
  gpio: fxl6408: Fix reserved register access and disable burst
    transfers
  dt-bindings: gpio: Split fcs,fxl6408 from trivial-gpio and add
    diodes,pi4ioe5v6408
  gpio: fxl6408: Support optional power supplies and reset GPIO
  gpio: fxl6408: Add pull-up and pull-down bias configuration
  gpio: fxl6408: Add interrupt controller support

 .../devicetree/bindings/gpio/fcs,fxl6408.yaml |  96 +++
 .../bindings/gpio/trivial-gpio.yaml           |   1 -
 drivers/gpio/Kconfig                          |   1 +
 drivers/gpio/gpio-fxl6408.c                   | 564 +++++++++++++++++-
 4 files changed, 647 insertions(+), 15 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/gpio/fcs,fxl6408.yaml


base-commit: c6d8ebd7324cefda867a701b4341605b681aa3f5
-- 
2.25.1

