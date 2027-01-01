Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772910;
	b=vrvvwnZP2R7tU71HzFeTUZq7q768GpfR09OR9jq67OfMiKxipmu5/tb6M2hE8OdUh39D
	 Eco8jeZuhwmcZhb+/eDrtIGC44fS0zsOWKnyYhfLpE4wcUsY4hM9uI7eIEV3vHRoVgr77
	 139nChJT0rbyh7BTTVW6EgU7f+K1IdTOsXx6bAHyxK96WA11Ku1QjNchDHqKdbyRqveHQ
	 Qm8WMIl0uu8XBi+oARW8cHEtDZ5D1oIIRl555sd+etrcEG9Z15EM+FMpUaNKyg8HctzwQ
	 IVQPeovFKVDS1jnRPFhCBbYBcq7/EqLKPXwCA8Ni6ivTub3h9ZcCq45sP0Cs84hV3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=76xgNoe1z6o0MEKw603pkzqI4Jx7+1/hBWOQzQbMtL8=;
	b=T9l4oD6bzyuXdYAc8wCv6woTHI18+PTew8uUqWALvtcnQqRQQSIGBhJF9n+tSwMhGfMo
	 di74BCQ3BNYvA0K/JWHVogOXhnpg+SGq38DeOi+PamxUL/9QjIZXSGpSAN70RMuaxM2Ie
	 ZTh4RYkhSFxd7RDv9TK0Ax+qhBEGIDk6TqPCS+Vu7PwwAqKGHVRfsJtK1K9uRZofUp2c2
	 t0RrGnucEutcKy9OEwSamO/ULp2AfSpYJ+jfrrZSRLD55arC6/BaDC0LCIl6HHYwrtz/q
	 lyuSkOok3BzCxNTcptro/bSTUDUTl1CdphZSPT1O70a8yM2ZC9YDYF3cFf2XHn5gjtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVEgVVI7;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7832F606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7832F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVEgVVI7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso13532943a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798772909; x=1799377709; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=76xgNoe1z6o0MEKw603pkzqI4Jx7+1/hBWOQzQbMtL8=;
        b=IVEgVVI7KqJHYoacUe1OkNu6Wyc5KnXi9X21gtp17Cr9cPP0Q/H+kl7HengzVy0ydc
         oPdjh/9NVKF/xPUzYMHSUDcz86g7kgmXV6okXyZPVXfAs7y/HpKoi+SRnZ6nt7tzLo65
         gdC27EHJcqBqF0x90Sp7Z5Ef0V3VTIZi4NfgbbGg/qby/cFneazK/c3n+n2YVUgEPs9y
         WZYUSLb2BvCW7Wv6VbwskiB9NINy5MkAZN2s+nAQ0jf7Hv8gnZpkNBlXO/4RhudYK6nj
         8NeNXIhDnkLGbuWJB17+UEk9OlUPGz65CNAN5L1AXUUDjdkO6j1WCu//wZ8aq5T/Dt+t
         EDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798772909; x=1799377709;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=76xgNoe1z6o0MEKw603pkzqI4Jx7+1/hBWOQzQbMtL8=;
        b=Ijs5ma4hL0LkqOzo3XwpHcqqW1G+AGgidA8IYfzbBOIE4B1FTfbUO/72ic9kUo3ZOi
         S6Yod9Mfmv0/lxBHoKJ53RKRYY+1c56KvIgRRrH1bUE+oh4OOgL5+gWEmtRPefxMHchR
         nJuy5Ve+nXbPm/XkezPQk48jgs1Xlf8lrX8SkHLr3lodxy2ef2JmOaGzec/gu3zbHj+W
         9nJhmLd7AktTLbCvz5y1YuVTLotRlJUbgYl60nwgLtFFK+56LQ/HsY1AstlruwEYq5CQ
         0DUK/XhiSf+CNOg7B37ys+EM2QWvvHHsdrv5Ip7l9Fl12H68a6MXQXpzozy2HZ2otjbr
         MRWw==
X-Forwarded-Encrypted: i=1; AL+hErHyjJ27g/dWlkXBUSaRVRL3DkfbaJnqBJUFJMuCYaKBicdlhvAMW6xx/zRjBTkFqPXWYDl8+PCaXH+0xEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+7pdwDDK3L58u8dx5ijLLExTcGndZQ4J9a7oaElVTkAMUnr61
	6GWzERXiCbL1V1VjQcTKcaXUWDA/nxowFpMF4N7kQLTHOPbYLpzVQ35ueQ/jUg==
X-Gm-Gg: AZFdTZf5mSfhh4dNK3oqnciBCg760lq+UnshGrG7GlTeuj8YXS+aerMd2oYiyHHT+EJ
	ppQyb5lN/Xg70dxDM1zKvAKUBNUCg8IJt1H9HSAtYLklLEWyZU02cOghbv4/FwjylkRtUy1vEHZ
	ATHqTaNn9xffNGN2BfpL1RO5gFPXNZryLdSARO3ITHO4m2j7sADfYN5EkybJR1VyvVmJrKwQFvC
	LHYlVpigK88y3gGvRjm0Gg/oHcqzS4+D6WSP6owAbQzHrpiwzqRQRdgYysS9Mmiy62/oy0RnKcE
	VOwQWj3q5F5u8fPMQ2P1wvAld9zNquQL5+SUilU1W+Io/K45tbBJggpaftHd4OD/k3oeCqWylFW
	9tYVwxp0TTqiwXKR1KwiP4kkN3kY8Aha27yTsVdSBmtzvJvRtpM/OpGofECOLoHAXHoAbaABUjv
	Ctq68+5bk/4jyHh9YsdUE0Yy/QWNvPDzXOolP82B5Lr0zRSuBThQ2aY9vHBl1Hbm8km4VuCKcvI
	f3WZlOnCO/qK+5jo8sj3u3OirRP7tkrC9KK+nuZn16zsnjLCiOAgY6vcicEO+zfPUkSFUzEpuCF
	leh0V9tz5Gtp95mRQZAYLx4AuC7s+LDjVHK5aNPVgx+IU/dEQdyQ8vk=
X-Received: by 2002:a05:6402:190b:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6d2ff301e0fmr16798897a12.10.1798772908470;
        Thu, 31 Dec 2026 19:08:28 -0800 (PST)
Received: from [127.0.1.1] ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm8866636a12.13.2026.12.31.19.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:08:26 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v6 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy
 XCover5)
Date: Fri, 01 Jan 2027 06:08:22 +0300
Message-Id: <20270101-isg5320a-v6-0-1b6733222110@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OQY7CMAxFr4KyJshOm7RlxT0QCzcxbRClKCnVj
 FDvPgksJt596b/n/xaRg+cojru3CLz66OdHCma/E3akx8DSu5SFAmUQlZI+DrpSQNIwY0eOyAC
 IVH8Gvvqfj+p8+eb46m9sl8znxjXMk1zGwFQoscGmSnfAVlddayTKhZy/j6+Y9pyGifz9YOcpC
 0Yflzn8fsaudX70lSjQ/7vWWoKkru9b3VQWTF048q5VFyDWBagT6Fhb6AGVM7oEt237A2jjrfE
 sAQAA
X-Change-ID: 20261122-isg5320a-6ee19adaa600
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

This series adds an IIO driver and its DT binding for the Imagis
ISG5320A capacitive SAR/grip proximity sensor (I2C), as fitted on the
Samsung Galaxy XCover5 (SM-G525F, Exynos850).

Andy asked on v1 why this is a brand new driver: mainline has no driver
for this chip or its register map. The two Imagis drivers in the tree,
drivers/input/touchscreen/imagis.c (IST30xx touchscreen controllers)
and drivers/input/misc/isa1200.c (a haptic driver), are for unrelated
devices, and the SAR drivers in drivers/iio/proximity are for chips
from other vendors (Semtech, Awinic, TYHX).

v4 reworks the driver along the v3 reviews from Jonathan Cameron and
Joshua Crofts and the v2 review from Andy Shevchenko, which v3 had not
addressed, and fixes the two Sashiko AI findings on v3:

- Reads much less like a vendor driver: the per-line vendor references,
  the init-table read-back check, the CHIPID read and the dev_info()
  noise are gone, constant write sequences use regmap_multi_reg_write(),
  and the 16-bit registers use get_unaligned_be16().
- The init table was checked against the values read back after a soft
  reset (one unit): 29 of the 150 entries repeat them. Two are dropped.
  The other 27 are next to a register that the table changes and stay,
  because the register layout is not documented.
- The binding now requires vdd-supply, so Krzysztof's Reviewed-by on
  v3 1/2 is dropped. The driver uses devm_regulator_get_enable()
  instead of the _optional variant and always applies the power-on
  delay.
- Power management is simpler: no disable_irq(), no wakeup support for
  now (DEFINE_RUNTIME_DEV_PM_OPS), devm_pm_runtime_set_active_enabled(),
  no shutdown(), and the chip is put back to sleep if probe fails after
  starting it.

Per-patch details are below each patch's "---" line.

v3: https://lore.kernel.org/r/20261117173333.1853986-1-tadilhusrev@gmail.com

Tested on one Samsung Galaxy XCover5 (SM-G525F, Exynos850) as a module
on a v7.4-rc3 based tree (7.4.0-rc3-00023-gdcb8b91fb779+), this exact
code for probe/bind, runtime suspend/resume, raw reads and threshold
events: with the thresholds at 300 (rising) / 150 (falling), gripping
the lower-left of the back swung in_proximity0_raw from a ~4 baseline
to ~13000 and back, and iio_event_monitor reported the matching
proximity threshold rising-on-grip and falling-on-release events, the
chip's GPIO interrupt count tracking them one for one. The chip can
occasionally need a calibration retry at resume, which the driver
handles; it stayed calibrated through the grip run. The runtime-PM-only
behaviour across a system-sleep (s2idle) cycle was checked on the
device with grip events enabled: the chip is left as it is and keeps
its interrupt armed over suspend/resume, and runtime PM resyncs on
resume. Deep (mem/S3) suspend was not tested.

Build-tested on arm64 with W=1 (no warnings); dt_binding_check passes
for the binding. checkpatch.pl --strict reports one warning on each
patch, the reminder to check MAINTAINERS for the new file.

Based on v7.4-rc1.

Tool usage
----------
This series was developed during XCover5 mainline bring-up with the
help of an AI coding assistant (Claude Code, Anthropic), which drafted
the IIO driver from the Samsung vendor driver's register map, reworked
it for v4 along the reviews, and drafted these changelogs. I reviewed
every line and take full responsibility for the contribution. Review
comments are welcome and I will answer them myself.

---
Changes in v6:
- IRQ: request with IRQF_NO_AUTOEN and use enable_irq()/disable_irq()
  to bracket event delivery. events_on() unmasks the line after seeding
  the close/far state and enabling the chip interrupt; events_off() and
  the teardown action mask it with disable_irq() (which also drains an
  in-flight handler), replacing the synchronize_irq() that v5 used.
  This closes the window between devm_request_threaded_irq() and
  iio_device_register() where a latched or spurious interrupt could
  push events before they are enabled.
- events_on(): read IRQSRC before IRQSTS so the INT line is released
  first; replace PM_RUNTIME_ACQUIRE_AUTOSUSPEND() with an explicit
  pm_runtime_resume_and_get() whose reference is held until
  events_off(), and add an error-unwind path that drops it.
- events_off_action() (teardown): disable_irq() before the chip
  interrupt disable, so no handler can fire against the autosuspended
  chip.
- read_sample(): return the computed value through an output parameter
  instead of caching cdc/base in the private struct. Both halves of the
  sample must be valid (neither 0x0000 nor 0xFFFF) or the function
  returns -EAGAIN, so a sentinel or a mixed-cycle pair is never
  returned.
- Drop struct members cdc and base, lockdep_assert_held() calls and
  <linux/lockdep.h>.
- Binding 2/2: unchanged from v5; carry Krzysztof's Reviewed-by.
- Link to v5: https://patch.msgid.link/20261214-isg5320a-v5-0-de5c0b012d65@gmail.com

Changes in v5:
- PM: runtime PM only. Replace DEFINE_RUNTIME_DEV_PM_OPS() (which also
  put the chip to sleep on system suspend) with a dev_pm_ops that has
  RUNTIME_PM_OPS() alone, so system sleep leaves the chip as it is, as
  the vendor does, and an enabled grip event can still wake the system.
- probe: reject a missing or zero IRQ (client->irq <= 0) before
  powering and calibrating the chip, so a device instantiated through
  the i2c_device_id table cannot pass irq 0 to
  devm_request_threaded_irq().
- read_irq_status(): read IRQSRC first so acknowledging the interrupt
  (releasing the INT line) is not gated on anything else, and drop the
  unrelated sample read; read_raw() reads the sample on demand.
- events_off(): on an IRQFUNC-disable error keep ev_enabled and the
  runtime PM reference so a retry is not short-circuited, and
  synchronize_irq() before dropping the reference so a handler latched
  just before the disable cannot run against an autosuspended chip.
- events_off_action() (unbind): always drop the runtime PM reference,
  even if the disable write fails, so it stays balanced.
- initialize()/read_sample(): use __be16 buffers with be16_to_cpu()
  instead of u8 buffers with get_unaligned_be16(); drop
  <linux/unaligned.h>.
- mode_normal(): scope the retry counter to the for loop.
- Add a MAINTAINERS entry for the driver and its binding.
- binding: collect Krzysztof Kozlowski's Reviewed-by (v4 1/2); the
  binding is otherwise unchanged from v4.
- Link to v4: https://patch.msgid.link/20261205-isg5320a-v4-0-a9bb8573c064@gmail.com

---
Adil Hüsrev Tepe (2):
      dt-bindings: iio: proximity: add Imagis ISG5320A
      iio: proximity: add Imagis ISG5320A SAR sensor driver

 .../bindings/iio/proximity/imagis,isg5320a.yaml    |  54 ++
 MAINTAINERS                                        |   7 +
 drivers/iio/proximity/Kconfig                      |  11 +
 drivers/iio/proximity/Makefile                     |   1 +
 drivers/iio/proximity/isg5320a.c                   | 806 +++++++++++++++++++++
 5 files changed, 879 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261122-isg5320a-6ee19adaa600

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

