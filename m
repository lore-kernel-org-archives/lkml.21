Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436065;
	b=g2KUmspNyuKC04lYVuXOrLdAyQ1Mx4WBGoIBCzhmFX9P7wWd5+8bBWOpnzgDwn32lqWC
	 7ypyDiKgvfZjkbIaYfnkYxecg2ErSTNYeXJa6ht+N/XAu4LVXnON+Qp5lbFHIvvn/dE/0
	 VHl6T4gP03gumsxVoKogKM775ttUN8b9l9VlUtZN+BZKqy4JsM90mQktgMVGg7JBd7CKQ
	 CfRhsznO9PTiFcT7NlYRxVId+Eb69oCjbI5HgHTfhRv66ryC2OWWe82Rnr2Pjv6NubdS6
	 kjqOiUsGgLdwHJ3mSYqPVJIQ+WmyxbmMLxwGSEjAIv5W+MEtyuHQ6F3JNuVJDycZlVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
	b=JVFz5fQnkchMHuXj8Ci3A0LFJE/+JTONAwD5hDADE74ksuW575CCz/kSYX2WgaDOJeZb
	 VzE8bHYT2PgOyoXo8DyRCdDHTCHicBj8cDtrbict2pCrerGb92GbQBwtNzSsutzSGpSca
	 Q0gVNrov620jIBekYHgNNN/rU/tn3VGpgaUgQJB9baEOz+1qjFuq7Uv8Cck5POy8l7K13
	 6W5gk1Z5TMpf5PaORD2vZS0Oru8SaneVg4kbGsC3k89J8ADqnCZD5GnljDOGdB3igAz2g
	 rPWbVhTAmu3T4X3ufBGjW1dTa8g6gGOrU3AsYbGtvxCAPaJoc3kgD2N603GD733ee0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mhYQxhvY;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6088C606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6088C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mhYQxhvY
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so1356929f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436063; x=1798040863; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
        b=mhYQxhvYIzxj6w7/t4Bf3skNvkPhhtVleUvhSc6lHVJgtSMDjajcAVzbD/C+XYiZ+m
         iRzZboZW9FHxpImXH1Cu6f6+BpDcwldhqcZ0BL4KGlyyMBhMCE/8Tx82qvgWPp9X9kvY
         1NBUl0hfhHnfOr0tIelOaCVDzfzmcLZNlL4S7B+11yLFD6u4/cgcZLwbWPQvw+ImWAyM
         RQ47tDxaEQ349n4FbAUbSP5xwyIpCNGMKyYt+K89wVk98CzuO6tlo75v4atqJ8DVD6xz
         dAMhRGknIYDMlFA/ghFw6Q4sns1dTm1XX3yVxsmxVpvzIIV/EVbwGEwEhcoX0upMjhrP
         p7+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436063; x=1798040863;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=51m+o2uA9eNwvndK9Yhy155RSrpWAytaGYkjdko8oXQ=;
        b=1p1pRp/Dqp+zNvfs0dA5kRCRB6+wjuPUhKp8xcSzJfXum8fkBoh3JXwRnyQxVL+Xv2
         fFgnWv0uzvlTVMrn1cxJ+nv+7htyhhf+qAe/5Mu6aUfnvt16fcbJ9jbMjMvCCVK7A1WC
         DGLJXI17QYryB5sTzwkh3aud1VgzlXucW8xCt9WojoQAnZQb2QC7VLGKvW7uHY+rxPh7
         r2Oxqr9SWNQVdEZTTcpiw97DaHFMgWbKQR8uc5N2jgLhf0kIxMZeOCqgerASUl1IAn2Z
         P0kd9HLG4oieJlG8jJcJwa8RABsEjZJgkeUzpu+ymnFGV3hP/qiOQT2SdjJVDtQ4DM8U
         i7/Q==
X-Forwarded-Encrypted: i=1; AL+hErFP473RWCoG1TOucXUZ+EscJQY2R/nis3XnM1BwJdM0DWPfjbbnpJMmfn/fkhqfw+nsie2Aa+96vGSlzCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGyISTAusFonaS3Trw8q7vpMCwyfjY0e3DsQvIUGICMRI2Fu5g
	USEz4QHNVWmkPolNbgdTLdIxdt674tdvEiShjvZfOIuKdqGCbVNVex2EZwSIe2y1qEY=
X-Gm-Gg: AZFdTZfsrj1tskl3uhCJMeaPHSvR0VrqxoDMSvuZ1Wqaeoj1ZPNWntX8RtYbn4SWf8I
	UAT0sStqp06JUAHoKvllUQ0Lz7KTsBHxj8UqTB2L3BO/IPZBZdRY4z8A0tVY8Bz17Jqv62jnB0q
	bN+9FbH+fJXSNMQCNVAU/x/sQu5tz2vnpFaRFn6yRCPRbvYxeENqIciWBZw8efFsKdfNq+kIdox
	VOF3IIXfFNPqmpxyqycnTmwdBd0NfgjCqERhn/zKv8h+Pbt73fSh98VkegtAMyFVa3qa6OSbt8c
	a93oZWuIN/mh0hmhr89iJShLSAQ4587OV+o+KsPOnNe9nqPuCmey4qI4C49cXlQvXL5LA8bUkSb
	euGdyqI+Rdxcl0mExcA7r6hWRttZ8OhJdWKJoblfX9V1Ecc1Qd9sN5wd8NSgVf2HVxxQVRkcdM7
	vsTocin1/net4cpxPPZY7lDPAYwGjeTjkAiaJ94J4BR8XNvEU2la70QcxMn/o9giD1NNjG+Jatg
	7kEnq5+sqwK9Kiy5om4zNWL0DLGgpQV0N2WoX0QSWDcahuhCIybjzjNVXZvcUmfEimZKi4QCUVs
	dUvFqDkh2x5SIwKzkbY68J7Y+5ox2kF/uLgJ96OgNgpR5Q2eRfLcBXxDFAg+sspHgU8SHQUK+1d
	R4w==
X-Received: by 2002:a5d:6f0b:0:b0:4ca:79b7:2a5d with SMTP id ffacd0b85a97d-4ea5d282ccbmr5524493f8f.26.1797436062423;
        Wed, 16 Dec 2026 07:47:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v3 0/3] Add the MT8196 GPU temperature sensor
Date: Wed, 16 Dec 2026 15:47:37 +0000
Message-Id: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAJmyImsC/2XOTW7DIBAF4KtYrEsFGA8mq96j6oKfIaYNcQvEa
 hT57iV2pUrN8kkz33s3UjBHLOTQ3UjGJZY4n1vonzriJnM+Io2+ZSKYAM75QFP9oCkcaZ0wJ3O
 iOkijnFMjGCTt6zNjiN+b+Pq253Kx7+jqnfm9yPh1aVV1PyPWFKRuTinWQxcAJGivNRtsr71wA
 pjhg1cevJUDC9JbUI6Tuz7FUud83eYvfMP2pT17WLpwyigy4AoFBM3EizXXU7QZn1v3xi3ijxB
 MPRKiEUrLkcM4CmPGf8S6rj/bDRhRUgEAAA==
X-Change-ID: 20261115-mtk-mfg-thermal-9f4a7cc786ae
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>, Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.16.0

No mainline driver reports the temperature of the MT8196 GPU, so a
thermal zone cannot throttle the GPU when it heats up. This series
takes the temperature that the GPUEB, the microcontroller managing
the GPU power and frequency, reports to the kernel, and makes it a
thermal sensor that a device tree thermal zone can use.

The usual way to get this temperature would be to extend the driver of
the SoC thermal controller (LVTS) to its GPU sensors. This series uses
the value that the GPU firmware reports instead, because the firmware
already reads these sensors. Any read clears the flag that marks a new
measurement, so this flag cannot be shared by two readers: a read by
one makes the other miss that a new measurement is there. A prototype
Linux reader of these sensors often found the flag already cleared
without having read it. On the test board, the value that the firmware
reported stayed within one degree of the average of these sensors.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Changes in v3:
- Track the GPUEB state in a driver flag instead of reading the genpd
  status without its lock (Sashiko)
- Link to v2: https://patch.msgid.link/20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com

Changes in v2:
- Drop the <linux/mod_devicetable.h> include from gpueb_thermal.c (Uwe)
- Link to v1: https://patch.msgid.link/20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com

---
Alexandre Mergnat (2):
      pmdomain: mediatek: mfg: Expose GPU temperature
      thermal/drivers/mediatek: Add GPUEB thermal driver

Moudy Ho (1):
      dt-bindings: power: mt8196-gpufreq: Add #thermal-sensor-cells

 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  4 ++
 drivers/pmdomain/mediatek/Kconfig                  |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 35 +++++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 51 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 114 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

