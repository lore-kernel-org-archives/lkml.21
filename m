Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466659;
	b=Wewz5CwuNZ6ygYa6tcT5UxzXyGhs71YMpbPd9xbLC5qye1xRj5Cp98g1ClhtFcG+MUBf
	 ZgVCWR3HEv0WPBv/EU5Wh4uWZbAz3HsNZOzm7KvnhMJRBtUWc4lYoSL+99pn51FTpdzIW
	 bv9iXReQtqBuPxWq+82ZZmDg78bSBjalLUd3MG4y1AC7mkUMPjEeAR/u6kVFEt3BZZP54
	 k06uT9DSxU9Px1o1HcYXMpapfe5PdURA+o2CMFxCxqw+v1NYAua+nTyqVnJ0imGK5EdK2
	 9bx5vyEKcn8aJGS7JwXdhdwnSxgwczRd90k7a5JmZbPKpSDPb8rtjqae5hn+uBNzXaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
	b=qUI7kKOzFykaIiz82WM9620cpNN7cchgYnW5+WBTlsu16X3ypsvi1J2Pe+qmAcafnnCw
	 IPb+5DZsltA+9wKUn1bVY6VAqgO+d8vK3FmYLmaYY+PXdDVGwdPTY0JjP6OFx4emZT5m5
	 vyTAz7V9WoaM7RJFtZBMCRsmTCkCb2tKw43h7+V6E9qPMbCnyZxq/vpIDxY5BxKFcj0lC
	 YLkmlbRZ2kXALWFSIgdDBxPd4e047DH6mUiCZK56Ylo36EfdJe4fPSTZW342iTeguSTEE
	 mNLenv/knvi5JgUmRVOkF7XIgFtZBVeBC74Ft5ueWJig4/+kikJP3GBx7MaLTyvJN1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQq6wUio;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4D3606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQq6wUio
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso96774f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466657; x=1798071457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
        b=cQq6wUioxOk63alRIzbE+oRoYJbxQ6Qbucf7ThwtGJKSmNQQaDsHDJQVAswvRgkowo
         OxmKZH9RcvlT7ORI4aoq+jh52h//PnXKZOrFYl9zfZaP9lNEPL9hZ67ep6pIQAU5cIFE
         ZPi2u6FXadHRU7gzBtPatgK/hQxZPtA2vZqApsfyrxZ60szHTGC77qZkN9ftLKFTLAJV
         wBJqblcFb/qRgEZutXDHWkQYei5Tsc7Hhci/tQqHa779BNPPHGvuovo3hqyTx8m+rptv
         YtniN3k16yZRCLJjlgagN319Xk5GJFR0mu5UCen85SXoaIaeIQOeSt/Drul9QQYB+o5b
         JPPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466657; x=1798071457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sJpAs21bYDGJgptHchTG/T8gRtnoAzLOX0R2gjo7wH4=;
        b=rPkan7/Dwr+s5jCYTJCepeSn1hJfaf7nMUVcngx3KP7OJAkyK1mFqjZn3e5GtX/Y26
         NzUnTDbhWRQT4DgpyUo7Ys93tczlVFeFdmDUx5rR8jW6aCuwoDQ848e7T/VcjA70v3Ku
         cHanYoC0NJOwKYLwTdH9OjT3/5pZN6PBp5nro2g9ug6RhxBbeZOJiPJh2MS5KLfb50zQ
         dOJg55J/4PVZltd7nj1Y33692nmOvuME/8yCrUgm1oHHo9ZXPfX2Q8gFcwuBv8aJDKTN
         FIqqNe9Wh0sXHp1E3jam/SYWOBLb0deoXzWEEKAfW2owEdKM9V7fc5EljeXI2KAF51mz
         nsIA==
X-Gm-Message-State: AB4q+uEe9Q3gylPq/A33bDO3vnV+5/ul2472g0zz6cLqmNq5l+0DXnHs
	E8/PqN7v6TclUjHKROHPsm6uV4VtSwcEthz2Lkb2wxwN+OQi6ZrTO1sPc62prkJ+
X-Gm-Gg: AZFdTZforM74mjpXiq06UKqF9YN6RUxwQrJnI4kqsjmUoEUsgS/rO2lGjMJnqCYCjHy
	Il2/Rh2HvZf3FPndKY9HWsmmyImnBnam4cBnIncggHGSO/nUPKw4CDzCPukFz//7ySznwgft25n
	Z74M/KtdoIKcdCYFrh6tzOt6GnVO0Q0wfSUia7mHLJqUTMkrZjNfKTnarfltiZ3C47OP9aKvoDR
	i5O3e2wJ+cYvs/raEI2gCVmh0XwlJkAPaZGlJ1Fup1YPumKDfLnIdjCyiK6d+0Ou3d/uUcMycLb
	lRW/uXB2KXUpuSogpNsRFfxnTiXzqPOxRib+pjGG4rdY5JSlz7hEtkFMMlTvSSP4L/QiGIO0JOt
	z0dS0THkqJhLwdkynwV7B6DmIWii0CmRbAQ536BNx3ToV1pe3sOH5N7JQMLEy1MVqxfyZWuTp5G
	0FzgvD6xQdwYnHZh3Gttorm7hSD2XjQ9+tv3ydK2phlO+5uUtPerfN1LR69nrUUbD55hnE8ycHL
	KjUyAxMflAju+koII+iFbxz3WCSPZ/zsDJqrXdV6p5wSg3mp4daruJezSAjh8v2m6l3wpJRy2JC
	I6cTdK6i6k6M/3f4BJKQ32J3OscprC2xjtTdVYXmLBCBNjBjfe+W30LXjdlpgjRXPMb80QRk+zi
	b+pBw0sJvApdgHngtH46EMMKuL9ch3uhyvyb1ejJCA3gAU3M=
X-Received: by 2002:a05:6000:1a89:b0:4a6:a704:4b72 with SMTP id ffacd0b85a97d-4ec1f0b5d2dmr172312f8f.35.1797466657192;
        Wed, 16 Dec 2026 16:17:37 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:36 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 00/13] RK3568 NPU support for the rocket accelerator (RFC v8)
Date: Thu, 17 Dec 2026 01:17:22 +0100
Message-Id: <20261217001735.3242899-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216095343.2504526-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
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

RFC v8 of the RK3568 NPU support for the mainline rocket accelerator,
addressing the sashiko review of v7, same base (v7.4-rc4).

Patches are ordered by subsystem (dt-bindings, dts, accel driver, iommu) so
each maintainer can pick theirs; happy to split into separate series if
preferred.

Changes since v7 (series-id 20261216095343.2504526-1-midgy971@gmail.com):

- 02: CRU CLK_NPU is now assigned BEFORE SCMI_CLK_NPU (assigned-clock-rates
  are applied in order, and CLK_NPU is a writable mux, so writing it after
  the SCMI clock could reparent it away from its PVTPLL parent and clobber
  the firmware's configuration).
- 03: dropped regulator-boot-on from vdd_npu (the RK809 supports state
  readback; the rail is powered via pd_npu's domain-supply when the domain
  powers up).
- 08: the reset is now serialized against BO map/unmap with a new per-device
  reset_lock (held by rocket_reset() around rocket_core_reset() and by
  create_bo/gem_free around the pending check + iommu_map_sgtable()/
  iommu_unmap()), closing the TOCTOU between the reset.pending check and
  the IOMMU MMIO.
- 09: core->attached_vm is now protected by a per-core vm_lock across job
  run, reset, core fini and postclose (no more unsynchronized double-put);
  postclose skips cores with an in-flight job so we never detach mid-DMA;
  core_fini no longer disable_irq()s the shared line (unbalanced disable
  count), uses synchronize_irq() only, checks the PM reference and puts it
  synchronously.
- 11: the cores array is drmm-allocated now, so it stays valid while any fd
  is open (the reset-pending check and postclose loop were UAFs on unbind);
  comment wording fixed (without ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL
  and the BUG_ON is drm_gem_get_pages()'s, not the allocator's).
- 12: only -ERESTARTSYS is remapped to -EAGAIN (the syscall layer
  auto-restarts it, replaying queued jobs); -EINTR is left as the standard
  retry contract.  Comment/message corrected accordingly; two-phase
  submit (panthor-style) noted as follow-up.
- 13: dropped the unneeded forward declarations and a stray blank line;
  of_match_device() picks the highest-specificity compatible (not the first
  table entry) -- comment and commit message fixed.

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this series (branch v8), at
both the stock 200 MHz / 825 mV DT clock and a local 900 MHz / 1.0 V DT
(overclock is downstream-only, NOT part of this series):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2% (122.6 ms
  end-to-end incl. delegate setup vs 157.2 ms CPU; pure inference 17.2 ms);
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG in dmesg.
- 900 MHz / 1.0 V : identical correctness results; pure inference 5.6 ms
  (3.1x faster than at 200 MHz), 0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).


Midgy BALON (13):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  arm64: dts: rockchip: rk356x: Use the RK3568 IOMMU compatible for the
    NPU MMU
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  accel: rocket: Return the error when a job of a submit fails
  iommu: rockchip: Keep RK3568 v2 IOMMU page tables below 4 GiB

 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 ++-
 .../boot/dts/rockchip/rk3568-rock-3b.dts      | 16 +++-
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi | 39 ++++++++
 drivers/accel/rocket/rocket_core.c            | 43 ++++++++-
 drivers/accel/rocket/rocket_core.h            | 26 ++++++
 drivers/accel/rocket/rocket_device.c          | 22 ++---
 drivers/accel/rocket/rocket_device.h          |  5 +-
 drivers/accel/rocket/rocket_drv.c             | 51 +++++++++-
 drivers/accel/rocket/rocket_drv.h             |  6 ++
 drivers/accel/rocket/rocket_gem.c             | 64 ++++++++++++-
 drivers/accel/rocket/rocket_job.c             | 92 +++++++++++++++----
 drivers/iommu/rockchip-iommu.c                | 28 +++++-
 12 files changed, 365 insertions(+), 42 deletions(-)

-- 
2.39.5

