Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955707;
	b=vcZnqKCflUuPJSlaV2GM0alRHkD3QTHpWUDdmEieJG17km0K6TUr+6tbbZkA2M9t+gT2
	 lpyAxHj8OQoYtyVhyTpGXjgq13AMFPVCDXij7liLXzrVio4FGCgVbZwuZn4vhJIr5yvSq
	 KXsMyIfPdm0yuj/6oZf3dXra0Y2fdcDQTiwG6cDJa3ltDfL0rPIijkSpa4Z7BJcPiV1qO
	 tmyp7JXlDza6o+dmyxvRgwANAy7EGuIBtkd5T6A+IK8xcyET8WPLNsD4s7gDQNsY65dT9
	 P51qiDqqCAkHX7l85GS4ocZ9Gvk/FDNyu9z1KYtS0Hc7zqPfBuk9fh3oGUNmWB9lz3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
	b=dVQyB0R6nzlO/+zQzOhY/OhJwEjhHrJB1z52XzbPLcn5y6ilV6uiKzzmBZH7wim8+5R+
	 RT4GR7hb1UJT+NbF6UMa/t7wpfpOhSWPpZrOOpyuGd3pk1M/MKSkXG6x47OM8WNCLdH4/
	 YbTaAbd+p2YLAswVJPhJd/WY/xEB1J/l7xI9zkxBRvRc9ngYMzVzCACTGQMA7uv0MJ70e
	 dFAiOZrfLUGfbetIdqaz/sLlDUL5naVo781QtVNd67JIsyUuRdJID8ODhvwNzQRdSLzWX
	 uVUZJTXc1KxcEnHPun91xGvo9s+8j30js5iJwE9KGak5AqqEFxezTgxHVup1/lNV6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIMqePrB;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5C6606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5C6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIMqePrB
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso929392a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955705; x=1798560505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
        b=rIMqePrB7skCBlLpVH34M+NQ5ZlaayTjVIAFjSK/JhQ9nT9chVpQ1ZQF7zuXHBSdjo
         garQRaA0wl2GyFhqSY2OgZn+EpjyNUHYUjRXiIzFxGh631/NRLpKwrS91J6VTNre0ab/
         eAbAJJ+s5PhRdNRvXna8SKoUGVdC1/gtL5voWglqCxEBcCmz39A/DP+XAB9gOOJuAM8O
         gfshk3n76D+B6Gk8FST9Fph6pU1dLqlqohh2+xsXnJGuySLO2rht7Vj6WwxgjSy+RrIN
         EPFavFZw38WTqAGm+Aigx47hvn2zMVwDvAJGxnh0eMjf0gZV0XfhS6qooxB/PPQR6BMh
         SYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955705; x=1798560505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu0U7JqXxT4AwEN2mNQfxhK6WTZ5HsX2zL5ytSUSAqM=;
        b=2ElWQxesC5kT7aJPdbwA/GdI0NLwtdNvDA3sH8O/j1/68eNUUhPSZBeqSv0dD/DIVG
         uxLCwsD/WruacBFvepkbXoVwptqxdcOwkMhrcJNw6iY3DeezochviqfE37MxWbLIZH43
         xWAY0socCzWsbC8npEWvpRwksIgSUtcvqGJU7YSkt0yfLSZt6S8jZWVlm9Z6AmiRC46Q
         087w9Iv2QUTv3piMk6wo2hdDeUCgIUkXydS6yc4U6ZHYAeUQwrlI3tMCvwNPgXRzO7p4
         Gldqs10B/WZx6xuyIn9C4estWClQcFI9M9Rpvvl3LEBr0jq9J4jeM5+0uc273eb3D+Ub
         F25Q==
X-Forwarded-Encrypted: i=1; AL+hErGnkZifimToGO/sECpGtDBHMJC2H11Pm4nkSt0+BirTBezcWS13YzmuV2uN/LYmXrTe4LnxRS9DlCaaw8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpaH/ZDzn9YqTqAUPwYQDWR1DVtunL/LvsPQ3q+Bo3TySfrSLW
	tvOeyt4INu1Hegl3t+c905WgUuotynvpuFa4ZEOzEWo6HL1vmOBnXPMu
X-Gm-Gg: AZFdTZeMCfFquo7xUX7ObKVPRnKQOByV/Dd6KzV0FwfRO+wdUxnj85+IvKoGZ//iAMW
	E/pUSUibNsOHgA0JVAU/o8yIpZa6zDHOwVpjJIgvqKGiFWmtSCXhhVe214U7FcOZZk78ba42ysh
	I7MSmyUNfy/0lGu7R/uoCgQ0pfABhYYbsG7VccADbjhVSlTB7AGWKUqdXcZK1Zncve+BZx0OewR
	4NXlcE52tTbKxJK07/DFKxZYVgkMg+vKtEmvnNFzHXThm2eYxwuB4ftin/nmVThhVlF90XlSpma
	kXUwaF+8vRBKs14k+x3HjcCfwNY9+i263s356kwyjMgWRx+uJPsS7b6TRbrK5VhKuWGoc0m0QE5
	O1kMo8n8mNhAZ+Kypw7+ODGYAVnKduvpAryGcLQOPaysAwS6EB9DRh58/DQo+HYo/IXsMDtUYMa
	i1EZZoXVBptc3flf0bfBNXk3HvfXXxdi0aBHYwk5h3+QhIbFS+y7KhujQolIFCfWbQW2Op0ZaxD
	K07UtpKQZg/pQEpiUAScR0mJtOKA+yrgplIIolSspZIjOn1KE1ikGq17mEY6KL8COepDJ9PbiKi
	ozSnQlEA99yHe8fmwBBD+2xP3W+WEtZko5ss/fBgzqWNIDIBulmIiZf0KU3ZJpSPfUch+z91W8o
	DZlNWSq6Rq6q+APWIBfGGFQ==
X-Received: by 2002:a05:6402:5007:b0:6c1:e2ba:70e0 with SMTP id 4fb4d7f45d1cf-6d2ffda176amr1485171a12.32.1797955704472;
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm793765a12.18.2026.12.22.08.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:08:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: linux-wireless@vger.kernel.org
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH wireless-next 04/13] wifi: brcmfmac: pcie: set up the common rings of PCIe-IPC firmware
Date: Tue, 22 Dec 2026 17:08:07 +0100
Message-ID: <20261222160816.946121-5-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222160816.946121-1-kudzo51@gmail.com>
References: <20261222160816.946121-1-kudzo51@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The common data rings of PCIe-IPC firmware have compact work items of 8
bytes. The two control rings have the same messages as before. The firmware
wants to know the type of the items in addition to their size, and the id
of each ring.

The ring counts are in the same three fields as in versions 6 and 7, but
they mean all rings to the firmware, all rings from the firmware, and
flowrings, in this order.

The driver has accepted implicit DMA, with which the firmware takes the
ring indices from host memory. So fail if there is no memory for them,
instead of going back to indices in device memory.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 .../broadcom/brcm80211/brcmfmac/msgbuf.h      |  9 ++++
 .../broadcom/brcm80211/brcmfmac/pcie.c        | 47 ++++++++++++++++++-
 2 files changed, 54 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
index a42edc9f3e96..48a67e62c1ab 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/msgbuf.h
@@ -23,6 +23,15 @@
 #define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE		40
 #define BRCMF_H2D_TXFLOWRING_ITEMSIZE			48
 
+/* the data rings of PCIe-IPC firmware have compact work items */
+#define BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC	8
+#define BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC	8
+#define BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC	8
+
+/* format of the work items in a ring of PCIe-IPC firmware */
+#define BRCMF_MSGRING_ITEMTYPE_LEGACY			0
+#define BRCMF_MSGRING_ITEMTYPE_CWI32			1
+
 #define BRCMF_MSGBUF_MAX_PKT_SIZE			2048
 
 struct msgbuf_buf_addr {
diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
index 26a2fea75229..adef74025f75 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c
@@ -257,6 +257,8 @@ static const struct brcmf_firmware_mapping brcmf_pcie_fwnames[] = {
 #define BRCMF_RING_H2D_RING_MEM_OFFSET		4
 #define BRCMF_RING_H2D_RING_STATE_OFFSET	8
 
+#define BRCMF_RING_MEM_ID_OFFSET		0
+#define BRCMF_RING_MEM_ITEM_TYPE_OFFSET		3
 #define BRCMF_RING_MEM_BASE_ADDR_OFFSET		8
 #define BRCMF_RING_MAX_ITEM_OFFSET		4
 #define BRCMF_RING_LEN_ITEMS_OFFSET		6
@@ -454,6 +456,22 @@ static const u32 brcmf_ring_itemsize[BRCMF_NROF_COMMON_MSGRINGS] = {
 	BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE
 };
 
+static const u32 brcmf_ring_itemsize_ipc[BRCMF_NROF_COMMON_MSGRINGS] = {
+	BRCMF_H2D_MSGRING_CONTROL_SUBMIT_ITEMSIZE,
+	BRCMF_H2D_MSGRING_RXPOST_SUBMIT_ITEMSIZE_IPC,
+	BRCMF_D2H_MSGRING_CONTROL_COMPLETE_ITEMSIZE,
+	BRCMF_D2H_MSGRING_TX_COMPLETE_ITEMSIZE_IPC,
+	BRCMF_D2H_MSGRING_RX_COMPLETE_ITEMSIZE_IPC
+};
+
+static const u8 brcmf_ring_itemtype_ipc[BRCMF_NROF_COMMON_MSGRINGS] = {
+	BRCMF_MSGRING_ITEMTYPE_LEGACY,
+	BRCMF_MSGRING_ITEMTYPE_CWI32,
+	BRCMF_MSGRING_ITEMTYPE_LEGACY,
+	BRCMF_MSGRING_ITEMTYPE_CWI32,
+	BRCMF_MSGRING_ITEMTYPE_CWI32
+};
+
 struct brcmf_pcie_reginfo {
 	u32 intmask;
 	u32 mailboxint;
@@ -563,6 +581,16 @@ brcmf_pcie_read_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 }
 
 
+static void
+brcmf_pcie_write_tcm8(struct brcmf_pciedev_info *devinfo, u32 mem_offset,
+		      u8 value)
+{
+	void __iomem *address = devinfo->tcm + mem_offset;
+
+	iowrite8(value, address);
+}
+
+
 static u16
 brcmf_pcie_read_tcm16(struct brcmf_pciedev_info *devinfo, u32 mem_offset)
 {
@@ -1339,7 +1367,9 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 	u32 addr;
 	const u32 *ring_itemsize_array;
 
-	if (devinfo->shared.version < BRCMF_PCIE_SHARED_VERSION_7)
+	if (devinfo->ipc)
+		ring_itemsize_array = brcmf_ring_itemsize_ipc;
+	else if (devinfo->shared.version < BRCMF_PCIE_SHARED_VERSION_7)
 		ring_itemsize_array = brcmf_ring_itemsize_pre_v7;
 	else
 		ring_itemsize_array = brcmf_ring_itemsize;
@@ -1355,6 +1385,13 @@ brcmf_pcie_alloc_dma_and_ring(struct brcmf_pciedev_info *devinfo, u32 ring_id,
 	brcmf_pcie_write_tcm16(devinfo, addr, brcmf_ring_max_item[ring_id]);
 	addr = tcm_ring_phys_addr + BRCMF_RING_LEN_ITEMS_OFFSET;
 	brcmf_pcie_write_tcm16(devinfo, addr, ring_itemsize_array[ring_id]);
+	if (devinfo->ipc) {
+		addr = tcm_ring_phys_addr + BRCMF_RING_MEM_ID_OFFSET;
+		brcmf_pcie_write_tcm16(devinfo, addr, ring_id);
+		addr = tcm_ring_phys_addr + BRCMF_RING_MEM_ITEM_TYPE_OFFSET;
+		brcmf_pcie_write_tcm8(devinfo, addr,
+				      brcmf_ring_itemtype_ipc[ring_id]);
+	}
 
 	ring = kzalloc_obj(*ring);
 	if (!ring) {
@@ -1437,7 +1474,11 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 
 	memcpy_fromio(&ringinfo, devinfo->tcm + devinfo->shared.ring_info_addr,
 		      sizeof(ringinfo));
-	if (devinfo->shared.version >= 6) {
+	if (devinfo->ipc) {
+		max_submissionrings = devinfo->shared.max_submissionrings;
+		max_flowrings = devinfo->shared.max_flowrings;
+		max_completionrings = devinfo->shared.max_completionrings;
+	} else if (devinfo->shared.version >= 6) {
 		max_submissionrings = le16_to_cpu(ringinfo.max_submissionrings);
 		max_flowrings = le16_to_cpu(ringinfo.max_flowrings);
 		max_completionrings = le16_to_cpu(ringinfo.max_completionrings);
@@ -1458,6 +1499,8 @@ static int brcmf_pcie_init_ringbuffers(struct brcmf_pciedev_info *devinfo)
 		devinfo->idxbuf = dma_alloc_coherent(&devinfo->pdev->dev, bufsz,
 						     &devinfo->idxbuf_dmahandle,
 						     GFP_KERNEL);
+		if (!devinfo->idxbuf && devinfo->ipc)
+			return -ENOMEM;
 		if (!devinfo->idxbuf)
 			devinfo->dma_idx_sz = 0;
 	}
-- 
2.56.1

