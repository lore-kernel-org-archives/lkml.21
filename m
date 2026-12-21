Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854226;
	b=gtFg95pqMmjzNVHq4KoNpcWjc40cl4eAnrIbV0u3KJnxATEn9BBZC/iC3hJGMx9rFXuP
	 P+vxZhVTXnzp5+DOf6b38gFCvXJdKoLDvRS5+mgLbqxLW2bwCChHqbQ0h4sePo5UgT9/z
	 ukNu6EQVzX/8dytOsIamYO9PhTNwAamObL4ba3u5RGCrM24mwOtQ+dX0ynOW1Z+xSeiH6
	 hnacMDTf4MM57/RjnQwIpxvHVhkdUoWNg5HLPUlCWR3LmawhzByYBYjt9b9YYqRGPoQoS
	 RQL72xGtE6ByAB/aImQMC+eyvjmqmpF+H9ytEdeG876TNf5iwkg2JXRk9+XfgGR3dMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
	b=lqVJ+dFvUHJK4tP3+TLlXCMQ5fgOLOJG04Jq/qhRnA2ycjwcaPmMVmQaJDrloL3KfAGb
	 vniYtaGJ/IHgbgVJ4ipLRvG4Wdd6rn4m2xAmUWqtbz3nFf31WTlVFt2pTeE6FpJCN1yNv
	 MgIzPRBZn96Cav5aQftMOrNN9Oh0u6Gr+YJDYvDFPigGhzHBsmf38A81f5Wi6se9+5xrQ
	 Cmrg1vVR+D5xSqa4JpvjIbwR+g2ha1Ey/h+D4xn5o0DPiMWovqf0U/1KVyz3RpBFllyvx
	 KqVTECrkWZB7L1kA0Rph+g25BlGwt9ngo93VclTl8OUy0V/+7nz7OV62VQ63J7o0ABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV0Z0tt4;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B97606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B97606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EV0Z0tt4
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so474615e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854224; x=1798459024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
        b=EV0Z0tt41azrNRaf+vCcNIuVtrzEpBZlwS8u24BRu/Bhk+IXMvzkG34VgnJkJGINcL
         qGwzb+YoyXU65OhBkeFyvHEakr7DFe72nLwbXqMnJxKQpBmIu5Huhb3NeobHrvJS+vvU
         mWp3VyCq6LcRe1kSJB5xsyGSIjsXJ0P4ydcQq8XT8PKoDA2qjlgVbOJplVRFfAWYI/Ew
         ALHenU6bgt7osFaJLWfwDEkkTkBt0ngzoUH8necqv9wouCz0FRixi6+EIlfF+4DvZL06
         WRHOv9xfWs5i/h9z3zLb8uCNKeZ3SlJm9jgvjz8inPr7GfPX3JVP65GHHH1vutHCnB7v
         5UmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854224; x=1798459024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRd5RFwVIrU1sUaPkXychL5vU4dhAGYxGPOcHIs8I0Y=;
        b=fBlQgGEmwCTC5SpRmi775RhvQZauB1UNCRy7pKiKcLXFyx/SyC0jbuSF220QLhmX1R
         QckvJprBKN/veGlmEH1qsSXDVPeUJdHmn0G6EWXvqIioXqevscaTa4xwgmj3lxCPKdYo
         iQCDhYZI24ULk8okZTj59ZmOW5DKP4fz7lfDIMO0Vs+JgufTIKqTiX9wxf8n9LwgSH5K
         lRGy+7W7NmWozxqsU/aQCvcy5K3gIWawKm3LxobVQN2ftgAbOkdBnWg0hRpBnpniJGiN
         mZ2f/Cq9kevj9ZUMqvMKk5/y2gKOdy50fHiihKwrs5vKqTeHYzymg6j62PGF+BOW7WKb
         RmMA==
X-Gm-Message-State: AB4q+uF7AWwcNNjC97u1xTq+5Bgx1O9nUD80fpybam7KHbqqoZ3ng4WR
	tsCsHe2oH2WsxM0CAbpDQQdyRPyLEKSY+2rPUypTcIs2lixEliBnVT36hjN0/NhT
X-Gm-Gg: AZFdTZe2+Ej6a1lqdmpj9OniOQoWsoAY2TT6CWsvVWrntePJLfVeqWcEQx0NFmXtA7+
	nzXZSbIdCQfgkWGzoCUW4ZAC3/8qDM02a5wmVqS+PocDw/ZIt/eOSEiUa1C4kMbqwdF/Xu2ur8J
	ztYyV99obS5m0wzBtoVrwP8wIdVARpGeGsVJAhCCxwysAFvm7bpOsQ5MINkeCsqZH+RhNPtG6d3
	yW8s0sFF1K29nQOKNTFctYfWcbDviTdX7o4K6Ml0kNnxKZ9DMryt63wuKTciqTEPROYohitQs0H
	9rDagajzb5BHbZdZQMjSClpbcuRRMXyaVbmro6jMd8okO+b/8BZtod10MYi8qBC/paYF9r938Mx
	KS3zVDIFru2M1WuUNk7bxtxEJ0gsynpqBPIW00FH4XAQHQRIo3Whm6FObgNAhxi1a5T0zhQBjjL
	CykrNPLNHZVB52z1DHgVFznB0fCocQgadZnRQjyB9rF8FnBVSqlSezevgRxM+vGgg2qyupUYgLB
	EClDxOIF/CYXZT4XEiF7e3aX7rSwPnvfQgwymvI5Mi63zO2LqcyOqLQHKroK3b0uErQTv+KYQ8m
	dkdssy36X5NeCg48Tpx2vPE3Gg7t7omdNs88XqiHj54lfzEuyI3AXSIudUbYSowTMVcDdC+IwCb
	BnHUC2mpeX6bf0D4QVAeQ
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr48994295e9.6.1797854223895;
        Mon, 21 Dec 2026 03:57:03 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:03 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 00/09] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 12:56:53 +0100
Message-Id: <20261221115702.99742-1-midgy971@gmail.com>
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

v11 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v11 00/05] RK3568 NPU device tree
support", sent to devicetree@ / linux-rockchip), which this series
does not depend on: the driver matches rockchip,rk3568-rknn-core from
its own OF match table and simply does not probe until the DT nodes
land.

Other v9 review items addressed here:

- checkpatch: the whole series was run through scripts/checkpatch.pl
  and scripts/checkpatch.pl --strict; all reported warnings are fixed
  (the "DT binding docs and includes should be a separate patch"
  warning went away with the DT split; a "fall through" comment in
  05/09 was reworded).  The remaining "Unknown commit id" notes on
  Fixes: tags refer to commits not in every tree and are ignorable.
- No functional changes vs v10 except 05/09 and 07/09 (detailed in the
  "Changes since v10" section below).

Changes since v10 (Sidong Yang's review of v9/v10 on ROCK 5B+ / RK3588,
2026-12-21):

- 05/09: rocket_core_detach_vm() leaked a runtime PM reference when the
  core was already active (pm_runtime_get_sync() returns 1 but still takes
  a ref, so the put was skipped; usage count never returned to 0 and cores
  never suspended again).  Now uses pm_runtime_resume_and_get(), which
  returns 0 on success so the reference is always released.
- 07/09: the create_bo error path put the VM and NULLed bo->vm before
  drm_gem_object_put(), whose release path (rocket_gem_bo_free) then
  dereferenced the NULL vm -> oops with reset_lock held, deadlocking all
  later create_bo/BO-free/reset until reboot (reproduced via the 04/09
  -EAGAIN path with a reset pending).  All error labels now funnel to a
  single err path that only calls drm_gem_object_put();
  rocket_gem_bo_free() skips the unmap when the map never happened
  (bo->size is set only after a successful map) and the drm_mm removal when
  the node was never inserted.  Also fixes the rocket_device.c hunk header
  off-by-one (wrapped drmm_kzalloc line) that made the patch "corrupt" for
  git am.

Same base as v10 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact series (v11,
extlinux l26):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (v9 05-12) on an RK3588
(YourLand CodeBook): patch "Keep the IOMMU domain attached across
jobs" (05/09 here) saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 ->
37.6 ms), same correctness, clean open/close; Tested-by on that patch.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   | 68 +++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   | 26 ++++++
 drivers/accel/rocket/rocket_device.c | 29 +++---
 drivers/accel/rocket/rocket_device.h |  5 +-
 drivers/accel/rocket/rocket_drv.c    | 73 +++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |  6 ++
 drivers/accel/rocket/rocket_gem.c    | 88 ++++++++++++++++++++++++--
 drivers/accel/rocket/rocket_job.c    | 80 ++++++++++++++++++++++++----
 drivers/iommu/rockchip-iommu.c       | 34 ++++++++++++
 9 files changed, 393 insertions(+), 50 deletions(-)

-- 
2.39.5

