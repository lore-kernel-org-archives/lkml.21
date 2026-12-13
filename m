Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198058;
	b=AUn0urNdrdPHDsW2USI2TRw87bzOyXEI/hn8ynY/c4FdavAVNOvxhUt8LiWbsixCH3H3
	 cJAvV8b1q8r3lm5VL7x4gznrGHW/XwNw4sarBbs1s5cbArXHbWQst3P+3KsnK7rSFr4H9
	 uTL9j1dHx5qzDEHNJOEHdQq0z1AfOrKyXqptuar2RpdqpM+lf99hvmc6T41Q0QDv9Sf6v
	 yfCW0/s9KXRHr6aZYbvES5P6KCU+P8Bjb89T9qyF4VLJOWWUPwKmI/BQ8uAWsMfq4CRH1
	 GiXS1LaJ7BPduCKHH4f3MVDoDP7EvC2ZqxdwHB+GKmFLlTPJwPg45AbS7p3laLCmYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=huNKSBLlx/WjgmDPIUheAWf2xWamZKIIk9xOs0jEMoU=;
	b=vXv2Cx+gISw2Xo/DOirQoBYfpcJjqwJMiH73MKKc01wMLAToEjVSQAIoGIE2WFo7iv/w
	 lx6D667J7SeBH4uX+WQOnEES534c/BOsjcjbiFfODx0GTZdQNLBTFefo9mR0WjMww2Q/I
	 DqmA4DE5gKd0JEPgnJCQh1HAt4lKHhNtB3CVRjKD4om83Q0FBvsUZ1+/cuVsMyhme3HPX
	 dSK5xppGEhalsn1zPjcGaFxrTw2cswHdxKKjqmTerK+3WqmcHyZ1rKQXosP6dL/sfsM+p
	 hk2UGKg+epJUBwUfhqCT49HLwyNHeDtvrOrOUbtaPzSwTbLLG9lJEAPPfBnHrtom6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhbAAcwl;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAC0606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAC0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhbAAcwl
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2945671a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198057; x=1797802857; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=huNKSBLlx/WjgmDPIUheAWf2xWamZKIIk9xOs0jEMoU=;
        b=LhbAAcwlXB0FRWIkJ3bXkpmME18CTCXMb8XphpSrogCyrvzi+XMhEuxTeCv8Xcxwgt
         MpmJBiVEQ1oo99BHun23Xgh/ktoguJ5SO+nDQxLCGrEUHvKOggptVPOnprq8RLHylRMz
         GYv7Kb9u/PccoCSp48+Ih3Nla2nKmqpkCU0h52/eba4UbLROtkmj92QUqdtQu35yZ5ZX
         LySpZR0uDTGCLaSbdKD+EmJYLKmBYsbapMxrQWgPsxsNSNMvT010QbOu/rUdD+ra6IeU
         DxTj8YBwGyMjqp7T9Ayp7ltsQLbBL+2wwRbjpUuYfYlte1qtunr7IxNvrC9v9mvRoin/
         aZLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198057; x=1797802857;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=huNKSBLlx/WjgmDPIUheAWf2xWamZKIIk9xOs0jEMoU=;
        b=liKV+dlDx+bRs3UrkNqBZqJvDB8TI7j5qPYsV3FnthbQ+/aO+7OUBZvyP0pMfRx5Qe
         COxeoMK8VMalDdhxn/31CrKAiGKpd9k/epQCh5vsyxp5d92OXdzBEjeK2GJhqR/DdmOv
         F/2CyHpYuzufI1FO8XzdzNast4Vu2W0w6rVJURVsCN5FUbJ9KZ3n8UykLY8MFavqGUCt
         YOL0m6ZvB86EAvi6FJa95JJFw1tr0IfpJf+EjufddPAwoJp47fbYR+KPXYZyMwio8m5m
         yKKCRVW4p+rBBk1BmzP6GNw85/2QA40KSOdaapr9ufeRyKmh22V8npPk/adBo1ZFBH6L
         09ew==
X-Forwarded-Encrypted: i=1; AL+hErEfuQ1qKFVwmpBShc2OOxr03Kt5Bon6Q9FV+pG0KQP4efOGwNoPr6qSg8kJ0qt9Fapia7e/c9/TIRR63xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr8wSFQi5AIV1N1yOx8yFzCBCvG0EEgFbsCWb9d6UkROlS3Ggg
	GgEGfdX48VncPkkIALZd55Qmwqp3HN71LxL2PxaWqKd8A+wn525UGRNL
X-Gm-Gg: AZFdTZd5CFLChg4OrGeRJymhFf4pk7CvdI2CDYgsU8QvmMmLXbCX+rikV97azUunaw6
	sEdCcxVZyMXl9egzS3h6o8tEBl0NFUvk9qFpSFhLemucSBpZbxUXD8LROPfkmgvOUdjtxizmnGh
	4+ccyYH4BgA6GEJs+j/ljm57tOhumDJGRCu736KVQJCsrID/9taJDfRkqtc035jO00+ZzXFnFS8
	qf4igcS2IhjMaXgqjhk7wehfEYuCmM/sa4BxGGUg+3kup9t6uhcAgRfvyhpzSFWefKCKvW80LLn
	vd+wy/CL7Mzn+R9QgRj064yKIdE80HTqTYacKI7H9pwpTyMqy3aKHl49w0KB5Te/cq+UkXnz2kt
	7Gwr6EDy4Kimm8XB7LbH9jEcv7glaRZ62y0MMUKpUPRub39Df9g69XvVdrClkaqiXbziuaQkAGM
	FDIUpPsCqY5J97Z7eJLCtsDYxdl3R96wfUOQilAzGtIiMtzFq+PNG1b9jRASJAafmN5kY5+e9yQ
	GsJqTAkvZuG8e0/70C94952pwb3kA83d0CoCk+n4S7JSD6T0E1816OuBt85RpaJBhAiP7OmX/HG
	jYGSH3br3LZLmYgUU5jNlqFwPKi9663ooQ==
X-Received: by 2002:a17:906:1014:10b0:c51:5589:31dd with SMTP id a640c23a62f3a-c55e9746305mr200552966b.22.1797198056291;
        Sun, 13 Dec 2026 13:40:56 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b794sm1386445a12.8.2026.12.13.13.40.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:40:54 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Subject: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy
 XCover5)
Date: Mon, 14 Dec 2026 00:40:49 +0300
Message-Id: <20261214-isg5320a-v5-0-de5c0b012d65@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02OSw6DMAxEr4KyblASSICueo+KhQEDrvhUCaBWi
 Ls3wKJ496SZ51mZQ0vo2D1YmcWFHI2DB30LWNnC0CCnyjNTQhkpleLkGh0pAdwgygwqACME8/G
 3xZo+h+qZn+zm4oXltPf3RG3Hnk+tRbgoZSKTyF8oUx1lqeGST1BR187O73k0PVAXlmO/C1py0
 2i/x9gl3h+dEiX0f9cSc8EhK4pUJ1EpTHxx5Nu2/QBSqZZ68wAAAA==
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
 drivers/iio/proximity/isg5320a.c                   | 791 +++++++++++++++++++++
 5 files changed, 864 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261122-isg5320a-6ee19adaa600

Best regards,
--  
Adil Hüsrev Tepe <tadilhusrev@gmail.com>

