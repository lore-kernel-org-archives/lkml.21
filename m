Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744740;
	b=EEPKc2C23LYjJJU6mXE5MalU+zz6HHiReLC0yXkJEkyuLUw/VrU2tjTDO99PXZGltZms
	 C4eSwRlSt0P3RRJohXZt2h7EuxWXW6KFQIeP/Bs738G+DCfGz+pUgKFHB/NJRewGN9wdu
	 pUjbFwPjrHw6hcPTh4nxQ8WtoDrC8RFsOj3wiIgg2BPdwTcRpFn3hIadspo/rbszV2c7a
	 8M0I1bfdKXyRLQkWnA4TV0K+3u9aHuIHTH1a0GBW9HLrwt0YtvfDkbu09pWM5kvSDggN1
	 h2BA2XkX0gIziu/ZDGYH/33xMPlUoqFWLS//PXVv0ySBhsevMZlXRfhp43YI/WRFD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
	b=zlbYp6CZzOG+FNwucG4NH78Mq2Ciw9rqGTF7cqKuA+EGLinJqXX+YhY2wtYAe4J6Mszh
	 03lTwYymrW2SscBLn9PfKqBd5kfjeVPl6MWfVfkKzSukxZbOJc2htCNVfUWA/Rm6LXk9M
	 gJbiyFFVZcY5h7KoCTfk7qilFWY9st2AsjQ8KU8I+PDyzyn8AqPRI+gYFy5nxqXgao32i
	 HlkXyKRCy558Xq07pWDiO57+dRo/gHTmJt5R4H1P2aWwhIpUaAszfUq+ZzHKgaHxPzl3i
	 fQOxgcFRmo32MTcausDx3hAY4ERVOZyHxvHM2MNIsZ4k10gyOYbqYnkRgtg1aqJZoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ccUs4xZn;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9BC606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ccUs4xZn
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso6546133b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798744740; x=1799349540; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
        b=ccUs4xZnsTi9MBB9JOMVzYMUsYXAOrQQwd4uzCKgjc9KCdKtJ/guJJmOiB4Mx1da+N
         Eyj2IlGQmaZMEggbXghrmJUiG0BGqrLT0gVzjTRT2nSoxBpLTNiFTcnf9btSZLmGmAFX
         EG2j3QI4XmBqjx6UcFaAP+dU4dDJAkN0jrB0W8+tsH3tFY14NxUB+ojYaR+0BIn+2lYN
         YD7Rq3SSZJr/AoTnftYgomzK6MDlTidcai7xPHNVNiHA4riTmGOvZ+kYfuxiFugKec3C
         vZStJqOTtj2mNAVHBQab66cUq8oJOyFJwHvGpFof4ZiknCDCdRaky0+NT1zIcRvpvTZE
         GKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798744740; x=1799349540;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gIt9Yo8n1hsWciAgAU8A450XKR4Pbe4ycCPbeXeh7uY=;
        b=LcFZLhu4yYNc2LFqdFlWyNKPlnDHVb4AZODOMcCRTeXFTIXbIAKLzgoAMJiv2s9E2z
         InFlq1prSqejLyuUQ56uUlpBIpeqKukbgX1a0wshZnegDklGML6vZsClnoLQ0SKU/4UA
         VH9Sdo5P2mqb3ao0d1Gzp/zvvOVgwaGTNCxvT9Fo8pyskOyKb5ApuUJAddRASsBMRXLy
         XvPHc+HUx9EG95DC9XVzE5gZKiH7ZWgaQya/EAVX8F57NX58+S2gtUZppRpdtFmhrfSL
         3TritUcmnCK7NIohDzDpd/RKy9+8cK8BbRNTmS/BWwDB2fjwQE7Ykb+3kBCHbfBcteZC
         LnKQ==
X-Forwarded-Encrypted: i=1; AL+hErFQBs+AnBAV+YbxD2x7ZwK9pl5guf5nycHnEkvggYtXlfsRFNWuudclHEUYdjfY1XcYbE1zF9fI2Ep2E2c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRfyaKM+aw4ca55AUkd8jIj4eanQxizTEe/KQNpI5XqimmBCLr
	CB5Ef5pucnHFUjBHaClUgT+qB3TL/pJU9iykzQGuBxs8zULXJc/lQKdgVFKtR6+vQnf3d4ghzn7
	nicidUXo4zn8Jpd6DX3qB+qpThPSlSf/7Vg==
X-Received: from pfbgq36.prod.google.com ([2002:a05:6a00:3be4:b0:8e0:e5d2:f72a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2e92:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f274c6544dmr24328865b3a.18.1798744739343;
 Thu, 31 Dec 2026 11:18:59 -0800 (PST)
Date: Thu, 31 Dec 2026 19:18:57 +0000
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
Message-ID: <20261231191856.396318-4-rathodpriyank@google.com>
Subject: [PATCH 0/2] PCI/AER: Serialize AER register updates with saved state
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, Dan Williams <djbw@kernel.org>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, Dave Jiang <dave.jiang@intel.com>, 
	Terry Bowman <terry.bowman@amd.com>, Robert Richter <rrichter@amd.com>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This 2-patch series fixes races and lost updates between runtime AER
register writes and the saved AER capability state restored after reset
or suspend/resume.

Summary:
1. Add aer_info->lock (spinlock) to serialize pci_save_aer_state(),
   pci_restore_aer_state(), pci_store_saved_state(), and
   pci_load_saved_state() against concurrent AER register updates
   (including softirq pci_restore_state()).
2. Cache the saved AER state pointer in aer_info and convert
   pci_aer_unmask_internal_errors() to hold pci_cfg_access_lock() and
   aer_info->lock, skip disconnected or D3cold devices, and mirror
   modified bits into the saved state so reset/resume does not re-mask
   internal errors.

Testing:
- Reproduced the before-patch failure in QEMU q35 (lockdep enabled) on
  pci/next (82b2a2eebcde): pci_aer_unmask_internal_errors() lost the
  unmask across pci_restore_state().
- Verified after applying this series in QEMU q35 with lockdep enabled:
  unmasking persists across pci_restore_state() while preserving
  unrelated mask bits, D3cold/disconnected guards hold, and standalone
  boot completes with zero dmesg or lockdep splats.
- Verified per-commit W=1 C=2 KCFLAGS="-Werror" bisectability,
  kernel-doc -Werror, checkpatch.pl --strict, and Kconfig matrix
  (CONFIG_PCIEAER=n with dead-code elimination check, CONFIG_PM=n,
  CONFIG_PCI_IOV=n, CONFIG_PCI=n).

Based on pci/next (82b2a2eebcde).

Priyank Rathod (2):
  PCI/AER: Serialize AER register updates with saved state
  PCI/AER: Update saved state when unmasking internal errors

 drivers/pci/pci.c      |  13 +++-
 drivers/pci/pci.h      |   6 ++
 drivers/pci/pcie/aer.c | 145 +++++++++++++++++++++++++++++++++++++----
 3 files changed, 150 insertions(+), 14 deletions(-)


base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
-- 
2.98.0.rc2.307.g244b56dba8-goog

