Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003594;
	b=5EP7Y0UyqKfyd5cMgtw2cz3AADLFfJaH90rk9cOLuEwJwX51F1HHgozQuZtN6w2lQ2rr
	 IkOzMNPBOvhFNao662YC7p9Y6Bc53kSlO7is5vet3WlNxHLyQ5f1PQ4rCE9Am08IHyt3L
	 +rbEZ5EZhzc8ek+3NMzh51O0tHoagOJfbyeV1qSjgSK7Oqe4p4obsrXODw0hcqlXQ/MaQ
	 sglyTnri6q+PJSPgMOEBJTMOqPJ1P2PpwdAFipa+PPn/QUbINOsBzND6yqI6HvXB/glL/
	 BYr6JaqP2A2vnJrflaphXWXpVSpUoiltzMASWaIKRikc2rmeB9cglnqXAFAE5GQfBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=1AKtPihnCMHGpr6FNx3jrAxC88GxlJdZpeT7WycF9RE=;
	b=gk719QI01aYJHfSwyvI+zqeG13EMt9EQqQ2SWeFmf/cNfyJiXo8MwitmN362doNSVRSa
	 GdWITMt0ur/E1dfjcXLgzh0umcQh5RFRYfLgpQZenCnKJ/xlO5+Mfa7Kdik1ldpuB1HDg
	 okxOAwC/ZpzXlro1mlxJYHtiodDK9MJIAQymusa4/+xT/Mii1DnMqiHcjiDzHjWGasFwH
	 MZQDTh+0Xx+8k9IkR39EsOB4iusx3dEkom3Av3dQsjZdDju6b03/FAN9JwY0/lpHTgiqA
	 F8NWmTj/z/wguKYPkOrsNu/lh/NhtKXTviJHKzuwAf5crOCmCQTSOU1uxfjqpCh1KYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T5hVGWK5;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A232606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A232606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T5hVGWK5
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so1016501a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003593; x=1798608393; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1AKtPihnCMHGpr6FNx3jrAxC88GxlJdZpeT7WycF9RE=;
        b=T5hVGWK59WmgfZuqPy7u+Tgv8PlGBNCsDxXyLPei6wfDi5eUC1kXhGIQeaUiVspnKm
         4FLMwl6aM3YZEYv9tGcB03+o4eWS0q+pshSUY597TCtbZ/SPNfdy8zFlkgrYPgzfvs9z
         C/rpIbFb5TSYsaVPyQbb8a26Lc+MhmO8O/7o55KesO5JqHUbwArYXiuxRhARGGMY2eNe
         LbvnLWNzPrn8mNSI7MTNm9Nu9/aUl6eNjPJjWkCQYnmmkE//2JjrYCIGzjRmYCvzvA08
         Z44wdRRAB0DrnLTbG1bKe+K9VDg3ZIWovFFIXeJu7/ynP+rK+zreJEjO/ejrLyHRBqxx
         lRug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003593; x=1798608393;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AKtPihnCMHGpr6FNx3jrAxC88GxlJdZpeT7WycF9RE=;
        b=onX/oqGK47zE7pIbvYwv1LNL1FV86eTaDzWqUA62XAmzc1GV0ziEtf+YgAMLAdb+Zv
         ndbg9nlZp0B6Uv/2h78kkkRy58uUUh1cDtFK8Yg8wjtfQuwiV6c7yGJtxBB4voZPRt3Z
         g/2OyWzgITGCWC1VI2BQQ1L8xyjiYpKYNPZJ1x47n8seSuTKaTpUJ5QNZLaQZSGslvrG
         54l8VV45u7YmTBDwUmaLgDDZZ+2yQCQMt0mTFq95Vkqtm/Jv4EWmRbdre8JTpKohUNej
         ldX76WU3jdgPcNks8tGfhqLw161YL/lyrPCWF+cMMH8vbkoBTwWg0wsxD5TvwYGbbEAO
         9Gnw==
X-Forwarded-Encrypted: i=1; AL+hErGwZRB4IKdBFP2Ebfn43kMpJ8mRF+tq3XsHwjvE2qhEr5o9+Y4qlGaAQkRL8XWkgT98vJeNNHSUyVwtXv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAt6LEKGpc61vTou82134ArmnnAx1rcno+9MGwqw/253tppdWr
	Qe19sTxiJlSeDDJOz/ZRz6GP1uyAKAlMtwxdA2naFf1+e/nUB3ZE0yUGCmwZubAZ3EOV+KQ5GU0
	zrguVOpouZuUScmPWgunuarp4Q7bXlBo5pg==
X-Received: from pgbfq27.prod.google.com ([2002:a05:6a02:299b:b0:cda:d173:c131])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:4eb2:b0:414:1abc:6eb8 with SMTP id adf61e73a8af0-430de00290bmr4196059637.53.1798003592510;
 Tue, 22 Dec 2026 21:26:32 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:28 +0000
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
Message-ID: <cover.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 0/7] PCI: Avoid accessing unresponsive devices during
 capability search and resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a PCIe device becomes unresponsive (surprise removal, dead link,
CRS wedge, or stuck in D3hot), config reads stall until Completion
Timeout or return 0xffffffff. Today, capability searches, link waits,
and PM resume paths keep issuing config reads to these devices, which
can cascade into soft lockups and RCU stalls.

This series fixes seven gaps:

- Stop PCI_FIND_NEXT_EXT_CAP() on 0xffffffff instead of re-reading
  0xffc 480 times (patch 1).
- Skip LTR and VC extended capability walks when no saved state exists
  (patches 2-3).
- Check pci_dev_is_disconnected() before the !pm_cap fallback in
  pci_power_up() while keeping platform D0 power-up first (patch 4).
- Check bridge accessibility and PCI_POSSIBLE_ERROR() when waiting for
  link status or secondary bus readiness so inaccessible ports fail
  immediately instead of stalling (patch 5).
- Skip pci_restore_state() and pci_pme_restore() when power-up leaves
  the device out of D0 in resume_early and thaw_noirq (patch 6).
- Bail out of pci_restore_state() for disconnected devices (patch 7).

Changes in v2:
- Patch 3: Added Fixes tag for Virtual Channel save/restore support.
- Patch 4: Kept platform_pci_set_power_state(dev, PCI_D0) before the
  disconnect check so persistent ACPI companions of surprise-removed
  pciehp devices are still returned to D0 for subsequent hot-add.
- Patch 5: Added upfront pci_device_is_present() check in
  pci_bridge_wait_for_secondary_bus() and config-error /
  PCI_POSSIBLE_ERROR() checks in pcie_wait_for_link_status() so
  inaccessible D3cold bridges fail pci_pm_bridge_power_up_actions()
  immediately instead of stalling up to 60s in pci_dev_wait().
- Patch 6: Checked current_state != PCI_D0 (logging a ratelimited
  refusal message) and returned bool from
  pci_pm_power_up_and_verify_state() so devices stuck in D1/D2/D3hot do
  not run pci_restore_state() and MSI-X MMIO writes while MMIO decoding
  is disabled. Kept pci_pm_default_resume_early() void and did not
  return errors from pci_pm_runtime_resume() or the noirq callbacks so
  pci_device_remove() teardown, wakeup symmetry, and PM-core resume
  sequencing remain intact.

Link: https://lore.kernel.org/linux-pci/cover.1797914708.git.rathodpriyank@google.com/

Tested on QEMU q35 with e1000e endpoints behind PCIe Root Ports using
a pci_bus_set_ops() test module to inject 0xffffffff / PMCSR 0xffff /
stuck non-D0 responses and disconnected states, verifying that the
unnecessary config accesses and link-wait stalls are avoided and normal
e1000e resume still works.

Priyank Rathod (7):
  PCI: Stop extended capability scan on error response
  PCI/ASPM: Check for saved LTR state before searching capability
  PCI/VC: Check for saved VC state before searching capability
  PCI/PM: Check for disconnect before !pm_cap fallback in pci_power_up()
  PCI: Stop waiting for link status on inaccessible ports
  PCI/PM: Skip restoring config state after failed power-up
  PCI: Skip restoring saved state of disconnected devices

 drivers/pci/pci-driver.c | 12 ++++++--
 drivers/pci/pci.c        | 65 ++++++++++++++++++++++++++++------------
 drivers/pci/pci.h        |  4 +--
 drivers/pci/pcie/aspm.c  |  5 +++-
 drivers/pci/vc.c         |  7 +++--
 5 files changed, 66 insertions(+), 27 deletions(-)


base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
-- 
2.98.0.rc2.307.g244b56dba8-goog

