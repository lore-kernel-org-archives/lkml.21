Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596719;
	b=EOCIXS4Dn2pu2ZYsY5/4UqMtb6JDqPknPG495iK2u0Zm1Tf59lNzx74mT16Ec6+7rQuX
	 EjG2Qtfkqxp+GfDOsyaMryOZ8mp2W/y8zwRcCPxqIyJ9rTSZsAITKKnjW9kySIso8+t9a
	 RrTRRANT352BBJfxlcozOwDO/rP39hHki8VXBwkAs7nsWmn8wnF1FacaHSm07QR4lFqzh
	 cZybcEZM4G6/cHdYEQoTveXLk69vCZkn+P0RP+4VqjGmPx3FqdW0UAEQdwpij1vQWkBad
	 EsAqa1GuvcC7XRe+nWdSL0SnWZmvC98rYgrtDAL/kGp3GI4MGo1yqJOguqYr3sgPbvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
	b=1Rn5TUiKKXJDsELFmYbx4OJfsvBmg/EvPjbaxi8UhHORlFewmR1gsXU7RZwhDhfCndnW
	 deWPKbMGpR5JDRGNiVfFz7ejNPhpsWM9IrZ7m1HR5JRU0JJnMRYOuNB7xQrrDNFpXL42j
	 MVQ6XqOSNzmtf+hSqFiWeFBmrfRjnpMpFh63GuvsT7+1vkLwkBk9KOOYp5GK/r/gZqBe9
	 Ei7dUqmmj+haqgRur/VoDJeIAumhcnu8iOfzg/d+ZwSfUsaS9GOmofjB+QQNA2aBNxq2H
	 jbXpMItiCwuWnX9tApKb+3Knwu4ubrxfTAJvf4mDg8ElHS4Qv5fbIu0AEBPUzqMTlJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmKLHARF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64131606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64131606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmKLHARF
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3690245a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:38:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596718; cv=none;
        d=google.com; s=arc-20260327;
        b=be16mW+r5wuxOZ/Pib1T58JFl5lH6EQHoVrGYhvwVaLMc+x8bbTsWKsM+k+EmYZZMA
         2rJJlv9XECD0Uj34s3RWs1Xt03OfPNCMuhmls2n4M+r0ZqI4cK0DVmRtoI31RhQbhfdw
         q35Yx6QbfsW9ItJblNsdJbncSDhq4J0JqMidGA4IfkZqshgEhbQ8HixU7/1RwGiTxiNw
         o3yrfWtiSLs0fslJHC9uZWTAioRAUjTurQUCgx94kUrnaXAXsYBvcW4z2mGhsD1hD0rN
         wV3UHSGLpd1Fl1mqbeBK1n3cpdKD/5OeV1enA1uAt5mmLVMs9Uvd4Ahx724NMxP35Tdg
         Kr6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
        fh=UIb/yLiu7lDke8y4NbhpObqG8BJneqE6IXpmx0lN6SA=;
        b=J0ph8aTH6lWH0159W2BEz/PpkCKUIF68cIEDLDaoBliObmhR6vRNBd6Keq3a2gYuSj
         4f2+D2tiZV3gH9WEcEqUTMA/mxpMglT9MRWXEHjmmQW7yH23iijchvFTGPboZufDl2io
         yseNAO7jI0AppXxkyupAUmpvPRCx1F5gi+xKcR0ny1VNSY6a6cjCmDxFQi+2Ln8I62/H
         QW43Hpc7abxjOCY8nOy9fB85SyO3cDfsYN2mMNfTK/kl2Skf1k0p/za2Mk0ovywYa6Uo
         3RNtErjli8V39PBQ15IMha+dnLe/xwwx4/BUe+bIwqBD4QiUGJsbAv1AhYgA+qIsFt7F
         8EGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596718; x=1797201518; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
        b=WmKLHARFHywe4llImIPwfYMKCypHlxONaeTp3wdXr6QOfJBK53I2V15oaN3aJyvx3s
         yP3S0dJDrd5YTrh8HYa/57Y6voY7VhFVLbq4PeD50Q8WPB79M3GwD9go8Aw+HpTwonGh
         NyGwCTFpZsNB9ypzw+EnCzrP/MeroY9mM45j/Zl7FTvHFHYM8b0SU+JuFb2QcO55U8V8
         LDq8l2crpC4Q95W9J7h74/2MFr6sDngnsYS73Hog0EkxrhDF1Lj7bPvc3HuQGWNsedR7
         dEUeSVR1d+qGWIHV3hvzKLVJCn2sEcPnRRQMYxq7a7izhjMYSUjR0yOJ3OqYBnsIG9tR
         NClA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596718; x=1797201518;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3xTSdrZBZhN4dDomIIRihSGsNom4jYra03XjsfjshY=;
        b=L/Fx62plHw9JCX+f35ufommivZrubUl47mnHDJs2fnlxiLqEkV+SgSL4JZSmi5/Ii3
         hdzNQ69kJOZWuKgahYl4RRVCmsRTrMmYGk7D+QvmB5Mqe7uKrOwBGgshqte71OIbCvTQ
         tf4um/aeaN9TF4l9p64mBs2UuvsHN4Oq+O05ZmpMhIcPJ4oB9CTyrnSoi7Ix8y61CxCd
         KPHF26gNylgzPyTFxLyR878p+t6vzGp26xkrVcUpf5VDu9illHOkUpAnC+HSBFF47YpX
         Ytcx66jLIUyf8vxcW3tt6I5smiWI7FWMgL2qdS1DWqf/rmrPmrNy+wr5oap3Pb2mK0Es
         x1HA==
X-Forwarded-Encrypted: i=1; AL+hErFzU7/FDQqjbtNJFMBwUM4z0G9A8iyCHpkecV3tjo+LO46iAFJ26kXHfsiVlLvuYSQTSJzvTGk1XCZSmKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPf8Y4icAKu8Av3bxViLIKdphiugd21vlofLoVpE6TlSmHrM4Z
	E9293bqiZC8KBXYAgwy51O0yud2dRh/ZHZn7m079zDwBhr9Mp5uYHdiINE37lLuoPmwFsAYjbgW
	WMwEtz0FYv+gb5ojoBEur0X4z6q32bLk=
X-Gm-Gg: AZFdTZelPF4UnP8meUJrxTo21bXS4KrN9gJRHcYH4ncDFFWfpZzd9Oh4A3CfRJpFsuT
	XGwE8b87d/FNZTI0J9cqa5+e9T3iNZXwT5CPishCwl/XvxItDOT5CxKe+4HFHkUzjBUjkasQATb
	xB/b3wblhSsVNh2k9ue3NxrCHA3igGOGV7Km8hr0jUBiIajWBcmh1cL9/PHMoL3s8+uk7b7zAxd
	1+ZRXxiq0bSNKGRJuvRh74woSH2t2X0OxQdbRPn1Sg7BZaIBIFRq4NU2Fn0KqVM8ESU27kQBJ29
	rjnQCJ0JAgr9xF59+CtKVZJCuaJa7Ztpm7hnjIp3dw/WyfHrC4rlhV+dIHao/ldIIHBdJRNHgiA
	5KJTLHdHByyq+e2/EKT77VT6cU78Sz+mVxun+Qhrr0MpsO7DgWX9KfeQpp3c9OPOK1QvE87XRTr
	wDkmIA4yijSe29SG7Ozhb7dMKC0cEbz2v4WwPSUwtjwW+U6yZM
X-Received: by 2002:a05:6402:c745:b0:6b5:4baf:ad96 with SMTP id
 4fb4d7f45d1cf-6bcc1f2a94amr4371824a12.17.1796596717713; Sun, 06 Dec 2026
 14:38:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Mon, 7 Dec 2026 01:39:00 +0300
X-Gm-Features: Aa3M54p8Qc5FrUuvsxk7delMuIAsGQHTsJlXaR0ijlzD1EUv7ZIv_1m4Sxh9FSE
Message-ID: <CAMnMt5b2dEUh+aiQpc6OjyR7qo9K2h90smmRb6db1izxiQYzig@mail.gmail.com>
Subject: [PATCH 2/4] netxen_nic: use napi_alloc_skb, rx_copybreak, and
 descriptor prefetching
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From a8ec122ab3eb57e15dca173150ac5f6f297f7384 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH 2/4] netxen_nic: use napi_alloc_skb, rx_copybreak, and
 descriptor prefetching

Optimize the RX fast path in NAPI context:
- Pass the NAPI pointer to netxen_alloc_rx_skb() and
  netxen_post_rx_buffers_nodb() so RX refills use napi_alloc_skb().
- Add a tunable rx_copybreak module parameter (default 256 bytes) to
  copy small frames into a fresh NAPI skb via dma_sync_single_* and
  recycle the still-mapped RX buffer back to the ring.
- Extract a shared netxen_rx_csum() helper used by both normal and
  copybreak RX paths.
- Prefetch the next RX status descriptor in netxen_process_rcv_ring().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.4 (armv5tel, Linux 6.6.110) peer at 192.168.10.1:

  Test (eth2 -> 192.168.10.1)    Before               After
  ------------------------------ -------------------- --------------------
  ping -c 20 -i 0.2 min/avg/max  0.148/0.175/0.233 ms 0.140/0.161/0.242 ms
  ping mdev                      0.023 ms             0.020 ms
  iperf3 TX 1 stream (10s)       329 Mbps (389 retr)  321 Mbps (405 retr)
  iperf3 RX 1 stream -R (10s)    477 Mbps (0 retr)    478 Mbps (0 retr)
  iperf3 TX 4 streams -P 4 (10s) 363 Mbps (510 retr)  372 Mbps (475 retr)

Throughput is CPU-bound on the armv5tel OpenWrt peer; average ping RTT
improved by 8.0% (0.175 -> 0.161 ms) and 4-stream TX throughput improved
by 2.5% (363 -> 372 Mbps) with 6.9% fewer retransmits (510 -> 475).

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 81 +++++++++++++++----
 1 file changed, 66 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 1f490a2d75a6..ab5e6f2a33fa 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -9,10 +9,17 @@
 #include <linux/delay.h>
 #include <linux/slab.h>
 #include <linux/if_vlan.h>
+#include <linux/prefetch.h>
 #include <net/checksum.h>
 #include "netxen_nic.h"
 #include "netxen_nic_hw.h"

+/* Small frames are copied out so the mapped buffer can be reposted. */
+static unsigned int rx_copybreak = 256;
+module_param(rx_copybreak, uint, 0644);
+MODULE_PARM_DESC(rx_copybreak,
+ "Copy RX frames up to this size and recycle the DMA buffer");
+
 struct crb_addr_pair {
  u32 addr;
  u32 data;
@@ -30,7 +37,8 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];

 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring);
+ struct nx_host_rds_ring *rds_ring,
+ struct napi_struct *napi);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);

 static void crb_addr_transform_setup(void)
@@ -1451,13 +1459,18 @@ netxen_handle_fw_message(int desc_cnt, int index,
 static int
 netxen_alloc_rx_skb(struct netxen_adapter *adapter,
  struct nx_host_rds_ring *rds_ring,
- struct netxen_rx_buffer *buffer)
+ struct netxen_rx_buffer *buffer,
+ struct napi_struct *napi)
 {
  struct sk_buff *skb;
  dma_addr_t dma;
  struct pci_dev *pdev = adapter->pdev;

- buffer->skb = netdev_alloc_skb(adapter->netdev, rds_ring->skb_size);
+ if (napi)
+ buffer->skb = napi_alloc_skb(napi, rds_ring->skb_size);
+ else
+ buffer->skb = netdev_alloc_skb(adapter->netdev,
+       rds_ring->skb_size);
  if (!buffer->skb)
  return 1;

@@ -1482,6 +1495,18 @@ netxen_alloc_rx_skb(struct netxen_adapter *adapter,
  return 0;
 }

+static void netxen_rx_csum(struct netxen_adapter *adapter, struct sk_buff *skb,
+   u16 cksum)
+{
+ if (likely((adapter->netdev->features & NETIF_F_RXCSUM) &&
+   cksum == STATUS_CKSUM_OK)) {
+ adapter->stats.csummed++;
+ skb->ip_summed = CHECKSUM_UNNECESSARY;
+ } else {
+ skb->ip_summed = CHECKSUM_NONE;
+ }
+}
+
 static struct sk_buff *netxen_process_rxbuf(struct netxen_adapter *adapter,
  struct nx_host_rds_ring *rds_ring, u16 index, u16 cksum)
 {
@@ -1497,12 +1522,7 @@ static struct sk_buff
*netxen_process_rxbuf(struct netxen_adapter *adapter,
  if (!skb)
  goto no_skb;

- if (likely((adapter->netdev->features & NETIF_F_RXCSUM)
-    && cksum == STATUS_CKSUM_OK)) {
- adapter->stats.csummed++;
- skb->ip_summed = CHECKSUM_UNNECESSARY;
- } else
- skb->ip_summed = CHECKSUM_NONE;
+ netxen_rx_csum(adapter, skb, cksum);

  buffer->skb = NULL;
 no_skb:
@@ -1537,6 +1557,29 @@ netxen_process_rcv(struct netxen_adapter *adapter,
  cksum  = netxen_get_sts_status(sts_data0);
  pkt_offset = netxen_get_sts_pkt_offset(sts_data0);

+ /*
+ * Ping and other small frames: copy into a NAPI skb and hand the
+ * same DMA mapping back to the firmware. That skips unmap + alloc +
+ * map on the RTT path.
+ */
+ if (rx_copybreak && length && length <= rx_copybreak && buffer->skb &&
+    length <= rds_ring->dma_size) {
+ struct sk_buff *nskb = napi_alloc_skb(&sds_ring->napi, length);
+
+ if (likely(nskb)) {
+ dma_sync_single_for_cpu(&adapter->pdev->dev,
+ buffer->dma, length,
+ DMA_FROM_DEVICE);
+ skb_put_data(nskb, buffer->skb->data, length);
+ dma_sync_single_for_device(&adapter->pdev->dev,
+   buffer->dma, length,
+   DMA_FROM_DEVICE);
+ skb = nskb;
+ netxen_rx_csum(adapter, skb, cksum);
+ goto deliver;
+ }
+ }
+
  skb = netxen_process_rxbuf(adapter, rds_ring, index, cksum);
  if (!skb)
  return buffer;
@@ -1546,7 +1589,7 @@ netxen_process_rcv(struct netxen_adapter *adapter,
  else
  skb_put(skb, length);

-
+deliver:
  if (pkt_offset)
  skb_pull(skb, pkt_offset);

@@ -1665,6 +1708,9 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  if (!(sts_data0 & STATUS_OWNER_HOST))
  break;

+ prefetch(&sds_ring->desc_head[get_next_index(consumer,
+     sds_ring->num_desc)]);
+
  desc_cnt = netxen_get_sts_desc_cnt(sts_data0);

  opcode = netxen_get_sts_opcode(sts_data0);
@@ -1713,7 +1759,11 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  list_for_each(cur, &sds_ring->free_list[ring]) {
  rxbuf = list_entry(cur,
  struct netxen_rx_buffer, list);
- netxen_alloc_rx_skb(adapter, rds_ring, rxbuf);
+ /* Copybreak recycles a still-mapped skb. */
+ if (!rxbuf->skb)
+ netxen_alloc_rx_skb(adapter, rds_ring,
+    rxbuf,
+    &sds_ring->napi);
  }
  spin_lock(&rds_ring->lock);
  netxen_merge_rx_buffers(&sds_ring->free_list[ring],
@@ -1721,7 +1771,7 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  spin_unlock(&rds_ring->lock);
  }

- netxen_post_rx_buffers_nodb(adapter, rds_ring);
+ netxen_post_rx_buffers_nodb(adapter, rds_ring, &sds_ring->napi);
  }

  if (count) {
@@ -1828,7 +1878,7 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,
  buffer = list_entry(head->next, struct netxen_rx_buffer, list);

  if (!buffer->skb) {
- if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
+ if (netxen_alloc_rx_skb(adapter, rds_ring, buffer, NULL))
  break;
  }

@@ -1870,7 +1920,8 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,

 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring)
+ struct nx_host_rds_ring *rds_ring,
+ struct napi_struct *napi)
 {
  struct rcv_desc *pdesc;
  struct netxen_rx_buffer *buffer;
@@ -1888,7 +1939,7 @@ netxen_post_rx_buffers_nodb(struct
netxen_adapter *adapter,
  buffer = list_entry(head->next, struct netxen_rx_buffer, list);

  if (!buffer->skb) {
- if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
+ if (netxen_alloc_rx_skb(adapter, rds_ring, buffer, napi))
  break;
  }

-- 
2.55.0
