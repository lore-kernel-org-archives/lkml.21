Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942825;
	b=Jzr//kHEt7Wz5jzVOP5hofjPGDkr+YzDMMdL8ssH6OQl8RnkwnnqC9f46lMZc7P48Jcp
	 nSJAN6HHnnEFjvoTTZ27oxlLJjbsKZJIRL6QrgDznBPDupY0bxF3qr/+6ztCeNGeRFD67
	 Ah9sAQYdQ8FcADcubjEEjO3/zZUgpcKlV1nCp/+AwQhZeI6fEuv5zpxMmvLcxqD9O/7L2
	 youeid5OTnWcf+S3vVez7oS/PGYZk5Y0rRkn7dqwmfbBALt4KSnBDJIHF4aaSXwQ4pqrg
	 ZdNciX/J0AZhRklPI4IcEHPuNBP12XGOHjnmKecooxArMOD+QGU5bhreeTbV6HMdFHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
	b=QcB8GB5WCet8wvw7Og2+R2lnVLPhLBi/ZHnScYAxb1ckRtWptarvx84ZTTxPUZXj22Z5
	 sGVbp3dKGdLzSKdkhGDkxrI5gJLfONJa17P5NAU+FJ81u0ABYdktq09LLhZvANZE6dE5n
	 3nreI/MVNDey/De0RiAsLgmCUtyLSWvD6dno5Y4lZQQJNA+u+fYNluyOwqJwbd57ZgSmA
	 uYvFuFE8RloIYWwjEvDcYoZABDniBAnzPCuw6BSNn1GttVSUTlOYjqHtyPdCoi0FiV2DB
	 aKYtdUa6UL54PqcAsRC4n8kIAo72W/ZJFKr+HxKDg9CRQlpLkznBymkyXJmzr+nQJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITrV1pqd;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EE6606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ITrV1pqd
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so6968445e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942823; x=1798547623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
        b=ITrV1pqdpEABR9DsmES0ZdtNXe1Sd5LfK6b9bSL8RSUREUJojtRCAZMzlPNgNAOXk4
         woWNGRSC5o0GJDLxZIPddHnHGxdQLrWgWg9W/OWyGOrdbrISCzFTalRZcgGLa6cB2dQx
         jrgGB6gP8q7tMzLavwkt8ipQrxsMrUWy9ESc/o3UO6i/y/i8EqglziYK9gx7vTybBugE
         TNXk/gDUASzhyQCtT3TQooVx9sHnPQvTMhwgUc5br46+G6Y2n/5BKcGyoXBPYywo3GjA
         ER6y8onw26cRHYPl5/4ul+fRwZduTrNEcrzrAFSoDgZnFYeHgiyzkvsvkXfHWQnM1FZH
         1Beg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942823; x=1798547623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3l5HPFAhlS6ldq/Og8NkGvVSy06/UATJd8X6XDhD58=;
        b=lwyOTWDwDG43QpoMVCZ6IIIO9ZXh0pXtcEQtSAgqFD4yTZbLYj2LTZh87OyZnzfkKs
         3ASwwEr+4ycJDI1VNLNJfHRaaBl3ZJ6PSirB+MS/FQULFLRT9IXqICEbLeOdnMgHEy51
         0SkQleSpCeGi3Nd726Temb182RpkqiFlfLlntZAMEzXM++YHEpRHLZuT3dBaJCwAACwF
         LIWoN9WkNUY0KC12iJ22JUON1qjGWxkOvJv3nMnfeLhyZTyU2dpRqWSOU2Y2IB1gw37D
         GMWUllaIDz2YwE4QTL+KcAq2eXjU2aVFYD4f38obbKldICRZKCY63Hgjm0x4kH7vm6Y4
         YNtQ==
X-Gm-Message-State: AB4q+uFLxrD38qxOqAA37RX96lDGIUF+XlZpJuzALOas2wn6M2m+QHZS
	7XHCiMYS1+XmFYE3tqQQqaS6U3uTWG2ivquNcwZzQF1xR/b7Fjdlx6hN8fTgfZrf
X-Gm-Gg: AZFdTZd6JAWi2nb6hx4/FrTz99J78kMtU6Hl3PxDgfmP3I8ocKYuNLCkKGrBqhCgyDJ
	8Zkm5BqDyPWuWOdPAmHiAkKz6O81XWdZ1pDDZ9stMh/4HXpEc/A4i6RW3u6bvwOEtv9X2Xn6F7H
	iPsT6/CokG0jH1iCJ9fokR1QUgAoppru7zOct92Rm6CW3F66f6R5u5VUTW9E3VWmkVudhcLE23b
	56BtpTRBOuCHnuuTThuPt0h3kmwwFuVIBAZd0W+TfygZiUAv5425ECrGDT3dPa3hLRu9+O97dPa
	/L1X16bw+N91K0zrQurygoh8uHV4pBlXGuvlKKh6+D+rGap9Gc9BHC0ziIa2qMrSz8GHnqzHCUH
	9rALSW/Ux9mBesFEM9oSXEWF958x2alOV0g5HhtpdPkYimPIE0dmixvd22NyNLZ2gsenlFrBAcr
	AQq5mYZRhqEFNvSeD7bru8vFOUAFi+/Lxg7zDqnTXgEVBhD0v5I7weR48m7q8hFzKJEhAExL95n
	WHNtIPbpSAhd9LFbSc9J+I5GSk01mlk1tbWGnHoO5f5VxDW8sTYJgSJjOfLt919zrIcnOji3ciH
	Ckd7S/nNK079sp8ij1xBAw92IR61PadeOT9juzGOuER7J1BsKP+hJfqyd3ZkLGf/k+NIpJeN1kX
	+t+SWpl7UfSuJyHleQFSv
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr23763785e9.1.1797942822718;
        Tue, 22 Dec 2026 04:33:42 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:42 -0800 (PST)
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
Subject: [PATCH v12 00/09] RK3568 NPU support for the rocket accelerator
Date: Tue, 22 Dec 2026 13:33:32 +0100
Message-Id: <20261222123341.89205-1-midgy971@gmail.com>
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

v12 of the RK3568 NPU support for the mainline rocket accelerator.

This series contains ONLY driver code (drivers/accel/rocket +
drivers/iommu); drivers do not depend on DTS. The dt-bindings and DTS
changes are split into a separate DT series ("[PATCH v12 00/05]
RK3568 NPU device tree support"), which this series does not depend
on: the driver matches rockchip,rk3568-rknn-core from its own OF
match table and simply does not probe until the DT nodes land.

Changes since v11 (sashiko review of v11, 2026-12-21):

- 03/09 now wires pc_data_amount_scale into the command-stream
  accounting together with the new rk3568 compatible, so the scale is
  always set before the compatible can be matched (bisectability);
  06/09 keeps only the RK3588 scale value.
- 04/09: rocket_device.c now includes <drm/drm_managed.h> itself and
  allocates the core array with drmm_kzalloc() (moved up from 07/09),
  so the drmm_mutex_init() calls introduced here are properly declared.
- 04/09: the hardirq handler does no MMIO while the core is off or
  resetting (a pending interrupt can fire from idle while the core is
  runtime-suspended; reading INTERRUPT_RAW_STATUS then aborts).  It
  returns IRQ_NONE when reset.pending or !pm_runtime_active(), and
  otherwise only reads INTERRUPT_RAW_STATUS; the INTERRUPT_MASK write
  lives in the threaded handler's job_lock section.  Found by on-board
  testing: without the pm_runtime_active() guard the first inference
  after autosuspend panicked with a synchronous external abort in
  rocket_job_irq_handler.
- 05/09: per-core vm_lock is now actually initialized
  (mutex_init() loop in rocket_device_init()); the array is zeroed by
  drmm_kzalloc() but a zeroed mutex is not an initialized one.
- 07/09 no longer touches rocket_device.c.
- 08/09: commit message corrected per Jiaxing Hu (2026-12-22):
  drm_gem_lock_reservations() returns -EINTR (not -ERESTARTSYS) on a
  pending signal, and the replay comes from drmIoctl() in libdrm, not
  the syscall layer. Code unchanged.

checkpatch: the whole series was run through scripts/checkpatch.pl
and scripts/checkpatch.pl --strict with 0 errors / 0 warnings (the
remaining "Unknown commit id" notes on Fixes: tags refer to commits
not in every tree and are ignorable).

Same base as v11 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact series:
conv2d-cal int8 maxdiff=1 (computes),
MobileNetV1 int8 top1 match, 20x open/close of /dev/accel/accel0
after submits: 0 WARNING/BUG, no job timeouts, no BUS_ERROR.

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

 drivers/accel/rocket/rocket_core.c   |  68 ++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   |  26 +++++++
 drivers/accel/rocket/rocket_device.c |  33 ++++++---
 drivers/accel/rocket/rocket_device.h |   5 +-
 drivers/accel/rocket/rocket_drv.c    |  73 ++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |   6 ++
 drivers/accel/rocket/rocket_gem.c    | 139 +++++++++++++++++++++++++++--------
 drivers/accel/rocket/rocket_job.c    | 106 ++++++++++++++++++++------
 drivers/iommu/rockchip-iommu.c       |  34 +++++++++
 9 files changed, 415 insertions(+), 75 deletions(-)

-- 
2.39.5

