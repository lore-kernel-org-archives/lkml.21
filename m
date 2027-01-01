Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798834790;
	b=VISjsQYzdPcuovV9JKUC/q0kJ6+Q+ndYRSntb5fsXdfv61F4SJPJVwQFEtVx3lJYYsV6
	 AJMOBQCf8oi15D4//ul46Yevj1H4IWgVubUWJyOQP4i72z+agc37nLhtT4e+qpF5zzGqJ
	 QrchC2bJicXx7MM9ee4xVgtClJkMaGT8PGNmavlGQhb37B7lN42WySHW1C5n5zH+oZu/v
	 4K4TFkj+cHrJP/DlyUj4tcDSebJyVg0R9ekbidUBLiWXiRfv3l700oM/f+dax3H+SoSlC
	 h1S3R1/SIoqiBgkW0uMuixI8wW9u/LIy9AWZ5exj8/B+W5ym8ui2d4nji350SHbo22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798834790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kA5wLx+RH+G/lpjZ2S8OljeN2fV9Gf+CZNYkl95nVTg=;
	b=kS9/WVhiC45QHnubB6W/+D2fX3ad2sLxseYmuC13AVyXrJ7gAZSuTrnIzsPkeScxJDXM
	 fkbDUS7gZEo73R9bUM09xe2BzjFHD00WmDdRzFx1kggbhQPJGjdXF/lUL9vKD7PNixwyV
	 kKic0LMt1tcgf7d9tet1cBDzSgx4Gkpxcwp6xAOzc7nX4TL2qcPrYfNrwrGe7kCUQq495
	 LsWQYFlAPhQppEftt4LgardyibxK2UvPVVBzxLoV0n0mgytNZts/devAKi5cY14Ok0kHD
	 yUHYcHLbwXHrGAoOLIbYnycOJZOJkWDKGpDx1lQf4SX3x1ZP38qe/s+0jE1EfsbLF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CRza5YY+;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7FE606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7FE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CRza5YY+
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so9944372a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798834789; x=1799439589; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA5wLx+RH+G/lpjZ2S8OljeN2fV9Gf+CZNYkl95nVTg=;
        b=CRza5YY+jFRF4ZEznyf4OAvQJJlzew7pkS2fnCf7+thgI2l9vCsT72xMoZiWTVb1sS
         nTyWTxm8QGcfoGMimMB/eWIhEbr4vexe86IyW6yFERSm89zqLZpZE9x9fBSkkVJwQTVb
         jcSjabjQFb11FogERI9KQDhEBuaIfdGjLTOf2dvuMSnwwNKNB8vXcLTZuaog5zp5pYY7
         /Qepohnpq7vKInf9GeSLCkRPVmsAq7NgvOWb0DFoqZnh5zA6Sj3h9Z8F9LIxuF0pcVRo
         eAPR3dw29p5QJKN2lcjq97bm56D41FU6QYh+4k1MftCIDgc5Fd1MYg6jWlbugZNqeAcy
         wV2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798834789; x=1799439589;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kA5wLx+RH+G/lpjZ2S8OljeN2fV9Gf+CZNYkl95nVTg=;
        b=NaLZVd2fBGxJlFFnFfT8X4oUN4BJ2yhGKfav55P9UXDkJxY2IQ7uFHeAFisJ9q7Sxw
         eKLLdnCT3hGWa/0VqbMvHJwHqIgjK+xofPLes2tqXpYBTaHbI61DSFwWpEd1SEWEuZla
         Oa65QHLabl+kkWhnZEfeVNsCrXB37Ky/AI5VDJnFiBfbdjNlsqZFXS8M8Zl25dDWl7cY
         hly1xmnkxMG3pNDw/iu0taT9am9zY9viBwAFHFAl+wjmYaFraUV9H8vYHkU+8rKPhXip
         e7b8Sq6lGLVQdkmB44WlCPV7gzduDuy0xRVsZJ41dtnnc6bJBMk0ESL1BXnN9Jok5zhz
         lcDA==
X-Forwarded-Encrypted: i=1; AL+hErGmrJ7MXBhlMbxeJ8uDL3RT1mELJZy6KvINs96eBxbJocJPQmhOdl65Zibu+9sEiAH0McJZJyqR8LMWSXo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAR5XoYTe4NU6LRpPHcMdkR8teZzwdFsg0qzO9JV7/lBki51/y
	EcqcawqbIHGba3laYXXV6LmjCxwq6b5+jz7YXJh1cUhBXayEbT7UBmLu5zuYUyCODhj75NcbOoz
	iSWqCQNVRFMbj78lnR3HT4KrejCbE83hMYQ==
X-Received: from pgca2-n1.prod.google.com ([2002:a05:6a02:6382:10b0:ce1:68cc:1a06])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:820b:b0:424:8d3c:a246 with SMTP id adf61e73a8af0-430e05cfea2mr31746543637.62.1798834789031;
 Fri, 01 Jan 2027 12:19:49 -0800 (PST)
Date: Fri,  1 Jan 2027 20:19:48 +0000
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
Message-ID: <20270101201947.1947598-2-rathodpriyank@google.com>
Subject: [PATCH] PCI: Make block_cfg_access a standalone bool in struct pci_dev
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, "Michael S . Tsirkin" <mst@redhat.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In struct pci_dev, block_cfg_access is a 1-bit bitfield sharing a 32-bit
word with is_busmaster, broken_parity_status, msi_enabled, msix_enabled,
and state_saved.  pci_cfg_access_lock(), pci_cfg_access_trylock(), and
pci_cfg_access_unlock() only hold pci_lock when updating
block_cfg_access, whereas those sibling bitfields are updated without
pci_lock.

A concurrent read-modify-write of a sibling bitfield can race with
pci_cfg_access_unlock() clearing block_cfg_access and write back the stale
value, leaving block_cfg_access permanently stuck at 1 and deadlocking
subsequent pci_cfg_access_lock() or userspace config accesses in
pci_wait_cfg().  Conversely, racing with pci_cfg_access_lock() or
pci_cfg_access_trylock() can clear block_cfg_access prematurely and
trigger WARN_ON(!dev->block_cfg_access) on unlock.

Move block_cfg_access out of the shared bitfield into a standalone bool in
the existing padding hole after supported_speeds (no change to
sizeof(struct pci_dev)), and pair WRITE_ONCE() on updates with READ_ONCE()
on lockless readers in pci_wait_cfg() and
pci_bridge_secondary_bus_reset().

Fixes: e04b0ea2e0f9 ("[PATCH] PCI: Block config access during BIST")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
Testing:
  - Reproduced before this patch in QEMU q35 (-smp 2, lockdep enabled) on
    pci/next (82b2a2eebcde): concurrently calling pci_cfg_access_trylock()/
    pci_cfg_access_unlock() on CPU 0 while toggling sibling bitfield
    msi_enabled on CPU 1 failed on iteration 0/1,000,000 with
    cleared_while_held=1 and WARN_ON(!dev->block_cfg_access) in
    pci_cfg_access_unlock().
  - Verified after this patch with the same reproducer: 1,000,000/1,000,000
    concurrent iterations passed with 0 lock corruptions, 0 sibling
    corruptions, and 0 dmesg/lockdep splats.
  - Verified via pahole that sizeof(struct pci_dev) is unchanged (3128
    bytes; block_cfg_access fills an existing padding byte after
    supported_speeds), plus W=1 C=2 KCFLAGS="-Werror", checkpatch --strict,
    and 6 Kconfigs (CONFIG_PCIEAER=n, CONFIG_PM=n, CONFIG_PCI_IOV=n,
    CONFIG_PCI=n).
 drivers/pci/access.c | 10 +++++-----
 drivers/pci/pci.c    |  2 +-
 include/linux/pci.h  |  3 ++-
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/access.c b/drivers/pci/access.c
index ff5a16236758..0a71e4b167b2 100644
--- a/drivers/pci/access.c
+++ b/drivers/pci/access.c
@@ -208,7 +208,7 @@ EXPORT_SYMBOL(pci_bus_set_ops);
  * space when it's unsafe to do so.  Some devices require this during BIST and
  * we're required to prevent it during D-state transitions.
  *
- * We have a bit per device to indicate it's blocked and a global wait queue
+ * We have a flag per device to indicate it's blocked and a global wait queue
  * for callers to sleep on until devices are unblocked.
  */
 static DECLARE_WAIT_QUEUE_HEAD(pci_cfg_wait);
@@ -218,7 +218,7 @@ static noinline void pci_wait_cfg(struct pci_dev *dev)
 {
 	do {
 		raw_spin_unlock_irq(&pci_lock);
-		wait_event(pci_cfg_wait, !dev->block_cfg_access);
+		wait_event(pci_cfg_wait, !READ_ONCE(dev->block_cfg_access));
 		raw_spin_lock_irq(&pci_lock);
 	} while (dev->block_cfg_access);
 }
@@ -295,7 +295,7 @@ void pci_cfg_access_lock(struct pci_dev *dev)
 	raw_spin_lock_irq(&pci_lock);
 	if (dev->block_cfg_access)
 		pci_wait_cfg(dev);
-	dev->block_cfg_access = 1;
+	WRITE_ONCE(dev->block_cfg_access, true);
 	raw_spin_unlock_irq(&pci_lock);
 }
 EXPORT_SYMBOL_GPL(pci_cfg_access_lock);
@@ -317,7 +317,7 @@ bool pci_cfg_access_trylock(struct pci_dev *dev)
 	if (dev->block_cfg_access)
 		locked = false;
 	else
-		dev->block_cfg_access = 1;
+		WRITE_ONCE(dev->block_cfg_access, true);
 	raw_spin_unlock_irqrestore(&pci_lock, flags);
 
 	return locked;
@@ -342,7 +342,7 @@ void pci_cfg_access_unlock(struct pci_dev *dev)
 	 */
 	WARN_ON(!dev->block_cfg_access);
 
-	dev->block_cfg_access = 0;
+	WRITE_ONCE(dev->block_cfg_access, false);
 	raw_spin_unlock_irqrestore(&pci_lock, flags);
 
 	wake_up_all(&pci_cfg_wait);
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ab4d40500bf9..1c2fcfa456ec 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5102,7 +5102,7 @@ void __weak pcibios_reset_secondary_bus(struct pci_dev *dev)
  */
 int pci_bridge_secondary_bus_reset(struct pci_dev *dev)
 {
-	if (!dev->block_cfg_access)
+	if (!READ_ONCE(dev->block_cfg_access))
 		pci_warn_once(dev, "unlocked secondary bus reset via: %pS\n",
 			      __builtin_return_address(0));
 	pcibios_reset_secondary_bus(dev);
diff --git a/include/linux/pci.h b/include/linux/pci.h
index ce86b6254691..f2482b7703d9 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -474,7 +474,6 @@ struct pci_dev {
 	unsigned int	is_busmaster:1;		/* Is busmaster */
 	unsigned int	no_msi:1;		/* May not use MSI */
 	unsigned int	no_aer_anfe:1;		/* Do not unmask ANFE */
-	unsigned int	block_cfg_access:1;	/* Config space access blocked */
 	unsigned int	broken_parity_status:1;	/* Generates false positive parity */
 	unsigned int	irq_reroute_variant:2;	/* Needs IRQ rerouting variant */
 	unsigned int	msi_enabled:1;
@@ -598,6 +597,8 @@ struct pci_dev {
 	u16		acs_cap;	/* ACS Capability offset */
 	u16		acs_capabilities; /* ACS Capabilities */
 	u8		supported_speeds; /* Supported Link Speeds Vector */
+	/* Protected by pci_lock; keep separate from unlocked bitfields */
+	bool		block_cfg_access; /* Config space access blocked */
 	phys_addr_t	rom;		/* Physical address if not from BAR */
 	size_t		romlen;		/* Length if not from BAR */
 	unsigned long	priv_flags;	/* Private flags for the PCI driver */

base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog

