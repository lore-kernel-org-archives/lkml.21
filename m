Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564990;
	b=Bcra6PQsJjPCJOtGEuihv6+9O5cyoV4SylgD9mgYwkXznFxqZw0FH4rm8A3iyVHA05ux
	 IolUev9o5DWO1FY8vRVB6y+Akh+Jz0infyaRJVRRGyGrulGqL0NGEFN9lrFRibpm8hHgi
	 Kf4LmxcGO3T5CIkWv78hYFVxHw49llZCqguGH2/TpFUdkeNtGv1nH0Bxne33cvPPNNzjW
	 HjoK0uj/aPP4JXq0I35VUZoK4pnmpWCN9HXZnL8X5HCkhWgWjiVtHnnhzh6enmJ1MhHvJ
	 JjohTamKBtJ0aBLDgNp8BGpjs/TTyACye6/mCCvkFxrMmfHq17DUnqAhgKIWRcPJeXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
	b=ECFN00Kui7sDH0zeiF54ESXLtCA0U7jboBZKbEQUI2XHcfFtiXbXC78E6Tf1q8KJQc+p
	 IuaJhBILGY7sauhhmkLY5obSdkB0nUr03TBbN6fo+7BfFG2Z35Dts2/XpjzqdNzhQoIWS
	 IPK5T3NddZ0ZPexITPbNghvYKps0tl1LbqVyWrekn7opGv5miTxcAzvKcaEEMh2Qaa8Q1
	 Fu8IHBoc897WnTUOTmkSjmAQ9iLnfxBwp6Zd82tWQuKmBpyploHdnqZEhaVByfVE3pMc/
	 U8bBLzGtfYtPIsQzTu1JvlYgQpvHGMkYZ3IHbEy3fD1mL+TzpksFn4V4ruDuxR8w/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hcLPWjaU;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B4E606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B4E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hcLPWjaU
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f56acfa90eso4219435ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:36:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564990; x=1798169790; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
        b=hcLPWjaUi1l3MsnqUNHk+k2hDVdZeECE15pG7gDa0bLUvAwtYbyIuDOvwNs+Pg9bGX
         pO97GiUNMHjjPKRqEUzHnUkgVxbzHWkxTBB/Udj7SViI7Yq4lVRgx50CLnG/u2rhwv0j
         pr3VYk3iZLd7s3ty3KF6Zj2C5s1x5AoVRAHFhoplmirP+66X0qZw5pzJEWMNFgg/rSub
         m6pe2IAYtv+LczH9njnKm/4DsGwlrIhYcDs/M0dk3RIhyGFm2RKyJ4c9DWBqc5Ey3DQc
         l9v2tIh4M7A1ZcCC007u62pep+UMxNE5L6c4iix/ccpgkmhecW22rrVZhAFdz+JhWOvy
         aPgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564990; x=1798169790;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7r1s/ubybaeuFPIy2ppkcw160c0CGJNGxtWfngStHsU=;
        b=VW2mdU1aNBScudQbHDSlQonP92qGsFP085RKehJOJB/GjSi09bW9JNm+38i6dUthx4
         9Tulm+mIgbd3UTymqIr9VKkLK/RN6s0Nxlakokk54l3nuf93pBg9NS1rja7T90TWMoMd
         Za6Ryui1O/hvVhrGTgxIhyrj+pkweDdT15kZGJUTyNjabVaaFXFlTUY5iHBJQ/vPOnet
         TUqa0Yeg2fKItqhugHxW4i4fhbsRRFAtiOooR4W1XGDqnBSTzqKrWxemPpUxyTgY6by5
         Bj50xodjmBGcwcLriobX12fK4ZZM3sWpsw3h1rnhApUPdLSxAEjsJ28el8nuScLFNiuO
         Q4zw==
X-Forwarded-Encrypted: i=1; AL+hErGr5DAjHdIdurHni0fCZ2rHW+Hq8rFuqkLI99UULQ5QRaRoalc58djKHYu6Dku2jiAsnlGJwenmjyLsoVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeFxh9a2BCK0hZZRdsSrGEObeiINDrZpq/usYg9fGzLXAyXWat
	nhSi93h1XUM+wH2r3F/iy6rI5msIIno470nZXQatk+ai3I/26SWTBPp7die40VpyjYSuMQgpUQx
	l2luIRqBM3Ev5qZr0BjUy9p8f+miNPLfiYQ==
X-Received: from plbms5.prod.google.com ([2002:a17:903:ac5:b0:2ed:e740:3702])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:ea12:b0:2f4:9ef2:b431 with SMTP id d9443c01a7336-2f548b6a7e7mr37808865ad.9.1797564989563;
 Thu, 17 Dec 2026 19:36:29 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:25 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-1-rathodpriyank@google.com>
Subject: [PATCH 0/4] PCI/ERR: Release pci_bus_sem across recovery callbacks
 and disconnect on failed reset
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This 4-patch series fixes two PCIe error recovery problems hit on
multi-function SR-IOV devices and switches:

1. pcie_do_recovery() holds pci_bus_sem across driver pci_error_handlers
   callbacks, causing a circular locking deadlock if a PF driver calls
   pci_disable_sriov() from .error_detected() (pci_bus_sem ->
   pci_rescan_remove_lock -> pci_bus_sem).  Patch 1 snapshots the
   affected devices before releasing pci_bus_sem, validates
   dev->subordinate in all recursive bus walkers, converts the remaining
   slot_reset() callers off pci_disable_link_state_locked(), and drops
   that now-unused export.
2. When a subordinate bus reset fails, pci_bus_error_reset() collapses
   link-wait timeouts into -ENOTTY, aer_root_reset() maps all non-zero
   returns to PCI_ERS_RESULT_DISCONNECT, and pcie_do_recovery() leaves
   failed devices in pci_channel_io_frozen or pci_channel_io_normal so
   driver teardown and sysfs remove keep issuing MMIO/config accesses to
   dead hardware.  Patches 2-4 distinguish reset timeouts (-ETIMEDOUT)
   from unsupported resets (-ENOTTY -> PCI_ERS_RESULT_NONE), and mark
   snapshot devices and their SR-IOV VFs (including VFs on bridgeless
   virtual buses) disconnected before error-status clearing and
   perm_failure notifications.

Note on prerequisite:
This series builds on top of the standalone patch "PCI: Disconnect SR-IOV
VFs on virtual buses" (https://lore.kernel.org/linux-pci/20261217174338.1012986-1-rathodpriyank@google.com/).

Testing:
I verified these exact commits on QEMU q35 (x86_64, CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_LIST=y, CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_PCI_IOV=y,
CONFIG_PCI_PF_STUB=y, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
CONFIG_PCIE_DPC=y, CONFIG_PCI_DOE=y, CONFIG_HOTPLUG_PCI_PCIE=y) with an
igb SR-IOV PF + two igbvf VFs on a bridgeless virtual bus (bus->self ==
NULL) and an e1000e NIC on a second Root Port:
- Patch 1 (drop pci_bus_sem across recovery callbacks): a PF driver
  calling pci_disable_sriov() from .error_detected() on fatal AER hits a
  lockdep circular-locking warning and deadlocks in pci_destroy_dev() ->
  down_write(&pci_bus_sem) without this patch, and completes recovery
  cleanly with 0 lockdep warnings after; fatal AER recovery on e1000e
  (e1000_io_slot_reset() -> e1000e_disable_aspm()) recovers cleanly with
  0 lockdep or atomic-sleep warnings.
- Patches 2-4 (-ETIMEDOUT, aer_root_reset() distinction, failed-reset
  disconnect):
  - With PCI_DEV_FLAGS_NO_BUS_RESET on the Root Port,
    pci_bus_error_reset() returns -ENOTTY and aer_root_reset() now
    returns PCI_ERS_RESULT_NONE (was DISCONNECT), leaving devices
    unmarked.
  - On simulated post-SBR link failure, pci_bus_error_reset() returns
    -ETIMEDOUT (was -ENOTTY), aer_root_reset() returns
    PCI_ERS_RESULT_DISCONNECT, the PF and both virtual-bus VFs are marked
    disconnected and receive perm_failure callbacks and DISCONNECT
    uevents while the Root Port stays normal, and subsequent sysfs remove
    issues 0 config reads/writes (was 4 PF + 6 VF reads, 3 PF + 6 VF
    writes).
  - Successful fatal recovery, non-fatal NO_AER_DRIVER failure, and fatal
    NO_AER_DRIVER failure after a successful reset all leave live devices
    unmarked.

Priyank Rathod (4):
  PCI/ERR: Don't hold pci_bus_sem across recovery callbacks
  PCI: Return -ETIMEDOUT from pci_bus_error_reset() on failed reset
  PCI/AER: Tell unsupported from failed resets in aer_root_reset()
  PCI/ERR: Mark devices disconnected if reset fails

 drivers/net/ethernet/intel/e1000e/netdev.c |   40 +-
 drivers/net/ethernet/intel/igc/igc_main.c  |    2 +-
 drivers/pci/bus.c                          |   77 +-
 drivers/pci/pci.c                          |   31 +-
 drivers/pci/pci.h                          |    3 +
 drivers/pci/pcie/aer.c                     |   34 +-
 drivers/pci/pcie/aspm.c                    |   39 +-
 drivers/pci/pcie/err.c                     | 1006 ++++++++++++++++++--
 drivers/pci/probe.c                        |    2 +-
 drivers/pci/remove.c                       |    2 +-
 include/linux/pci.h                        |    3 -
 11 files changed, 1090 insertions(+), 149 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
prerequisite-patch-id: a38b0ec1ce413b00e14bb284fdda0c4a090d2d01
