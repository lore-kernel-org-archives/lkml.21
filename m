Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578957;
	b=p+WOJALcrabRBgOu5BgL3rK5RY/gF3HEAMbLpPhpRhegOzKfarGcP9tQx5NEl5+PuGMt
	 G2kqo+UM+tM0c0Sj67YXlQldquUtK2MwV+cy8/KEp3DjbDFame/vOnhNVmO8Fy1+kNNzF
	 J8jmUDQQ4cXqX8WcJAo8h8VsVtLmlX9cctyooKCbKFmQlesTIYp/7YbNSgDqc3KfJg+X9
	 wdnRt+k/aiNPrPCEsKEjhdHTP3Dkv9zkT3xX/91hxPov/yiCH7jFVF23i0wYqAG5GYpQ3
	 pYJuoUeOEHnUggLUU5IugCYILkcXu/Eccp2NfkwH5h6qetBw4GsTnOwSmZbnE/2Id+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z2V1gDcpcYSDaqWLTm2yHnVg1UGH9IBItr0LZavf08k=;
	b=3kkzmGRXvqLbJsAn0IUtXEwvIi8Wv+Myytl5F7+Ew8vrt8Ejo/Xn3P97ghNnA1aRu6OF
	 Ny38H5Q0jpx+a4HGbCFtnSYgj1onjghKyyEYoGt6qlyas5CImaYL94CT+7R9Fof+yoJns
	 Tv4tjoEwamYGFapStCj/bowUagmqjJlepjtBuzkSzUWqG5sDZNYQffoeBn+oAxIDyVhwo
	 nCq/dysaKsY/yfAdEY6Ju8/RbCgl48VOYTQIycfJxBzlO/4cyo8moAFtJIktGthY4Tjlh
	 ZBnZfUtIL/UqLTKY07iEjq4o49CemlkoQifskWTxzWyQk+s7AN+/Nv5/JQvdpkkxKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Tmc/Kvqp";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37677606A6A0
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37677606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cchihchien.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tmc/Kvqp
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1685523a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797578956; x=1798183756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z2V1gDcpcYSDaqWLTm2yHnVg1UGH9IBItr0LZavf08k=;
        b=Tmc/KvqpHDGkxY6brOEiE8RbnfLQuUXh22Vz7foUvvnqtx9MmcEUvxSYjhhwLwf+Do
         WknE9RUdLNrNx17OExdY0sEIpzyosYthO1ZoDAmDO3K26d1j7gcT3bLvPFpqUnrWlGU8
         UVB07quLytRALN8BoW10P+oVxPieUHWlcPwtPOhpYIbNTS6cYzq/OlOkC6tipcA18iaa
         z/pFlUKFGdFTDSPcHiQV85+DC+Xh/L70CsCMRjo5UsE7+21AjlX5FII1y0Tq5R7Dt3BK
         0/pb8Gy9SnY3iAd9uI8qZf6lYszty+T7oivnGEVypqWjgQPSyDPSFmWRzT/77rM7WYD9
         Ad5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578956; x=1798183756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z2V1gDcpcYSDaqWLTm2yHnVg1UGH9IBItr0LZavf08k=;
        b=veC+AzgrwNHElPRwrCXXMe2Q4eiRyFBhsofv8Sz37AljJJIo2bCu+39GFZ0Z92zXIq
         owNKP5Vo47iuvz6cZHNoClBNxbco66Ye67FSmnEwdnRRWYd2rse3nBV2sLaej/FoQQ0V
         pBxNvguUw32K62wYPgCwlpfSUAtJ6FydIvRavdpk8WnWR++sWZKNFfXM6GkkijQYv/39
         ubYhhZ4upV9zR6USskxuLiDf1ccOLswJLo7McVBWAi9QBDpg/0IF59iM2WBjVnxWK056
         igi9MevWq7jH62d7JjzlLqiCXDlyOJGOq1mziu9qZ+ZhV3DEztuFKsrhA+jMSjvrZ/Fb
         gafA==
X-Forwarded-Encrypted: i=1; AL+hErHd82AGti0jptJaa677a0CeXjFRUqeGwmWwUYYpGfJLDRu3WtjlgZY70tQzOUH1UGnxx49DC3Lv1TfeYxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFggsmeQttEfwOg/mTgn0PRH5Q8tLtkTNb/oKgT3Bb2xdvBK9rI
	pjawTTeXLlUYJoLdHupFi5S8JLS8u6SnO1c+lrd8Q6skEmEmkyJuphDbPHiSNU+zmiB1Pezqe5X
	/2gPs/eUUS3B97NvBMkhVkA==
X-Received: from pjua14.prod.google.com ([2002:a17:90a:cb8e:b0:3b9:8687:ae8b])
 (user=cchihchien job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:580f:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b9702dcb20mr3453074a91.53.1797578956044;
 Thu, 17 Dec 2026 23:29:16 -0800 (PST)
Date: Fri, 18 Dec 2026 07:28:36 +0000
In-Reply-To: <20261218072840.122022-1-cchihchien@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218072840.122022-1-cchihchien@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218072840.122022-10-cchihchien@google.com>
Subject: [PATCH 9/9] PCI: pciehp: Clear 10-Bit Tag Requester Enable on removal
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

Clearing 10-Bit Tag Requester Enable stops new requests from using 10-bit
Tags without disrupting in-flight completions to sibling devices below the
Root Port (PCIe r7.0, sec 7.5.3.16).

Note: verified via lockdep-enabled KUnit and live QEMU pciehp hot-remove
(no physical PCIe hotplug hardware with 10-Bit Tag support available).

Suggested-by: Lukas Wunner <lukas@wunner.de>
Link: https://lore.kernel.org/linux-pci/aoAUGPdr9nKj7OZm@wunner.de/
Signed-off-by: Chih-Chien(CC) Chien <cchihchien@google.com>
---
 drivers/pci/hotplug/pciehp_pci.c | 18 +++++++++++++-
 drivers/pci/pci.c                | 40 ++++++++++++++++++++++++++++++++
 drivers/pci/pci.h                |  1 +
 3 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/hotplug/pciehp_pci.c b/drivers/pci/hotplug/pciehp_pci.c
index 65e50bee1a8c..b95b88415dca 100644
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
 
@@ -137,5 +137,21 @@ void pciehp_unconfigure_device(struct controller *ctrl, bool presence)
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
+		if (pcie_clear_devctl2_and_saved(rp,
+						 PCI_EXP_DEVCTL2_10BIT_TAG_REQ_EN))
+			pci_info(rp, "disabling 10-Bit Tag Requester on hot-remove\n");
+		if (READ_ONCE(rp->req_tag_bits) > 8)
+			WRITE_ONCE(rp->req_tag_bits, 8);
+	}
+
 	pci_unlock_rescan_remove();
 }
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index b70b90f75ef8..56182e0a288c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1664,6 +1664,7 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 {
 	int i = 0;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u16 *cap;
 
 	if (!pci_is_pcie(dev))
@@ -1680,7 +1681,9 @@ static int pci_save_pcie_state(struct pci_dev *dev)
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_RTCTL,  &cap[i++]);
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &cap[i++]);
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	pcie_capability_read_word(dev, PCI_EXP_LNKCTL2, &cap[i++]);
 	pcie_capability_read_word(dev, PCI_EXP_SLTCTL2, &cap[i++]);
 
@@ -1694,6 +1697,7 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 {
 	int i = 0;
 	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
 	u16 *cap;
 
 	/*
@@ -1719,7 +1723,9 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
 	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
 	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
 	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
 	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
 }
@@ -1742,6 +1748,40 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	*devctl = (*devctl & ~clear) | set;
 }
 
+/*
+ * Clear bits in PCI_EXP_DEVCTL2 in both hardware and the saved PCIe
+ * capability state under dev->pcie_cap_lock, serializing against
+ * pci_save_pcie_state(), pci_restore_pcie_state(), and concurrent RMW
+ * writers.  Device Control 2 is the fifth register saved by
+ * pci_save_pcie_state().
+ *
+ * Returns true if any bit in @clear was set in hardware and cleared.
+ */
+bool pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear)
+{
+	struct pci_cap_saved_state *save_state;
+	unsigned long flags;
+	bool cleared = false;
+	u16 ctl2;
+
+	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_EXP);
+
+	spin_lock_irqsave(&dev->pcie_cap_lock, flags);
+	if (save_state && save_state->cap.size >= 5 * sizeof(u16)) {
+		u16 *cap = (u16 *)&save_state->cap.data[0];
+
+		cap[4] &= ~clear;
+	}
+	if (!pcie_capability_read_word(dev, PCI_EXP_DEVCTL2, &ctl2) &&
+	    !PCI_POSSIBLE_ERROR(ctl2) && (ctl2 & clear)) {
+		pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, ctl2 & ~clear);
+		cleared = true;
+	}
+	spin_unlock_irqrestore(&dev->pcie_cap_lock, flags);
+
+	return cleared;
+}
+
 static int pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index a4221f0981e0..dca6e9d3bd5c 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -270,6 +270,7 @@ int pci_add_ext_cap_save_buffer(struct pci_dev *dev,
 struct pci_cap_saved_state *pci_find_saved_cap(struct pci_dev *dev, char cap);
 struct pci_cap_saved_state *pci_find_saved_ext_cap(struct pci_dev *dev,
 						   u16 cap);
+bool pcie_clear_devctl2_and_saved(struct pci_dev *dev, u16 clear);
 
 /*
  * Tag size for PCIe Requesters from "pci=pcie_tag_bits=": 8 or 10.
-- 
2.98.0.rc1.299.g237ac43ce3-goog

