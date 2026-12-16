Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408707;
	b=3R73ifkId9VMbJGchzEzb2YaW2n2VQ0zRQrwR6gUczvFoT5U/nZOIfVDAz21HAUl6L12
	 S4/mzNNIozUSZAqVXjZXr4I1ocT9kT28qosDxDycU3NemuQ7CmAEtYDBu2OTuNFszRgKj
	 GkllP/gaR+L0Ue3c/ig/rUaMTkDmMHXHtfI73ToOPnue4/2yNASiFxP9LBhUEEgCXtQhA
	 0DFObdYEpAiUk2OhP5XLCbDNy5fwFlqXeOrtr7p+X2p5XebbJSqO3mPGDgD7681YGfvwb
	 SV0NW1w3eUCy1tCnT0OFJXftmdpmzWHI5zLL5A8SLJfxZGZu6yHRNDpisjlQ1l1HQmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
	b=0RWh8UUU/ysyC8Gv+q4WMoZCXteyHyakq1/qXwnocLVM1GBhU9edxjsJEf1ELAr459MR
	 xCdDGm+zVSwxLWH1mqesTc+3dvGP4OUy33npCrdvsUB/ZmmqvJZVGZM7y3JnQXp4OiX5p
	 EO8B38BqKKk/2kfdIt9DCNwBV3MpyB7jZsBqADIE6yNuvkpf2RvtVVIyYkIodqTtafmz8
	 wYFGGXc9sbeMGjM5Tm1Ma+29yQsufSpSWMrG0rxIqrtcP4yKGdXebInpPag1FwhF31hHH
	 kSx+wi7ecsBpwUfbKZrkp+tYvNwDFYPZZ0wvBtuzIEeQnZHFYzbcNuf+InsyrwHk0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABp3QBwC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2FA606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2FA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABp3QBwC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1150754f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408705; x=1798013505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=ABp3QBwCYuFNs4OIVNY+uMNEmLHxPonAVa+nDDo0c/WhR8UKnzBnXqP3EJ78mDzNMq
         O40/Er6JIQWphQpO9RtTB5twg2iwc3jRTtALuXWEu3fJ4/DXeruBqfpq4nqmr+RYP5Cq
         Pcn8nGzGNYv6p5RUCxwiT8QNrkyKpC7UaUq1N2Bexe1xIuarMmWm8AG8N7SxVJpt5biK
         sdvzOXJ1WUqDGrorqwI0VwfhyAV8g89SmmpeNeNz7xfgrJpj8TBou/etpwGEQPT/XfyV
         qvqjODpsnvpy6IFC5CllH1Z3MFxqXTkBjbFsJmZiHocBxh6Z3wogaYnxWJC64sJATdrW
         gz4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408705; x=1798013505;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47ev454+Rurb3soRkteGQAYe+vWDd/NZX2wCfVQKEt0=;
        b=MnmNFsVRtvGSiyMuyalf8z4a3jYkju0MR/a3OBIYdrXQlVypEgiJxiWjCdnZyKHiKv
         R0sQJCICcT8fmwIcNdVYNXeh5W2ZSBYrFD+CqwUCE3rN/F0VgYcQQFyhlzFnZFT0NYGr
         JkJfBvpS9wabYOJkvQfZbkhN4GUdzBUonYmJf+iXGvw3HqDaYjVYiLJKrgVch423deqI
         SE+0ORL2nSpxHH7gR1i5oD7d4L5VaO3/HQI5XR3CZtXIYwNpdiiPOKjjdgFsU4uR8XKQ
         BYvtTV+x8iKfsH4Ah/azlRzeFD+MyXAhK8oF558kqC6C5CoYp8NzkpQSCPq7Uk4jfwip
         XEsA==
X-Gm-Message-State: AB4q+uFbp1wMxCBqCcFZWSuBvdtoVP2I0SHpEJ5GXdcvvdkailtU16DB
	j3IQER0T6gCfkIyURAmyEz+wax8kZ82sWk7K5k0C1KMjq+BKiYj2JTjnmR2mTRcD
X-Gm-Gg: AZFdTZevmFEnWWsIcMF7lSU+4cov0kE7QN/yrYqbn/Jrhnj9y9RPL4YdYDbPZtWY9aT
	r9R7l3d8rcjmqObl0PhYy5+nzE/70R54x6BCmVxP2mNTCdFoJT3jADkyKkW2VUbnFWTdNfhRi0C
	WpsfaLwLQn2KZgVnZ6a2QWfjMcSI6/a84kT4gPDihEjGUIxGGfWZTDxPYzj497uCdhtsQ6Z7FeP
	sgW5n+xC61Pxbw4e+uyrmsniqKxBb9eD2lunubsYakysXLa0ctt5JYCZHXL+v+C17Qr09dZNu1O
	jqXpuheDkWDTofik6p9EeoqKmIqDiCjY8y94vzuv/EnCVgWXm74Bu4yjkkX401KJIp1k2NVQMgM
	R2uoJYzJel+cbauWPuawFu+vBnSc7lRB/qQpsuZPL/yuB5/FvJSu3/JT4hpXoRyiP/+F278LgPp
	QpkkC8oMDbxJwirWYFK3WrkffvxSaDnUXTrsylksq2tgt37zkfWPxB1vJIPkYKVTYh6QJjOppPF
	Qgl7/UHRNtWzl8jEkGNUWgXbnPRTWOeO4HQ24SVWnQE1Ha4paOiXGoLhkktr4qtqHxrzrARpvsZ
	yd+TTXHw3CG1DdN7vYzlPdNh/Hv6hlY6pS3It8mTI1ZK0oMFYPtseFoF80XEMMc7Wcun+uTRJtN
	JzxaSuzAxeKqGkB8C5p9S
X-Received: by 2002:a05:6000:2087:b0:4e4:5e8c:5270 with SMTP id ffacd0b85a97d-4ea7fc2c8e2mr2388948f8f.45.1797408704779;
        Wed, 16 Dec 2026 00:11:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:44 -0800 (PST)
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
Date: Wed, 16 Dec 2026 09:11:29 +0100
Message-Id: <20261216081143.2332759-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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
