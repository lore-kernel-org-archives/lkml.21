Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508977;
	b=nAS013S8o3E6T0CPuxvqcs3CFKUwOUALa9mhkfkN/vpOo8XinOuALCVWIx6VF1Alp9ua
	 AmPpqpPPKKgKF+9se6KSTz7VhdSBS2hK7bCgD7GELOfpHKGnL/OAHyVP//hXcAd8WnZ5k
	 H6zUxPkWx7kpVlaDfEcAvp7ZSf04Ep6OD0rbXB6sxherpxncTs8lv4eSpDP8pqMTboRUw
	 ZuZMSyROvILI8oilQpGJqUugw8SVJ/wJvtgj/cb0QXsfcUw7EzujfUzhMQmmeqrNaFxVf
	 0SGlQaGRcW54u17l4wy3XKWSgjIZx1Py7XwPL+xw8D6/cI0+NJ6oeHf4VZsO6jAqXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gj7BW/kCBn5BAcxV6dFBW3UG0z/M9sXXzDl2cK+pozs=;
	b=K184bmDt0O6mql5A4cIXByqFOgNpcFGEpAp4FHfIbVCEDQLgNatOKsXNHN+vLBM4ta9l
	 vsz6cH+YWbaMyIK/6TvfPG3ZfKmEeCImUjwpKiRsHxX5jbcRRxxc05Y/Z55+2ZHBBCYf2
	 /gfLbCyPj2L5LoZfQYQCjRzQp6+97H/lTohA3OXdkPjrSGc40LoB6Xwgty0mVx2lvEfun
	 YsIw5rKu5ziwRpDZk2w1Ej9h1QxNQIdIxHlJt8ppAjgD1/mQb6nJVSeYA1hdGTiW9pkOr
	 MpABpQtpJMmIhYjgsGKP0EWzpAkRWzI8UapLWADcLld/HQTKSFEzhrxnB1EOJlwLHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="MOE2+w/K";
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7908606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7908606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOE2+w/K
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71fe5dfaaso81497985ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508976; x=1799113776; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gj7BW/kCBn5BAcxV6dFBW3UG0z/M9sXXzDl2cK+pozs=;
        b=MOE2+w/Ky34fWmDLLUo9x9Yiyz0NAzb9Vvq84uB1veN/0Pcx/PB9s0W037nxoRIu7U
         /8Z4sQn0juHEAfnu+tgnuHZui3iGShKi54yS0QT/9To12971HNoWp4jabb8gRY1dffUh
         /AyVNPFpj8Rrl2nm6kXXyinR9xl3AFM9WMDiG6X//ftef0N5rVBjyJN40g0O6vvza7ut
         Is2yRuNsy2G7INJ5Xbe0EidHvQ9HgXphvXtZf+PZU4yG6Rq+S1zoOJp7YmfQDxCZngJe
         jFMFqT6Oouy84DnE+P6HQlGgeUKAN9O9zcourJMpJ8YwysawKcRAh9jdadwcvOHCmDoX
         MDlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508976; x=1799113776;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gj7BW/kCBn5BAcxV6dFBW3UG0z/M9sXXzDl2cK+pozs=;
        b=hy8knglgBokckAFApo9d6s48oafeg7i59+cCqN7zXAPMK4qXpUGBo2joDIOX8FDhJe
         a4qwle99rhF3IwkQZIhWPjZZk1j2MdygQplwd3RRdS3tjGCC3ymZspnsgpFGJwk4lbq9
         e1M6/No/kiB1xJONTBWQyVXN13Yr/3AbeBGZkz8u47AaXmDbHNPkkIUAYVwiuTFYSSeq
         fxPqLCLcbeDmE4LK5rnA0wwhkkKMGRZoRccIsEvvjyLK+rvMuMR0xhcb6oG41VECZQ5G
         80HNfFDHkmwTqtEZ29RAaGWiwpe32f6qf4Yka3Gi+c45CmSx0lq1Ri4My2o0wBnjvqRH
         y5+g==
X-Forwarded-Encrypted: i=1; AL+hErGVhX4oZNe5kLf0pWCFoJW578yOUCXdPJv0MbFcu8SQHGHMKaKoF9iA9sVZFOFxrOgTX5mlftweNlqAhoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4fyfIZ/mC0ZKJezmDi8O3Crxk2Dul+e2GpOQgLo7eqwUGeu3A
	/W837EP+ermYX/NkjB/dY85L5MDjJ1dOZhT9xZgjeLNTk8y62pgls400I3Ooo7nPWeTO3ffb3Pp
	mFxcIFoo8xEs1uagAnY3+nbfZoyInjCu7Cg==
X-Received: from pfoi22.prod.google.com ([2002:aa7:87d6:0:b0:8b5:fe4e:af1c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:da8b:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f77236041dmr177199815ad.43.1798508975776;
 Mon, 28 Dec 2026 17:49:35 -0800 (PST)
Date: Tue, 29 Dec 2026 01:49:33 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229014932.353734-5-rathodpriyank@google.com>
Subject: [PATCH 0/3] PCI: Fix host bridge registration error paths and ACPI ordering
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Len Brown <lenb@kernel.org>, linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Patch 1 fixes a double put of the host bridge in pci_register_host_bridge()
when device_register() of the root bus fails.  release_pcibus_dev() already
drops the bus->bridge reference, so the explicit put at the "unregister"
label frees the host bridge before the caller drops its own reference.
This has been the case since commit 804443c1f278 ("PCI: Fix reference
leak in pci_register_host_bridge()"), which was tagged for stable.

Patch 2 updates acpi_pci_root_add() and acpi_pci_root_create() so that
host_bridge->native_* flags are configured from _OSC before
pci_register_host_bridge() makes the host bridge and root bus visible,
while holding pci_lock_rescan_remove() across pci_acpi_scan_root() through
pci_bus_add_devices() (matching acpi_pci_root_remove()).  It exposes
pci_register_host_bridge() to built-in callers without exporting it to
modules, and on registration failure splices host_bridge->windows back to
info->resources so __acpi_pci_root_release_info() unmaps I/O space and
releases windows synchronously (avoiding /proc/iomem use-after-free, even
if a transient reference delays host bridge release).

Patch 3 fixes two remaining cleanup gaps in pci_register_host_bridge()'s
error path: splicing the stack-local window list back to bridge->windows
when device_add() or device_register() fails (avoiding leaking every
resource_entry and allowing callers such as ACPI to release or unmap their
windows), and clearing bridge->bus before freeing struct pci_bus.  Ordering
patch 2 ahead of patch 3 avoids exposing an intermediate bisect window
where pci_create_root_bus() would free ACPI windows still linked in
iomem_resource / ioport_resource.

Testing (QEMU q35, TCG, KASAN + PROVE_LOCKING + LOCKDEP, with a pxb-pcie
host bridge at bus 0x40, PCIe Root Port, and endpoint providing MMIO/IO
_CRS windows):

- Patch 1: Injected -ENOMEM into root-bus device_add() during
  pci_create_root_bus() while holding two extra references on the host
  bridge.  Before the patch, one reference too many was dropped (refcount
  1 instead of 2 across all 8 boot configs); with the patch, refcount is
  balanced (2) and released once when the test references are dropped.

- Patch 2:
  * Traced native_* flags at pcibios_root_bridge_prepare(), device_add(),
    and KOBJ_ADD of the host bridge and root bus during ACPI trim/rescan
    under concurrent /sys/bus/pci/rescan stress across 8 combinations of
    pcie_ports=, pci=noaer, and acpi=noirq.  Without the patch, the flags
    at registration were the defaults from pci_init_host_bridge() and
    changed afterwards; with the patch, every registration point matched
    the final flags, with 0 lockdep/KASAN splats.

- Patch 3 (and 2+3 combined):
  * Inspected bridge->bus and bridge->windows on return from the failed
    pci_register_host_bridge() call.  Before the patch, bridge->bus
    remained non-NULL (dangling) and bridge->windows was empty (leaked);
    with the patch, bridge->bus is NULL and bridge->windows is restored.
  * Injected -ENOMEM on ACPI host bridge 0000:40 at
    pcibios_root_bridge_prepare(), host-bridge device_add(), root-bus
    device_add(), and root-bus device_add() with a transient get_device()
    held across acpi_pci_root_add()'s kfree(root).  Before the series,
    reading /proc/iomem hit KASAN slab-use-after-free in r_show() /
    string() with 6 MMIO and 2 IO entries left dangling; with the series,
    all 4 failure modes left 0 stuck entries, 0 KASAN/lockdep splats, and
    cleanly re-enumerated 0000:40 with 0 resource conflicts.

Build checks: per-commit W=1 C=2 KCFLAGS="-Werror" clean across
ACPI=y VMD=m, ACPI=y VMD=y, and ACPI=n; 0 new exported symbols in
Module.symvers; kernel-doc clean.

Priyank Rathod (3):
  PCI: Fix host bridge double put when bus registration fails
  PCI/ACPI: Set host bridge native flags before registration
  PCI: Restore bridge windows and clear bus on registration failure

 drivers/acpi/pci_root.c | 23 ++++++++++++++++++-----
 drivers/pci/probe.c     | 30 ++++++++++++++++++++++++++++--
 include/linux/pci.h     |  1 +
 3 files changed, 47 insertions(+), 7 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
-- 
2.98.0.rc2.307.g244b56dba8-goog

