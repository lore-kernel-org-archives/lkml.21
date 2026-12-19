Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=12.32.117.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606524;
	b=mA2Zqmr0NxqlAxWNwW4BxNn4h3dM+teUZzid1ZFmo479QkRsI3tiK3OCWsAHX3msQXPi
	 H1uNZqgJ+yRmibjIwp+4KXBeWQnC5prZiXbcZQboNbOke9HEVI6JTneXbqoJUizdXANMb
	 hu0FUXwXUNGPgluqzubN5au5QRDlP179xDc7iB3xKuc4LhQazLT66NwdyzrqfORHJXX4R
	 D0GsP2OQqaafqkENsrbzabfefBtSLI/Y2Mz8fnETHdS+GzCsb5jZV0Ap0LOcF1FkUeaC3
	 JDukZTIrCGS3cqW3rnUyQtTjafQWHCAkNtFVMs8O41h8Fi6on26zkV7/g36M7QqrCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606524;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CQTx4kYHBz1onz/soLsIWQVHSFquIyF7o30/N9ugv8g=;
	b=yhIg096W2vdZTfNnFLlfqVHiHdHkBRPFV3Ma0y2DtLBxt3b8TlSXtrgrn3NFLJ3PEPiy
	 a8eufU4t5zzDoIlVDyGeIt4VYRSL325yeX1HPQMsO7OGERV7b88jqaHlS+sMvSZtGbRQ0
	 V1LIC2eJKWI584QAx6sWoWEl/bWOJXfbfeB/586uxsls8ohwB2mb9t76RM0kM3nvkGXTv
	 RpqXMcfYKHSHdoXs/m2VE+eR7B2shqVFwbmIFU0MXS0O2CQhEPWT+q4AAaGKv96NAXF89
	 ZTlcdFBBaGaJY88sG+JfGScKz0Ok6r9wldrm0QV9XKTaLmu7G3ub4RxLKlYRYnvtcKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chelsio.com;
	spf=pass smtp.mailfrom=chelsio.com;
	arc=none smtp.remote-ip=12.32.117.8
Received: from stargate.chelsio.com (unknown [12.32.117.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD42606A32E;
	Fri, 18 Dec 2026 15:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD42606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chelsio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chelsio.com
Received: from mehrangarh-blr-asicdesigners-com.asicdesigners.com (mehrangarh.blr.asicdesigners.com [10.193.185.169])
	by stargate.chelsio.com (8.14.7/8.14.7) with ESMTP id 6BIF8OqA010982;
	Fri, 18 Dec 2026 07:08:25 -0800
From: Potnuri Bharat Teja <bharat@chelsio.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, edumazet@kernel.org,
        pabeni@redhat.com, andrew+netdev@lunn.ch, richardcochran@gmail.com,
        ayush.sawal@chelsio.com, willemdebruijn.kernel@gmail.com,
        horms@kernel.org, linux-kernel@vger.kernel.org, bharat@chelsio.com,
        harshitha.vr@chelsio.com
Subject: [PATCH net-next v7 00/15] cxgb4: Add T7 adapter support
Date: Fri, 18 Dec 2026 19:40:27 -0500
Message-Id: <20261219004042.1464496-1-bharat@chelsio.com>
X-Mailer: git-send-email 2.39.1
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

This series adds support for Chelsio T7 adapters to the cxgb4 driver.

The series extends the driver core to recognize and initialize T7
devices, adds support for T7-specific hardware resources and firmware
interfaces, updates PCI initialization and resource management, and
enables adapter operation through the existing networking stack.

In addition, the series updates several auxiliary components to support
the T7 architecture, including PTP, ethtool, filter management, CUDBG,
and debugfs. Support is also added for T7 multicore debugging and
diagnostic infrastructure.

On T7 adapters with more than one uP core, work requests carrying a
TID are sent on the control queue of the core group owning the TID
(patch 15). ULDs are not attached on such adapters yet; the helpers
and the per-group offload Tx queues they need will come with the ULD
conversion series.

Testing:
  1. Each patch compiled individually
  2. Driver probe and initialization on T7/T6/T5 adapters
  3. Link bring-up
  4. ping
  5. NIC tx and rx traffic (using netperf and iperf)
  6. Reload the driver multiple times

checkpatch.pl:
- Patch 7: "missing sentinel in ID array" and "Macros with complex
  values should be enclosed in parentheses" errors are reported for
  the macro-generated PCI device ID table. The generated table includes
  the required terminating entry. Both are false positives.
- Patch 10: Several "Avoid CamelCase" checks are reported for standard
  ethtool link mode identifiers (e.g. 1000baseKX_Full,
  100000baseCR4_Full), which are kernel-defined names and cannot be
  renamed.

Potnuri Bharat Teja (15):
  cxgb4: add T7 hardware definitions and firmware interfaces
  cxgb4: rework the interrupt handling framework
  cxgb4: classify T4-T6 interrupt causes by their hardware severity
  cxgb4: add T7 interrupt cause descriptions
  cxgb4: rework flash layout and memory window access
  cxgb4: add T7 hardware management support
  cxgb4: move PCI device management into cxgb4_pci.c and rework driver
    helpers
  cxgb4: add T7 support to the main driver
  cxgb4: update PTP register access for T7
  cxgb4: extend ethtool support for T7 adapters
  cxgb4: Add T7 support to the filter infrastructure
  cxgb4: Add indirect register definitions for T7
  cxgb4: extend CUDBG support for T7 adapters
  cxgb4: extend debugfs support for T7 adapters
  cxgb4: select control queues by TID on T7

---
v6 -> v7
- addressed the Sashiko AI review comments on v6 and the review
  forwarded by Willem de Bruijn on patches 4, 6, 11 and 12 of v6
- the interrupt handling rework is now patches 2 to 4 and the hardware
  management patch is now patches 5 and 6
- the fixes for existing T4-T6 code are no longer part of this series;
  they will be sent separately for net. This series does not depend
  on them.
---
v5 -> v6
- addressed all Sashiko AI review comments on v5
- fixed kdoc warnings
- kept the huge patches intact as these add HW specific definitions and
  the patches may remain relatively huge even after splitting, as
  responded to Simon.
---
v4 -> v5
- fixed the build error reported by the Kernel Test Robot.
---
v3 -> v4
- fixed buildbot errors
---
v2 -> v3:
- rebase the patches to tot
- add ULD multicore support changes
---
v1 -> v2:
- split the v1 hardware management patch in two; the interrupt
  handling rework is not T7 specific and now lands first
- merged the PCI management patch into the one that wires it up, so
  each commit builds what it adds, then split off the T7 changes
- fixed per patch build failures reported by the kernel test robot
- fixed: shared static intr_info structures mutated per adapter;
  t4_handle_intr() clearing only enabled cause bits; IPv4 address
  byte order in mk_act_open_req(); cxgb4_read_tpte() sleeping under
  xa_lock_irq(); missing CAP_NET_ADMIN on the cudbg ioctl read
  commands; CXGB4_DEV_ENABLED set too late in probe
- dropped the SYN-only filter field and the unused cxgb4_pci helpers

 drivers/net/ethernet/chelsio/Kconfig          |    8 +-
 drivers/net/ethernet/chelsio/cxgb4/Makefile   |    2 +-
 drivers/net/ethernet/chelsio/cxgb4/clip_tbl.c |   10 +-
 .../net/ethernet/chelsio/cxgb4/cudbg_entity.h |   99 +-
 drivers/net/ethernet/chelsio/cxgb4/cudbg_if.h |   23 +-
 .../ethernet/chelsio/cxgb4/cudbg_indir_reg.h  |   43 +
 .../chelsio/cxgb4/cudbg_indir_reg_t7.h        | 1113 +++
 .../net/ethernet/chelsio/cxgb4/cudbg_lib.c    | 1321 ++-
 .../net/ethernet/chelsio/cxgb4/cudbg_lib.h    |   60 +-
 .../ethernet/chelsio/cxgb4/cudbg_lib_common.h |    1 +
 drivers/net/ethernet/chelsio/cxgb4/cxgb4.h    |  144 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_cudbg.c  |  133 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_dcb.c    |   19 +-
 .../ethernet/chelsio/cxgb4/cxgb4_debugfs.c    | 1098 ++-
 .../ethernet/chelsio/cxgb4/cxgb4_debugfs.h    |   24 +-
 .../ethernet/chelsio/cxgb4/cxgb4_ethtool.c    |  536 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_filter.c |  256 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_main.c   | 1043 ++-
 .../net/ethernet/chelsio/cxgb4/cxgb4_pci.c    |  351 +
 .../net/ethernet/chelsio/cxgb4/cxgb4_pci.h    |   23 +
 .../net/ethernet/chelsio/cxgb4/cxgb4_ptp.c    |   32 +-
 .../chelsio/cxgb4/cxgb4_tc_matchall.c         |    2 +-
 .../ethernet/chelsio/cxgb4/cxgb4_tc_mqprio.c  |    2 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_uld.c    |   86 +-
 .../net/ethernet/chelsio/cxgb4/cxgb4_uld.h    |    2 +-
 drivers/net/ethernet/chelsio/cxgb4/l2t.c      |    7 +-
 drivers/net/ethernet/chelsio/cxgb4/sge.c      |  159 +-
 .../net/ethernet/chelsio/cxgb4/t4_chip_type.h |   10 +
 drivers/net/ethernet/chelsio/cxgb4/t4_hw.c    | 7019 +++++++++++++---
 drivers/net/ethernet/chelsio/cxgb4/t4_hw.h    |  140 +-
 drivers/net/ethernet/chelsio/cxgb4/t4_msg.h   |  109 +-
 .../ethernet/chelsio/cxgb4/t4_pci_id_tbl.h    |   27 +
 drivers/net/ethernet/chelsio/cxgb4/t4_regs.h  | 7476 ++++++++++++++---
 drivers/net/ethernet/chelsio/cxgb4/t4_tcb.h   |   13 +-
 .../net/ethernet/chelsio/cxgb4/t4_values.h    |   11 +
 drivers/net/ethernet/chelsio/cxgb4/t4fw_api.h |   85 +-
 .../net/ethernet/chelsio/cxgb4/t4fw_version.h |    9 +
 .../chelsio/inline_crypto/ch_ktls/chcr_ktls.c |    8 +-
 38 files changed, 17860 insertions(+), 3644 deletions(-)
 create mode 100644 drivers/net/ethernet/chelsio/cxgb4/cudbg_indir_reg.h
 create mode 100644 drivers/net/ethernet/chelsio/cxgb4/cudbg_indir_reg_t7.h
 create mode 100644 drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.c
 create mode 100644 drivers/net/ethernet/chelsio/cxgb4/cxgb4_pci.h

-- 
2.39.1

