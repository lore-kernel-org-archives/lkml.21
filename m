Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537784;
	b=sCIzGdGL+0QHhsowk2Hzj5QuMGOriapoyRtv8WQOrHvLUOYXw82DdWNXGoqas9H83ODj
	 pIHZPDSasnJWtbwKBeWiin05GRTdRKWuIEvZ0ZVoBL50w3ZEZ2iMeQgKsEnG3F+ilSgUZ
	 C6pViHM+SKto3vltskhxG6YKe8XJCqv+KSfWs1XNQaVM2yVCC3W3f4CYr6nqoIAwe5qhr
	 /1ijkQDxKxJhVxrpaYAgima3aV6d9OeqkKsGNkG/Kpk9QnG60ZiXdncLVlCNrwlhW5Pos
	 zq32uwoLyti66ScQCdggYa5kWbmWkwuWU/f1kizVRkZe6qBgxwjr+UhnptS5kf0e/qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537784;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Jvu9D/O8Y1joSi/fIvd+Lfb8NwGxqjWF4fx9RgsAUh4=;
	b=bng68RgJsvGf5p6nS0+LbzoMKBvzNOyk+GNGOkb6yLIR2K+5vj0smHZkxYelFopGGA4s
	 ECB/wV0GXP045fQqOo1dgh2IH6JmTdp1/L68qPtP7FwPmjYKLo/lTjZ/358oyNUEUXpkV
	 kqVEha0jAqiuG+8ywVYOs7eUUHui5z9D9R3UK5vYFPHFMu5hxSp59C03wXaq9mAG3M1PH
	 01t8ngoHG7knU5KnZXalTGHL5sCjlZ9HXhFhdrGp4A7upuVBq28ClycwLRrL1BEdQu0oC
	 d/RIpgA+1ir9lUcHRIzp/r11PDMINpSDPgbYFp4yjCOmel+1G7WMzdT8PART62f/atA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erfK3RIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726C3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erfK3RIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E674B1F000D9;
	Tue, 29 Dec 2026 09:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798537783;
	bh=Jvu9D/O8Y1joSi/fIvd+Lfb8NwGxqjWF4fx9RgsAUh4=;
	h=Date:From:To:Cc:Subject;
	b=erfK3RItqrkTFfq2Mcg9h5o/iyW8YF7P+k3vs/z88TFcDOU8O513hDR47y+Htb5ut
	 AoOp4hrD9OYTyH16jul5pqSgR9OY86f/AVLasOQNYw5segTEBUiswnQJw7xJN3hJI0
	 zup6K1ptAwjAdflG25XIgxPvT7oxstxFjJVivjllavNXcJIPpJNG4RUY+oaqzmvQSQ
	 rJ3LHxPN6j0wffKILpGMdhQJHLnzFvDnpe3uDQwDdFLjcqLLNLxTLXKz1u88gJUKap
	 0aY6E3J4/lc/dUw85w8lkqRN231MEBPn3mDNl4vLsTUeWKw/wWbDHUJQN0asb+pKae
	 xQ7JFS2yukdzw==
Date: Tue, 29 Dec 2026 15:19:39 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>
Subject: [GIT PULL]: dmaengine subsystem updates for v7.5
Message-ID: <azOCM0QFScSQPCC6@parshuram>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="s9uPrkk8pFLM5TnN"
Content-Disposition: inline


--s9uPrkk8pFLM5TnN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hello Linus,

Here is the last one for dmaengine subsystem. Please pull to receive
updates with couple of new drivers, new device support and updates to
few drivers.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git tags/dm=
aengine-7.5-rc1

for you to fetch changes up to f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0:

  dmaengine: plx_dma: don't invoke client callbacks with ring_lock held (20=
26-12-16 22:10:47 +0530)

----------------------------------------------------------------
dmaengine updates for v7.5

 New Support:
  - Tegra ADMA support for Tegra268
  - Loongson 2K0300 APB DMA mux driver
  - Use of dmaengine_submit() and dmaengine_desc_set_callback() uses
  - Switchtec Gen6 secure device support
  - Xilinx AXI DMA driver

 Updates:
  - subsys_platform_driver() conversion for few drivers
  - Removal of dead code for ppc4xx 440SP
  - async_tx() updates for new dmaengine APIs and mark it as deprciated
  - dw-edma support for dynamic LL appends

----------------------------------------------------------------
Anupama Kunkulagunta (2):
      dt-bindings: dma: nvidia,tegra210-adma: Add Tegra268 support
      dmaengine: tegra210-adma: Add Tegra268 support

Binbin Zhou (2):
      dt-bindings: dma: Document DMA mux support for Loongson-2K0300
      dmaengine: loongson: Add Loongson-2K0300 APB DMA mux driver

Brian Masney (1):
      dmaengine: qcom: gpi: convert to subsys_platform_driver()

Changyul Lee (1):
      dmaengine: Free channel and device IDs correctly

David Yang (2):
      dmaengine: pl08x: Release the reset before reading registers
      dmaengine: pl08x: Use the channel count from the device tree

Devendra K Verma (2):
      dmaengine: dw-edma: Sort Register Field Macros by Bit Position
      dmaengine: dw-edma: correct IP name in xilinx_cpm6_dma_data comment

Frank Li (14):
      dmaengine: shdma: move shdma_chan and shdma_desc structs to private h=
eader
      dmaengine: dmatest: use dmaengine_submit() and dmaengine_desc_set_cal=
lback()
      dmaengine: change dmaengine_get_unmap_data() first arg to dma_chan
      dmaengine: replace dma_maxqp() with dmaengine_maxpq() taking struct d=
ma_chan *
      dmaengine: ppc4xx: adma: remove unused async_tx.h include
      async_tx: use dmaengine_desc_set_callback()
      async_tx: replace direct ->device_prep*() calls with standard DMA eng=
ine API
      async_tx: use dmaengine_get_dma_device() instead of chan->device->dev
      async_tx: use dmaengine_prep_dma_(pq|pq_val|interrupt|xor) instead of=
 direct callback
      async_tx: convert to dmaengine_is_*_aligned() helpers
      async_tx: replace open-coded cap_mask accesses with dmaengine_has_cap=
()
      async_tx: Mark as Deprecated in Kconfig
      dmaengine: dw-edma: Dynamically append requests while running
      dmaengine: dw-edma: Add trace support

Jeff C. Jensen (3):
      dmaengine: xilinx_dma: Reject transfers that map no data
      dmaengine: xilinx_dma: Fix cyclic period count truncation
      dmaengine: xilinx_dma: Allocate AXI DMA segments in ring order

Julian Braha (1):
      dmaengine: ppc4xx: remove dead 440SP code

Koichiro Den (5):
      dmaengine: dw-edma: Add a channel transfer size operation
      dmaengine: dw-edma: Avoid resetting an LL on stale stopped status
      dmaengine: dw-edma: Factor out descriptor completion
      dmaengine: dw-edma: Reclaim LL entries from hardware progress
      dmaengine: dw-edma: Use HDMA watermark interrupts as LL progress

Linus Walleij (3):
      dmaengine: Use unique debugfs names
      dmaengine: ste_dma40: Keep prepared descriptors across termination
      dmaengine: ste_dma40: Use power domain for LCLA SRAM

Logan Gunthorpe (7):
      dmaengine: switchtec-dma: Add Gen6 secure device IDs
      dmaengine: plx_dma: don't call pci_irq_vector() under rcu_read_lock()
      dmaengine: plx_dma: fix descriptor ring leak in alloc_chan_resources()
      dmaengine: plx_dma: use writel() for the 32-bit PLX_REG_CTRL register
      dmaengine: plx_dma: add dma_rmb() after observing write-back status
      dmaengine: plx_dma: use spin_lock_bh() in plx_dma_process_desc()
      dmaengine: plx_dma: don't invoke client callbacks with ring_lock held

Mahad Ibrahim (1):
      dmaengine: loongson1-apb-dma: avoid using iterator variable after lis=
t_for_each_entry()

Matthias Goergens (1):
      MAINTAINERS: name the vkoul/dmaengine next branch

Peng Fan (5):
      dmaengine: use assign_bit() where applicable
      dmaengine: Convert to subsys_platform_driver()
      dmaengine: fsl-edma: unregister channels before vchan cleanup
      dmaengine: fsl-edma: use BIT_ULL for 64-bit channel mask
      dmaengine: fsl-edma: use dmaengine_get_dma_device()

Rosen Penev (2):
      dmaengine: bestcomm: drop unneeded sram exports
      dmaengine: bestcomm: use platform machinery to get irq

Sheetal (1):
      dmaengine: tegra210-adma: Make Tegra264 FIFO size explicit

Suraj Gupta (1):
      MAINTAINERS: Add entry for Xilinx AXI DMA driver

Vsevolod Nevorotov (1):
      dmaengine: qcom: gpi: Set IEOB on linked I2C GO TRE to retire TX desc=
riptor

bui duc phuc (2):
      dmaengine: ti: edma: fix pm_runtime usage counter leak on error
      dmaengine: ti: edma: Fix missing pm_runtime cleanup on probe failure

 .../bindings/dma/loongson,ls2k0300-dmamux.yaml     |  72 ++++
 .../bindings/dma/nvidia,tegra210-adma.yaml         |  13 +
 MAINTAINERS                                        |  14 +-
 crypto/async_tx/Kconfig                            |   2 +-
 crypto/async_tx/async_memcpy.c                     |  18 +-
 crypto/async_tx/async_pq.c                         |  60 ++-
 crypto/async_tx/async_raid6_recov.c                |  22 +-
 crypto/async_tx/async_tx.c                         |  25 +-
 crypto/async_tx/async_xor.c                        |  58 ++-
 drivers/dma/Kconfig                                |   2 +-
 drivers/dma/amba-pl08x.c                           |  34 +-
 drivers/dma/at_xdmac.c                             |  13 +-
 drivers/dma/bestcomm/bestcomm.c                    |  66 +---
 drivers/dma/bestcomm/sram.c                        |   4 -
 drivers/dma/dma-jz4780.c                           |  13 +-
 drivers/dma/dmaengine.c                            |  29 +-
 drivers/dma/dmatest.c                              |  14 +-
 drivers/dma/dw-edma/Makefile                       |   2 +
 drivers/dma/dw-edma/dw-edma-core.c                 | 286 +++++++++++++--
 drivers/dma/dw-edma/dw-edma-core.h                 |   8 +
 drivers/dma/dw-edma/dw-edma-pcie.c                 |   4 +-
 drivers/dma/dw-edma/dw-edma-trace.c                |   4 +
 drivers/dma/dw-edma/dw-edma-trace.h                | 117 ++++++
 drivers/dma/dw-edma/dw-edma-v0-core.c              |   6 +
 drivers/dma/dw-edma/dw-hdma-v0-core.c              |  70 +++-
 drivers/dma/dw-edma/dw-hdma-v0-regs.h              |   1 +
 drivers/dma/dw/platform.c                          |  13 +-
 drivers/dma/fsl-edma-common.c                      |  10 +-
 drivers/dma/fsl-edma-main.c                        |  39 +-
 drivers/dma/idxd/sysfs.c                           |   5 +-
 drivers/dma/imx-sdma.c                             |  15 +-
 drivers/dma/loongson/Makefile                      |   2 +-
 drivers/dma/loongson/loongson1-apb-dma.c           |  27 +-
 drivers/dma/loongson/loongson2-apb-dmamux.c        | 404 +++++++++++++++++=
++++
 drivers/dma/mcf-edma-main.c                        |  13 +-
 drivers/dma/mv_xor.c                               |   4 +-
 drivers/dma/plx_dma.c                              |  98 +++--
 drivers/dma/ppc4xx/adma.c                          |  41 +--
 drivers/dma/ppc4xx/adma.h                          |   3 +-
 drivers/dma/ppc4xx/dma.h                           |   9 -
 drivers/dma/qcom/gpi.c                             |  19 +-
 drivers/dma/sa11x0-dma.c                           |  13 +-
 drivers/dma/sf-pdma/sf-pdma.c                      |  13 +-
 drivers/dma/sh/shdma-base.c                        |   2 +-
 drivers/dma/sh/shdma.h                             |  80 ++++
 drivers/dma/ste_dma40.c                            | 275 +++++++-------
 drivers/dma/switchtec_dma.c                        |   4 +
 drivers/dma/tegra210-adma.c                        |  72 +++-
 drivers/dma/ti/edma.c                              |  14 +-
 drivers/dma/xilinx/xilinx_dma.c                    | 285 ++++++++++++---
 drivers/ntb/ntb_transport.c                        |   4 +-
 drivers/ntb/test/ntb_perf.c                        |   2 +-
 include/dt-bindings/dma/loongson,ls2k-dmamux.h     |  53 +++
 include/linux/async_tx.h                           |   8 +-
 include/linux/dmaengine.h                          |  10 +-
 include/linux/fsl/bestcomm/bestcomm_priv.h         |   2 +-
 include/linux/shdma-base.h                         |  80 +---
 57 files changed, 1866 insertions(+), 710 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/dma/loongson,ls2k0300=
-dmamux.yaml
 create mode 100644 drivers/dma/dw-edma/dw-edma-trace.c
 create mode 100644 drivers/dma/dw-edma/dw-edma-trace.h
 create mode 100644 drivers/dma/loongson/loongson2-apb-dmamux.c
 create mode 100644 include/dt-bindings/dma/loongson,ls2k-dmamux.h
--=20
~Vinod

--s9uPrkk8pFLM5TnN
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE+vs47OPLdNbVcHzyfBQHDyUjg0cFAmszgjMACgkQfBQHDyUj
g0di4w/9Fry+mEnWRndbM4Dbu6Xmevs3d19azO6bzNznEUHFrFWJZ/VxeqRSxKiy
J+ujN7Ld2SzKFitZaghRwF/6Nug+QjJ9LUVYzrWGberajF5mWeWtpgCcq0R4Z/9S
HS+bsN7YhQtTsHIwXilcC57wYgyv0cfYQjuYq4LJSSJM7XkKa6hRRInUbOxuTUsF
6oeDWNDIvZIuol+ldiEOrctamU66n875Xv+cHEtokfd+0wGbfGAtXh5kel0hOH2k
yzgegMcZBu/0o5Xj/actmNqwXu5E4P+rcN3EhIqXDhOtBrYxgKPxsUuOYKmr2AT8
j7ZaMgIbi1Pky61apkReHBzCv52mQHEjIVN3+24xU+G1XXCQektWfv5fk3IZTypi
j4c+PFQLVbjadpMRQhggtt/hdq+OQ0G0CIGT+19+/AjunaRY1bp486yXXfPl6Y9E
Cb+2XZMyzvoSdtf2HICpuWA7I0+aRImfHedg4vfVJsz6AyjlTUH4MYoMDVOnDbEt
8GYSQKMYPWQ9sTqwXFoCtg0aQU+5bq6/KSIgiGdH+fx857Z9+OYt+HVLuV1d3Ux0
y/a3mAKIvG72ABYjldk7DBV7QFHrjOzpQcw5/mHKzgtcg2AWi6XbYu24V46FdwFE
pUHE8+/xbK9KxvX+2gTM2bezZ/fFrZ1+ZDkxN4rrjfPwHL8eabc=
=G9+I
-----END PGP SIGNATURE-----

--s9uPrkk8pFLM5TnN--
