Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461860;
	b=uCavwl9TTgyQqRLv9hVWVvkt9meLLt7HdcIOPOGlXIwgdzPi6DukVAjKGKmu8gOBu04c
	 WUAqGBFUm5PhtH0zTiAdmN4UeulUUVfJmHkVo82b91TQGabm6TKiOx4jMEu+xUOBdBIV8
	 fiCNxYRGRUDIXSB22jG4U5oQcrbddcWZ6ESnRsJoeiLbEteZVVB6rkDD84auUTt7qiReY
	 X8iuVb4BleUIyhT8zE/GaNraEG1S07xuoURXS2cR+PnnPQaL94yIwFiJ50Psvzz73w0Cf
	 I4zeYETYmq5FAi0fsNYup5RKzcif3ug6fEl+QT7PRERxAr7kxwwIM7HueEC7ywIPwaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461860;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:References:Content-Type:
	 Cc:From:Mime-Version:Content-Transfer-Encoding:In-Reply-To:To:Subject:
	 Date:Message-Id:X-Mailer:X-Lms-Return-Path;
	bh=2OL5lK++9lbakvt4vxWHXwfymscvoH0wzQCQ4r/MjxU=;
	b=VX2fElRtmOrNPcw722sdeMNbu+BpqJIqKotDECoLIy3er2HQNnldI2OJV+UFZPfRP5em
	 6nJYG7Z/LtfXWyO+wls91Enj2WyQKvNuuygsMd4DsKpH7Pe0N94DStzNVyCn8UKG81BPZ
	 im+yyTnZOUAjexNc2wB5jyQPrqeMy73VFMAj/ClHwxKDmVDJv/2AUaJLGaqIfwW4UEUlo
	 0Zp6uhcok8nGSfQ0vRhXn/93fFGxEw4ePaSBIWoFVD1EIjjNjGkwaMzwlCOQwGi3lJLQF
	 vUeXja6HmGmhwO2xCRAdkmj4KKphJ8x4oc50YZj4QUMh+lcXUCoFjLLKZr/TJuDxi4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="XtmCJRo/";
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF413606A690
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF413606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=XtmCJRo/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798461854; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=2OL5lK++9lbakvt4vxWHXwfymscvoH0wzQCQ4r/MjxU=;
 b=XtmCJRo/QvgKqMx7FN8Ds40G1FNlgeT42H7QUFyyxKX4Wq9z9a+uq6f+0H73Q49eiILayv
 YKTSPBxZxWK8Nhgr1BCALNj73mcF6hzd/KuWvqr/iO6Q8I5ebasBNfiT80MbWgE6TbUo/K
 n3Ipi8R1HQes0R0ojnC0yvBjM+PLXYZL5NpQ8E8S5xdFMB4WaEBtnq2vFSMImnOsPALCAl
 Zd20EkY4U47xh36y0YZYWhHg6LBZmOjwxMEfBfAW291nr5lejEwJBJ//GsI9KosgBh9IpY
 +PzKMBgTZCfCz2II8v302ZEK9mCjmjjlW2L7PiQfa0q2a2eh39dwVE9b+AJnwg==
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
References: <20261228124405.16736-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Kuppuswamy Sathyanarayanan" <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	"Alex Williamson" <alex.williamson@redhat.com>, 
	"Priyank Rathod" <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, "Jia Zhu" <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261228124405.16736-1-zhujia.zj@bytedance.com>
To: "Bjorn Helgaas" <bhelgaas@google.com>, "Lukas Wunner" <lukas@wunner.de>
Subject: [PATCH v2 1/2] PCI: pciehp: Fix empty-bus link wait and teardown events on slot reset
Date: Mon, 28 Dec 2026 20:44:04 +0800
Message-Id: <20261228124405.16736-2-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b32599c+4db225+vger.kernel.org+zhujia.zj@bytedance.com>

Commit f5eff5591b8f ("PCI: pciehp: Fix AB-BA deadlock between reset_lock
and device_lock") dropped ctrl->reset_lock around driver unbinding in
pciehp_unconfigure_device(), allowing pciehp_reset_slot() to issue an
SBR during POWEROFF_STATE. This exposes two races:

1. pci_bridge_wait_for_secondary_bus() skips waiting when
   subordinate->devices is empty (same issue if SBR runs on an active
   slot before pci_scan_slot(), also leaving cur_bus_speed stale):

     pciehp_ist()                     SBR caller
     ------------                     ----------
     pciehp_unconfigure_device()
       up_read(reset_lock)
       pci_stop_and_remove_bus_device()
         /* unlinks last device */
                                      pciehp_reset_slot()
                                        pci_bridge_secondary_bus_reset()
                                          /* devices empty: no wait */
       down_read(reset_lock)
       /* touches PCI_COMMAND before link + 100 ms Trhfa */

2. Commit 2af781a9edc4e ("PCI: pciehp: Ignore Link Down/Up caused by
   Secondary Bus Reset") only ignores SBR-induced DLLSC/PDC when
   ctrl->state == ON_STATE, and remove_board() does not clear
   pending_events without POWER_CTRL():

     pciehp_ist() (!POWER_CTRL)       SBR caller
     --------------------------       ----------
     ctrl->state = POWEROFF_STATE
     remove_board()
       pciehp_unconfigure_device()
         up_read(reset_lock)
                                      pciehp_reset_slot()
                                        /* SBR queues DLLSC/PDC */
         down_read(reset_lock)
     ctrl->state = OFF_STATE

     pciehp_ist() (next run)
       /* state != ON_STATE: DLLSC not ignored -> re-enables slot */

In pciehp_reset_slot(), wait for the link and refresh cur_bus_speed when
an active slot's subordinate->devices list is empty, and discard
SBR-induced DLLSC/PDC events directly during POWEROFF_STATE.

Fixes: f5eff5591b8f ("PCI: pciehp: Fix AB-BA deadlock between reset_lock and device_lock")
Fixes: 2af781a9edc4e ("PCI: pciehp: Ignore Link Down/Up caused by Secondary Bus Reset")
Reported-by: Priyank Rathod <rathodpriyank@google.com>
Closes: https://lore.kernel.org/r/20261222195503.423678-1-rathodpriyank@google.com
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 drivers/pci/hotplug/pciehp_hpc.c | 45 ++++++++++++++++++++++++++++++--
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 4c62140a3cb44..62c27d1d65018 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -940,6 +940,8 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 {
 	struct controller *ctrl = to_ctrl(hotplug_slot);
 	struct pci_dev *pdev = ctrl_dev(ctrl);
+	bool link_up = false, empty;
+	u8 state;
 	int rc;
 
 	if (probe)
@@ -947,11 +949,50 @@ int pciehp_reset_slot(struct hotplug_slot *hotplug_slot, bool probe)
 
 	down_write_nested(&ctrl->reset_lock, ctrl->depth);
 
-	pci_hp_ignore_link_change(pdev);
+	mutex_lock(&ctrl->state_lock);
+	state = ctrl->state;
+	mutex_unlock(&ctrl->state_lock);
+
+	if (state != OFF_STATE && state != BLINKINGON_STATE &&
+	    !pci_dev_is_disconnected(pdev))
+		link_up = pdev->link_active_reporting ?
+			  pciehp_check_link_active(ctrl) > 0 :
+			  pciehp_card_present(ctrl) > 0;
+
+	if (state != POWEROFF_STATE)
+		pci_hp_ignore_link_change(pdev);
 
 	rc = pci_bridge_secondary_bus_reset(ctrl->pcie->port);
+	if (!rc && link_up) {
+		down_read(&pci_bus_sem);
+		empty = !pdev->subordinate ||
+			list_empty(&pdev->subordinate->devices);
+		up_read(&pci_bus_sem);
+		if (empty && pcie_wait_for_link(pdev, true) &&
+		    pdev->subordinate)
+			pcie_update_link_speed(pdev->subordinate,
+					       PCIE_LINK_RETRAIN);
+	}
 
-	pci_hp_unignore_link_change(pdev);
+	/*
+	 * pciehp_ist() only ignores spurious link changes in ON_STATE.
+	 * If the slot is powering off, discard the reset-induced events
+	 * directly so they do not re-enable a slot without POWER_CTRL()
+	 * once ctrl->state reaches OFF_STATE.
+	 */
+	if (state != POWEROFF_STATE) {
+		pci_hp_unignore_link_change(pdev);
+	} else {
+		u16 events = PCI_EXP_SLTSTA_DLLSC;
+
+		if (!ctrl->inband_presence_disabled)
+			events |= PCI_EXP_SLTSTA_PDC;
+
+		pcie_capability_write_word(pdev, PCI_EXP_SLTSTA, events);
+		if (!pciehp_poll_mode)
+			synchronize_hardirq(ctrl->pcie->irq);
+		atomic_and(~events, &ctrl->pending_events);
+	}
 
 	up_write(&ctrl->reset_lock);
 	return rc;
-- 
2.39.5 (Apple Git-154)
