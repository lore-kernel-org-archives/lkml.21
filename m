Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546847;
	b=sVxFogJb9W0yh+U+b8phhRgxlp4tip0FitPLr8K//bxhes1YO2vHe+peB0w6TvWpn/ai
	 asc0QK/95aH3QLv3ybJ1itjXQnkNBMdM5rPGMcUFJ4Btg3Fj+VbrEYNaR6vqlb3T4UnWZ
	 8Y3Nc0rSYCrNDFTOZp+0gjix8JnF/ojWhF9vJY/iI+RmeYqnXh/psErtt0oql2AkUPRT0
	 4KiOunhpHtIeFf+dKTGmMJxmWD9A5Fl/vug3AKn4g/+7XkHV5S2urGXIqeTv9xyN4KXgC
	 NCikWNl6slnRD1x9aOun/Xx5hE5GGbeTWO89KbmlppT55uGYf6D27Mlzte4tbZt7htQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
	b=QfkIIDoKzEvqgEytvLv6dpk4o/49FaFDDbHLFcm3CHytwC/BEDAx4vjUxu04PZZG8Xxx
	 dq1KJQU+6+9RFJ0Xjd8txASxZWbBMnVrFdTJ6kGck8bOWFTKvPIMJXtfSVZCJ9lDjpJvB
	 sN/Y2DEsVbGbSmA7WFdLlo/5mBpxoZsmV0wzaiHCejs4i4uDlrki6hT2OSD6wDX6q9gNk
	 Cqjhbit4PlOX95cOmKl2Svv2UClsUAZLe7X5fY/SioN5kHWNuTIbIq2dcv/sKqYQERrj/
	 AHK7sCmqi5wZSs0FaC0+Q+99TPM0x1SQqKX06SwOOiLNsx2klxbsHXTl7SPAVPZxx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Su6cRnEp;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E8A606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E8A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Su6cRnEp
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56b64846dbso16842666b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546846; x=1798151646; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
        b=Su6cRnEpsuvtREzIA1QB1kFNGZEJCABsrsRlxqu6MUTJiGNsXbJd0MLMpMGunRKCkI
         sjDPUHufHvJKiDTPzvsT8X+M1bQVB1kq5OK0RSrbC/KEhIURUCOMIJBKzPL3JJHLJrBZ
         Rq8ma+D4szaZRIEMkipKQmdUa6VA6+d0hmG0zOz1QsBDOg3pQE0n57wZCp0QONiWCSoz
         Vf06P3JBYQji3zCXo6sktODvEEqfrIzBPJ1Ne8623BCGIKcjI38k8uJNZhS1YAs3IBwJ
         6AMgOm3Lvm+Iy8Tvl9eSxq2bWeMKkZK95E2VtNavNoHgCahRMnyGIJS4OqZjCbG4BnHp
         0MEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546846; x=1798151646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ul2GArQXvS2s9opvMGNVgWySNcXa1kkxmnpsGd362XQ=;
        b=2yFsU9nR5yZeyjCQoDo14a3NgOPNUjlVh4GmsCIQl4SyYLCVfWvIWX6R11MkMsWuqC
         wa3hloeDXyyg5MH1GNTo3JggQ+6xky6nYtFioxsYhp7peOKCWjDMq+f6DR3VSsVLbXVP
         BRlJd/1HGTG3qUShgvtrk+U4POdEqJgk4xmyuAmav64bsygKr771akUp4ALaAHs8xCqw
         mGTT0q0SN19Urdfq9mCDxPxkVpLDjgxrhVjx8+HEwrczqA7G4pOD9bgkIzDafQR1KcEy
         BWDg5R8Kl9rjCD2cAoE5GuDCZT38Yljm7011/lWXGuJQLp/qEZ62POOhNOWZcMsD2PXa
         xfiA==
X-Forwarded-Encrypted: i=1; AL+hErGfY0tgyYxPFPSJRVpHVJPdJaAKtQdIRGq8Hw1gjHj45O7eqTEG3XV7G82rrUL7acuDxScz5XqQtG6gRmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbF4I1jo8CXEM9re11QqPqJIdJsuQe2oWcg77bI9DpHjBUH8Wq
	RE6ubtb5h7/KaLXSDmJMD933dxR3VedhPTSatw+/A5Bt3Hb5vFr7x02gYFEnKxaTMOM=
X-Gm-Gg: AZFdTZcSTIu9+DWlg9CS8eftfbvVnNVUTOZg3oh+vpBHlGs2Bt0uQjtIvTq0/QI4rOM
	Zl2Yg1sA0KpEi4gOzKpEUPeql1nZRq4dy95w3vy9B5p1nVjDU5Qu9AnZuS8EUvsGZtemvHVV9As
	Z3EmmS0iVYRCcPsHTfpL+YQ4pZYhOU1Gj1w4nRFy8RCjXICZis6L2qVV7K+Y4J+Q5uNPzlL1IxV
	e120qvmZCXhy75KUMz/sW/6B5K6lG6utlOAnY1RXVRp66ychcDJ0++/8skeWJryiBFVdVdXOaym
	cOtnDtar1WJKkBiqRNjetGbY81uaotQZr2+Mx3RLeNo67m07bF2+XpoGDhu/BO27OQLGfSKIzKl
	vlhPx2OviqiKsDRNLUVm5rE4D/aCEQoFrupqIpksh5sLrM2kgBOcKCzD85Eirms2wQMbpYXt8PJ
	s6D4ZFqb/0wae84aiQ7p06kTW01I0/Esdjt9y2HvRHdNEBd5aESpAp6ueRgwsdVFbS/4frMh2uq
	ObjSJUYx8lRu7FzfD/HU0EoZsauXY6XcjrKGjOtxF9Cxel9yEoZvvZJ+6qmbD9YdhtJv/u2SKhJ
	dfHJQRKoXjFSiHAyQ5QVGSWIx0YT9fDRX5yczruEnY102/8dez44WLUKypFE3aqRl9JZX2wjZA0
	mVEegO4LqFGb2YRyGe9UkiXV6M7U3jcEpepdhuP8=
X-Received: by 2002:a17:907:1c85:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c56a36db35amr244945766b.12.1797546845602;
        Thu, 17 Dec 2026 14:34:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Date: Thu, 17 Dec 2026 22:34:01 +0000
Message-Id: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAFljJGsC/1XMQQ7CIBCF4as0sxYDU0vVlfcwXWChdBILBAypa
 bi72Lhx+b/kfRskE8kkuDYbRJMpkXc18NDAOCtnDSNdG5CjFMhblnAJVqzM67AwbOuOkl8U76B
 eQjQTrTt3H2rPlF4+vnc9i+/6g0T3D2XBODsZPGv56PtRTbcnORX90UcLQynlAxdGR8SpAAAA
X-Change-ID: 20261203-s2mpg1x-odpm-232022609a05
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
measures the power or current of up to eight of its buck converter and
LDO outputs, and of three external rails sensed across shunt resistors,
using a multiplexed 12-bit ADC, and accumulates the power samples.

This series adds DT bindings, an IIO driver, and Pixel DT support for
the power meters, providing:
  * single-shot power and current readings for all regulator outputs
    and the external rails described in DT, the voltage of the external
    rails, and the battery voltage;
  * a triggered buffer with up to eight inputs and the accumulated
    energy of each buffered rail;
  * hwmon support through iio-hwmon nodes in the Pixel DT.

Some behaviour is not covered by the datasheets and was measured on
oriole and raven; the driver patches have the details:
  * The PMIC sample clocks are several percent off nominal (between
    -5.9 % and +7.7 % on the six PMICs of two oriole and one raven), so
    the energy uses the sample counter and the time between accumulator
    snapshots instead of the nominal sample period.
  * External rails read differently when only one external channel is
    enabled, so all three are enabled whenever one is measured.
  * The datasheets only give the maximum measurable shunt voltage as at
    least 30 mV. The driver uses a 32.5 mV full scale, as the downstream
    driver does; measurements against the battery fuel gauge favour at
    least that.
  * On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
    undocumented 8-bit signed delta-sigma offset trim across registers
    0xee[5:0] and 0xf1[7:6]; on oriole and raven each step shifts
    non-zero external shunt current by about 1 LSB without affecting
    voltages or internal rails. The driver applies the same offset on
    probe and restores the original value on unbind and shutdown.

lm-sensors shows the power, current and voltage of a rail with the
rail's label and their units. A sensors.conf can name them differently
where wanted, e.g.:

  chip "iio_hwmon_s2mpg10-*"
      label in1    "vsys_pwr_modem voltage"
      label curr7  "vsys_pwr_modem current"
      label power7 "vsys_pwr_modem power"

Merging and dependencies:
  * Patches 1-3 are the DT bindings. The MFD bindings in patches 2 and 3
    reference the meter binding from patch 1.
  * Patch 4 adds compatibles to the MFD meter cells. Until the DT has
    the power-monitor nodes, the MFD core warns once per PMIC that it
    failed to locate the node; nothing else changes at runtime.
  * Patch 5 adds the IIO ABI documentation and patches 6-14 add the
    driver incrementally (base S2MPG10 single-shot, external shunts,
    DSM trim, sampling frequency, triggered buffer, energy, PM, chip
    info, and S2MPG11). The driver includes the binding header from
    patch 1, binds through the compatibles from patch 4 when present in
    DT, and falls back to platform device IDs on older DTBs.
  * Patches 15-18 describe the meters and hwmon nodes in the Pixel DT
    and need the binding header from patch 1 to build.
  One way to merge this: patches 1-14 through the MFD tree with acks
  from the IIO and DT maintainers (or patches 1-4 through MFD as an
  immutable branch for IIO), and patches 15-18 through the Samsung SoC
  tree once the bindings are in linux-next.

Runtime prerequisites sent separately:
  * A fix for a NULL pointer dereference in iio_read_channel_label(),
    found while testing unbinding with iio-hwmon [1].
  * Two sec-acpm MFD regmap cache fixes: marking METER_CTRL2 volatile
    (without which measurement data can be latched only once) and
    switching the s2mpg1x regmaps to REGCACHE_FLAT_S (so failed ACPM
    writes do not poison the cache) [2].

Tested on oriole and raven: single-shot and buffered capture, energy
against the sampled power at 62.5 to 1000 Hz, accumulator overflow
handling over 20 minutes, device suspend and resume (pm_test=devices)
with an active buffer, driver unbind and rebind with iio-hwmon
consumers, KASAN, kmemleak, lockdep.

Link: https://lore.kernel.org/r/20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org [1]
Link: https://lore.kernel.org/r/20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org [2]
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Split the sec-acpm MFD regmap cache fixes (METER_CTRL2 volatile and
  REGCACHE_FLAT_S) out into a separate MFD fix series [2].
- dt-bindings: iio: adc: samsung,s2mpg10-meter: present channel reg
  values in hex in the binding and header, and explain why no fallback
  compatible is used (Conor).
- Collect Acked-by (Conor) on MFD bindings.
- iio: ABI: also document in_powerY_sampling_frequency_available and
  in_voltageY_sampling_frequency_available (dropped v1 Reviewed-by due
  to the added entries).
- iio: adc: s2mpg10-meter: split the driver into 9 incremental patches
  starting from S2MPG10 single-shot support, shorten commit messages,
  and group/trim includes per patch (Andy).
- iio: adc: s2mpg10-meter: expose sampling_frequency via
  info_mask_separate on all voltage, current, and power channels
  instead of mixing shared_by_all and separate, and report read-only
  min(int_rate, ext_rate) on external power channels (Sashiko).
- iio: adc: s2mpg10-meter: prevent restarting the meter or re-queuing
  delayed work after .shutdown(), clear EXT_CH_EN and remaining enable
  bits on partial errors in s2mpg10_meter_stop(), retry buffered restart
  on transient PM errors, and handle DSM trim restore/re-init across
  hibernation (Sashiko).
- iio: adc: s2mpg10-meter: add a platform_device_id table so the driver
  can still bind and expose internal rails and VBAT when a DTB omits
  the optional power-monitor subnode (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (18):
      dt-bindings: iio: adc: add samsung,s2mpg10-meter
      dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
      dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
      mfd: sec: Add compatibles to s2mpg1x meter cells
      iio: ABI: add power, current, voltage and energy attributes
      iio: adc: add Samsung S2MPG10 power meter driver
      iio: adc: s2mpg10-meter: add external shunt channels
      iio: adc: s2mpg10-meter: apply DSM offset trim workaround
      iio: adc: s2mpg10-meter: add sampling frequency control
      iio: adc: s2mpg10-meter: add triggered buffer support
      iio: adc: s2mpg10-meter: add accumulated energy channels
      iio: adc: s2mpg10-meter: add suspend and resume support
      iio: adc: s2mpg10-meter: add chip info structure
      iio: adc: s2mpg10-meter: add S2MPG11 support
      arm64: dts: exynos: gs101-pixel-common: add power meters
      arm64: dts: exynos: gs101-pixel-common: add s2mpg10 power hwmon
      arm64: dts: exynos: gs101-oriole: add power meter and hwmon
      arm64: dts: exynos: gs101-raven: add power meter and hwmon

 Documentation/ABI/testing/sysfs-bus-iio            |   17 +
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    |  124 ++
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         |   29 +
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         |   29 +
 MAINTAINERS                                        |    3 +
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts |   51 +
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  342 ++++
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts  |   38 +
 drivers/iio/adc/Kconfig                            |   13 +
 drivers/iio/adc/Makefile                           |    1 +
 drivers/iio/adc/s2mpg10-meter.c                    | 1940 ++++++++++++++++++++
 drivers/mfd/sec-common.c                           |    4 +-
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |   74 +
 13 files changed, 2663 insertions(+), 2 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261203-s2mpg1x-odpm-232022609a05

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

