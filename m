Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048383;
	b=czNirquz3bwjkAxJKG7/Ya1OLsLn0UbScdTkOz6kfhWZyGTCUA+MHdPILbJQa4n+HBtZ
	 Cw8JsjWMKnqn9P5OvqIjpiJCXXNxHxNS+FQksBYWIIaGJGHmmO4asCGeaSjq86G9x/3uS
	 Gx1MMwm1Pa7b6ZHc7wkOuqjOoGvmtK936VWAjW3K5ECg/o8X0QFvdEJPwFsSeb3Q25dvf
	 RipaX3FaKlnPIBtqSn03nM3+xfKNt+WDHjavguPMy9ZVSm/margx3uDpTSFB6EsbCArVY
	 97T2e1tKpaty2aHhiMSpuFqo62Ta9IUSU0jCS4Y2wDQV4xbeJFikze7LRhQpVazh25g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
	b=GHFd60WGmCNuS/zNsjp5ciOYWRi0O7JqYoDq9OCepyXGc/oUy/fZ9JkPpyNtc5SWUlZ3
	 G5D+Ydrzfhx5a/Xu5YATuunh5J4Sz2Bi7240SyVIT4FY69M1oMVZFV5RLSplSEWvdMuvH
	 tTm0hT7ChNIne9tPMs14QRqI+mW2Elurt9NUDo7XG+jJCh602FvMVIICiIQ6hEtG5Jh2y
	 nYMoTS8AcLRpcXDDKw4pTzaMMtk5CX5S/Im+f6dBzSv6WkGVa5SwNmjbp6KwGl9WALZ8G
	 SiN4C0zvlbj2keM/H17PF/ZMzKqN8H+kJSPlB1grtewCibgUFujJ4X0zcvjooJ8v8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mj0lUJ2Y;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C841606A687
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C841606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mj0lUJ2Y
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso55720405e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048381; x=1796653181; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=mj0lUJ2Y5VMUl/YQoiJXV2gJ465v5rF1bAQiRLWziM1JQdPrMeoOoc8qFHE3n0eKeu
         7YmmlwychYxniAy5/aFM5lj8Uc9G9/JD0IpXtHEtleTkrCFgfRdE/PPs7HqXB3hD3Z+F
         sHBfONa1SYEOjuBCcXTZiDbbqRLWCBWimhnzsVHc4Wlebro57veqb1g5Soe7xk4yw3Oy
         6tUMhTdY4hVAmR/8dpN/sNAoCjeBuD/ueFoDm8H/McghrnTi84dCE9dx8FzBpfgYQjcU
         lsqoAxINgq8LoEbpICVWh3j6kOsytKm///P5Ce7FkkZyGKtjaXtR2dcsmA7q95RTevAb
         2X0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048381; x=1796653181;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=If16dFkWs4SCc2HeigqHU5n3Yr/lJou/ylqgH330dfQ=;
        b=bjlZvyv3nL35vOkotWGRL0YH/eLTDBT+7b9lFRijNcNvgSlVxf9uvQEOqTZSLxrrVI
         VnIYSQNmnnauM2NTz7/qa199lXbRBMsIawk9Oyfv4YN4w2w8EE8XiewGJBZOfeA9GaFH
         xsDq4QiVXHQ7tI1vEeSJwiUy4MDssOUgZpTtyGYsFt7rmVnuEXnbxi1pHzKGxMCIe2QV
         elo/CNXvoSgTQcNd5z2ZlADjAxSGbekNNbjZ5ZR79JWLWe3ZcqxPsxj7i60OSBwQCHUp
         mOVW0QrSONUDGMn0m2/n9cnP1WvMG0F+4B65z+O/O6Y+j0LNfCj1xuOXkOdIiZa6hvS1
         e5qA==
X-Forwarded-Encrypted: i=1; AL+hErFalT+BQPdBSWyJbg9Kl/8SndOCp9gVTL+9c7ob/8KPuidtWkdnvI3U+glVyDHJltWISuegiEgjBc6CkTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hlz7Ei3V9qtFp4iotm+/jXYAu3xVHT8ZbSbeEW0mQ3+HCQ3He
	Xxge9NM3WG6eOygl3CeybEmpaBcbP7Mi9D+322ceJ2oD8vxYo0bezgZnyFqgd1BMswg=
X-Gm-Gg: AZFdTZfPyVLek5MCehQ4Zhbiuf5V/5D7TIZxaEB421AnEWR893QulrDoL3+cyuyyzEG
	anKRa9OXntKXsSsQmm7KyYQ1sjXqORMbaEFu3MOi/7h3tKPTMtoZnCKlQUSzfuaC3fKbtKDq9kz
	0nz4abytGXTtaEcADWKT9LiFC2IfY2CzkvRVoXwmWNVK+AO125vOba3GuJYJNIE5CZUBDPmQA9H
	HaofN4oWMrptRUEYUpLIjLZE/46GMPIGVJM1vbdtSsGtowxj0DI2hP+7uVTXeQ3APMU5/mCGGoU
	uzRixikpVeSq8C2S+rJDJC7IR2adu3M731ZTeYXC7oAz0zyTvFvIjXpc4zZtx7fpfcHw1aElXip
	eWEjhtHuVjPZDoj9cAI03t3yY7bzfk9A0QSed4q3KdAnl4HDBEQqfFSDztZ/RuccDJxTgHbjUGd
	u7xahuPDhy15khcPGw5V4lwsUaLmegFDXNscyBxZ8yPHp8x/3mJbcwQbW1f5BZsFyPMriQEH12y
	eUM+kTvq9Uq4csAClM8KsygiKV7GLcApwl2VsCrO+kWs2bIcZp6EyAgI/bKSO/UtyY3au0mNTZG
	ziSa8y9Sw+46uda9IBqYoWkzc5U9r7C2oczlQ2P2WBpFEpEVnP+t0lUI
X-Received: by 2002:a05:600c:5303:b0:4a2:1655:87db with SMTP id 5b1f17b1804b1-4bb88785d2fmr652202725e9.0.1796048380687;
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:40 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH 0/3] Add the MT8196 GPU temperature sensor
Date: Mon, 30 Nov 2026 14:19:30 +0000
Message-Id: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAPKFDWsC/y2Nyw7CIBQFf6VhLQkgD/FXTBc8Li0qrQI1Jk3/X
 bQuJ5kzZ0UFcoSCzt2KMrxiifPUgB465EYzDYCjb4wYYZJSKnCqN5zCgOsIOZk71oEb5Zw6SQO
 orR4ZQnz/ipd+57LYK7j6zfyNDM+lXdVdQ9YUwG5OKdZzF6TkUnutibBH7ZljkhgqvPLSWy5I4
 N5K5Sjqt+0DautZvb8AAAA=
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
 Moudy Ho <moudy.ho@mediatek.com>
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
Alexandre Mergnat (2):
      pmdomain: mediatek: mfg: Expose GPU temperature
      thermal/drivers/mediatek: Add GPUEB thermal driver

Moudy Ho (1):
      dt-bindings: power: mt8196-gpufreq: Add #thermal-sensor-cells

 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  4 ++
 drivers/pmdomain/mediatek/Kconfig                  |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 29 ++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 52 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 109 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

