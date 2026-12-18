Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797637889;
	b=WvSNu5r/DxPsBOgUkkIk3p/fhTDbgyshJRrSX/N4MfxH8Yx5Ipknte3G1zwh17kq1nMW
	 2h04QO6b7MiFkM6ZJzCti7ibe9/+LA/BqHwtSZ9hGAjCXInpkGfJ+lUFF82IUjVaBKQQo
	 Wb7WWeUTP5MOSI4sZnRrGKcsaBArzQybbA6Mw0gnyiYJg+CRQsa9vLpIZt9kmdjeEYAwM
	 pvkLdD019yaC7d0MHv3RaGxe0ZCF0BOSgC6jmvF5oVabqm0V3jgNZD158fkKvYrUgi/B8
	 h+5N11iSdb4AlcBk3DnwDELAA4MtsOBQcTjGphan8SMXTL52FthzuoL7gli0y/xkgig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
	b=B4dMtXuIqNBx7oa5yAQYq4bUVGbVWGg5BWjk5nGn77ZcXGdgKrrF7Gyw/8k3B+z/JnNp
	 BfLyi6Mvvu1zrkJOrZtdv8j3pu8IL1WImUoQxhOt8H+Pxf+TKrlDRIni+MrA5xKtXgVYm
	 JhOEkTiBBQH6yTERV+necqHnsWwpmIgOhYuIpaI79HPsm2ePrY9Fvsw2pqkzl/475bFmY
	 A1XA7YnkYhmPOFWGn1Ldini6LRH6IeaRfOlIwC3vEnpcbpHx++z3MCjIh3JAjT8koHzol
	 GKpJzf9FemLKRjlazhjMm9CssiWCQkz4RrPOdz1SszlgHjK43gl0kJxgJj8auezsSfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p213QpIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330EB606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 23:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p213QpIg
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02426c82cso23167511fa.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:51:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797637887; cv=none;
        d=google.com; s=arc-20260327;
        b=pl4PwI9YGjXxyFw3EyDaSmwZW+/MQZSKO8UfnKgi20K4DVUZiPrB5qkfj5Mv9vhiW0
         LFBLY9Ggi1cEJMmzZxvBETbnVyMU6RDgMFXg5G34c0PgCqXC6pFR4ksCIpm7d68quS7H
         efEGImVjdPQHapXnE8QhOXbGpkMhgiQm6WrGEXTGYP5u56saLU48DC8qZbRCaj7I/UEo
         iVZexyLGIZ3HDZQUe4584IK8hoFoS01ytDse8z6TZBhGMijp5KCd8HLoARjqjJlgxdPb
         KQ0c3xtcj6vRUK1XX0LI8OB4JiaRZvIYWuuuhTxt1CjS12ExtnetTsakY91UAhT6rVjh
         bKEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
        fh=RX7FqQ7D7eSduK2hbMH+L0l3owPiUYQGPop+QOR5xWY=;
        b=Y7Bt2ftLf2gsqLmQjCXvk3yr9Aufcupl7yNCQPK3wjTvjs0V291tYMm8ftfMC/+5Ki
         EC+NDGaaV0OR8huDAW1ztp2+zS5077jaFcC4Yy3MOsPAcyDrpeBraeFl1sC81pBK8hKp
         DT2lSIC2ur1Rv6Z3O4TbUHe1P5EJ2/U5BNdDPy2nf5oNUYV02bQB06lQb/JmzcOM/z8w
         gd1eh4R7rWquAlPIXENsqWFQUaZJNHifJzk2p7nJXfPtvi+4oXRAQdpjfPFuiPaqn7Ic
         ZfClItAYVGE0JwNP7/Bdt/HooZmHWAhhGGNtMOUepP0zgmVVdtwE1M+fjX7l0p8N9LS4
         Pqog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797637887; x=1798242687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
        b=p213QpIglTFMNoi9PrLHNf1nLPYLJ/kJx0nXRqRFWCkCFfAzmLS/dY09hoKG6VffT0
         m1/unnkO2+ty+gcKsowGQ4d+QCQbtiZY1b1h2uSHnu4kduiRksfE0yIllyj5iYU6n7wr
         qv+6IEZiXMCma6C5kURi7wzLrXKB3tl/s9/pqGQdJga6pkvWCkFbe5DA5fZTDo45Vhfo
         RPKPn3flzrbLxf1EFHPvqL5NWSHwbvERj7wOGY85pWl84BWghoecJkNECBrhM6oyoHHo
         bOE7kqYssw3X34uRayI+UmuJFRlvY43TvYLglHxzYb45zRyFwZliktMaCO0ikyr77Gek
         cghw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797637887; x=1798242687;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LlvBt9cTWw3a6R0PA7t/pwAbqBGvf1iWnfURxjBpn84=;
        b=DfoR+3oeydjWz7AGzsdbnD5mMWHS7SM33vdAtFQ9NDLpUAjylTavyygjTpQtZVQw4s
         ZID1xFeOM9KGZxpbcNZe6we46UleqIM9pML0AUvXafPnVOd5xqmAUePB4Z+7o7ditFls
         bNmQtmFM43m3XYbvOzhGdRl7mNFggjzZrhzBScYp+5gDgqq64dr2a0W1bvWKx10micDu
         o3YgjkMxuDY1t2raHlRHYaCKpRKpATe/DKLmgFSilGkHg2EgHikiHxTAZiOOKF9r8KRm
         BHM1FyGQpwElyvsvgNFnGoloarzpcVmW+NrOhGxCGwJDyIs5SozqHYmnxkl9CWYfqX3s
         qZnA==
X-Forwarded-Encrypted: i=1; AL+hErHAS7Cd3hPzx9WPd9Kr7ZowJ+On4KedgbTLzSsnE3eylaJ27kAsnqTllmtw8yMleZHoNyNmampBHVAy2Sg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDjxgLjXeW5i383RJ25+dLx738doK/ai4rem+J812tVqbvyHrI
	Hl7iAUKt/R/b35OFVL4kKsWZooEgKRjW1cPI0fjDOr5eOugLKtCtvP+6vxVLakzcHeTGv0P2dT1
	LT24VZ+7c3NTRRWB5Gpe/AtPGfOHVgs6fTcwG
X-Gm-Gg: AZFdTZctglwqz0kRcBh0KHM9LLT/HUV73/c5ie87y9B5yowLiqGsPtD6PEntpIlsCcG
	E68qW8byycjSlR/Ea4Oi/DR5fKej7D/ckCbkaaQe2gGbdTluAkm4jl1MAF+26sjzc8xjHZo0j6B
	eY9x7/x9mhKDw1aac39gNKWq0NQvtQcqtdgTrdOuW13sghc8duJ4143sERUM0US0ZlsPNG2o1lL
	J+pauf7W5UEVdeYXrGZnzfSEzztDZngHfKEsBSTBvXWfZOjEh7rTZIzRpqVss/lb1p5jtgkxgOM
	96Adfp33K8c+NjXs5xNdjkJsd2PK1c8CprFMg+75GBKgCzTj1IGR9Nx42RQWKHUr3VJCxmo+/Ce
	J8a5fsv9rz9zhhJX7Qf27h40VWbSOGEzmks/R3HmhFO1+4Gl0bc1NwncN6qeP
X-Received: by 2002:a2e:ac05:0:b0:3af:e24a:38e5 with SMTP id
 38308e7fff4ca-3bba6c7ac6amr16753061fa.26.1797637886978; Fri, 18 Dec 2026
 15:51:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Rafa=C5=82_Wysocki?= <rjwysocki@gmail.com>
Date: Sat, 19 Dec 2026 00:51:11 +0100
X-Gm-Features: Aa3M54p6xnHIpsAqXcWY5g6eaNY2pOuB3P9kqzm12_y7Vj5u3DxwygQR5HTqOgY
Message-ID: <CAJZ5v0gD31cgcbQJtQSoBDD8JyzMmB5xUygzBWZ7OGt4m3f_yw@mail.gmail.com>
Subject: [GIT PULL] Thermal control updates for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux PM <linux-pm@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Lukasz Luba <lukasz.luba@arm.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

This is sent early because I will be mostly offline for the next two
weeks.

Please pull from the tag

 git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm.git \
 thermal-7.5-rc1

with top-most commit d07087a96e3c6b823f7257ab162401fba4537682

 Merge branch 'thermal-intel-dpti'

on top of commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

 Linux 7.4-rc7

to receive thermal control updates for 7.5-rc1.

The largest single set of changes here is the Intel Direct Package-level
Thermal Interrupt (DPTI) support update to allow the target CPU for
package-level thermal interrupts to be selected instead of always using
the first CPU in the given package as the target one.  It also adds
a sysfs interface for user space to select target CPUs.

The Samsung acpm-tmu driver fixes and cleanups are also quite
significant in size, but they are more or less assorted updates.

New chips, RK3308 and RK3572, are now supported by the rockchip
thermal driver and there are new CPU models (Meteor Lake and Lunar
Lake) for intel_tcc_cooling.  Also there is a new device ID, 200
series PCH-H, for intel_pch_thermal.

The rest is fixes and cleanups, mostly in drivers, but also in the
core and tools.

Specifics:

 - Allow user space to select target CPUs for package-level thermal
   interrupts in Intel processors via sysfs and update automatic
   selection of the target CPU to avoid CPUs isolated at boot through
   the nohz_full and isolcpus=3Dnohz command-line options (Ricardo Neri)

 - Avoid cur_state underflow in the Step-wise thermal governor (Andr=C3=A9
   Draszik)

 - Fix truncated cooling state transition labels in thermal debugfs
   output (Sumeet Pawnikar)

 - Fix trip restore on resume in the processor_thermal part of the Intel
   int340x thermal driver (Weidong Wang)

 - Apply balanced params while balanced profile is active in the
   soc_slider part of the Intel int340x thermal driver (Srinivas
   Pandruvada)

 - Add a hidden choice to the platform profile interface in the
   soc_slider part of the Intel int340x thermal driver (Srinivas
   Pandruvada)

 - Add Meteor Lake and Lunar Lake CPU models to the intel_tcc_cooling
   thermal driver (Dennis Chen)

 - Add 200 series PCH-H device ID to intel_pch_thermal (Magnus Leatti)

 - Use clamp() in pkg_temp_thermal_device_add(), use guard(mutex) to
   simplify the code in the Intel powerclamp thermal driver and return
  -ENOMEM on allocation failure in that driver (Thorsten Blum)

 - Make the Intel HFI thermal driver disable HFI on shutdown and kexec
   to prevent firmware from corrupting memory (Jez Ng)

 - Do not log an error on unsupported CPUs in the Intel powerclamp
   thermal driver (Breno Leitao)

 - Fix missing NULL checks in configuration_default_init() and in
   configuration_init() in the thermometer thermal utility (YanLong Dai)

 - Prevent the tmon thermal utility from allowing a local attacker to
   clobber files via a symlink in /var/tmp (Lee Jones)

 - Add Rockchip RK3308 and RK3572 TSADC support along with the
   corresponding DT binding compatibles (Christopher Hoover, Cunhao Lu)

 - Document the Qualcomm Halliday TSENS compatible in the DT bindings
   (Stanislav Aleksandrov)

 - Document the Amlogic C3 CPU thermal compatible as a T7 variant in
   the DT bindings (Xianwei Zhao)

 - Replace the hardcoded CPU-to-cluster node mapping in the Qualcomm
   LMh driver with per-SoC match data to support asymmetric cluster
   layouts such as the 6+2 topology on SM7250 (Sreeshankar K)

 - Fix spurious CPU throttling on GS101 by programming the ACPM TMU
   hardware throttling slot from the lowest active hot trip instead of
   leaving it zeroed (Christian Loehle)

 - Fix the Exynos ACPM TMU system resume error handling, disable the
   IRQ across system suspend/resume, implement the .change_mode()
   callback to keep the hardware sensor state in sync with the thermal
   core, and rely on devres for the probe error and remove teardown
   (Tudor Ambarus)

 - Fix IRQ locking and error handling in the Exynos ACPM TMU threaded
   handler, return -ENODATA for disabled sensors to avoid an endless
   retry loop, and annotate the lockless sensor->enabled access
   (Tudor Ambarus)

 - Add the missing REGMAP_MMIO and PM Kconfig dependencies for the
   Exynos ACPM TMU driver and use the linux-pm mailing list in its
   MAINTAINERS entry (Tudor Ambarus)

 - Rename the Exynos ACPM TMU platform driver to "exynos-acpm-tmu",
   disable regmap locking for the INTPEND reads, and clean up the
   Makefile, probe error logging and runtime PM error checks
   (Tudor Ambarus)

 - Release parent-bound resources on probe failure, validate the sensor
   count read from the DT, and disable the hardware on probe failure in
   the QCom TSENS driver (Daniel Lezcano)

 - Do not arm QCom TSENS thresholds outside the hardware trip range to
   prevent interrupt storms when there is no trip on one side of the
   window (Julius Bairaktaris)

 - Write the never programmed LVTS_CALSCALE register and fix a 32-bit
   overflow in the MT7988 temperature-to-raw conversion in the MediaTek
   LVTS driver (Ilia Snezhkov)

 - Serialize the MediaTek LVTS set_trips() per controller, recompute
   the shared thresholds across sensors, mask the interrupts before
   updating the threshold registers, and skip sensors without a thermal
   zone in the IRQ handler (Ilia Snezhkov)

 - Fix the Tegra114 SOC_THERM shifted_cp sign extension which broke the
   GPU and memory thermal zones (Svyatoslav Ryhel)

 - Avoid the Tegra114 SOC_THERM intermediate calculation overflow, which
   capped the readable temperature range, by using a lower precision
   mode (Patrick Fischer)

 - Fix the teardown ordering in the Amlogic, i.MX8MM, Renesas RZ/G2L
   and Broadcom Northstar drivers so the sensor is not disabled, clock
   gated, held in reset or unmapped before the thermal zone is
   unregistered (Arina Kharlamova)

 - Use pm_runtime_resume_and_get() in the i.MX91 .change_mode()
   callback so the registers are not accessed before the device has
   resumed and the usage count is balanced on error (Lee Jones)

 - Check for sensors before reading the calibration fuses in the
   Renesas R-Car Gen3 driver to prevent a NULL pointer dereference
   (Yaohan Li)

 - Fix a device_node reference leak on the Airoha EN7581 probe error
   path (Xiangwu Lai)

 - Select REGMAP_MMIO for the Armada, QCom TSENS and Allwinner sun8i
   drivers to fix build failures (Pengpeng Hou)

 - Use signed integers for the thermal zone coefficients property in
   the DT bindings since the slope and offset can be negative
   (Daniel Lezcano)

 - Remove the dead thermal-fw.c and thermal_fw.c files which were added
   by accident (Julian Braha)

This material had a merge conflict in linux-next with the tip tree:

https://lore.kernel.org/lkml/awW15Y9UfTqy_AyB@sirena.org.uk/

Thanks!


---------------

Andr=C3=A9 Draszik (1):
      thermal: gov_step_wise: avoid cur_state underflow

Arina Kharlamova (4):
      thermal/drivers/amlogic: Disable the sensor after the zone is gone
      thermal/drivers/imx8mm: Keep the clock on until the zones are unregis=
tered
      thermal/drivers/rzg2l: Release the TSU after the thermal zone is gone
      thermal/drivers/broadcom: Unmap PVTMON after the zone is gone

Breno Leitao (1):
      thermal: intel: powerclamp: Do not log an error on unsupported CPUs

Christian Loehle (1):
      thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling

Christopher Hoover (2):
      dt-bindings: rockchip-thermal: Add RK3308 compatible
      thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver

Cunhao Lu (2):
      dt-bindings: thermal: rockchip: Add RK3572
      thermal/drivers/rockchip: Add RK3572 support

Daniel Lezcano (4):
      thermal/drivers/qcom/tsens: Release parent resources on probe failure
      thermal/drivers/qcom/tsens: Validate the sensor count before
initialization
      thermal/drivers/qcom/tsens: Disable hardware on probe failure
      dt-bindings: thermal: Use signed integers for coefficients

Dennis Chen (1):
      thermal: intel: intel_tcc_cooling: Add Meteor Lake and Lunar
Lake CPU models

Ilia Snezhkov (5):
      thermal/drivers/mediatek/lvts: Write LVTS_CALSCALE in
lvts_ctrl_configure()
      thermal/drivers/mediatek/lvts: Fix 32-bit overflow in
lvts_temp_to_raw_mt7988()
      thermal/drivers/mediatek/lvts: Serialize lvts_set_trips() per control=
ler
      thermal/drivers/mediatek/lvts: Recompute shared trips and mask first
      thermal/drivers/mediatek/lvts: Skip sensors without thermal zone
in IRQ handler

Jez Ng (1):
      thermal: intel: hfi: Disable HFI on shutdown and kexec

Julian Braha (1):
      thermal/drivers: Remove dead thermal_fw files

Julius Bairaktaris (1):
      thermal/drivers/qcom/tsens: Do not arm a threshold outside the trip r=
ange

Lee Jones (2):
      tools/thermal/tmon: Open log file with O_NOFOLLOW before
validating and truncating
      thermal/drivers/imx91: Use pm_runtime_resume_and_get() in
imx91_tmu_change_mode()

Magnus Leatti (1):
      thermal: intel: intel_pch_thermal: Add 200 series PCH-H device ID

Patrick Fischer (1):
      thermal/drivers/tegra: Avoid SOC_THERM calculation overflow on Tegra1=
14

Pengpeng Hou (3):
      thermal/drivers/sun8i: Select REGMAP_MMIO
      thermal/drivers/qcom/tsens: Select REGMAP_MMIO
      thermal/drivers/armada: Select REGMAP_MMIO

Ricardo Neri (13):
      thermal: intel: Keep directed package interrupts off after
syscore shutdown
      thermal: intel: Prefix log messages via pr_fmt()
      thermal: intel: Move the sysfs device helpers next to their callers
      thermal: intel: dpti: Adopt the dpti_ prefix and the owner terminolog=
y
      thermal: intel: dpti: Tear down DPTI only during boot
      thermal: intel: dpti: Introduce struct dpti_pkg for per-package state
      thermal: intel: dpti: Configure the local CPU by value
      thermal: intel: dpti: Factor the programming sequence out into a help=
er
      thermal: intel: dpti: Program the directed interrupt on the target CP=
U
      thermal: intel: dpti: Add rank-based owner selection
      thermal: intel: dpti: Serialize updates to the directed interrupt sta=
te
      thermal: intel: dpti: Avoid nohz_full CPUs when possible
      thermal: intel: dpti: Add sysfs control of interrupt owner

Sreeshankar K (1):
      thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings

Srinivas Pandruvada (2):
      thermal: intel: int340x: Add 'quiet' to hidden choices of SoC power s=
lider
      thermal: intel: int340x: soc_slider: Apply balanced params while
balanced is active

Stanislav Aleksandrov (1):
      dt-bindings: thermal: qcom-tsens: Document the Halliday Temperature S=
ensor

Sumeet Pawnikar (1):
      thermal/debugfs: Fix truncated cooling state transition labels

Svyatoslav Ryhel (1):
      thermal/drivers/tegra/soctherm-fuse: Fix shifted_cp extension

Thorsten Blum (3):
      thermal: intel: powerclamp: Return -ENOMEM on allocation failure
      thermal: intel: powerclamp: Use guard(mutex) to simplify the code
      thermal: intel: Use clamp() in pkg_temp_thermal_device_add()

Tudor Ambarus (15):
      thermal/drivers/samsung: Select REGMAP_MMIO for EXYNOS_ACPM_THERMAL
      thermal/drivers/samsung: Depend on PM for EXYNOS_ACPM_THERMAL
      thermal/drivers/samsung: acpm-tmu: Fix acpm_tmu_resume() error handli=
ng
      thermal/drivers/samsung: acpm-tmu: Disable IRQ across system
suspend/resume
      thermal/drivers/samsung: acpm-tmu: Implement .change_mode() callback
      thermal/drivers/samsung: acpm-tmu: Rely on devres for probe
error and remove teardown
      thermal/drivers/samsung: acpm-tmu: Return -ENODATA when sensor is dis=
abled
      thermal/drivers/samsung: acpm-tmu: Annotate lockless
sensor->enabled access
      thermal/drivers/samsung: acpm-tmu: Fix IRQ locking and error handling
      MAINTAINERS: Use linux-pm mailing list for Samsung Exynos ACPM
thermal driver
      thermal/drivers/samsung: acpm-tmu: Rename platform driver to
"exynos-acpm-tmu"
      thermal/drivers/samsung: Drop redundant composite object in Makefile
      thermal/drivers/samsung: acpm-tmu: Disable regmap locking for
MMIO INTPEND reads
      thermal/drivers/samsung: acpm-tmu: Clean up probe error logging
      thermal/drivers/samsung: acpm-tmu: Simplify
pm_runtime_resume_and_get() error checks

Weidong Wang (1):
      thermal: int340x: processor_thermal: Fix trip restore on resume

Xiangwu Lai (1):
      thermal/drivers/airoha: Fix device_node leak in en7581_thermal_probe(=
)

Xianwei Zhao (1):
      dt-bindings: thermal: amlogic: Add C3 CPU thermal compatible

YanLong Dai (2):
      tools/thermal/thermometer: Fix missing NULL check in
configuration_default_init()
      tools/thermal/thermometer: Fix missing NULL check in configuration_in=
it()

Yaohan Li (1):
      thermal/drivers/rcar_gen3: Check for sensors before reading the fuses

---------------

 Documentation/ABI/testing/sysfs-devices-system-cpu |  40 ++
 .../bindings/thermal/amlogic,thermal.yaml          |   4 +
 .../devicetree/bindings/thermal/qcom-tsens.yaml    |   1 +
 .../bindings/thermal/rockchip-thermal.yaml         |   3 +
 .../devicetree/bindings/thermal/thermal-zones.yaml |   2 +-
 MAINTAINERS                                        |   2 +-
 drivers/thermal/Kconfig                            |   2 +
 drivers/thermal/airoha_thermal.c                   |   4 +-
 drivers/thermal/amlogic_thermal.c                  |  25 +-
 drivers/thermal/broadcom/ns-thermal.c              |  25 +-
 drivers/thermal/gov_step_wise.c                    |   8 +-
 drivers/thermal/imx8mm_thermal.c                   |  17 +-
 drivers/thermal/imx91_thermal.c                    |   2 +-
 .../int340x_thermal/processor_thermal_device_pci.c |   5 +-
 .../int340x_thermal/processor_thermal_soc_slider.c |  77 ++-
 drivers/thermal/intel/intel_hfi.c                  |  50 +-
 drivers/thermal/intel/intel_pch_thermal.c          |   3 +
 drivers/thermal/intel/intel_powerclamp.c           |  90 +--
 drivers/thermal/intel/intel_tcc_cooling.c          |   3 +
 drivers/thermal/intel/therm_throt.c                | 739 ++++++++++++++++-=
----
 drivers/thermal/intel/x86_pkg_temp_thermal.c       |   2 +-
 drivers/thermal/mediatek/lvts_thermal.c            | 220 +++---
 drivers/thermal/qcom/Kconfig                       |   1 +
 drivers/thermal/qcom/lmh.c                         |  63 +-
 drivers/thermal/qcom/tsens.c                       |  98 ++-
 drivers/thermal/renesas/rcar_gen3_thermal.c        |   9 +-
 drivers/thermal/renesas/rzg2l_thermal.c            |  35 +-
 drivers/thermal/rockchip_thermal.c                 |  54 ++
 drivers/thermal/samsung/Kconfig                    |   2 +
 drivers/thermal/samsung/Makefile                   |   3 +-
 drivers/thermal/samsung/acpm-tmu.c                 | 308 +++++----
 drivers/thermal/tegra/soctherm-fuse.c              |  17 +-
 drivers/thermal/tegra/soctherm.c                   |  21 +-
 drivers/thermal/tegra/soctherm.h                   |   6 +
 drivers/thermal/tegra/tegra114-soctherm.c          |   4 +-
 drivers/thermal/thermal-fw.c                       |  12 -
 drivers/thermal/thermal_debugfs.c                  |  11 +-
 drivers/thermal/thermal_fw.c                       |  97 ---
 tools/thermal/thermometer/thermometer.c            |  21 +-
 tools/thermal/tmon/tmon.c                          |  36 +-
 40 files changed, 1420 insertions(+), 702 deletions(-)
