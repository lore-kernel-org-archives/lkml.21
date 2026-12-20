Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743156;
	b=NjXKTzAvZtcvhWkQNIUPtH8WTa3a/5rYkpRCpHb+/AXD9e2UB7DiZDvIlICjWiYAR3Yu
	 6y+FOeFqQrga433VTX5VLnmqHg1XDGNy6yztRH2VUmSjg+T0Kbscajy2S+wn/Nw0sn2p/
	 sziEKDDlM7Kzj3H41NZlGNQFMbg3bcTqCscuuL+tpIVih8iFsNnQjIO+IfahWQN5MFQBR
	 EMQEervHahZdBqiQjz636IRh7S0FSWNmli/9DkEMlF5AFHOFPvPm/OeLmRPiPvlY+hUsf
	 T5iA9wk84gn8B16JdYTRtv+K13Abf7sHHgookv5jjMwunXkr1GKFaAXA1yXDlXfbnrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=97arv8wFlB1jzRC/WNC9FMhRBdseiXrbkXcE+qMZuPE=;
	b=bpy61sxEM7y1iyCVBWslO2jD9Jiq1L3PJQq4xIubTjgAhr2o/Xr5x16uiKC2j231GdDe
	 l8LQXEkF1caxzYMThRBjDbLudn2TdHQ4VNWk4AJ+NB21sT7bQuV0vCTayPHA2GaYVu7RT
	 WVwYXRL8tj0i9l1PY6s7imFMUn8Mj+YKAMwdNzi024xXX7iF4kK5V+HFsQ3jEwPi3oI5c
	 h/FW70hUJz8ZFlJnY6T31G6VfpGGDKyNM4U3a1TSpsoRKCecfaZPXlekuULhu06pTDsYf
	 7mlLKyHEsjvDNRRuC1Vd5AGFJ/KX6yGya0KUMkvh+Sc0wCqXVq5BUKWbwbVYG55BfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaV5vMkl;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD6D606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD6D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaV5vMkl
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f3f8e00920so9285015ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743155; x=1798347955; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=97arv8wFlB1jzRC/WNC9FMhRBdseiXrbkXcE+qMZuPE=;
        b=JaV5vMklIKt7L0vQmH20U2tUubVZfTC8Z71l7tK/RSh5E+j/xf9JkhbNKfnoIwnLL6
         D6wfEO2b99ZoGqWOC7sP3OpQWDVgntp+OfjxxU+dCxIWrCEFhTtgDdj7VaoLXhHn3rck
         bQwx6q30TaQswidkmypfNRpb0B8KTbQXs17XocSU/6voLwv/h4tqoHOuWShsxEvdq3ft
         X8syOA+viPJrZ1IqLArOQQxyBBVSetrmxuh3WzumIqFCgEdGvjDMId01rdnClUpKfNny
         cMbmA4AM3XiLvaYBC/JNzUckWcu5Ds+wrCImzrG+tdg6sju2/T34k49L1kRaQTzcmJ0D
         mj4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743155; x=1798347955;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=97arv8wFlB1jzRC/WNC9FMhRBdseiXrbkXcE+qMZuPE=;
        b=Lo7HGcJVTB6nD6rgNtwf0gzrfjw7OZXuSs763+mkjQYpm3xNkzpcnk8qRKbaaRHUNY
         Z9BUH+p0B42kJL3E04MBuG0mg1wI6wNMrR5N4fnPFXmx8qMs7ZJw3+LrazQeWCFt7+0S
         497xtnwG6rYAB5Z3bfG6EpRE+pRmpVra9V+b7W2SVoy2qM/h+MPWD6M7nzdeZgyBeJUr
         TLjOFkd++5Kt6X5jx9iwT6J8ig0bxT5GixFACQDairTv4wZc8rlAy4QdYitQZZcp4mM7
         /AkJjs5Qii9tFaZGD8IUvzsedIRIJkn66T+bYvS7H4qAVPZuue5eETs8lTFF7ynpPGpR
         yuJQ==
X-Forwarded-Encrypted: i=1; AL+hErFlsXRp1Op6zBCBG5ZbU4MkKVneZBdMKAylf9J7ABdxmWrNlEAJJqruyB4AqUnY9R99VMcA8UH/lqqfwaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEyfBU7Ob1ud25s5SgLaqWYGuzEcROHXQ8kgaVPoTfU6V7PBve
	QD3PRtn9kbSDrpriTZqVLiq/Y6AZ3dPqkDuQOrl3NljOdh+pBAW/GGom
X-Gm-Gg: AZFdTZcp/HO36WnBmd/A3xwG72CwqtYxHh0jdDeCfiPWHB8e7yXWckCzfO0PyRzNVxl
	nllt1AbjKG8FbuLtuXrnVY7dcUdMJW9dEJYKW6t0nijzmJogPt2YVWyJIf1D+tNNoKmNBz4/INU
	ANsfFZQbcS6sL/mwLPAZJSS/OIKrSdDhtawaIr3TZe0xZkcyJ7Qq6OqYi8BB1ACMbiXHyg3Jq24
	arUN7Y3WJ3b/Xku1lUJXeL2AoNulY1XjQkZViFQFvZ8pUvu2B3PAcaLAwYBcFaCkTHWwexy2ysc
	qTmoW61O5ix9gfVOSPGGrM15OgENgXye3GZ/1QklazU+BJA18Cc3CSH3Usc+daJFgR7S6C/MMnm
	lneUwpkpHEv+G8A/UPEmjR0dMAemDcZEMN0efzX/qhlAZm5C75Ngz98uvmYzgSMRUNJe3dlM3LS
	pP9SRxZwBhRJY/wxOCxpjO4PelSjpqw/GFPwJO8NxVCvqffF8TtUxW4Qn6CQUdkJorIkGXEgSUi
	h1soVqjWzPsbu+QLvcbvNjqATvpuMSnIw3c39vLf+bO4oxxQwfm5Iq0BrUbVyXGyJU1yoUgINVc
	QzPOFEy3MYyV0VthIVXQdPy3i7zjKbkd7WS3AYpn3WQcboR+AA/edUfgUrLyIyw3SxvOJqdD99X
	hQENvZtX7iW9ckQ==
X-Received: by 2002:a17:903:3846:b0:2f5:9f70:4eb with SMTP id d9443c01a7336-2f59f700972mr13776705ad.20.1797743155015;
        Sat, 19 Dec 2026 21:05:55 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:97bb:12c1:1453:27a7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm1635655ad.40.2026.12.19.21.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:05:54 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Subject: [PATCH v4 0/2] iio: magnetometer: add Infineon TLE493D-W2B6
 support
Date: Sun, 20 Dec 2026 10:35:38 +0530
Message-Id: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACJiJ2sC/13NTQ6CMBCG4auQrq3pzJSfuvIexgWWKTQBMUCIh
 nB3CyaCLr9Jn7eT6Lnz3ItTNImOR9/79h6GPkTCVvm9ZOmLsAUqTEBhJoeataFCgraUObwVmJI
 Irx8dO/9cS5dr2JXvh7Z7reERluunASr+NkaQShLqhA1wQkafyyb39dG2jVgaI+4cwuYwOINFy
 nFq2Wbm39HmcP8fBQfGWa1dBkQ/bp7nN4Bp6OQOAQAA
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797743149; l=9119;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=M3iZ0WANTKRrU+k6xJNjI707OLXEqPAiFa8qtww/OpA=;
 b=gT8+FMvqTmLXBn/Q+bRglOS0oRfauFw/vHTp3DCxceFtMBABrBZtYoE1anTh/g5szxDnpom5k
 2JOFqoSolIGBkKhFsrcJMDokH7kTeW6AUMrdQNkd+hj9T3jZYB2DsIi
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

This series adds support for the Infineon TLE493D-W2B6, a 3D
Hall-effect sensor with an I2C interface, 12-bit X/Y/Z data and an
integrated temperature sensor. It was tested with the TLE493D-W2B6
Shield2Go board (variant A0, I2C address 0x35) on a Raspberry Pi 5.

Why a new driver
================
The TLE493D-W2B6 is a second-generation sibling of the TLV493D-A1B6
(drivers/iio/magnetometer/tlv493d.c). Only the X/Y/Z bit packing is
shared; everything else differs, so this adds a new driver rather than
extending tlv493d.c, as agreed with Andy in the RFC [1]:

 - Writes: the byte after the I2C address is a register address that
   also carries ADC trigger bits; tlv493d writes a raw stream starting
   at write register 0.
 - Reads after reset: the sensor starts in a 2-byte read protocol that
   Linux cannot drive, so the first access must be a write that sets
   the PR bit to switch to plain reads starting at 0x00.
 - Register map: a single unified map, 0x00-0x16.
 - Mandatory odd parity bits (FP, CP). A wrong FP makes the sensor
   release the bus until it is reset, so FP is recomputed on every
   mode register write.
 - Data validity: a Diag register (PD0/PD3, frame counter, bus parity)
   instead of the channel bits tlv493d polls in register 3.
 - Temperature: 10-bit, with a different encoding and scale/offset.
 - Different power modes and update rates, and a selectable short
   range (X2); the A1B6 has a single range.
 - A dedicated I2C reset sequence.

The other Hall-effect drivers in drivers/iio/magnetometer (tmag5273,
als31300, si7210) were also checked; none share the register map, the
write format or the parity scheme.

Scope
=====
The driver supports master-controlled single-shot measurements of
X/Y/Z and temperature at full range, via sysfs and a triggered buffer
with a soft timestamp.

The temperature has 10 bits of resolution. It is reported as the
12-bit aligned register value, so in_temp_raw moves in steps of 4 and
the scale and offset follow the datasheet's 12-bit LSB.

Not supported yet (possible follow-ups): wake-up thresholds, the
built-in self-tests, low-power and fast modes, sampling-frequency
control, and the short range.

Testing
=======
The series is based on iio.git togreg and build-tested there. W=1,
sparse, checkpatch --strict and dt_binding_check are clean apart from
the Datasheet: tag line-length/link warnings.

The v3 and v4 changes were build-tested only, as the hardware was not
available for these revisions. They are review clean-ups; the parity
helpers rewritten with parity8() in v3 were checked against the v2
versions on 2 million random inputs in userspace.

The hardware results below are from v1 and v2, on a Raspberry Pi 5
running the downstream rpi-6.18.y kernel (6.18.59). For v1 both
patches were applied there unchanged apart from a Makefile context
fix-up; for v2 the driver from this series was built as a module
against that kernel and re-tested.

 - Probe: the module autoloads from the DT compatible and the Version
   and ID registers match the A0 variant. With the sensor disconnected,
   probe fails cleanly with -EREMOTEIO (v1).
 - Reset: the Pi's DesignWare adapter advertises I2C_FUNC_SMBUS_QUICK.
   An i2c/smbus trace of probe shows two Quick reads from 0x7f and two
   Quick writes to 0x00, each NACKed as expected, followed by the MOD1
   write to 0x35.
 - Raw reads via sysfs: with no magnet nearby, X/Y/Z read within
   +/-3 LSB of zero; temperature reads about 30-33 degC at room
   temperature, matching a userspace bring-up tool.
 - Triggered buffer with an hrtimer trigger at 10, 100 and 500 Hz: no
   missed samples (20/20, 200/200 and 1000/1000 over 2 s). In v1 the
   mean period at 100 and 500 Hz was 10.000 ms and 2.000 ms with at
   most 3 us jitter.
 - sysfs reads from four processes in parallel, and sysfs reads while
   streaming, work.
 - 10 rmmod/modprobe cycles and unbind/bind: no errors.

Known limitation
================
After a sensor power-on reset while the driver is bound, reads return
-ETIMEDOUT until the driver is rebound. The reset clears PR, so the
sensor is back in its 2-byte read protocol, plain reads return 0xff,
the frame counter never changes and the driver times out waiting for
a new frame. Recovery is planned as a follow-up.

Use of AI tools
===============
My part: I wrote the hardware specification the driver is based on
(register map, parity rules, I2C protocol, conversion constants and
test vectors, from the User Manual). I did the bring-up and the v1
hardware testing on the Pi 5, including the device tree overlay and
boot setup, analysed the power-loss behaviour, and checked the TLV493D
datasheet to confirm the binding can be shared. I decided how to
address each round of review, re-tested v2 myself and wrote the v3
driver commit message. I reviewed every patch and take responsibility
for all of it.

Claude (Anthropic), used through Claude Code, wrote the initial drafts
of the driver, the binding and a userspace bring-up tool from my
specification and the IIO style requirements I gave it. It also made
the v2, v3 and v4 code changes, analysed the v3 review comments and
the Sashiko report, ran the v2 re-test on my setup and drafted parts
of this cover letter.

[1] https://lore.kernel.org/linux-iio/atyPf0msZ85z2m19@ashevche-desk.local/

Signed-off-by: Viral Patel <viral8854@gmail.com>
---
Changes in v4:
- Rebased onto current togreg
- Wrap the read_raw() arguments logically (Andy)
- tle493d_reset(): replace the frame table with two loops and explain
  why each frame is sent twice (Andy)
- tle493d_reset(): hold the I2C segment lock across the four reset
  frames so no other transfer can come between them (Sashiko)
- Reorder the MOD1 FIELD_PREP()s: MODE, IICADR, then the flags (Andy)
- Pick up Andy's Reviewed-by on the driver
- Link to v3: https://lore.kernel.org/r/20261205-tle493d-v3-0-19fc44f81339@gmail.com

Changes in v3:
- dt-bindings: use a folded description and drop the A0-A3 address
  paragraph (Jonathan)
- Move the MAINTAINERS entry to the driver patch, without the binding
  F: line (Jonathan)
- Pick up Rob's Reviewed-by on the binding
- Shorten the driver commit message (Jonathan)
- Link the user manual with a second Datasheet: tag (Jonathan). Andy
  suggested Link:, I followed Jonathan's request for Datasheet:
- tle493d_write(): fill buf[0] first, write buf[1] in the switch (Jonathan)
- Comment on why only the four IICadr addresses work (Jonathan)
- Use parity8() for FP, CP and the data parity check (Andy)
- Declare loop counters in the for statements (Andy)
- Add a helper for the Diag frame counter (Andy)
- Sleep for the 175 us conversion time before polling, then poll every
  50 us; timeout as (1 * USEC_PER_MSEC) (Andy)
- Add tle493d_measure_locked() using guard(), used by read_raw() and the
  trigger handler instead of mutex_lock()/mutex_unlock() (Andy)
- Write the scan mask with BIT()s (Andy)
- Drop linux/bits.h (Andy)
- Andy asked whether the temperature can be negative: over the
  -40 to 125 degC operating range the raw value is about 909 to 1597
  (1180 at 25 degC, 0.24 K/LSB), so the top bit is never set
- Andy asked whether tle493d_init() needs a rollback: it only
  configures sensor registers and vdd is released through devm, so
  there is nothing to undo on remove
- Link to v2: https://lore.kernel.org/r/20261121-tle493d-v2-0-92d7e57cec89@gmail.com

Changes in v2:
- Rebased onto current togreg
- dt-bindings: add the compatible to infineon,tlv493d-a1b6.yaml instead
  of a new file. interrupts is allowed as for the TLV493D, since both
  parts have /INT on SCL and Infineon recommends wiring it up (Jonathan)
- Use FIELD_GET() for the single-bit Diag flags (Jonathan)
- Comment on why Diag is cached before the error checks (Jonathan)
- Use guard() in read_raw() and mutex_lock()/mutex_unlock() in the
  trigger handler (Jonathan)
- Send the reset as SMBus Quick commands and skip it if the adapter
  lacks I2C_FUNC_SMBUS_QUICK (Jonathan)
- Declare the reset loop counter in the for statement (Jonathan)
- Comment on IICadr and on the 7-bit vs 8-bit addresses (Jonathan, Victor)
- Link the user manual in the driver commit message (Victor)
- Link to v1: https://lore.kernel.org/r/20261105-tle493d-v1-0-3246e91e6394@gmail.com

---
Viral Patel (2):
      dt-bindings: iio: magnetometer: infineon,tlv493d-a1b6: add TLE493D-W2B6
      iio: magnetometer: add Infineon TLE493D-W2B6 driver

 .../iio/magnetometer/infineon,tlv493d-a1b6.yaml    |  11 +-
 MAINTAINERS                                        |   6 +
 drivers/iio/magnetometer/Kconfig                   |  13 +
 drivers/iio/magnetometer/Makefile                  |   1 +
 drivers/iio/magnetometer/tle493d.c                 | 584 +++++++++++++++++++++
 5 files changed, 613 insertions(+), 2 deletions(-)
---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261028-tle493d-14c38f2bd273

Best regards,
-- 
Viral Patel <viral8854@gmail.com>

