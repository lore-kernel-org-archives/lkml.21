Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130768;
	b=irj17o4036FhNYnyNALRWNPF4IfmTJowbk625iaq3ZmDXiYIcJB7+P4As06Iz44Oi8Ix
	 eQ3hMyzkttxfITpfm1dsMXVT7ir4ubMieRbMLOzKBPCfo5B0jCTiPyygHr2JDAnreRtyG
	 p5Uu30IsAdSuep4wekyH1mBvi65GDu8JLLZr8rPPmHFDeDhri0t/v03lBcogPipKlsqat
	 0wOKo1M2g5OLpi2+WKcNdxAfJZtEZNI7wSa2X1s8QbdnWNvz3FeiPc5xlpz2uFwIiG1xq
	 CgrEu1eOncujoaZTxAIFyedhfRK52vI9xxnT78adyCYPkTzjYtURq5UTkV2JhJVYVLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
	b=DNrheNtUdVXpi5l7vhak2sSeWDJBOjnWlYxAmWvWSnKx2X7cda+I1FAX+p/K2MIeqSdS
	 /Crk/USymPClVZGk6s6MpY3JLzQGw+jQkPqT8wn/bP7npCN2y6y0RAqq8mKDfeFiwamoV
	 93GEf/UCq8YAsNUJqtBC9NPwDa34spprt0oU/cewB7viJKP22iZx/xNOPeUzkiVKCIDrM
	 DxIOOku7eVOASaWat+Q/y3sdnYi73bq76U8YyaKxcU/6JdbdJJj//qKoLZDoeWc2mjo77
	 8+vT7UiD6XYtW1SX9PFzwRFhVbyAltQrAnp4oI+DlFjyPGqHV+o3Bu97r4mNDNNFKfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3/xRZqU";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CA5606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CA5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3/xRZqU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso18707605e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130765; x=1798735565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=p3/xRZqUAdDEQMGF89KrokCPtlnxMZitAVjeOtUVcIZBmGcJJqGj/FtUIaHuAudBLS
         09co19lzArikhnUs4fZRhpxpmbJV5Nglbe/IhklKHNQP8x5EZ+rdV5Y18dvmhfIP7MpA
         odY/O0teahonTUjCiHGtbDsWptyfAxeLgq0vCHdsxIl6crKC2isLDFBRtTIJoTY1kQXt
         gYcUKDBkKSAxbOWd9omk5yW+ngsFwIYhyGpdOl2kSfjQCAQyITUeN9ABMOIpR4urlObY
         GcJAQNlOgAOaLXHlHVOnO97u1Q4DAGiP+i7/UvN0/r9wYP9/B/KFAPEPAj8thaggM7kR
         HxeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130765; x=1798735565;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=jLTe4LH2absOJf+UmrZyWTm0RTfDPDxEIQ92tBYUg51ZsKcEfNBevz0Cq1mMYgsfhN
         +td34SoulBQDqYvqoizIWP8kQ09+hW9S62728F5nyomxBHMjv7IY4km62nwzHpn9FPSW
         7gS5Fr5X1iiQW0L1ARVH8ehu+ldoavej55AaT//zsm6kJjc0NWLkqYtofvBSEhw/ojKw
         yrVedDlESYX9OljrQL85q9gOyhKHOeNeX2jdQXETAHJWyVHWY+1uLVXpFcj1cwotWiea
         RkE530KsJiK2nw/4mp6VXjaHvdXkQWxAdPXqmrZqMpUBZNOw/6LjRN3n6IzZZmAe8FF7
         Cvog==
X-Forwarded-Encrypted: i=1; AL+hErFtQLViggTJ8Zy/mDdkfR7kyURDk+C1lU8nk8sbigAeumuPy5bAoD2LGUA0bCT2aN7ZZE6cVIgxUeWJXjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXBtCcIv6vpzcVzbpOh5dqqv0wPBmOZIwiBrYO74ZQsMmctkpl
	TucdwgYiaW86xlw4waXLLPgoXX1zabSDRnjC/A2LYeLTpAc/BpRYq0Nu
X-Gm-Gg: AZFdTZdbBHzYBlQ9q9BSU7/qoH+/oFRF5qv9w0J6PybTmSQBfiC7pAPT+BdN/I9/UI1
	jQTshTnHY/egIAaCHfJJPJ3g/82WTdXFGAGKXMxWbGJSFHfMwv8VDLhEqwZTDdqintzXocnvTS6
	ACxulEPeSHwpHBhA8PlL8+YvPbpv6YSlfpdV3KfYRl3WGss6ttk4HWd4LDy3RA6ksg75KKW7HLL
	/951+MJQir0bQdnVad/dFwOQ/whkhulqVlQv2bUI5CvT1pfHSVKB/gbP156F2ElujX3wCQhlmbw
	TipfA6ygr3nh3QfHnqAYRZAFXyWmDGZ7fhElC39rYLvO8EWXucF+Q9XA46jOsIpuFrHir0fAosK
	67FUWj5nCR6NMrSHaF4+jHwp2Z+VLyyVvhf5DhYdn/Q8Tjj7wfOF1PkfP3u3TsDwmH5OqtBWc7n
	VcjiEdacWXd8gXeqdhyVLaGr3MrZS6Zdr1T4PpGBOS5neLZNfIdSNoSFYoySFNidyFmPRLQJthi
	40QFFTO/OIXh+e9wVRwUqYsd+WUiUiek1bt4O8OU3Gkr6OXFRvJvfF33QGy62QjsLBB1LcPBKr4
	88Bpy4va9Nrs4vcAluAhTx18Gc4gmlCViOVzBmeRp+Ok/Ftmi53EZAAjP2tUU+7RlTkU5gL7Axf
	UolQ9S90BccwKwM7rUfRYQAoQ6C7GHiJCSy+2i955+y9flOux/M9Hv8D/cWeIo38plTCM15enm7
	3OY8YG23wLPydrz4hR7XhW+htmTJdr54bb2FTL7Qganj/eM2nKlMHHK5Y=
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr162381285e9.7.1798130765242;
        Thu, 24 Dec 2026 08:46:05 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:04 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 0/7] Add APSS CPRv4 support for IPQ8074
Date: Thu, 24 Dec 2026 17:44:31 +0100
Message-ID: <20261224164554.970498-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series enables CPU frequency scaling on IPQ8074. The four
Cortex-A53 CPUs share a clock and a single APSS Core Power Reduction
v4 (CPRv4) power domain. Each CPU OPP requests a voltage corner.
The SoC ID selects the Acorn or Hawkeye OPPs, with maximum frequencies
of 1.3824 GHz and 2.208 GHz respectively.

The driver derives voltage limits and ring oscillator targets from
the calibration fuses. In closed-loop mode it uses the oscillator
measurements to adjust the CPU supply within those limits.

Dmitry Baryshkov's parallel CPR series[1], provides also CPRv3, CPRh as
well as GPU support, those are not provided by this series.

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v4

- Mask interrupts and stop the loop before clearing IRQ status.
  Clear stale results again before unmasking at the new corner.
- Limit voltage interpolation to the fuse frequency range and use
  a 64-bit divisor on 32-bit builds.
- Track regulator votes separately from thread state. Restore the
  IRQ mask and loop state if power-off fails.
- Look up the APCS regmap before adding the device link, keeping
  the supplier locked across both operations.
- Return -EOPNOTSUPP when CPR is required but CONFIG_PM is disabled
  to avoid deferring the CPUFreq probe indefinitely.
- List clocks before interrupts in the binding example and DTS.

Changes in v3

- Use a zero-cell specifier for the single APSS power domain.
- Order CPR and CPUFreq removal using device links. Keep the CPUFreq
  domain attachment separate and retain Viresh Kumar's Acked-by.
- Restore supply and mux state on failed transitions and track
  closed-loop voltage changes only after successful regulator votes.
- Validate fuse data and register fields, widen timer and quotient
  calculations and report the loop state in debugfs.
- Distinguish QFPROM cells sharing a byte and correct the size of
  the third oscillator selector.

Changes in v2

- Include IPQ8074 support in the initial driver patch.
- Move the fuse corner mapping into the driver and use a standard
  OPP table for CPR performance levels.
- Apply fuse revision adjustments, interpolate corner voltages and
  honor the CPR mode selected by firmware.
- Handle dropped performance votes and release resources on detach
  and probe failure. Register the shared IRQ after controller setup.
- Include the PMP8074 PMIC on HK10 before referencing its S3 supply.

Previous versions

v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 and v3. I used Codex to help review and
implement the fixes, test failure paths with mocks and prepare the
patches.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   52 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2392 +++++++++++++++++
 7 files changed, 2836 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

