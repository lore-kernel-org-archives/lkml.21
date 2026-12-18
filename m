Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564532;
	b=MJ1oz/LVE2qxDkr/qA+eBnNfcwiLG0NCWbSElU088G+YEYgzstPdpcLQ49SGFQo9Gd/E
	 ja8GU6A2VmC55wtUPf+duL2a9qmJWTA5H+IzJ4qO1AXkN5JhxzYWfqIByL89C3MNHTce8
	 lggqAogiRdge/SB/IhY9vem5vUH5Q1ukRlehuKhpDtqsc1eW7CRVcOSSGIsbT280YmMm7
	 j7ZXk0ioQv8NqINlMIk+3Lo7ya632q9FWJX3zbrJOshqGtPferglgBGBw/uEeSCERFAsE
	 89VtQPGA39Upo3pdFuWmKmnDDVCg3glv993tN2a1pZYnJHtJO0Uo9sN6fQGJ8V5iU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4+rQn+ney4Z6APB/7qKOpIOLEZWn2di421rNKoZNT3w=;
	b=mqjSZzmBY5hckvyQofugzOpKv440XBr0wFBMzM8gak1XvjxF2B6O0f6vAsGep7V2FrhW
	 8MNXDwTNn+EJp97Oh2/KzObSsT9Nl0AhyLU5zIK39GXoctTSWstO8sKoomU3+e9pa9C8v
	 OsDJJNj/VHuHnzCiTGRCEU6USF+zfvODEQFRdBvoKF5MCofs8A+lvIwMpoLe3G2rvurH/
	 H8ik5YUWMAS1cfdcrVMow3Q9al9oBUyj2vmf4f/3TcDA5PZ4VeivluRPIfNkJJBabZzDW
	 o6m5Ofza1M4qcCcq1S0CmujYp3Af1b0lXuyYH8TY3wwTe7Kv/qQPpHlYcXuboc/ixcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EfJ/XUHy";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C8D60A261D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C8D60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EfJ/XUHy
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1659617a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564530; x=1798169330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+rQn+ney4Z6APB/7qKOpIOLEZWn2di421rNKoZNT3w=;
        b=EfJ/XUHyD2wOdE2OeMg4AVU9exTSPkuoiSotKNTHWrmC3J8G3kTVBLKgGJGbpmAgVq
         7OtR3W2K+GGiQLPBbR4pBGo2vWIJgfsAdyzFDyOnjVSHn4r3cix4wv6jw556hm0yZHQY
         MG9lhsSoD8xKrD9iI7voulMVk3xrepE6xzPm2A3rSh9It2iVp4N8Y/FZjkFaqgp91U30
         1kkOCaAxFKgLYB80KN96evgrO81OO7/+7d4qBQefB78wwua+FNEGhejO+UxSExh6YIfx
         fkmQ7+4SpU9g0xWOw9f4KBCWGy0RqHReWL0EZD6gVi7ydKxqKr8Uz7HbUCml06o6ESsW
         J9Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564530; x=1798169330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4+rQn+ney4Z6APB/7qKOpIOLEZWn2di421rNKoZNT3w=;
        b=zhx5U1+iNBh7TqEK9qoOpImp/zGQtJZZe9v+IJZGZzb1L3+sOwB8hIIlLToEBD7H/H
         mmlvVEjizCx3O/0GtII2TGybvvvoto5XVEYSBDEK8S+1NhEaojPxtabLdQsFxNkFFIYX
         4sNviJetzBaOQO04dIhGHuvDjP9tEEl1FEiEPkFBo7JdQUOc7QFuXknH59hiYVgl7NuI
         1AWy/VnBNnQYx6m7lLRjEPNZOqiV+6sKQIoWbbumVvoPFhUdsvTXffIGboJCkIrvp0IE
         E0UUP7k93Hvx5FEtCOwz7+awId9xwKMDPQAvsSRz6D9bDDShIjWsUYOsi2Fu3z7g1SuZ
         +5Ig==
X-Forwarded-Encrypted: i=1; AL+hErHlyqOgMwp9mvG2PSV7Aw1vMqMbsDSyhNcsFFC5bqZEoA2iLeoUDWr3FD5wFVIWYEeVMnGYw6NCRjVqe0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc66YSfu2xRmR58g4iPkMcFqDiAhnNOfV8bXaRbdWWrB/rVDTc
	Kd5gIU5IMoYuGM9VB90bNZgpXrCZIQwLOdVXu3Bui5RLgZ7yj9rxmgvY
X-Gm-Gg: AZFdTZfTdwrHWAXCZ3pRqJhqtXJ0I5Ry8p7+txfViPOpBlsli8tPFpYlHsnwnSFhiiY
	qZIJhRKTRkeVllhii3rozuh+CeGx9ccy7lQCgYZkbpuGUf/cybErGpZoHkx1+0CAhTmw29E7DsW
	MGUiWSXX7b6bR/lIs42w/OJJSW8J86mHyI4y2mF6HDKIXW4hqMYggLSlvjH8IM8zurLu68R9KUo
	jiCPAM4loRnqxlj80z69LtVXm1FcMyBUon0cl7JPCO0buELqwzfR1b5T1c91uw5z05fT4an75hq
	DBAYwQe9ArMP4I0QIUT4ALpsgd8fAIErsBAR0VLQO9kJNLQ1Uc4q5TvgC3eGCrfjijFchOgWDkj
	JXxUc2JnV5T3d6XQugW8EgcX/bchDr44cdVwf4WvNcCaVUhbdlqKnhD6HaWOkppsx9JQYmwIJ39
	L9enJ+9tY7GRtRLU47+CQVznxO94LryVrI8FBxeEAurg1QhP2i1fiP5OUMGETxZm8fWLjlkHzlF
	CSOE9WCcjR0zWd4/GJUrVjzI9sbiT2ZQx3RVrn/lrR0y4/EeyGty7Uiu1dRxhzq21lREWZ6s1IV
	74AufLQefVZNnZv2ASXSVgW7ZLHN0KfgLiuLuE+ZCeNHJYI1hCyRKVSQoN79u7wRocLqbS85yTp
	UJaf/ccSzk1ZnsvQGfjKFnYaRPkr1/8HG0wfADjL+N47GRtJptie7LSu4s1J3IUq8g7VPvbGuO7
	HEpmaEW+Q=
X-Received: by 2002:a05:6402:42d2:b0:6c8:7d56:a0e3 with SMTP id 4fb4d7f45d1cf-6ccaf498d2fmr296479a12.10.1797564530453;
        Thu, 17 Dec 2026 19:28:50 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c9b89630bcsm2281186a12.23.2026.12.17.19.28.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:28:50 -0800 (PST)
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
Subject: [PATCH net-next v2 6/6] netxen_nic: batch RX free-list removal under rds_ring lock
Date: Fri, 18 Dec 2026 06:29:16 +0300
Message-ID: <20261218032916.44339-7-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218032916.44339-1-GermanAizek@yandex.ru>
References: <20261218032916.44339-1-GermanAizek@yandex.ru>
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

Clean up and streamline RX buffer posting:
- Rename netxen_post_rx_buffers_locked() to __netxen_post_rx_buffers()
  so the lockless attach caller netxen_post_rx_buffers() can share it
  without a misleading _locked suffix.
- Iterate with list_for_each_entry(), hoist cpu_to_le32(dma_size) out of
  the loop, and detach all posted entries at once via INIT_LIST_HEAD()
  (or WRITE_ONCE(head->next, &buffer->list) on partial fill, avoiding
  stale pointers to a stack-local list head).
- Replace list_for_each() + list_entry() with list_for_each_entry() in
  netxen_process_rcv_ring().

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (8s):
  Before: ping min/avg 0.408/0.513 ms, TX4 909 Mbps, RX4 664 Mbps
  After:  ping min/avg 0.380/0.507 ms, TX4 914 Mbps, RX4 667 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 123 +++++++-----------
 1 file changed, 47 insertions(+), 76 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index ffda9703612d..e1b26297cc08 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,9 +28,9 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];
 
 #define NETXEN_NIC_XDMA_RESET 0x8000ff
 
-static void
-netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
-			      struct nx_host_rds_ring *rds_ring);
+static int
+__netxen_post_rx_buffers(struct netxen_adapter *adapter,
+			 struct nx_host_rds_ring *rds_ring);
 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
 			    struct nx_host_rds_ring *rds_ring);
@@ -1647,8 +1647,6 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
 {
 	struct netxen_adapter *adapter = sds_ring->adapter;
 
-	struct list_head *cur;
-
 	struct status_desc *desc;
 	struct netxen_rx_buffer *rxbuf;
 
@@ -1710,15 +1708,13 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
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
-			netxen_post_rx_buffers_locked(adapter, rds_ring);
+			__netxen_post_rx_buffers(adapter, rds_ring);
 			spin_unlock(&rds_ring->lock);
 		} else {
 			netxen_post_rx_buffers_nodb(adapter, rds_ring);
@@ -1806,101 +1802,76 @@ int netxen_process_cmd_ring(struct netxen_adapter *adapter)
 	return done;
 }
 
-void
-netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
-	struct nx_host_rds_ring *rds_ring)
+static int
+__netxen_post_rx_buffers(struct netxen_adapter *adapter,
+			 struct nx_host_rds_ring *rds_ring)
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
+			WRITE_ONCE(head->next, &buffer->list);
+			buffer->list.prev = head;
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
+	if (__netxen_post_rx_buffers(adapter, rds_ring) &&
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
 
@@ -1914,7 +1885,7 @@ netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
 	if (!spin_trylock(&rds_ring->lock))
 		return;
 
-	netxen_post_rx_buffers_locked(adapter, rds_ring);
+	__netxen_post_rx_buffers(adapter, rds_ring);
 	spin_unlock(&rds_ring->lock);
 }
 
-- 
2.55.0

