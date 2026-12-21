Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873846;
	b=oQ0POBpAwbPyER3EnIv+svUuxx/MK/2XeH2r8CCykAHw76RsRxJsg+fMgXIR2MfZVjRu
	 Ryhiweo49MDJSwnDQ99CPoGKSXWdtP3cQ5FeMLi64URvHORSd8wbYKnb+hlvQf+GHZMP8
	 WPI8YaVnXdMMHl1NCVfVB0uiR9VunoHx+g7/Jl4B12vruEkQ2oPSmR4IbvgF7Scg03xev
	 Jzrq2xPdgDfEPuod8QW5CtlrGnQndR0G+Ds3hIFqnB4ikJpTGsxs/FDr0Nrc/6u3UClsI
	 3z31gAiUsK66nlxwZhlQj4wACifDA+KDs56sQ7f9ZLSg+xOU+vIea447vfO/7Y3Q22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
	b=BW6CNwrDkMWi4rQAYWvcfopTC2NpAlaejUVi78iH6h2D5S79byYMx+5ibSxsZqwL/3JO
	 urjLVrTgzRhXm12LV7dDNIwyUzaJm1y7gr140Hx4TMqq5nzU6yWMw9Z0O1+Mfxu59mq3A
	 TVPOnTNPeywD7CeU1JaOqwsS0Nny95l/p21itp08VN3qThXV7xD2Psj4NSN0PXJ4gt2iX
	 r0PS57wybfPDRQMd3UXEqaEfm7IPAjZoiOhE2JVCirRlJfsEJlzxFb51fVPbtjLHPnIdO
	 eFHpSW9khN0OKTBagRJx3wYZV2oFz1+GhiF+t30lQlyDZrQFdpo4A77GHUBTeCTMXfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pOOEe/GJ";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A88860C0477
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 17:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A88860C0477
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOOEe/GJ
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2108311a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797873845; x=1798478645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=pOOEe/GJbVeGHV/NnaWnn1PbHmmx9YU7ZmnxyxfcKVxka2RLnszzbHsqjOXJqz6H1Q
         S9GpHV1KI4KXigfiAhZEC2zc8CP+PQENUH9bAK2OxVNS/1Vg7trDSyppHV1JWZQOno3W
         UzuqWFJ331wHGz3Ms8DeeJ86LUUpcehpVJrY9dUpv9U2HyOqD0wjznLkbUDJgb5Gatg1
         i3NrYpNBrJnO21ffuzQizUugv33U3NV0nIn2n24fY1Hlbf+7Dggw56YZ+tIOIFunIP61
         2auTLXmOvXPkKMh1pFZxoDLbrYcf70c+8Ino6g1BL7IJU3FheTeY5X/LQ6cpIvxwTyFI
         kMow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873845; x=1798478645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oovwGNEbm04Jgs1EXR442PFoM22okVArKSyQ6631M6c=;
        b=FMEqZkIUCVTfLXfk2FecFTlFdITH0mjZsq4VJgAOKi8I2A1FAzYHTIAJ6xLe04Egaz
         grOkkAHW8/4OlDnPK0JGYtlZ2PtO+XNFihYK94LWfOQueztKSbGm4EDhJw1lZIeVybdJ
         oTWYoye504b6J3w/65zk1alQHn8n8DQc4cLJiAwIDVmt1eoRHM2VdU7etMUS82ipGE21
         mx1qSxOtrcSJSw6sC++PsB/smawWsDnA7NFPSL80Vkiz3odLi+I2eH9CNiPLVvoA58ws
         Jcs+iiAzmxY99TAzpXXWdB0vEI5HfprpKmJxaXfUqm1hdaB9d8IYGa5sc4egEQuW7kVY
         1Fug==
X-Forwarded-Encrypted: i=1; AL+hErGsYNCyjhpGG8u2kzNEU0nKoi4b0F55+mQcQX3OfqDhFg0kur9aEVsekbzXlEf1VZQOoj2S2NKsPVYRzF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0Vls8zTkL070/xNNTrHg6oFiZp+djVsUs7LxQ250WTQk6D9f5
	1Fsw9PVy1WPwCfUy0ldOtJ9I9wHujsu+adAVvPv1n6Oi0KH3aQunqaWO
X-Gm-Gg: AZFdTZelJhvA2FiSyV5vAOX0O6cMvu+xtwGdAO6FchcE9EN1HSys7IKJ3TlUbjJb9pg
	X/k3QO1EZaeiR6j9vt2UUMcioajmyj0ahX/xtziSmDl2bKuLBokuGPdk7q2IFaqexmNnBX6eQK4
	xjjIHXftKo6fpKFBgnSdJ6pChbO0TPIfXN3UwOeN/V5Sma3PREKe0t+4c2Qu0HRxnwwIWcBk8SZ
	wWI9Lpq4aXTMqp3J6ucmTpqoKfhDj1zefklqsj3SmJfC2lzGz77c2klZA8HNe4HOr6va6eOpBk7
	KClNq4ntMAzcTl6vpEgsdD3C6A0G0SyzKg5VYhZPbGEUdyC7z9Auu/ZWKBoqU4WLB1Dr36Oa1qF
	uAQAd+lq8Gp38/De4af+f3/usFbl2If3nhOG0VBzmM0p0UNgdzys2oBZZ219acQwcYpwAtuwVUs
	EoeJ9gS4aoF30K49zj1LCDcwLW9ol70R2xOn+DQ9KFRitF5N2I3x4Dtvv/CQvXWAuvzNY8mnGhU
	SgIEnT09Nlr8F4D4tgoK0dr+AbVFwNIzzO8xmF1h6bgcV15tDiBMABf+8KZTTrm4qdfvrASfJsG
	R4c7cuHYnJPlgmPoQCspF43gUMDuSVf4qv2LxmTtGjiyY2mN7iR8IuHFh7JpyQqUX+g1u0miFQU
	PO/3AbxShlFpYo6M=
X-Received: by 2002:a05:6a20:3d0d:b0:423:25d:dc3e with SMTP id adf61e73a8af0-42cb808086dmr7529092637.71.1797873845213;
        Mon, 21 Dec 2026 09:24:05 -0800 (PST)
Received: from localhost.localdomain ([182.8.41.239])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm2516541a12.26.2026.12.21.09.23.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 09:24:04 -0800 (PST)
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Igor Korotin <igor.korotin@linux.dev>,
	Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Mark Brown <broonie@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Markus Probst <markus.probst@posteo.de>,
	Bruce Robertson <brucer42@gmail.com>,
	Shuai Liu <847807867@qq.com>,
	linux-iio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v9 0/4] iio: position: add Rust driver for ams AS5600
Date: Tue, 22 Dec 2026 00:23:53 +0700
Message-ID: <20261221172358.4635-1-muchamadcoirulanwar@gmail.com>
X-Mailer: git-send-email 2.50.0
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

This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
position sensor. It also adds fallible I/O, SMBus access, and the IIO
abstractions needed by the driver. The driver exposes raw angle and scale
through IIO sysfs.

The internal I2C register interface remains an interim approach while Rust
regmap abstractions are unavailable. Following the RFC v7 discussion [1],
the long-term plan is to migrate drivers like this to regmap to avoid
duplication, using this internal interface only until Rust regmap support
lands. Feedback from I2C and Rust maintainers on this approach is still
welcome.

Thanks to Andy Shevchenko for the v8 review feedback, Joshua Crofts for
the MAINTAINERS suggestion, Igor Korotin for reviewing Patch 2, and
Markus Probst and Bruce Robertson for testing Patches 1 and 2.

[1] https://lore.kernel.org/all/20261128235858.39e8e5f6@jic23-hlaptop/

---

Previous version:

  v8: https://lore.kernel.org/all/20261201165508.39336-1-muchamadcoirulanwar@gmail.com/

Changes since RFC v8:

- Patch 1/4: Add Tested-by: tags from Markus Probst and Bruce Robertson.
- Patch 2/4: Add Reviewed-by: from Igor Korotin and Tested-by: tags from
  Markus Probst and Bruce Robertson.
- Patch 3/4: Gate `pub mod iio;` on `#[cfg(CONFIG_IIO)]` to support
  modular IIO builds, drop the redundant `<linux/iio/types.h>` include
  from `bindings_helper.h`, and add `rust/helpers/iio.c` wrapping
  `iio_priv()` under `IS_ENABLED(CONFIG_IIO)` instead of accessing
  `priv_` directly.
- Patch 3/4: Add `IIO RUST SUPPORT` and update `IIO SUBSYSTEM AND
  DRIVERS` in MAINTAINERS, make `IIO_VAL_*` constants private, derive
  traits on `IioVal`, and document its fractional value ranges.
- Patch 4/4: Drop `IIO=y` from Kconfig, align the driver descriptions,
  derive the angle mask and scale from sensor resolution and nano-scale
  PI, use `pin_init::zeroed()`, and add `drivers/iio/*/*.rs` to
  MAINTAINERS.
- All patches: Drop unreferred Link: tags from commit messages.

Testing:

Clippy and debug builds (`CONFIG_RUST_DEBUG_ASSERTIONS`) passed without
warnings on ARMv7 (`IIO=m`, `AS5600=m`).

Runtime testing was performed on a BeagleBone Black with an AS5600 on
i2c-2 at 0x36:
- Raw angle (including magnet rotation) and scale reads via sysfs, and
  ENODATA when the magnet-detected bit is clear.
- I2C bus disconnect returning -EREMOTEIO and recovering on
  reconnect, plus clean module removal while in bus error state.
- 10 concurrent readers, 20 unbind/rebind cycles with concurrent reads,
  50 rapid unbind/rebind cycles, and 50 module load/unload cycles.
- Module removal during active reads and with an open sysfs file
  descriptor, and writes to read-only angle/scale attributes rejected.
- KFENCE, UBSAN, lockdep, and kmemleak reported no issues (KASAN was
  disabled because 32-bit ARM selects `HAVE_RUST` only when `!KASAN`).

Muchamad Coirul Anwar (4):
  rust: io: add FallibleIoCapable
  i2c: rust: implement SMBus access via IoBackend
  rust: add minimal IIO subsystem abstractions
  iio: position: add Rust driver for ams AS5600

 MAINTAINERS                     |   9 +
 drivers/iio/position/Kconfig    |  11 +
 drivers/iio/position/Makefile   |   1 +
 drivers/iio/position/as5600.rs  | 201 ++++++++++++
 include/linux/iio/iio.h         |   6 +-
 rust/bindings/bindings_helper.h |   1 +
 rust/helpers/helpers.c          |   1 +
 rust/helpers/iio.c              |  12 +
 rust/kernel/bits.rs             |  29 ++
 rust/kernel/i2c.rs              | 243 ++++++++++++++-
 rust/kernel/iio.rs              | 522 ++++++++++++++++++++++++++++++++
 rust/kernel/io.rs               |  62 ++--
 rust/kernel/lib.rs              |   2 +
 13 files changed, 1080 insertions(+), 20 deletions(-)
 create mode 100644 drivers/iio/position/as5600.rs
 create mode 100644 rust/helpers/iio.c
 create mode 100644 rust/kernel/iio.rs


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.50.0

