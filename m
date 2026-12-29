Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556703;
	b=Sk/6x+GyyXSkaGGj8y3AzSqRxBXaXJQRfyDni7Iz5TH3HB6gaaLGsdBhg7BQPriTuuj1
	 4SjuvgoKU0NYWYSioNLHaz/KQ29tP+irx4qfUvRWfVhz5nE6xC8BQh6KgPftiKu3t4n4w
	 3Eji51NmJEx9Bi1flu9ep/dagLT7oAE46Z/S1C5UKEIpr6GfqPr1hx6lFI6LyA2j9y8xx
	 yBQxh67XYChvBAe/rahKGNwIrdeQBhscGw/z7U32/gsFFoRlFABMj5XwFdTgK7zwSslwi
	 Xjj0LqBH6tq4tKCILE60kGh57Vz4HYniyRbpCtKsvRLmiRCtPf41DkPsDyBhSZfF+mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KAY4AqN1GlB4np1awjZy1HcL8gZBYEFuIIIy4zwXdhU=;
	b=NAGbhZ96UxbjGLgGOqIVICsZf9WgFcb201yq60m6UoyfR3QOgaa24AWmW61pe1ODKuSt
	 jmBXdufb8oWJ0+K7W0svM9T9nxvOYgCC7OGQFzukh/kq3QGJ4bVqHGhA4mjCuskCI63Jv
	 9kpD8cy07pRCseCLs7UyttK83W9ny5rJbrdU0rf4PDMmbV08Ni+bKdsVMY6I8wk1fP7b0
	 CoWcO/0ySAUt0PeS/15moKnNoaQBQ9Lc44o0GbQB5sptvU/66ZWF0lKhKKE9pnPekX03p
	 P0GPqWCGR2fjL3arSD/010BfeHqLK1gB6Ua3Pv4rwbPuBqNH3p3/86KyDJjxgRHxAWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixzA7Tn4;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F993606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F993606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ixzA7Tn4
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so1301250b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556703; x=1799161503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KAY4AqN1GlB4np1awjZy1HcL8gZBYEFuIIIy4zwXdhU=;
        b=ixzA7Tn4QKkbJLOxfdBCcYm/MGCZ7+qX1PLjurvUJQaREccPj1rzJF/+s1BytXs8oR
         kXQWWNSu5c0H8/oO8JfvfzENsyIOa9S/nxzODB0cxWp8dMMlZYuOR7Lo9cSqnqSZ7xIV
         SNoy7N8Jz1PJP8bJBnKIE/IlPCtJtTav6WKaI9Q+lKWAJi1L2x9muWIeLeHvLawCPVQa
         8HnEu6Wfsl2d9q97yb8c0JoIQ5n9A/QYagIyXsofBCeN81rlf1XAhXWFoe6FQdfkoagr
         qIM+fWrs1fSNHkFBwEKwYf8Q2Eew//ntsu0FbK66buNIeAql7uwlScpBRAJ9Ghxr6hQK
         mGkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556703; x=1799161503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAY4AqN1GlB4np1awjZy1HcL8gZBYEFuIIIy4zwXdhU=;
        b=fa0QBMMV9OxKf4tvRaNOTNrk3AbG3+jtpHy3QeCp988QsOaBS3aURQNTEvVpXH7ndn
         SzsAbHvEmXUCXGLB2HThud+wI4B9R3klOhO7lPUQ1HMZJyvqBNVi6gVlJ0g9GMRZC79b
         MLivMxqPVvktJBuxM3LJ2koTIjIr2ramaIHKy2t9dmkw0FADqoPyCYwa/6kBdZyAx2jN
         bQDXLE800PBsRjZMWoqX5fkiKnYGVxXkBXXltLkQ2ZFMyjZBYaW4gp+1O5xG7H5sWm63
         rhgj3S/RVIstnEXdUiyh78IlIzWDfyRH68XtM67+EKRZUrLYzDseiIK9V78YklS+eK1n
         EDzw==
X-Forwarded-Encrypted: i=1; AL+hErEvf4UbFv0tUC4ChbVu9AcGZCc1DTm9TYrc4Wg0XlhjzMXY7FX/0OuNqecqmUbdcuCJi3P9MMNSioVKaas=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp6oD9HBxpgwJVmMpRCb+fbHeD1MfbqugKqmOL9zwXz5wWghcl
	zFcD1TPbBe93Gnexy1Q6EfuKhX2nTrxH+dDmi/69d4QfTLcGReaA3r1g
X-Gm-Gg: AZFdTZcT/ccFPPT1JERxV7lZ+yrRgLk4Sd2bvBzyoCAztcc23c3RUWqHJ/6+Bm43KY2
	rk3ifhtR6TI0lUybJDCcjShyQgtyxxufeC90+ZgW6cm8lJsQdE9Tf+YcLu/wtESmTMf8TsErhjz
	l8Do/Re3Fd64TiZkCSwI8ZkojUOWepUvbqX5eurUKbKyc+Ek11cTyCdDvYdOjdYkZtjO3cZ+6ok
	mOrhy8S4e4PM6aGQ1QDE0Jol32WFCKnjfthesYxw8ydWYG4BgLIhaYb2+fVB3ZlZ1FEnoxoXvFn
	yvcyK+3BCpt+QnEvb7k6KJ7Davxq7NqkmIi2uAeUs+Ex7ekfmoWxuaqXWkzds/TBpB6DYuXTI60
	n7a0fnCiGmJM1jCmkg28WlYGFw+hKI5bf8mLY0+eOQ8lAV0QaN8gWzIJCprjQRHNFZHDvpU9Dam
	wy+ikruIkQ4IzC6BEsZYDKc79zrg7J55DusHSnR7bQOmKWxSWjE5yAcQuP3AiFiXYesTZE6xsEE
	rGsL0gngHTQSZ3CEd/QV41QEdsB0pg8aiPDBoHUANxKbsjkQ02RlUAgX6TP77vFrPcUgo386lGR
	uZvCH2oa+pSwOZZrQjwxqj/cHXQ9DrlcFuCBgtoAVpJyStpYj/g=
X-Received: by 2002:a17:90b:3947:b0:3bb:f062:ca50 with SMTP id 98e67ed59e1d1-3bbf062cfadmr15143912a91.37.1798556702549;
        Tue, 29 Dec 2026 07:05:02 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:02 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <brgl@bgdev.pl>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Logan Gunthorpe <logang@deltatee.com>,
	Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 00/29] dmaengine: migrate channel tasklets to WQ_BH
Date: Tue, 29 Dec 2026 07:03:32 -0800
Message-ID: <cover.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Vinod, Frank and Arnd,

I know the merge window is open; this is for after -rc1, posted now so
the review can start.

This series moves DMAengine client completion bottom halves from private
tasklets to a common per-channel API backed by WQ_BH.

The first patch introduces the dmaengine_*_bh() API with a tasklet backend
and converts virt-dma to it. It also updates every driver that directly
accesses the removed virt_dma_chan tasklet, keeping the patch buildable on
its own. This separates the driver-facing API from its implementation
without changing callback context.

The second patch switches that backend to a dedicated WQ_BH | WQ_PERCPU
workqueue. WQ_BH keeps callbacks in softirq context, while the common API
centralizes initialization, scheduling, and synchronization. The
workqueue helpers remain internal to DMAengine, and dmaengine_kill_bh()
keeps the semantics of tasklet_kill().

The third patch adds dmaengine_init_bh_hi(), which sets up a channel BH
that runs from HI_SOFTIRQ, the counterpart of tasklet_hi_schedule(), for
the one converted driver that needs it.

The remaining patches convert driver-owned channel completion tasklets.
Tasklets used for controller-level processing, recovery, or other
non-client-callback work are deliberately left alone because the
appropriate replacement may differ by driver.

As agreed in the RFC discussion, selecting hardirq callback delivery is a
separate API change and is not part of this series.

Frank asked about DMAengine users outside drivers/dma/ that still
open-code completion tasklets. Those will be converted in a follow-up
series once this one has landed, to keep this set from growing further.

Earlier discussion:
https://lore.kernel.org/all/20260108080332.2341725-1-allen.lkml@gmail.com/

v2:
https://lore.kernel.org/all/cover.1785183549.git.allen.lkml@gmail.com/

v3:
https://lore.kernel.org/all/cover.1786384168.git.allen.lkml@gmail.com/

v4:
https://lore.kernel.org/all/cover.1794315350.git.allen.lkml@gmail.com/

v5:
https://lore.kernel.org/all/cover.1796741955.git.allen.lkml@gmail.com/

Changes since v5:
- rebased on current dmaengine next (f09bbc0b0bf9). ste_dma40 needed a
  trivial merge with Linus' "Use power domain for LCLA SRAM", which
  changed the runtime PM put next to the converted schedule call; I
  kept Linus' Reviewed-by. plx_dma only needed context fixups for
  Logan's driver fixes.
- 02: serialize dmaengine_kill_bh() callers with a per-channel mutex
  (Sashiko, on 02 and 23). A queued callback that dmaengine_kill_bh()
  cancels runs in the caller, not in a workqueue worker, so a second,
  concurrent caller's disable_work_sync() did not wait for it and could
  return while the callback was still running, e.g. two threads calling
  dmaengine_terminate_sync() on one channel. tasklet_kill() serialized
  such callers; the mutex is held across the disable, the inline run
  and the enable, and dmaengine_kill_bh() could already sleep.
- 03: choose the priority when the BH is set up, with
  dmaengine_init_bh_hi(), instead of per call with
  dmaengine_schedule_bh_hi() (Sashiko). v5 said a channel could mix
  both calls like a tasklet, but a work item queued on another
  workqueue while it runs can run on two CPUs at once, which a tasklet
  never did. No driver mixed them; the API now cannot.
- xilinx-dma: set up MCDMA channels with dmaengine_init_bh_hi(), which
  keeps the HI_SOFTIRQ priority of the MCDMA handler.
- pch_dma: acknowledge STS0/STS2 before scheduling the channel BHs
  (Sashiko). A BH work item running on another CPU is queued there and
  can run again before the interrupt handler writes back the status it
  read, clearing a new completion. A tasklet was queued on the local
  CPU and could not. Frank, I dropped your Reviewed-by from this patch
  for the change.
- drop qcom-gpi (v5 29/30). It removed no tasklet: gpi keeps its event
  tasklet, and the patch only moved completion callbacks behind a
  second, normal-priority BH, which lowers their priority from
  HI_SOFTIRQ for every I2C and SPI transfer (Sashiko). This is the same
  reason timb_dma, mpc512x, sf-pdma and hidma were dropped in v5. gpi's
  event tasklet will be converted in the follow-up series, as a
  high-priority BH work item, with no extra deferral. Frank, thanks for
  the review on it all the same.
- 01: add kernel-doc for dmaengine_init_bh(), dmaengine_schedule_bh()
  and dmaengine_kill_bh(), describing context and lifetime (Sashiko).
- imx-dma, mmp_pdma, tegra20-apb, plx_dma: use the drivers' existing
  dma_chan conversion helpers instead of open-coded container_of()
  (Sashiko, Frank).
- collect Tested-by from Bartosz on 01 (bam_dma), and Frank's
  Reviewed-by on fsl_raid, nbpfaxi, tegra20-apb and txx9dmac.
- Sashiko also suggested a helper for k3-udma, which sets
  chan->bh_work_fn directly to override the virt-dma callback. I left
  that as is: it is the only such user, and it has been that way since
  v2. Happy to add a helper if you prefer.

Review tags retained on unchanged standalone patches:
- IOAT: Acked-by Dave Jiang
- STE DMA40: Reviewed-by Linus Walleij
- PLX DMA and Switchtec: Reviewed-by Logan Gunthorpe
- altera-msgdma: Acked-by Adrian Ng

Review tags received on v2 patches now folded into 01/29:
- v2 41/64 HSU: Reviewed-by Andy Shevchenko
- v2 60/64 BAM DMA: Acked-by Bartosz Golaszewski

The HSU and BAM DMA changes remain in 01/29, but those patch-specific
trailers are not attached to the substantially broader 37-file patch.
Andy and Bartosz are copied here and on 01/29 for visibility.

Testing:
- build-tested on top of dmaengine next (f09bbc0b0bf9) with W=1 for
  drivers/dma/ on arm64 and x86_64 allmodconfig, with no new warnings
  compared to the base commit
- every patch builds on its own (drivers/dma/) with the arm64 and x86_64
  allmodconfig configurations
- scripts/checkpatch.pl --strict is clean on all 29 patches
- the powerpc, mips and arm builds from v4 were not repeated: the code
  changed since then is in dmaengine.c, dmaengine.h, imx-dma, mmp_pdma,
  pch_dma, xilinx_dma, tegra20-apb and plx_dma, all covered by the
  arm64 and x86_64 builds, and the ste_dma40 rebase fixup above, which
  is arm32-only and was not compiled
- Bartosz tested v5 01/30 on bam_dma. There is no hardware testing of
  the dmaengine_kill_bh() changes yet; testing on any board that
  exercises terminate_sync() or channel release would be appreciated

Allen Pais (29):
  dmaengine: add tasklet-backed channel BH helpers
  dmaengine: back channel BH helpers with WQ_BH
  dmaengine: add high-priority channel BH scheduling
  dmaengine: apple-admac: use dmaengine BH callback
  dmaengine: at_xdmac: move irq bottom half to dmaengine BH
  dmaengine: ep93xx: hook callbacks via dmaengine BH
  dmaengine: fsldma: migrate tasklet to dmaengine BH
  dmaengine: fsl_raid: run completions via dmaengine BH
  dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH
  dmaengine: ioat: convert cleanup tasklet to dmaengine BH
  dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH
  dmaengine: mmp_tdma: hook completions to dmaengine BH
  dmaengine: mv_xor: convert irq tasklet to dmaengine BH
  dmaengine: mxs-dma: use dmaengine BH scheduling
  dmaengine: nbpfaxi: switch callbacks to dmaengine BH
  dmaengine: pch_dma: convert tasklet to dmaengine BH
  dmaengine: ppc4xx: replace irq tasklet with dmaengine BH
  dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
  dmaengine: xgene-dma: wire descriptor cleanup to dmaengine BH
  dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
  dmaengine: xilinx-dpdma: kill vchan BH on remove
  dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH
  dmaengine: tegra20-apb: use channel BH helpers
  dmaengine: txx9dmac: route callbacks via channel BH
  dmaengine: mv_xor_v2: use channel BH helpers
  dmaengine: plx_dma: use channel BH helpers
  dmaengine: pl330: route callbacks via channel BH
  dmaengine: altera-msgdma: use channel BH helpers
  dmaengine: switchtec: use channel BH helpers

 drivers/dma/altera-msgdma.c                   |  14 +-
 drivers/dma/amlogic-dma.c                     |   4 +-
 drivers/dma/apple-admac.c                     |  16 +-
 drivers/dma/at_hdmac.c                        |   2 +-
 drivers/dma/at_xdmac.c                        |  13 +-
 drivers/dma/bcm2835-dma.c                     |   2 +-
 drivers/dma/dma-axi-dmac.c                    |  10 +-
 drivers/dma/dma-jz4780.c                      |   2 +-
 drivers/dma/dmaengine.c                       | 184 +++++++++++++++++-
 .../dma/dw-axi-dmac/dw-axi-dmac-platform.c    |   2 +-
 drivers/dma/dw-edma/dw-edma-core.c            |   2 +-
 drivers/dma/ep93xx_dma.c                      |  12 +-
 drivers/dma/fsl-edma-common.c                 |   2 +-
 drivers/dma/fsl-qdma.c                        |   2 +-
 drivers/dma/fsl_raid.c                        |  11 +-
 drivers/dma/fsl_raid.h                        |   1 -
 drivers/dma/fsldma.c                          |  12 +-
 drivers/dma/fsldma.h                          |   1 -
 drivers/dma/hisi_dma.c                        |   2 +-
 drivers/dma/hsu/hsu.c                         |   2 +-
 drivers/dma/idma64.c                          |   4 +-
 drivers/dma/img-mdc-dma.c                     |   2 +-
 drivers/dma/imx-dma.c                         |  25 ++-
 drivers/dma/imx-sdma.c                        |   4 +-
 drivers/dma/ioat/dma.c                        |  14 +-
 drivers/dma/ioat/dma.h                        |   3 +-
 drivers/dma/ioat/init.c                       |   2 +-
 drivers/dma/k3dma.c                           |   2 +-
 drivers/dma/loongson/loongson1-apb-dma.c      |   2 +-
 drivers/dma/mediatek/mtk-cqdma.c              |   2 +-
 drivers/dma/mediatek/mtk-hsdma.c              |   2 +-
 drivers/dma/mediatek/mtk-uart-apdma.c         |   4 +-
 drivers/dma/mmp_pdma.c                        |  13 +-
 drivers/dma/mmp_tdma.c                        |   9 +-
 drivers/dma/mv_xor.c                          |  14 +-
 drivers/dma/mv_xor.h                          |   2 -
 drivers/dma/mv_xor_v2.c                       |  20 +-
 drivers/dma/mxs-dma.c                         |  11 +-
 drivers/dma/nbpfaxi.c                         |  13 +-
 drivers/dma/owl-dma.c                         |   2 +-
 drivers/dma/pch_dma.c                         |  26 ++-
 drivers/dma/pl330.c                           |  19 +-
 drivers/dma/plx_dma.c                         |  11 +-
 drivers/dma/ppc4xx/adma.c                     |  14 +-
 drivers/dma/ppc4xx/adma.h                     |   2 -
 drivers/dma/pxa_dma.c                         |   2 +-
 drivers/dma/qcom/bam_dma.c                    |   4 +-
 drivers/dma/qcom/qcom_adm.c                   |   4 +-
 drivers/dma/sa11x0-dma.c                      |   2 +-
 drivers/dma/sf-pdma/sf-pdma.c                 |   2 +-
 drivers/dma/sprd-dma.c                        |   2 +-
 drivers/dma/st_fdma.c                         |   2 +-
 drivers/dma/ste_dma40.c                       |  29 ++-
 drivers/dma/sun6i-dma.c                       |   2 +-
 drivers/dma/switchtec_dma.c                   |  16 +-
 drivers/dma/tegra186-gpc-dma.c                |   2 +-
 drivers/dma/tegra20-apb-dma.c                 |  17 +-
 drivers/dma/tegra210-adma.c                   |   2 +-
 drivers/dma/ti/edma.c                         |   2 +-
 drivers/dma/ti/k3-udma.c                      |  12 +-
 drivers/dma/ti/omap-dma.c                     |   2 +-
 drivers/dma/txx9dmac.c                        |  10 +-
 drivers/dma/txx9dmac.h                        |   1 -
 drivers/dma/virt-dma.c                        |  12 +-
 drivers/dma/virt-dma.h                        |   7 +-
 drivers/dma/xgene-dma.c                       |  19 +-
 drivers/dma/xilinx/xilinx_dma.c               |  24 +--
 drivers/dma/xilinx/xilinx_dpdma.c             |   1 +
 drivers/dma/xilinx/zynqmp_dma.c               |  19 +-
 include/linux/dmaengine.h                     |  39 ++++
 70 files changed, 475 insertions(+), 277 deletions(-)


base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
-- 
2.43.0

