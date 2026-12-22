Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914746;
	b=4nL87hHljpit/9P3RYK0Q/FEsV8hI0WbTZJqTlVa/FXzPQsFa6Zo+A8b1//G6Nkp1xgm
	 9wU4Pdf/+Y2a2tOCkN+Og6qMQeFuu9NNnFu1d0BUNiL6zSNsdnbWAoeH5bcvSkLjulH4W
	 TZ/3rR8rlik8Ed05jS+oxxxAP+QtyiangZaU58Ptdp2TQFYfPPLZJMp4LAicpqAImQXnf
	 HgkP6azvqq9kbc7t7d7E0Lprdz5lqLEsSa09wlubpZSBxedNs9r4hMxbaNTaGUUc+jSN3
	 agUbkzinw45M6arU82h0Twq2oFFuYOLtP7W1czpnqin94ki2JP8sEOCHItADpxBxrHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=IdpZBhfbzZhfHzMrVrqL9KJasQWxb6iC/nOZeSKkY2g=;
	b=0qbhTKCXH4doMRbRpPdXdLBJWJT+PiHeFvckgAi0GtUmQm/2VZiq7Fc/OxjiCqJwqOFi
	 vv2oiD/ap5xhbaLJUDbVr6UUIhchTWW+ERpxRt1NP7YtS+ahx7YGucARzZow15vZdvdQS
	 cgK5LQQe3RQuA0XtZ2Fv5U/w49cAQboGOGomXxXafsGwvu+OMk+KeRFUxUfiwRZlQt7BQ
	 COlHw9GmtT9c2m2FEF44JdCMUMdp6+nM6eFBdLZ0AlmHA3L7I5voowPI+M5VAgBD/mDte
	 dw2tStutLXjDf0treauKFpPeqAfUFv4FRkzghBcgh+1ObD1ez0k30dODbWYjhY3xBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LJwmpQX9;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E26D606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E26D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LJwmpQX9
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd97f89731so220602a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797914745; x=1798519545; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdpZBhfbzZhfHzMrVrqL9KJasQWxb6iC/nOZeSKkY2g=;
        b=LJwmpQX9q+viHYcwybDjjFhMWJ9R15hrsBfvz8I9ZO3aRkSEwHr9uLhnXHWA4Tc4lC
         lbkjLZMCDbpJnXgWJZKM74wEyxD6dYOP9v+mcrMqAUw6lCs+9BfoqnHAeGmCE1xxXx+s
         bXyO5KP6fUP+JB4FggDfE52gHiCRz1gqQ/1CEKAOqF1oGq+K3h9pM+u0YWlhsBreT2Zm
         IqvRHzYELjJ6ux00GysG3ztj/l2Q84+ZAmKiibhwxejMTaHr0vp6tOog2zcjlJUss8cD
         NPPa153HRddRqOtdrB0tILelztrypWcBTFC9GmJ2dr9qCLOQDwMZQpMmcnSpQJ96g5SE
         VBmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914745; x=1798519545;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdpZBhfbzZhfHzMrVrqL9KJasQWxb6iC/nOZeSKkY2g=;
        b=GbUcT2IXkaRMc2ahHH9ImhO8Ho5WDhxYNHhND04n112I/ncfMCv0arPmdXNNWaQetk
         PbR0PiI3fYX8QwEIfZsk4Whh8FUwBLqp3e+0voE+lrT6iffgNK52HNRP0zbeEYdC3kNt
         AK7W6goXGB96qWXSS+0jFLLyFu1CT8XtK0YHHXdzNKGgzmkRl/5EAXx8p0rkepBtgHFg
         uDWMX0uf+7gF9UEY4v1Q+S++oGv+c5VB17ohX/2oM+acwF5APHlP1YZo49N0znXR1PXy
         QtrinOp3KoEULgUEKMa/rWK6v88GYXBBmgZjZum5ToYjfnZthbiksw0uO+aY1bHbdolI
         3RmQ==
X-Forwarded-Encrypted: i=1; AL+hErGLD/s0WFHT3M0lnGLmOsd2RSGkfB9jlkftHUOpX1YwhJGKGU8zVr3Y7Fd4yhj2wwMQg6/iTwQ8zPwFO50=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfhPVdmoOKSy02nlIClj0TOh60M9Skggkl+n2kFfuc3hapJ+8
	Bkkz/Rs6MqgOLNtscRRnI9l6+gmxXcTREUOG3ajjMWzVUEI46z7Hy5dJeXvY5u+xtcFttX50soS
	AWRvfGhQegCO08S4d4EVbxngpMpaf2YGbRw==
X-Received: from pfbkr12.prod.google.com ([2002:a05:6a00:4b4c:b0:8e0:aa8c:9a06])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3b52:b0:3b9:6f50:ab4b with SMTP id 98e67ed59e1d1-3bbad9d3004mr1383190a91.8.1797914745172;
 Mon, 21 Dec 2026 20:45:45 -0800 (PST)
Date: Tue, 22 Dec 2026 04:45:41 +0000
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
Message-ID: <cover.1797914708.git.rathodpriyank@google.com>
Subject: [PATCH 0/6] PCI: Avoid accessing unresponsive devices during
 capability search and resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe device becomes unresponsive (surprise removal, dead link,
CRS wedge, or stuck in D3hot), config reads stall until Completion
Timeout or return 0xffffffff. Today, capability searches and PM resume
paths keep issuing config reads to these devices, which can cascade
into soft lockups and RCU stalls.

This series fixes six gaps:

- Stop PCI_FIND_NEXT_EXT_CAP() on 0xffffffff instead of re-reading
  0xffc 480 times (patch 1).
- Skip LTR and VC extended capability walks when no saved state exists
  (patches 2-3).
- Check pci_dev_is_disconnected() before platform power-up in
  pci_power_up() (patch 4).
- Skip pci_restore_state() when power-up fails in resume_early and
  thaw_noirq (patch 5).
- Bail out of pci_restore_state() for disconnected devices (patch 6).

Tested on QEMU q35 with e1000e endpoints behind PCIe Root Ports using
a pci_bus_set_ops() test module to inject 0xffffffff / PMCSR 0xffff
responses and disconnected states, verifying that the unnecessary
config accesses are avoided and normal e1000e resume still works.

Priyank Rathod (6):
  PCI: Stop extended capability scan on error response
  PCI/ASPM: Check for saved LTR state before searching capability
  PCI/VC: Check for saved VC state before searching capability
  PCI/PM: Check for disconnect before platform power-up
  PCI/PM: Skip restoring config state after failed power-up
  PCI: Skip restoring saved state of disconnected devices

 drivers/pci/pci-driver.c | 12 +++++++++---
 drivers/pci/pci.c        | 28 +++++++++++++++++++++-------
 drivers/pci/pci.h        |  4 ++--
 drivers/pci/pcie/aspm.c  |  5 ++++-
 drivers/pci/vc.c         |  7 +++++--
 5 files changed, 41 insertions(+), 15 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
-- 
2.98.0.rc2.307.g244b56dba8-goog

