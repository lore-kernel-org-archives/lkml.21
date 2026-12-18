Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565952;
	b=HljTxnWFdLdbXTmDJqEHjETKjKo7GSs38r0S2GnPmZHBrOrNXr2Yo+F5k1iqnPO6ZeGE
	 zHMawsnSLTtleOscisVNpUxlzQSsemI/Cs5PhGjNvs1m9c9uIahv/nz8zmavd1R0ur7t5
	 V1xbRJXFwJv0eljWTPKYNKRws8Q8LpdALQj8LuJj4a1/dN37DZmpqtjsNsIjexbSmFVZr
	 iBW893Sd8tiNReKaDtGmgzECe54QNJgWV1c4+bjqhys0OxjVpHuajthWvgVKQrvevCxZa
	 HuaT8bHw+aa2BXe2OJAHtpx+mse+UyFDxGSMNYqFwectRJ0iPy0lg2M9dpEWUliIhlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
	b=akqmEtav9HYalDbtggxVXd+1E/juHqpLGIi+7YcTCIihZT1toWbAcvyG7dDG58ICMS51
	 anxcSkbt2dXazTjPVQS0sMkPCMBgnLeweKwfBqf4iBh2NUFb84866ubZHVCoue7Dtuylb
	 TxdeMGe9G92cgX/tf1d8fuOzJgtjbynKi5O8QYdbCvYsirv5gJQkJq51mZz+DVc2u0xqh
	 XhPqBsXeH7aeeQPk2fUfSBGw3v1oRtZwH29n8Q9OuhqtGFeCQWV8yrXVxsE1UC2KyhgXi
	 OHH1qiJKEuBn7tSoP4+6iBVhCECQkKQavJHnTs+fcFKGwA1rHUTr2inmU1KcBQMvTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lwHsoM/e";
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22666606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22666606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwHsoM/e
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so1864661a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797565951; x=1798170751; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
        b=lwHsoM/eHF3NLjQvjNofRNUkmGcNWIwD9rv743R/5aJ1VWUGO+vLuViKKmXkrHrO1y
         GZYtdjRphj9mVCV1ldWRen9CJnZfpfJoo5erMy2GX9JxbRYwxTyx58445N+AaJKA46UD
         Q7vOXMB+JPnEAJifhHPFAfb1xo3R9XhhaFzjv57bwGOBA/jQE7JIawL/nNYmdysCbREk
         Kcv5yIvtjbWKnDFQfVKagSjwChj4MuCo3IQqtYTnlNM9lnROVLmFKEcw5goXIBqGmu4T
         tGgVUEAIAN/hQ7goS3BdZkiHsmBe1WEFBdIbwxPtiUfXFaS6rKH7T2UcnVWaEBdTMUX6
         ZWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797565951; x=1798170751;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2EI0JwQEDRpGo5XyJ23pw1qESW6k94IXHE2k7Q2BLf8=;
        b=kPmm+uVx5QDVlPXPjwtxCVW0o4V4+n1Q1VOQZF+aybJb3ONEcWR/KXW9S4EYwUBUIc
         E1b6ttG/vORTpghUyeIDqaZ6ph+8/1d0hkPAHNwf894HXPNieoY9tXR+PyejmLhmEBf4
         Jys7lSSOfUJDk3bdCMrb/cwh+gqF6/axVYDKrhTVtnIWtN4B6YSB4Z/9LquSRo26oYDt
         d6EqGVr6beaFfy3oVbGiXc79i7LMdtbMuA+3CylZqDbX8//I1zSVmu4Xt6M5qEzV71CQ
         b3zU+B0Q03Ad9lg/KRoIHY485MsccGgCSjBJWGn1Z3iFbxmb+FdZzSO9Y2WcCzAMuZc+
         yXjg==
X-Forwarded-Encrypted: i=1; AL+hErEZjPAn010DrMZthaIv2AbZX262Qw01VEB4a2aCQjfauqRgu3UrID9EWyI8KWS8XaFMo0obvReC1obnJVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1fftFbSjwe4wTWzG/MjZcjvjtY18JcQPjJNmSFtX1QWZBruZQ
	fICL81Hziv+JgHoRyzkwUkboRVMCO+X9uXBqnBMlybIYGyDx3rr/8fXo5fc+HrZnP68FmeGqDGy
	afOSm/APbRMsCV+DocVC7K+vNc0g43Ydzpg==
X-Received: from pjpb10.prod.google.com ([2002:a17:90a:990a:b0:3b9:6a55:1b1b])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1b05:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3b98f673658mr767615a91.17.1797565951261;
 Thu, 17 Dec 2026 19:52:31 -0800 (PST)
Date: Fri, 18 Dec 2026 03:52:28 +0000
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
Message-ID: <20261218035230.3496134-1-rathodpriyank@google.com>
Subject: [PATCH 0/2] PCI/AER: Expose AER configuration registers through sysfs
 and add KUnit tests
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Expose per-device PCIe AER configuration registers under
/sys/bus/pci/devices/<dev>/aer/ (uncorrectable_mask,
uncorrectable_severity, correctable_mask, ecrc_gen_enable,
ecrc_check_enable, and root_error_command) along with a KUnit suite.

Modifying AER masks, severity, ECRC enables, or Root Error Command
directly from userspace via setpci races with aer_irq(),
pci_restore_aer_state(), and quirks such as pci_aer_mask_cor_error(),
loses settings across FLR or link resets because saved AER state is not
updated, bypasses kernel lockdown and RsvdP validation, and cannot safely
handle stale Root Error Status latches when enabling Root Error Command
classes.

- Patch 1 adds the CAP_SYS_ADMIN sysfs interface (0600 when native AER is
  active, 0400 read-only on VFs, pci=noaer, or non-native hosts) with
  Documentation/ABI/testing/sysfs-bus-pci-devices-aer, RsvdP and Table
  7-149 bit 0 enforcement, lockdown checks, PM-runtime safe reads/writes,
  saved-state persistence across resets, and class-filtered aer_irq() /
  Root Error Status handling.
- Patch 2 adds the pci_aer_sysfs KUnit suite covering visibility, masks,
  severity, ECRC, root_error_command lifecycle, aer_irq() filtering,
  negative paths, and PM-runtime enforcement.

Testing:
- KUnit (pci_aer_sysfs, x86_64, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y): 5/5 passed, 0 failed, 0 skipped, 0
  lockdep/WARN splats.
- Live QEMU q35 (x86_64, CONFIG_PCIEAER=y, CONFIG_PCIEAER_INJECT=y,
  CONFIG_HOTPLUG_PCI_PCIE=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_PROVE_RAW_LOCK_NESTING=y) with four AER/ECRC-capable
  pcie-root-ports, igb (PF + SR-IOV VF), e1000e, and non-AER devices:
  verified 615/615 checks across native AER, pci=noaer, and
  pcie_ports=compat boots (attribute visibility/modes, read/write/restore
  parity against raw config space and setpci, saved-state persistence
  across igb FLR reset, RsvdP/malformed/overflow rejection, CAP_SYS_ADMIN
  and DAC enforcement, and e1000e hot-remove with held fds returning
  -ENODEV + rescan) with 0 WARN/BUG/lockdep splats.

Priyank Rathod (2):
  PCI/AER: Expose AER configuration registers through sysfs
  PCI/AER: Add KUnit tests for AER configuration sysfs

 .../ABI/testing/sysfs-bus-pci-devices-aer     |   95 +
 drivers/pci/pci.c                             |   12 +-
 drivers/pci/pci.h                             |   33 +-
 drivers/pci/pcie/Kconfig                      |   12 +
 drivers/pci/pcie/Makefile                     |    1 +
 drivers/pci/pcie/aer.c                        | 1652 ++++++++++++++-
 drivers/pci/pcie/aer_sysfs_test.c             | 1841 +++++++++++++++++
 drivers/pci/pcie/err.c                        |   67 +-
 drivers/pci/pcie/portdrv.h                    |   18 +
 drivers/pci/quirks.c                          |    5 +-
 10 files changed, 3626 insertions(+), 110 deletions(-)
 create mode 100644 drivers/pci/pcie/aer_sysfs_test.c


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
