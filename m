Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858269;
	b=tWzdayXyqQTGw1Uu8kEuvKwGq+fv7cxxvtlePH7pIXq/hpK/rrrrpWKHwibzkDqm+EFx
	 3GlIoUFFhgR6yWcHN2GRW/FxemRTn+0LXjX+qnzFcGAo036FEbzMx38oVkM2PxLQepc0O
	 TvSEPolHXuEd0cWiuQcFjIVw86X9u1PVOtNIVgSEQlvHxeq51dHX3r8FljkVeQbbTJqjG
	 0mbEn6F7RlOkxlkPeZpseLF5J8ANNDR+9fsWXz2me4vPuk6g/qYip0UWAjywCqcPx0Heu
	 /n/+phIK2tOmnCx3NWGzLzHBectKltkHNKseYJiRxbo79gNssxkQGmDsTc9UCv6jW3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858269;
	h=DMARC-Filter:DKIM-Signature:Date:Message-Id:Cc:X-Lms-Return-Path:
	 Subject:Mime-Version:Content-Transfer-Encoding:Content-Type:To:
	 X-Mailer:X-Original-From:From;
	bh=pX1BYye7/LxKpPuEorwyPc9sZBR0lIryLEg5pDdSi74=;
	b=cG4qpf5nvV/3S+KuAA5/g9DdG1gtWaCUXG6y8vG4UF4KtFra3zQLvXws4UT+86+qmt4O
	 0dMqf8/UB3z2rodM/0RMPBENkHwhEMTC2Qum4QJC/yG+9WK2e7NU6uC1PfhRXhzkbqQ4U
	 AARwG4MVv3CVgQTwjhjzK/qIiDHiLKOcKqGmRWErqpquj895VfH7h7iy6Y5A6+NCc4lFJ
	 ff0jOdEK9T5rvHxtZ4QSWrAZ3iNK4Als1kIoTGs8Oc+/VS/YrOWyum6CqIKIevfrRtNWZ
	 Jgzo2J9fPmwo/kC0XIp2Kk04/JTnPxXdl0f1I2NVydYrctK1S3Humw+KEzNBenp1dRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jxaabZz9;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E2D606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E2D606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=jxaabZz9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797858263; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pX1BYye7/LxKpPuEorwyPc9sZBR0lIryLEg5pDdSi74=;
 b=jxaabZz9ZawwXZu73kL6ox8Palervu167fp1AG5Iqg1YjF21/aLsRxI3hXU4P2ALZRysht
 omfjr3zdvV2nQ5plE6QnAr0vYGcsg950QDSjHe7vn74c3t3iNM/g+IE1bIKg/Kjuio8Izd
 RxQ7rnM5/QHYDnnqLJtJ+mugHaOjFUAZHawtKQJ3qjkeIzo2tMZjKlxJI6KKvIjtRkSbYG
 UJuSq03QhVX8X1Xf3s+4fsJ41jPoMgb+A2SxLRjDf5nAFOslm3HigsCELC4YEA/nAK8ewy
 aQoGrSCasHKpmGsXVKSRhe84op8lj0InPOk6pjkxzeXQHxJD8HP8SlibIEsuYg==
Date: Mon, 21 Dec 2026 21:04:17 +0800
Message-Id: <20261221130417.85432-1-zhujia.zj@bytedance.com>
Cc: "Alex Williamson" <alex.williamson@redhat.com>, 
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Jia Zhu" <zhujia.zj@bytedance.com>
X-Lms-Return-Path: <lba+26b2923d5+dde50a+vger.kernel.org+zhujia.zj@bytedance.com>
Subject: [PATCH] PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock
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
Content-Type: text/plain; charset=UTF-8
To: "Bjorn Helgaas" <bhelgaas@google.com>, "Lukas Wunner" <lukas@wunner.de>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
From: "Jia Zhu" <zhujia.zj@bytedance.com>

Commit f5eff5591b8f ("PCI: pciehp: Fix AB-BA deadlock between reset_lock
and device_lock") dropped ctrl->reset_lock around driver binding and
unbinding, but pciehp_configure_device() and pciehp_unconfigure_device()
still acquire pci_rescan_remove_lock while holding ctrl->reset_lock and
then re-acquire ctrl->reset_lock under pci_rescan_remove_lock.

Besides triggering a lockdep circular locking dependency warning, this
deadlocks when two slots assigned to one VFIO task are unplugged
concurrently (reset_A and reset_B denote each slot's ctrl->reset_lock):

  Slot B pciehp         Slot A pciehp         VFIO user task
  -------------         -------------         --------------
  down_read(reset_B)
  pci_lock_rescan_remove()
  up_read(reset_B)
  vfio_unregister_group_dev(B)
    /* waits close(fd_B) */
                        down_read(reset_A)
                        pci_lock_rescan_remove()
                          /* waits Slot B */
                                              close(fd_A)
                                                pciehp_reset_slot(A)
                                                down_write(reset_A)
                                                  /* waits Slot A */

Release ctrl->reset_lock before taking pci_rescan_remove_lock (and only
take it around PCI_COMMAND updates during safe removal) to enforce a
consistent pci_rescan_remove_lock -> ctrl->reset_lock ordering.

Fixes: 5b3f7b7d062b ("PCI: pciehp: Avoid slot access during reset")
Fixes: f5eff5591b8f ("PCI: pciehp: Fix AB-BA deadlock between reset_lock and device_lock")
Cc: stable@vger.kernel.org
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
 drivers/pci/hotplug/pciehp_pci.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c0..e3cbf66003656 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -36,7 +36,14 @@ int pciehp_configure_device(struct controller *ctrl)
 	struct pci_bus *parent = bridge->subordinate;
 	int num, ret = 0;
 
+	/*
+	 * Release reset_lock before acquiring pci_rescan_remove_lock to
+	 * maintain a consistent pci_rescan_remove_lock -> reset_lock order
+	 * and avoid deadlocks with concurrent slot resets.
+	 */
+	up_read(&ctrl->reset_lock);
 	pci_lock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
 
 	dev = pci_get_slot(parent, PCI_DEVFN(0, 0));
 	if (dev) {
@@ -77,7 +84,9 @@ int pciehp_configure_device(struct controller *ctrl)
 	pci_dev_put(dev);
 
  out:
+	up_read(&ctrl->reset_lock);
 	pci_unlock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
 	return ret;
 }
 
@@ -104,6 +113,12 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 	if (!presence)
 		pci_walk_bus(parent, pci_dev_set_disconnected, NULL);
 
+	/*
+	 * Release reset_lock while acquiring pci_rescan_remove_lock and
+	 * unbinding drivers to avoid deadlocks with device_lock and
+	 * concurrent slot resets across multiple hotplug slots.
+	 */
+	up_read(&ctrl->reset_lock);
 	pci_lock_rescan_remove();
 
 	/*
@@ -115,27 +130,23 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 	list_for_each_entry_safe_reverse(dev, temp, &parent->devices,
 					 bus_list) {
 		pci_dev_get(dev);
-
-		/*
-		 * Release reset_lock during driver unbinding
-		 * to avoid AB-BA deadlock with device_lock.
-		 */
-		up_read(&ctrl->reset_lock);
 		pci_stop_and_remove_bus_device(dev);
-		down_read_nested(&ctrl->reset_lock, ctrl->depth);
 
 		/*
 		 * Ensure that no new Requests will be generated from
 		 * the device.
 		 */
 		if (presence) {
+			down_read_nested(&ctrl->reset_lock, ctrl->depth);
 			pci_read_config_word(dev, PCI_COMMAND, &command);
 			command &= ~(PCI_COMMAND_MASTER | PCI_COMMAND_SERR);
 			command |= PCI_COMMAND_INTX_DISABLE;
 			pci_write_config_word(dev, PCI_COMMAND, command);
+			up_read(&ctrl->reset_lock);
 		}
 		pci_dev_put(dev);
 	}
 
 	pci_unlock_rescan_remove();
+	down_read_nested(&ctrl->reset_lock, ctrl->depth);
 }
-- 
2.39.5 (Apple Git-154)
