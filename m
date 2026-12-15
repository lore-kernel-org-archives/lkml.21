Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325144;
	b=qks3MdiGio1wNwo9oQbr4arYy1DqqxVRVmQ2lj7FqMVyjdf610wCpAS4qqF5pa3z8agN
	 dKUf2yDopHm+3ENarD00jxQW8S+X1QXVo5tU+8zZeTRTmy7H8MLPkgVKTdGbEkvcT5bE4
	 WfYqAXrHfkfoUw8NExcu7jsbxRHUa7t3TTqr0dxsHK3Vi32BV1/MVTsPkTY7tno0DhU/e
	 8owvNzPvFGQ5vMJaqzAa8x/kl43tkaMSHNKef2x/p82LKRAfrxyIj0PToDCl+obskGnJG
	 MdoXtkwEyhrifElvvD7OicNmSmh3pMfvGD02bPMYIj3/o96eQSKvRpi3kmhVkaOlkmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pEQJkeVW9NM2eGnDgEPSa+z8q0AHl53DCdqr37oBvHo=;
	b=HO1vse2bkYV6jH4PLncWN9hoVZ+lJ2k6qnLjZKUFiJanK3GXhvbAoDs/ql0wYS+B0ssh
	 IS8ZwxozFMMc7WUL//C+NAq85t6tJWjbvUiVcIMMmMfqsNGqomXoShWH/eelHCwiz+u/h
	 9frRAUBAuUN5x2B+/IwCUaHSssUbkgEe2DxBTCer08kZekOQkkngyTnFVk1oG+kfOB4ZR
	 P01MyRJAsjhTMMB2zzS+W0991GbpFY19j+MJClHAWGBWP+hyCr5QKXB6bN6oU42GQMMDU
	 gdx/nOUVpvD6mOsI3sfNnoWGg2GbbcOyOav0QYOgj/9m+LcH08jmhXwENJLdD1FuDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWpCnP54;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE271606A68B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE271606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWpCnP54
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55725f83eeso68922766b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325142; x=1797929942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pEQJkeVW9NM2eGnDgEPSa+z8q0AHl53DCdqr37oBvHo=;
        b=dWpCnP54UtHVvUvs0J2zKe01cMvobMwKIV7/4Cf7h19ons7LsVLC3ije/zjqAfdSLy
         KhFgaOl+whVB+YMJeAYO3dnY2g0FAVrZ5ztFQ8WvpkV2d8X91LBgGYUlhbgLvtoj2Dum
         cv52eSW+dBrAzsfGF+l4zApVdC3zIGCNalMaQhDIt67C6qu5R4JFVpOkr13+JVahrgdm
         N9wEgVYinJt0iFNbUFX9mxbcvJajQAoIio4TskB3j0H0hUS9PVOZTotbRx9ZEP76XUJ+
         2r22xEn1wHRlZ8e5vVxr1Z3i6mPxNnCpOlmjhSSeKFgbgNHWkWEnGKdApbND8ATe2RzM
         iR+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325142; x=1797929942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pEQJkeVW9NM2eGnDgEPSa+z8q0AHl53DCdqr37oBvHo=;
        b=ZY9gPr6cKsiT03rXZCjNd5zi1jhn+VyLIU2B8RjnjkHHm6QPP/UF0bgnTPX736jURH
         VNkUQlWeSXqgO5hh8uFz+aHeLntym/SRSBa4bqXD+nnkt2jzrHNiG7sxsRdQZvnb6EVk
         l3+ouwwgv5wFuH/b64K4cf05jj6jjRKU4Qv2EX6NRwVl3BBQGlojyYLB2Z1o9uDzjKht
         YVKiFOCA/y5MaZJD39U78csII7ULQCleYI0Ofri35vb6zKd5bm8soJvyzXeNs1mQ39v+
         s27ZCRFdbYVJ7vCSO7LhRxZwj4AD12vLttSBtFgpiERZkpMq8d1lOFJ63Kjm8rNavSQV
         HTJQ==
X-Forwarded-Encrypted: i=1; AL+hErEm/3NaHpL0MJm6OFzBWcmC1D7ox4DX1HqwUtU3PSsMUs4b/I4HHIylaqqKol00CX4gix3Yuh5c111dmD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z82GzhlywLBfCIK464anrp6Si+8uxjmyGrOPcgaK5tKYLzkVsAf
	GD2PbFm8J76l7kH3t+8dRxks5lZaEgJHsVDh2CdCkFipqLENtdN6GCbv
X-Gm-Gg: AZFdTZfg7xqtGT8teXv4yy3g9laYpsgvbs56lm3I/CK2FVvXx0yPQcop/GJms0NDHU7
	E6E8RB1eGXxMfPU6cF5yWu5OeFsPDrl9vgnx694XK1yPO8SS+VVK+iiHolufXZHFRZcF5Pf0Uy5
	2igqhHA+2xsbktBM5pbh5zSTZiFs14UCn7HJVfN2oA9CGfCx4IGzj6tOs4hqslRjYuilvAaNzen
	s6NTU5q73RUJOuej0dzmIlXiV/T5Mg4TdBZOmj+yCq+wDuE8YrI95f9U3RIPjZa/4FsWli70AEQ
	YO1BKelPf8g8yL0kejiTX2a80k1Gom+Ue0N6cxBvZpvxuR342KCltRVKvAx8goD6n79ipbK4440
	y4vLQTaJbSpS42Rk4zk4BacTJ2SN65GiaOow8Kok696QTrSVPAqkLTVuqye9cdPejdEEF5Mqrge
	IcRQZ23o/gAIc7Zfy5QFFbbDrUU9+i7vdi1n/ax93KPGtcegq2lbA3lngaSF/qVfNLVBaWoxWWB
	QCQJE+T3u5jJZjGXtdZehgLP4ezeGg0XiHiWZd0j5Ko2TrSTUUwCYivK/sP3KxDr106C7MRrEYB
	VIOnKizpkiZ+v8Vt+UZwzih7vI41UDumOJrggmN7cqiQdQmysLb/444SKhrV6vU2Pr+FVgcMl//
	u3L8FRnnWi1+LPbR0XjGOmV+0ouqzM9n/8ydGvDZ2
X-Received: by 2002:a17:907:ea8:b0:c55:dc4a:c2c8 with SMTP id a640c23a62f3a-c564b2be5ffmr118299866b.38.1797325142207;
        Tue, 15 Dec 2026 00:59:02 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:59:01 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: netdev@vger.kernel.org,
	manishc@marvell.com,
	rahulv@marvell.com,
	GR-Linux-NIC-Dev@marvell.com
Cc: willemb@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH net-next 6/6] netxen_nic: batch RX free-list removal under rds_ring lock
Date: Tue, 15 Dec 2026 11:59:13 +0300
Message-ID: <20261215085913.21936-7-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215085913.21936-1-GermanAizek@yandex.ru>
References: <20261215085913.21936-1-GermanAizek@yandex.ru>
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

While holding rds_ring->lock, netxen_post_rx_buffers_locked() previously
looped over rds_ring->free_list removing buffers one by one with
list_del(), dirtying prev/next pointers for every descriptor replenished.

Iterate with list_for_each_entry() instead, hoist constant cpu_to_le32()
and ring-mask calculations out of the loop, and detach all posted entries
at once via INIT_LIST_HEAD() (or list_cut_before() on partial fill).
Also unify netxen_post_rx_buffers() on top of
netxen_post_rx_buffers_locked() and replace list_for_each()+list_entry()
with list_for_each_entry() in netxen_process_rcv_ring().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (8s iperf3 + 40-packet ping, back-to-back A/B vs P1-P5):

  Test (eth2 -> 192.168.5.1)    Before (P1-P5)       After (P1-P6)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg      0.408/0.513 ms       0.380/0.507 ms
  iperf3 TX 1 stream (run1/run2) 661 / 725 Mbps       671 / 749 Mbps
  iperf3 RX 1 stream (run1/run2) 607 / 423 Mbps       632 / 604 Mbps
  iperf3 TX 4 streams (run1)     909 Mbps             914 Mbps
  iperf3 RX 4 streams (run2)     664 Mbps             667 Mbps

Full series (10s): Stock TX4 904 Mbps (391 retr) -> P1-P6 934 Mbps
(2 retr), RX4 655 (P1-P4) -> 673 Mbps, ping mdev 0.050 -> 0.037 ms.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 116 +++++++-----------
 1 file changed, 44 insertions(+), 72 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 3779bf38c66d..d848d57df9fc 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,7 +28,7 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];
 
 #define NETXEN_NIC_XDMA_RESET 0x8000ff
 
-static void
+static int
 netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
 			      struct nx_host_rds_ring *rds_ring);
 static void
@@ -1646,8 +1646,6 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 {
 	struct netxen_adapter *adapter = sds_ring->adapter;
 
-	struct list_head *cur;
-
 	struct status_desc *desc;
 	struct netxen_rx_buffer *rxbuf;
 
@@ -1709,11 +1707,9 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 			&adapter->recv_ctx.rds_rings[ring];
 
 		if (!list_empty(&sds_ring->free_list[ring])) {
-			list_for_each(cur, &sds_ring->free_list[ring]) {
-				rxbuf = list_entry(cur,
-						struct netxen_rx_buffer, list);
+			list_for_each_entry(rxbuf, &sds_ring->free_list[ring],
+					    list)
 				netxen_alloc_rx_skb(adapter, rds_ring, rxbuf);
-			}
 			spin_lock(&rds_ring->lock);
 			netxen_merge_rx_buffers(&sds_ring->free_list[ring],
 						&rds_ring->free_list);
@@ -1805,101 +1801,77 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 	return done;
 }
 
-void
-netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
-	struct nx_host_rds_ring *rds_ring)
+static int
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+			      struct nx_host_rds_ring *rds_ring)
 {
 	struct rcv_desc *pdesc;
 	struct netxen_rx_buffer *buffer;
 	int producer, count = 0;
-	netxen_ctx_msg msg = 0;
 	struct list_head *head;
+	__le32 dma_size;
+	u32 mask;
 
 	producer = rds_ring->producer;
-
 	head = &rds_ring->free_list;
-	while (!list_empty(head)) {
-
-		buffer = list_entry(head->next, struct netxen_rx_buffer, list);
+	dma_size = cpu_to_le32(rds_ring->dma_size);
+	mask = rds_ring->num_desc - 1;
 
+	list_for_each_entry(buffer, head, list) {
 		if (!buffer->skb) {
 			if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
 				break;
 		}
 
 		count++;
-		list_del(&buffer->list);
 
 		/* make a rcv descriptor  */
 		pdesc = &rds_ring->desc_head[producer];
-		pdesc->addr_buffer = cpu_to_le64(buffer->dma);
 		pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
-		pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
+		pdesc->buffer_length = dma_size;
+		pdesc->addr_buffer = cpu_to_le64(buffer->dma);
 
-		producer = get_next_index(producer, rds_ring->num_desc);
+		producer = (producer + 1) & mask;
 	}
 
 	if (count) {
+		if (list_entry_is_head(buffer, head, list)) {
+			INIT_LIST_HEAD(head);
+		} else {
+			LIST_HEAD(done);
+
+			list_cut_before(&done, head, &buffer->list);
+		}
 		rds_ring->producer = producer;
 		NXWRIO(adapter, rds_ring->crb_rcv_producer,
-				(producer-1) & (rds_ring->num_desc-1));
-
-		if (NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
-			/*
-			 * Write a doorbell msg to tell phanmon of change in
-			 * receive ring producer
-			 * Only for firmware version < 4.0.0
-			 */
-			netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
-			netxen_set_msg_privid(msg);
-			netxen_set_msg_count(msg,
-					     ((producer - 1) &
-					      (rds_ring->num_desc - 1)));
-			netxen_set_msg_ctxid(msg, adapter->portnum);
-			netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
-			NXWRIO(adapter, DB_NORMALIZE(adapter,
-					NETXEN_RCV_PRODUCER_OFFSET), msg);
-		}
+		       (producer - 1) & mask);
 	}
+
+	return count;
 }
 
-static void
-netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
-			      struct nx_host_rds_ring *rds_ring)
+void
+netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
+		       struct nx_host_rds_ring *rds_ring)
 {
-	struct rcv_desc *pdesc;
-	struct netxen_rx_buffer *buffer;
-	int producer, count = 0;
-	struct list_head *head;
-
-	producer = rds_ring->producer;
-
-	head = &rds_ring->free_list;
-	while (!list_empty(head)) {
-
-		buffer = list_entry(head->next, struct netxen_rx_buffer, list);
-
-		if (!buffer->skb) {
-			if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
-				break;
-		}
-
-		count++;
-		list_del(&buffer->list);
-
-		/* make a rcv descriptor  */
-		pdesc = &rds_ring->desc_head[producer];
-		pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
-		pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
-		pdesc->addr_buffer = cpu_to_le64(buffer->dma);
-
-		producer = get_next_index(producer, rds_ring->num_desc);
-	}
+	netxen_ctx_msg msg = 0;
 
-	if (count) {
-		rds_ring->producer = producer;
-		NXWRIO(adapter, rds_ring->crb_rcv_producer,
-				(producer - 1) & (rds_ring->num_desc - 1));
+	if (netxen_post_rx_buffers_locked(adapter, rds_ring) &&
+	    NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
+		u32 last_prod = (rds_ring->producer - 1) &
+				(rds_ring->num_desc - 1);
+		/*
+		 * Write a doorbell msg to tell phanmon of change in
+		 * receive ring producer
+		 * Only for firmware version < 4.0.0
+		 */
+		netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
+		netxen_set_msg_privid(msg);
+		netxen_set_msg_count(msg, last_prod);
+		netxen_set_msg_ctxid(msg, adapter->portnum);
+		netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
+		NXWRIO(adapter,
+		       DB_NORMALIZE(adapter, NETXEN_RCV_PRODUCER_OFFSET), msg);
 	}
 }
 
-- 
2.55.0

