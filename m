Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097492;
	b=2amTRmemB43tuhItI5orgFyIWXJvSAHUYqQwqXv1DXeTqEnpiNVnUEW8X4fZ8+VHk1nO
	 8YjU9eM/DBdycR1MhomYzelBhSif1ZmWBpWQHzTaaIYuUFtFXiqZB38dOpNLlOQVq6T/u
	 E4iGTa+aGIxBggijqXEWL6O2Xq0QIHSxQKQTIo5yKz1JsFyyd5zlEA8QjPNg96MSKDgEk
	 ZhUptcEzCqqJg1tyuNWRgeV5kNZs46RrBVaX6mh/QaR8LewKr3Xf6O6rpYh4wcj+UWReJ
	 +Yc09YMym2Jfj2XSrY4dyYbK8paCfRCBNBRA62XsAExc6nQMGDNcYrlgmgvcB9MCs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1CKpjH4X9i66BRs5ab+DjLicoTq8TcWTZdQc4LgGoZM=;
	b=ui+xUI/S6/RoK7OniHU1kKCKYtjvnj2enyTEpXCQZKXmpaSliFRyMonUGEJESfC9QgPp
	 s1VVvGOt+itnakOiJSePLSh9L7oNL7Pmbm//xBEzmsWM+Yr0DNEpINDCnMPpEseZxKN4t
	 vEAoZtXGvmtO3M/jLoQRk+HPluTDNHpjGzECK7xLBekrUBoiJ/HvzC4H26+Nu3OaPgsw5
	 qXCD1YT93CoYpCiqzncPGBS307woL3MMFkR8WiTa1WpWlt+Oci1n2lWzeb33Z4vu4OA0T
	 EcHhHtGu6pfDIhY6Ew1c4KfIispxwRGPFTtl1d3y/F4oWEcTokDHR4p4vgqk1oNI5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lVhpywMT;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03208606A324
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03208606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lVhpywMT
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso23502435ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798097491; x=1798702291; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CKpjH4X9i66BRs5ab+DjLicoTq8TcWTZdQc4LgGoZM=;
        b=lVhpywMT/ykFigweHbqdxZeM9jToXMfUYM66ix3UqmLMwJOPbUSOS2EBYYnQ8bVnOx
         jLbuWAT3+k0QdfV2cXvpNXp+i2d64C1XxwonLndmOC9aqxEre7IzcZrYcmDO1Fn7kUBn
         3Hjuqd4HBCXIin3nJGbwzxPrjMCfxwUZgwTfw4MfBENZdRp6duySCGDy/qFVtplHE827
         utTfTU0xvXomHyyb7d0ghXGEIILISPyx8GxL60Pv3JaZLEf5O8w686T9KLzHqAc1EMGm
         THKCiRJOQz+6z80aVmD8RfiMP3+v/xiy/qp03DauqFTp1ijNdRvwQXyaWgpuSAx9Kcbk
         HwqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097491; x=1798702291;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1CKpjH4X9i66BRs5ab+DjLicoTq8TcWTZdQc4LgGoZM=;
        b=Qnf0HjywYGoOU3VKOwMUZIl2JIv/ZYQY4MhP6s5Y5rPv/OCh9rKTjDTnS6z0AorZAI
         HNm775fbHyif2uK5AImkz0uEBlD8ycvYp99X1vpsvOmjAqob75OnHoYng8db41GAFtFT
         O+N8yWGR5HjPOXnU12Dif6NUYuF5EnJFWucLU9KPtzDMgmaRU+VetALc64r9rykmSB/4
         YtCXLdwkVusvddDeM9fTRS+4kN1RKPViKIVjqZvRgXxQ1+2imytAiCxG+yHYmlm55c/e
         sOXaCFbKVIoyswUebi+fr/TPvbyDbmH2nrHKMxWsEwoI5H+DQSe4831kRMbC5IXhk/e/
         Hl1w==
X-Forwarded-Encrypted: i=1; AL+hErGFmN25O/kk6KXXdb/djy53zYxmxYBCrOcXf6erCpUTC4bpe4zEub1fl56p9OIUHYsfVl18TFmUi8kfQEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjebGN1nWYwRV0D+bPdGoGk81UkfoiHuIzDo4KozBtI6IQ/BjY
	D/CWiir8NuNp2Z2dOuKVsNAKVNqCYp08euOgGX3Qn9AUFxptSAb8juFm3RgF1m+kNiAYSQcxkUv
	PQi/M6ZaQs0iDyh64XYhLIg==
X-Received: from pfbhm15.prod.google.com ([2002:a05:6a00:670f:b0:898:802d:e5fa])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e80a:b0:2f5:a229:9b2e with SMTP id d9443c01a7336-2f77237b451mr65328605ad.25.1798097491128;
 Wed, 23 Dec 2026 23:31:31 -0800 (PST)
Date: Thu, 24 Dec 2026 07:30:56 +0000
In-Reply-To: <20261224073101.757570-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224073101.757570-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224073101.757570-10-cchihchien@google.com>
Subject: [PATCH v2 9/9] PCI: pciehp: Clear 10-Bit Tag Requester Enable on removal
From: "Chih-Chien(CC) Chien" <cchihchien@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>, Logan Gunthorpe <logang@deltatee.com>, 
	Dongdong Liu <liudongdong3@huawei.com>, Vidya Sagar <vidyas@nvidia.com>, 
	Smita Koralahalli <Smita.KoralahalliChannabasappa@amd.com>, Jacob Moroni <jmoroni@google.com>, 
	Logan Odell <loganodell@google.com>, linux-kernel@vger.kernel.org, 
	"Chih-Chien(CC) Chien" <cchihchien@google.com>
Content-Type: text/plain; charset="UTF-8"

If platform firmware enabled 10-Bit Tag Requester on a Root Port for a
hot-pluggable device that is later removed and replaced by a device
supporting only 8-bit Completer Tags, the Root Port can issue 10-bit-tagged
Config Requests during enumeration of the new device, causing Completion
Timeouts or Malformed TLP errors.

Add pcie_clear_devctl2_and_saved() to atomically clear
PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN in both hardware and the Root Port's
saved PCIe capability state under dev->pcie_cap_lock (and serialize the
PCI_EXP_DEVCTL2 save/restore accesses in pci_save_pcie_state() and
pci_restore_pcie_state() under the same lock).  Call it from
pciehp_unconfigure_device() so neither a concurrent Root Port reset
(host->reset_root_port -> pci_restore_state()) nor a concurrent sibling
reset (pci_bridge_reconfigure_ltr()) can re-enable 10-Bit Tag Requester.
Return 1/0/<0 so pciehp_unconfigure_device() logs only on a successful
clear, records -EIO on config access failure, and refreshes
rp->req_tag_bits from hardware via pcie_read_req_tag_bits() otherwise.

Also serialize dev->saved_cap_space traversals and updates across
_pci_find_saved_cap(), pci_add_saved_cap(), pci_store_saved_state(), and
pci_load_saved_state() under dev->pcie_cap_lock (retrying the allocation
in pci_store_saved_state() if a concurrent port-service probe such as
DPC/AER adds a save buffer between sizing and copying).

Clearing 10-Bit Tag Requester Enable stops new requests from using 10-bit
Tags without disrupting in-flight completions to sibling devices below the
Root Port (PCIe r7.0, sec 7.5.3.16).  Leaving the Root Port without 10-Bit
Tag Requester until reboot is intentional because Linux does not enable
10-Bit Tag Requester on Root Ports; this affects only host-initiated
outbound reads and AtomicOps, not Endpoint-initiated 10-bit DMA.

Note: verified via lockdep-enabled KUnit and live QEMU pciehp hot-remove
(no physical PCIe hotplug hardware with 10-Bit Tag support available).

Suggested-by: Lukas Wunner <lukas@wunner.de>
Link: https://lore.kernel.org/linux-pci/aoAUGPdr9nKj7OZm@wunner.de/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/pci/hotplug/pciehp_pci.c |  25 +++++++-
 drivers/pci/pci.c                | 105 ++++++++++++++++++++++++++++---
 drivers/pci/pci.h                |   2 +
 drivers/pci/probe.c              |   2 +-
 4 files changed, 124 insertions(+), 10 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..6e2c2b16ebd7 100644
--- a/drivers/pci/hotplug/pciehp_pci.c
+++ b/drivers/pci/hotplug/pciehp_pci.c
@@ -94,7 +94,7 @@ int pciehp_configure_device(struct controller *ctrl)
  */
 void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 {
-	struct pci_dev *dev, *temp;
+	struct pci_dev *dev, *temp, *rp;
 	struct pci_bus *parent = ctrl->pcie->port->subordinate;
 	u16 command;
 
@@ -137,5 +137,28 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
 		pci_dev_put(dev);
 	}
 
+	/*
+	 * Firmware may have enabled 10-Bit Tag Requester on the Root Port for
+	 * the removed device.  Clear it in hardware and in saved state so a
+	 * subsequently hot-added device that only supports 8-bit Completer
+	 * Tags will not receive 10-bit-tagged Config Requests during
+	 * enumeration, even after a Root Port reset and pci_restore_state().
+	 */
+	rp = pcie_find_root_port(ctrl->pcie->port);
+	if (rp && (rp->devcap2 & PCI_EXP_DEVCAP2_10BIT_TAG_REQ)) {
+		int ret;
+
+		ret = pcie_clear_devctl2_and_saved(rp,
+						   PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN);
+		if (ret > 0)
+			pci_info(rp, "disabling 10-Bit Tag Requester on hot-remove\n");
+		if (ret < 0) {
+			WRITE_ONCE(rp->req_tag_bits, -EIO);
+		} else {
+			ret = pcie_read_req_tag_bits(rp);
+			WRITE_ONCE(rp->req_tag_bits, ret > 0 ? ret : -EIO);
+		}
+	}
+
 	pci_unlock_rescan_remove();
 }
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 12144b927437..d60041fa0a93 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1638,11 +1638,13 @@ EXPORT_SYMBOL(pci_set_power_state_locked);
 
 #define PCI_EXP_SAVE_REGS	7
 
-static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
-						       u16 cap, bool extended)
+static struct pci_cap_saved_state *
+__pci_find_saved_cap_locked(struct pci_dev *pci_dev, u16 cap, bool extended)
 {
 	struct pci_cap_saved_state *tmp;
 
+	lockdep_assert_held(&pci_dev->pcie_cap_lock);
+
 	hlist_for_each_entry(tmp, &pci_dev->saved_cap_space, next) {
 		if (tmp->cap.cap_extended == extended && tmp->cap.cap_nr == cap)
 			return tmp;
@@ -1650,6 +1652,19 @@ static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
 	return NULL;
 }
 
+static struct pci_cap_saved_state *_pci_find_saved_cap(struct pci_dev *pci_dev,
+						       u16 cap, bool extended)
+{
+	struct pci_cap_saved_state *tmp;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pci_dev->pcie_cap_lock, flags);
+	tmp = __pci_find_saved_cap_locked(pci_dev, cap, extended);
+	spin_unlock_irqrestore(&pci_dev->pcie_cap_lock, flags);
+
+	return tmp;
+}
+
 struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap)
 {
 	return _pci_find_saved_cap(dev, cap, false);
@@ -1664,6 +1679,7 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 {
 	int i = 0;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u16 *cap;
 
 	if (!pci_is_pcie(dev))
@@ -1680,7 +1696,9 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL2, &cap[i++]);
 
@@ -1694,6 +1712,7 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 {
 	int i = 0;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u16 *cap;
 
 	/*
@@ -1719,7 +1738,9 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
 }
@@ -1742,6 +1763,48 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	*devctl = (*devctl & ~clear) | set;
 }
 
+/*
+ * Clear bits in PCI_EXP_DEVCTL2 in both hardware and the saved PCIe
+ * capability state under dev->pcie_cap_lock, serializing against
+ * pci_save_pcie_state(), pci_restore_pcie_state(), and concurrent RMW
+ * writers.  Device Control 2 is the fifth register saved by
+ * pci_save_pcie_state().
+ *
+ * Return: 1 if any bit in @clear was set in hardware and cleared,
+ * 0 if all bits in @clear were already clear, or a negative errno on
+ * config space read/write failure.
+ */
+int pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear)
+{
+	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
+	int ret;
+	u16 ctl2;
+
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
+	save_state = __pci_find_saved_cap_locked(dev, PCI_CAP_ID_EXP, false);
+	if (save_state && save_state->cap.size >= 5 * sizeof(u16)) {
+		u16 *cap = (u16 *)&save_state->cap.data[0];
+
+		cap[4] &= ~clear;
+	}
+	ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &ctl2);
+	if (ret) {
+		ret = pcibios_err_to_errno(ret);
+	} else if (PCI_POSSIBLE_ERROR(ctl2)) {
+		ret = -EIO;
+	} else if (ctl2 & clear) {
+		ret = pcie_capability_write_word(dev, PCI_EXP_DEVCTL2,
+						 ctl2 & ~clear);
+		ret = ret ? pcibios_err_to_errno(ret) : 1;
+	} else {
+		ret = 0;
+	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
+
+	return ret;
+}
+
 static int pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
@@ -1907,15 +1970,19 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	struct pci_saved_state *state;
 	struct pci_cap_saved_state *tmp;
 	struct pci_cap_saved_data *cap;
-	size_t size;
+	unsigned long flags;
+	size_t size, cur_size;
 
 	if (!dev->state_saved)
 		return NULL;
 
+retry:
 	size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
 
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next)
 		size += sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 
 	state = kzalloc(size, GFP_KERNEL);
 	if (!state)
@@ -1924,12 +1991,22 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	memcpy(state->config_space, dev->saved_config_space,
 	       sizeof(state->config_space));
 
+	cur_size = sizeof(*state) + sizeof(struct pci_cap_saved_data);
 	cap = state->cap;
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	hlist_for_each_entry(tmp, &dev->saved_cap_space, next) {
 		size_t len = sizeof(struct pci_cap_saved_data) + tmp->cap.size;
+
+		cur_size += len;
+		if (cur_size > size) {
+			spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
+			kfree(state);
+			goto retry;
+		}
 		memcpy(cap, &tmp->cap, len);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap + len);
 	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	/* Empty cap_save terminates list */
 
 	return state;
@@ -1945,6 +2022,8 @@ int pci_load_saved_state(struct pci_dev *dev,
 			 struct pci_saved_state *state)
 {
 	struct pci_cap_saved_data *cap;
+	unsigned long flags;
+	int ret = 0;
 
 	dev->state_saved = false;
 
@@ -1954,21 +2033,27 @@ int pci_load_saved_state(struct pci_dev *dev,
 	memcpy(dev->saved_config_space, state->config_space,
 	       sizeof(state->config_space));
 
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	cap = state->cap;
 	while (cap->size) {
 		struct pci_cap_saved_state *tmp;
 
-		tmp = _pci_find_saved_cap(dev, cap->cap_nr, cap->cap_extended);
-		if (!tmp || tmp->cap.size != cap->size)
-			return -EINVAL;
+		tmp = __pci_find_saved_cap_locked(dev, cap->cap_nr,
+						  cap->cap_extended);
+		if (!tmp || tmp->cap.size != cap->size) {
+			ret = -EINVAL;
+			break;
+		}
 
 		memcpy(tmp->cap.data, cap->data, tmp->cap.size);
 		cap = (struct pci_cap_saved_data *)((u8 *)cap +
 		       sizeof(struct pci_cap_saved_data) + cap->size);
 	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 
-	dev->state_saved = true;
-	return 0;
+	if (!ret)
+		dev->state_saved = true;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(pci_load_saved_state);
 
@@ -3480,7 +3565,11 @@ void pci_ea_init(struct pci_dev *dev)
 static void pci_add_saved_cap(struct pci_dev *pci_dev,
 	struct pci_cap_saved_state *new_cap)
 {
+	unsigned long flags;
+
+	spin_lock_irqsave(&pci_dev->pcie_cap_lock, flags);
 	hlist_add_head(&new_cap->next, &pci_dev->saved_cap_space);
+	spin_unlock_irqrestore(&pci_dev->pcie_cap_lock, flags);
 }
 
 /**
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 61f772e64bd6..aabd94986590 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,7 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
 struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
+int pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear);
 
 /*
  * Tag size for PCIe Requesters from "pci=pcie_tag_bits=": 8 or 10.
@@ -548,6 +549,7 @@ int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size
 int pci_configure_tags(struct pci_dev *dev, void *ign);
 bool pcie_10bit_tag_path_supported(struct pci_dev *dev);
 int pcie_cmpl_tag_cap(struct pci_dev *dev);
+int pcie_read_req_tag_bits(struct pci_dev *dev);
 int pcie_req_tag_enabled(struct pci_dev *dev);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
 				int rrs_timeout);
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9fb811ba5459..c925b5a7d898 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2406,7 +2406,7 @@ int pcie_cmpl_tag_cap(struct pci_dev *dev)
  *
  * Return: 10, 8, 5, or a negative errno on config read error.
  */
-static int pcie_read_req_tag_bits(struct pci_dev *dev)
+int pcie_read_req_tag_bits(struct pci_dev *dev)
 {
 	struct pci_dev *pf = pci_physfn(dev);
 	u16 ctl, ctl2;
-- 
2.98.0.rc2.307.g244b56dba8-goog

