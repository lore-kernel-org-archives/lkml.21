Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408708;
	b=CjzTJK6hUvmlHGNIbLdeZwOO+mm1S9wKwRxmVuJdk2X0orNEj+XH0PK9kcVJfdJvN6IA
	 WfvKOLdHubSvlrWTewInGPRcDKS98gwD72MCXJb6k8ApBlGMSKN9jfjpvPbH/9Sw2cnkp
	 viErMRkPbiEyvNw2A5fqfAsFUpCifWJpd0GoepTx6wMgs2CucawCf5Hj8oinsnt70pZnV
	 P3iNDuksirVDcNh/bvwJmU0N19ttqgk33Ig6UGzYcp+amC0S1gm+J3yX33I3UcPLrryU7
	 k2VSp962CAk43btxDRC2MEhUBIr80J1muPQPNGx1J2D/ZJZpgAgcLvXapAZW02nzmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
	b=yOS7WSw2RSHTImPMfAWMQ/1apCP10NM8p2kD8NYuCL7OyrYqs7u4lvJERgrO3aQGTXx+
	 r+4CAbZuAYNUDyr4dtH08hUbHIgC/m+fR/yV5hbwnNXH/+Zs+ZFuC6Txp0Tu4X9RKMMyW
	 DIqNtWw/U1jGoYGzRgaTOy5iIUpvsxb7rxUCmTjJPpe5cvOHYEEkhcy8pQPcJbjkBHuNm
	 FhNXIA0bA2q4yUwEo2guLNgBrC0BH9sDAyc0MoEQSaGJQl1/nKzfUjEnhZLayAGFCkSid
	 nnNateptOpT5rCed0+qBYEfjfYSa2ZL9ayGbnOPsWtUN5x9JEvNxAYSR3WuEwvEFQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEw7elLq;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374CF606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 374CF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hEw7elLq
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso998925f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=hEw7elLqhsqGp0ZXT3pl6JUl1NETkvFqFo/lzpuuMHHPpjrvytSMvJ+M/tPUzuuk/y
         dW1VNaV0vcwtlxzBbOBvxTvNYnU7Mk6zj9qjxo+0GH+cABUroHwhCYxS+Bm0/C9uHDRE
         K/OI/2ACxgsDdkwLR60k4p67ob/BQ2Ry41M2/KSs66fHItLHFe/6q5Ao5aGyFeg9Ya+7
         SYZkp6KRLC8Sb4R1Ql1kTP2EFvD9X83vNF1WIXo5SSl4ITchvjrySR7vziMgZHusmJpk
         WozhUwJbLTfWj0++WyQ5yzbYbDIA3EZlIxEXWHooqyP3I/t9sfJqXGKZ6l+Kiwq5kkh8
         tWhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408705; x=1798013505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=CFvWMucIWdWeSI21CSKepdW//KEe69GEViZzIvHiLpW04L6PN+gX3sSQWkffdfNKoE
         H3ohASP0FEePOqiHaZPBdMSC6m+GD8XEjUmsjmt7KLaQ090j9wVUj7HTWt3JAcCbnNKE
         JWBI3Q7yl+ErTf99FWx3ZBJjcrMQg6hyeOWtxyVl/cvHKtwW0ZzDalF0J2jwGfbbDOl9
         QJkuiL1GsPqqRYHPfMQaz5aVVm8FnTSpGT4PByqE7pGZXdB/2VjB9bJERNskLfc+8Ck5
         zJnsI2JALubZiPHW5T7HYAKG7xl98skIAX5IZBj9PbTE+AtkZdov9rEEk4LrXw6YxnlP
         KLUg==
X-Gm-Message-State: AB4q+uFgcJOComHZbNdsGkW2tAnoE2TCEV2A8rF1YcJlXgyBGJMnzBFt
	sV6pHVzMDuAJjHm0oyVLePywk/KA06GLtbtoZXJqu3qVCq+D00hrizmUefb5W2hr
X-Gm-Gg: AZFdTZeRs+RiOMtkWjm+xak9rqlupGVH/zToMEco7NdFBVuKBUkPMIvP+tPwg2+l25b
	Q8mzxMO8Ml5z8fLkUwoms+9mpe/yVfiSaOaOSHZU0bs33uGH7wKfPZjFf249I704Jq4Y5vBIcAh
	ZTJ3yIyEOx2UESOdCT0twQGP3Op2UdbKjtEx9hhQHOXEW6NuzUe4IGBCR7GsQ1i57f/DWoSvPWF
	JZ3HflPiNvFTSugHMOTuMqID7neZ1LF+3jsEX6afccCS6Sdf6oguas5SLgEAiQhphWrzZXBlbl7
	+fBwGUNStfvICXL3FAYtuaO3qJ1ng/Sxgc8VsKKvRTXv2tbhac4mLuyaI5S1N7OAsuWU2o/l7QH
	RP2LgDktx3lcipJQ5ngPAlJKFOMZBdo1VgIRpEzFX98mYqwbP8AggATx69+ZI5lJVpWhLOgQoNR
	+bznXi+2etPT20qzSPPP+z6lmLu5COMuIwK58IqPFL5xe1Bxsi5nDoXTIH7xTnbI/xyil+dBb4O
	LiGDB1tzIJo8Udxg+7a7Co5oLK8yVUhV002VnJ60vnhJ0chJGypPnbrtdAztno02XKAzQD1/YYa
	hn6+yePM9LpZ8IqtuHDA+EJNBEFM6OJG2aKFEYt4tyIuD3LKBuSqu9gSzHq0QK+qYDrz0M5s8US
	WjNcYS7MY2j7JIVEBd+bp
X-Received: by 2002:a05:6000:1788:b0:498:7be6:8d69 with SMTP id ffacd0b85a97d-4ea596e8c28mr3600814f8f.6.1797408705513;
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:45 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 00/13] RK3568 NPU support for the rocket accelerator (RFC v6)
Date: Wed, 16 Dec 2026 09:11:30 +0100
Message-Id: <20261216081143.2332759-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

RFC v6 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v5 and Chaoyi Chen's comments, rebased
onto v7.4-rc7 (no changes in the touched files since v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v5 (series-id 20261215104332.1959585-1-midgy971@gmail.com):

- All split subject lines rejoined; checkpatch --strict clean.
- 08 (was 04): reset-before-detach comment shortened; carries
  Reviewed-by: Chaoyi Chen.
- 09 (was 05): the attached IOMMU domain is tracked via a refcounted
  struct rocket_vm * (attached_vm) instead of a raw iommu_domain *,
  with the kref taken after a successful iommu_attach_group() and
  dropped right after every iommu_detach_group() (domain switch, timeout
  reset, core fini), clearing the pointer at the same time including the
  error path.  This fixes a use-after-free when a client closes its DRM
  fd while its domain is still attached to a core (sashiko Critical),
  and the WARN_ON in rk_iommu_domain_free() from rocket_postclose.
- 11 (was 13): GEM create_bo reads dma_bits from the soc_data cached in
  struct rocket_device (refcounted with the DRM device) instead of the
  devm-allocated cores array, fixing a UAF on unbind while an fd is open.
- 10 (was 09): regcmd_count sanity check is scale-aware (PC_DATA_AMOUNT
  holds ceil(n/scale)-1; on RK3568 the limit is 16 bits, not 17).
- 07 (was 03, folding was-10): the probe-time 1 GHz clock kick is gone
  entirely; the compute clock rate is left to DT assigned-clocks and
  later devfreq, and the NPU works correctly at the assigned 200 MHz.
- 01-04: dt-bindings first, then dts; rockchip,pmu dropped (per Jonas
  Karlman); pd_npu in its own VD_NPU group with PCLK_NPU_PRE; CLK_NPU
  assigned 200 MHz; vdd_npu boot-on/min-825 mV disclosed +
  regulator-enable-ramp-delay; sram-supply and duplicate &power override
  removed (RK3568 has no NPU SRAM rail).
- 13 (was 14): per Simon Xue (via Chaoyi Chen), the RK3568 v2 IOMMU
  walkers are 32-bit for table fetches but PTEs can still carry a 40-bit
  PA, so only the page-table allocation is constrained: GFP_DMA32 with
  the 40-bit DMA mask kept.  Matched on the IOMMU node's own
  "rockchip,rk3568-iommu" compatible (covers RK3566 too).
- 07/10/12 carry Co-developed-by + Signed-off-by of Jiaxing Hu for the
  patches folded from his Armbian work (confirmed by him); 12 keeps
  him as author.
- 06 (was 02): probe bounds check uses rdev->max_cores; soc_data cached
  once in probe.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB): conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match class 550, maxdiff=1, exact=99.2%, ~129 ms NPU
vs ~156 ms CPU, 0 BUS_ERROR/timeouts, and no WARN_ON on fd close.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
      accel: rocket: Return the error when a job of a submit fails

Midgy BALON (12):
      the remaining 12 patches (see shortlog below)

 .../bindings/npu/rockchip,rk3588-rknn-core.yaml    | 21 ++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 18 +++++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      | 39 ++++++++++++
 drivers/accel/rocket/rocket_core.c                 | 16 ++++-
 drivers/accel/rocket/rocket_core.h                 | 22 +++++++
 drivers/accel/rocket/rocket_device.c               | 17 ++---
 drivers/accel/rocket/rocket_device.h               |  4 +-
 drivers/accel/rocket/rocket_drv.c                  | 28 ++++++++-
 drivers/accel/rocket/rocket_drv.h                  |  6 ++
 drivers/accel/rocket/rocket_gem.c                  | 23 +++++++
 drivers/accel/rocket/rocket_job.c                  | 72 +++++++++++++++++-----
 drivers/iommu/rockchip-iommu.c                     | 26 ++++++++
 12 files changed, 258 insertions(+), 34 deletions(-)
Midgy BALON (ceab4147f):
      iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB
Jiaxing Hu (dbb7275a7):
      accel: rocket: Return the error when a job of a submit fails
Midgy BALON (ed19f4456):
      accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Midgy BALON (ff68c16cc):
      accel: rocket: Count the RK3568 command stream in single entries
Midgy BALON (c1ed03bd8):
      accel: rocket: Keep the IOMMU domain attached across jobs
Midgy BALON (3287c91aa):
      accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Midgy BALON (097f1717d):
      accel: rocket: Add RK3568 SoC support
Midgy BALON (daacac5f6):
      accel: rocket: Derive DMA width and core count from match data
Midgy BALON (635fd3ada):
      accel: rocket: Introduce per-SoC rocket_soc_data
Midgy BALON (56a11a27f):
      arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the NPU MMU
Midgy BALON (90c7c7285):
      arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
Midgy BALON (4b1d74b49):
      arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
Midgy BALON (30ffe6f2d):
      dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
