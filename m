Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462537;
	b=5soh5uOblM7OW82cOHutASSSmIIVbRrTJT5cO3utnhcDJ1T5msbVEU7cvXV6sZmGzZuA
	 Kpm9HKCnZ7ZKy9Ppvn4M2A181B5miHo8vGxj3MuShCxBWnQUGf7+HGxwqHc+eYIOpoOWd
	 u4A4YLyASEHtkQwFW5eggofBnGWFrdIDnJuOCJsOU1QwN3xlXFEIfHdHSZpcvNIzrocOr
	 SUpuvW6V0FB4198fin1yN9GvL/4i7ql61AXV3J/8fuXYW6Ckdu4J9namUiQ0yYFtPzP75
	 BL+VBS5Y+XSH7JUoeh7EFT+GAkrdi0wjo+mkHvvdpXuIC3xlFUzfAhmHl19a0fVV+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
	b=hUaW7mMV1xmJ07BhA0bGWG5ryGMewU1NZmadu8FOoQw63ynJZfAnDXs9p1NdoocKyUeu
	 4FF+6kwm8WLqaD+yBab/i1WtgMYCXFwnZLOF+5B+zrcXqjnMlpxyDJzeDGL0ShEi1xXzU
	 9KEZ/2Ii/dMEv7lBVbtSa8QX2ioqe807BhV9Idt2Ld0yxNTBGn91Cbwohvat5vmatji2F
	 l62y/P/WEO3uJxOAf/ZuUnLipUUVa779Cy37aNQTdUZhKGzp+yodseJ0p55NnvpRXGpfV
	 PqppOQ8tx0WzgxVxIwNX3NyV1z7/n9+FNVAGJXht6ZCmGutYgWN0JsyZ0+9vCq1SEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUIw5LDi;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81677606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81677606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUIw5LDi
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso33996515e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462536; x=1799067336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
        b=xUIw5LDiDNOh3ZN0oawerA/T24df7J7rO5tw1XPup0FSiVgQuEPr6lfEJ4geB4qFI6
         +meVwYGKizOju49ubIERbCuMWgG6jL7tQz63L0YsAeK5G+bFl1OXsoMo24kzPQ1617Px
         0XFDqkDOSDt+fwFNKqNIxG1J7jUx+NvvLy9B+7x0GpiLHi1o9CcS8BmUM+hMTgEYYAbM
         C6znYjkwYmTze6LYb41OcHkhrPLgBavlzHgWf0Q+5lWSWvnPiBIS+sP5zst7klv6fj0H
         fuDf4Rf4gqAomI22sBjyxRQOvXBjfZEaHkjDqI44eRj6ADxA95NVFL5vjraqJOlZMJBX
         CYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462536; x=1799067336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
        b=1pjs9ZzgLPPBZzbFORwb0uw3xLoKimaHKiyQ8LXb6U8gIP3oL3Zj0j+aDPd5OSAXZD
         GGULl1qHjrJIAVJOhkb9jkQv3MPakuI3Ngvjkajfgg+9jVzB0/snSURZajJ0Iswe0okz
         uReBV+z+QBJy6Gx+LwFw+S/kBeZqGCe5rM8EG4C7f4OcsegVRaBw98OMyM9i+3iiCHJT
         71ATECuKkDydTQnCOkpv++dQxkSS9VtV9bkYLtqQe/yLJVd1axIUZe7P4RCT/6vYFrXI
         x2m9VjhELUDYwWYh87DyOrEYGruxyT/Tl0hSZhxci82eI9UZ8I8YcVzFfuFnCIAgTrMp
         0TcQ==
X-Forwarded-Encrypted: i=1; AL+hErH3husm/8dzLUgD8AOuHY08eAQPbrmOTjJeCiZSEu9N0rBurgihmDSih+SwUj5vPy/SS9xzd9EU4kXumMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWSO0lx71gUKxNQF6/AjwIAF8l+ufpVNT5IRQxeuIzNAj+AJ9K
	H5XFoxtjFH3/CkxBI3HOqU9nm2B836qVEkEy4GHx13ULzPsnYMKBCjGEqVILoTntTSc=
X-Gm-Gg: AZFdTZf7/+1uBUvAU7j8UcOU0IqW0nt4lmQEb6KT+n8zfAFv1BkO27AeAL2HKavGyCV
	GUIu6+88UsfTO4uwSR41aHYcWEhLxtOd9uO5tmFoHaUNztn50v6kYzyx5EtMcip8YfP9k9XmGX1
	bmOapLyDSUUcO29tLxu4ztY/45KTEnWNbP2PsA49yYBtqkS5AdKNvASoHe5B0afTvFbVXYEiIf6
	qwhbLlLd0f8XIarW1lEAeGD2ka+XoLIn9AANnoNhAGT0piLJFBKVe6AZ07NLYJU9ripCx8H1+6b
	PEVxMATQDq9c+sK9jO+Q7PiFj7Asu6xaPLjypPmoG230AS18tg1JJmAOkwzzqsGCZUSGyxesUyy
	hI6H50YFae5RNkzkp+uXzSKXz1yYJGdBEEKQ1FTOr7ptxHU5F2dKvYMQ+Oj5OhkVMo8Rl4o5cqI
	Ebab1+73JupL7xo0zrSpxtcy/bVAbPYbf3TpPapHdMC2PgO2fBXcn670u2HxaMtt9fAORhj93FA
	hA3w4Dk9RKMl7H5Ig7PSWV/CLUjUVOM5DLgsZXLcayOvE51E76sKnOKd/sgCOIkRB+o7gVQb9X1
	KvTsuMaVMGZX4wQKGg5SLhOHl+L0HIcbiesoiFwkhi2Aq8GX4YGbzBKsFIFlLu5iRgtWvnSdj0Q
	V604K4alCxQq/6kELd2smGietb4bBt4Zsb4epxo9ZaP7Esvov5pEu4AKp0tZyh9mJzwS1foKYJx
	vJOnxe9pcwjGc7VmVQy3ZOHu49uwY+8NM0FuassZmexi1Ktjr663Puuys=
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr327204845e9.17.1798462535739;
        Mon, 28 Dec 2026 04:55:35 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:35 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 0/7] Add APSS CPRv4 support for IPQ8074
Date: Mon, 28 Dec 2026 13:53:51 +0100
Message-ID: <20261228125528.482525-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Changes in v5

- Leave CPR disabled in the SoC DTSI. Connect PMP8074 S3 and enable
  the controller on HK01 and both HK10 variants in the last patch.
- Fail CPUFreq probe when CPRv4 is missing from the kernel or the
  provider is disabled in DT. Use the driver core's deferred probe
  timeout when the provider has yet to bind.
- Explain the supplier state checks in CPR and CPUFreq and remove
  a redundant count_repeat range check that triggered a Clang warning.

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

v4 https://lore.kernel.org/r/20261224164554.970498-1-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 through v4. I used Codex to help review
the reports, implement fixes, test failure paths with mocks, build
the drivers and DTBs, and prepare the patches and changelogs.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts     |    6 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    7 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   60 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2395 +++++++++++++++++
 8 files changed, 2859 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

