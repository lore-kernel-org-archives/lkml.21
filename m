Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658392;
	b=XS15fZt63kGMe4vZhx1CZSAvU9yfd+UsYcPui739qlsrtuEcPmv+ju41ltq5eiUFUCqM
	 YGCV/1auaFCrlza3iCLy4qpBUpHvty8cOpASxPq76i/rnbI7r7OeMsGTOJbxZpwIqOCBA
	 S8S41Ju4q48QmUNZCDcUUF4CUqbicpGaaWTvIKI6llA59oWWjSSbLHf7e5tN8OOfJnYfW
	 EIUonVCsCA3Dx53w9lbTgh+SVWBFCKgqtFqYdtYKWvYAr59TUmJp8NOjkjz3T8blQsCAT
	 9Ye0cfoEQ+/CQm5URyYuRva6nQ0K48SM/e/rmwYxVTDG8e65f8cBotaUW5G9+L4DhbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pmcL4v1tGufNoWQ3D69ZsSRcXp/EtixBSZ1b+Fe7iUQ=;
	b=MhN6eWMyqEK8Ex0Fr9vHK63o87LjnFzo3UpNFROdZEu6yPmwZ6P1EEnz47H47NpCArGz
	 CdEK5MEOjmrj0JHhRY797ToXif5aY9bcQcNP7ZjSX5gBH6iGBBHtdoFts+MeozurU2TKd
	 TeOfkzItJKx3RczyqhVESpRtq+ntCoKPjCVFYHIbobbq2OLsMSdNXMMPMXOe6HDIZ6uPt
	 GRde8BpO+13D3Y4HQG1mV72g/RphfpvfRyOiP+zQqyd8Ps2AkJ/PqjFihQCghJfJEj846
	 h7Q4WRCtxdt0RcnXS9fV89hePZ3cTBJzDoazabiYXXHjRnNCKi3JkcMhTTBHuqtCA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="ogP5L/IQ";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B778E606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B778E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ogP5L/IQ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso22117315e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658390; x=1797263190; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pmcL4v1tGufNoWQ3D69ZsSRcXp/EtixBSZ1b+Fe7iUQ=;
        b=ogP5L/IQY2wqZ1XQBfnmMla78p65wTOIjRiVp1JHhOkU3fEvLYcoEvmncgLBkrbtP7
         huXPLP2DLZDm3HuDYoaFu/GX3zl/2BD8FkPMa0PI7V7xVmrhl6tfICOGxfWuoCzwxWSJ
         K5Dp/qaZLbR2eYei5MNJaeGeWu2ntBt/IcT3ZdiH9hZBZE6lSCRr7xfUZBACptqTn78H
         4URalqg7l37N2/Izy4yMJ7R8uBJmmDOqbPwzA5J6NwmQPPxTnr7KrzVhjSnZA3QfQH1t
         PCdVyBo5aFDVMpuDyor/95f8XoeZOLnUJ3zFRwiS4yOFLYzG//pXGV8BPeh4PXdnbDwZ
         vbfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658390; x=1797263190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pmcL4v1tGufNoWQ3D69ZsSRcXp/EtixBSZ1b+Fe7iUQ=;
        b=McZA4+Y2DkU772tBLCM4Aee7QtU471J6HiZuJ3EWmooMcIwONlqt6ii+ELLQAYhRaM
         YpOOzOZIZooX2ctTGsjfV9c8WxNWWWdFRwfrQN5dKPpwE+68fA1sRL0sZv/xpVVcW4XN
         0blS+42ggGrkBLR2loPmlSGVg4MAUEoN5AjKy4ZY5BFN0w925TCKetcu8i5EKjmIrgE4
         F5f/ezwiY4Zv8zS5WUvobYTHf21vEhfg1e8n9koqNS0o63InrusfWjzJjNIMmXPBxQ6P
         x2I4OE6lEdPj5cVtIqpA2HztlB48zCLn9J9Vq0TMG/cRB+4RzIQ7m4vveI20y6xjmrmK
         rogA==
X-Forwarded-Encrypted: i=1; AL+hErHRJHcvyl8GKh7LUc43QMefE401w0p+qhmHzxPlZ0WYfQYG0dLYLmJRSwuZSsWMko5tFqX+qPcfI3I+a/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gT05N5EYlm0p7z3Kff3kMKuLP9oCtEQePRydTwYM0CgCGIA8N
	/Q9MDYx2sALrBJ+8WG1HrmUrFyQraG3eN+gN6TfGtKnXxtMPAjQ9FJGdgrCnlei+TrM=
X-Gm-Gg: AZFdTZfCd/ssKVhlZwwQpn1ndhiXPrYd8kj9j2U5HuBhsETcL9PAbTYlMRJg1RD5WNK
	/jfwfKcwJu97gqIE5/i5dzktbzuL1rBuvVexHfQ/BwUcgTVFc08Y+vcpNS5hm2cYxUO5uemDWld
	Xv398XEcurBb89sCjUznfSzPX3nxH1AjnYsc2cwdeZ2gDAxb5EOZYolbgdAS3KDuBydYt0ncL7s
	MRk5hUJRS4j2y/O47P+AWWUGQjzs8K6Y1nOpE5vY4NgI4MTsMqJ/UfSukXyccY3HCEoE36PLwdI
	fHF4LTRtItsicbHCR/irhf/N9QbZqO/pW5nH5YfG/78IufVnRInkxIvbQaF68/tBiLiPEuiRmeS
	QlEeIdNN8VYPwz8Tpeuemz8pLbpvAdO8LeDgNhPcTYTwKKD6YirUsQosflmg83z6900rUVArrgS
	B4uy76+zFbzs/2Lcq7AZDsSzx6iqjg0qn0ryEP986LQ/OdMVkusudY4QPMr5nFvZeJWxZ0kshNf
	c4LyTuEIrYXXc4uID31OChQKS0K3Xw1avpVO/VPxC6sWuKWhNsz2CPtTbG/FSBBJubK1y3ee36k
	vO5xiLwrUjmBkFnxK7c/IO7Y70agyQWq/oo0cgIGT2MADpyS3UbTkmYy
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr196841445e9.25.1796658390080;
        Mon, 07 Dec 2026 07:46:30 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:29 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v2 0/3] Add the MT8196 GPU temperature sensor
Date: Mon, 07 Dec 2026 15:46:19 +0000
Message-Id: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAMvUFmsC/2WOy27DIBREf8W661IBsS8lq/5HlAWPS0wb4hSIl
 Sjyv5fY3XU50syZ84RCOVKBffeETHMscbq0IN86cKO5nIhF3zJILlEIMbBUv1kKJ1ZHysmcmQ6
 9Uc6pDzQEbXXNFOJ9JR6OWy43+0WuvjB/jUw/t3ZVtxpYU4i5KaVY911A7FF7rflgd9pLJ5EbM
 Xjl0dt+4KH3FpUT8KKPsdQpP1b9WaywzXTH/5nOgnFGHIUiiUFz+WnN4xxtpvf2DcdlWX4BDOF
 yXw8BAAA=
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
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 29 ++++++++++++
 drivers/thermal/mediatek/Kconfig                   |  9 ++++
 drivers/thermal/mediatek/Makefile                  |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c           | 51 ++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h               | 13 ++++++
 7 files changed, 108 insertions(+)
---
base-commit: f66469d9905b39d2c260a15d7d6db450f4db67c1
change-id: 20261115-mtk-mfg-thermal-9f4a7cc786ae

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

