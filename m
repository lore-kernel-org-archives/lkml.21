Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684986;
	b=tLgUrlRzuKe9BTZdNvdPeo/qagioBn2206IJ7jJBqUCyIsLctTR03TYPRR5EHVSnqjen
	 noOoqvLLGiZheJNNJPGY4rlK1n48Vn5DwYdqo/CDuns9H5fhr3fxrdmhDCpkd0y7XFw7R
	 4xlLibU26Dyah7LuPvsz4Z9QuSrCC3CJHKHFb9q8nEZOxvgprk5s2x5NrTHyRHMbbxTXA
	 l4dW8YPRTy5FlMPDwue4RRX+FbstU8Hb+KQQKcYAMj3DXv8Qf4XD7YlG8BW1ZKYFfgpDQ
	 T2aNBNmH4fqHbsGQhN3Ai2S9Pd9P7L8PSJcQ+OdPdIvLbqSO7xO0mKOBZfRiBSubA2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
	b=0xdlyJ9KCYrGAXc+tg/jU4QC9rvSvOi/Lufp1OueRpnon7qGnJ7qF5AyqHSQbzlfIZrU
	 dbgVWH+DAyg2lWfO6mi543bw2/lhP7J0FmJMDoR2Lbkv6nlxRBokl7XIG/Yq9crwnD9pL
	 Mqaxqo3Ki1bjwGO3mU2iGUjHlcEZfLO9HmNLNL4pWiusC9+t7PMoTBgVV0aE4nXIWn4V6
	 L7rTrOW5Ai1Xu166lFnqxA+FI0jP0r5kQB5eGBX89ShHFGpfvn+1xWSIhFh9hWa5ew7Db
	 1moeLtebXRXFhKsD89Z5ncQttplQvSPAIeeB16QtvHw8hg+jC1UH2OVZxjq5eLsHSAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJa4xlzE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FC2606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FC2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bJa4xlzE
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4381063a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:09:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684984; cv=none;
        d=google.com; s=arc-20260327;
        b=SLerW1JcP/dbXIpvwlUSRHBcwyJye0UgBXKuj0NP0eQmDEvhkRXwGZ8ChKw/a73+tg
         4yJS6SmslkdFxlEieZXgPZEzxPaRznki6d+lAsKJ+l9XrgzAJz3VAA6iXs/ey0X0KxZG
         La0b2jW17DREWexkfNbYpYJixU2jYIJoL+gsgF68cRhzJnFquwm+aEvYktJx1QeTSSIM
         3eKklVAtATB/ezXnX9FSn7gJa73XncbzkIL9vwMmUxFoIko5mcSBqgYO/ewzfSfm5sdK
         KJpX/+meHK9zZHHklGPsT5Ojg3wnAu7wmDIqaeAPYlCbu/7GzqehRaeOtyglicMkb0Mt
         Crgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
        fh=HnZdIkpMNWNBQ/v7QhStpmcCCfYBaecfzoUdyk3ypMU=;
        b=hHiIFi2XxcxxCD9B+X1GVWlG8ppvciOl4baStUcEpMGw66x2pvU9DLMzZdbajRRFYZ
         fA5vF5lySq8KBWl314XLsZWqj+/4354j9fVVUD7DhkFJ2P4Ge9W+IcmulAUljKMKy4R2
         5kO+sdX0AvDrIzSfv+jN0yTyHhaQ2lMQd8G826STwbN5krVi3XIx+TPNMkv/01rtvFkj
         qf8/ytHniDwxF5zXebYZ26R8mtna1qiiF+Q5QG6vigtObLBCTrMCDih3jOehi7mJPpAE
         F+dposfgKbYlXUFsD6WBkCPXwRQZdo9AliRbY27x8YuUC9bQd6MNQ99SkTfyfvH6DfTC
         xbyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684984; x=1797289784; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
        b=bJa4xlzEctUVVafWYyi6ja0Obsi7u2KRTUf0iDCYvdoGMnjcoTy4sj+mK0H6DR15k7
         HXPLAiApT2f4bl0nEUAmVbrShqdvsglw0xPhnCG41MTjoRIV+lauMcgGgSh8WQMB+JO3
         GBfLq9N8AcE2RjPUfslQCDmjVna8AOkhRFaG0YsNeckhbuZOYpt6tcXyI6M/A0Jh6d6z
         Os23nNINfo2DxlBFz2j+WcaIzxwtM6FzV2b/LmDgv89SIfAsTm56zUNE08H+0YgQfFQa
         seXCe3AF33VUGQdEDtt8Muk4Yacwt2ltlxPU3vDy+U3vVJwRYWmt10ehAN88TMB8ZRgr
         MCkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684984; x=1797289784;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0PVVB49fHCEgGRASFA1bekKgwGoMCGmeuXDfdKGqGQ=;
        b=RVnEoNM2xM22ekHIkYR219zyjUDPV91l47dKUYy9pFxjB6CaPSQ6mziaVbKBJHlzBn
         C4gaevUQqUNR48nfp79PtAhKvCgbkkQnq9PGMKrtV55dX1l+2JjiGVKyqwH6LYvttTal
         IwEU0URbMUg8ft+ULnAOaM3vq24M/wGAx1FdCnlc1lDynJfXd3dq+ShXWiPyARNwMyJm
         pElUphQXmS5/qZOmrwBwWqqQ39956Jl2eMhljfpdu09rPwNaApLBMNY2ZFzZ7YGi1GTx
         PPPcJDw1AwDmAYkWkig4N8pEyt9ihYInIsILzHFwJ7dj5XcJWNq6QFq9DvEZLCFtT194
         U+Mg==
X-Forwarded-Encrypted: i=1; AL+hErHD8iOSRlY/IgqWaHLyaWsjx0POhFikJZsBP89P8tGPtXxgSW0Z2+6oUmDB5V2ifFbhdvMtPBm6cDDfFyA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlvWiCVUkQhJqd6vVpOy20qIEDJafexwDqW1AKQuOhA+gmx3EQ
	vI+6UlM6AHOgqyqFLpmSoqNSD4L/gkXfvXBzvnopbhNDjYxHL2WIao/BOEqcynMkn3+rNyNABRo
	bScq168HrhRBX+znZw1ehLFxsiNPQQ4k=
X-Gm-Gg: AZFdTZfJZacohjilyfTE3gPqCzIUaHcqF4hsyE6JyTNCvlNbieHWS1xtv0EJC3X0guF
	hHYQG5DCLMe3Xo0ZpRwllN1yZCmSFe2N64uiPtTppJcdFwFLAgRd8vqf2F0tSqEnk+CTUeFzDFl
	xQlPd32P/9/4r1lqCkBV83kkM6iz1BjG1qh9mpnPfEgWq5oz8Gjq6rhtNxrZhnJ25gkXyns3x5b
	KsRYuZtznT/7DwZOIsnbJyFSQDUrlhD04LuUEn2JN5eNTfJ6Axge4NaO+gw4zhaGIZiTMRKu3aP
	VJtoG7urOAiUkgHh/jL6WkD3TO9TEv2OK6/wkJdn7jY5I40xZVgdsDLs9h6zgpM++DypxbXvrNO
	cSzN4Ku07CUwGqe5XVSvMUUYQ5hcJ7W3S7itxKDQStQFc7y+muavUxE4K5tVVoZRFlGxv0f4A/P
	T8ga+vMIxYceVT4+KNw6RaVEMOVjIebNtCkG0UMw8y5FAbBXHY
X-Received: by 2002:a05:6402:42c6:b0:6b2:2339:370d with SMTP id
 4fb4d7f45d1cf-6bcc1163ab9mr6462845a12.39.1796684984040; Mon, 07 Dec 2026
 15:09:44 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:10:07 +0300
X-Gm-Features: Aa3M54okb_t5znIZr7S75YxM6GB-KSuN0k6FardWuIJvrf7C57RWWLnV1D-AtmU
Message-ID: <CAMnMt5aTbdw7zsVL5AFTFnjua7b40trK0Eo=b79Z2BQvs6_uCg@mail.gmail.com>
Subject: [PATCH v2 2/6] netxen_nic: use napi_alloc_skb, rx_copybreak, and
 descriptor prefetching
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From a8ec122ab3eb57e15dca173150ac5f6f297f7384 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:52 +0300
Subject: [PATCH v2 2/6] netxen_nic: use napi_alloc_skb, rx_copybreak, and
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
