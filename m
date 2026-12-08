Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754352;
	b=zYJo818G2FttAl6LYTaKWV+V7PE4YfFIMlYhBzvJWdwSRcdcSHmWdsiot4LsCcPHgF1g
	 /YH+1J+/arIwFye33qZEL/HXMOgs6zj7s9PFNYtYXd2lMn119e/1Hq2bpF1DtoEwu3CdF
	 89xJ17h/LLKxVDvLeYPrJphHjlzoVaI4o+KYi10QaAJz1o9CDPKntipE20ok+aAzFU2jl
	 oiOYJlELPdf/eGsC8GghyIj+mFGeFUIlWR6LAcunARGCKd31LEsuGOPgDlCGUOnw5t4BF
	 VBjtR3JTPfEkoPj28Wz2uruIW7UaSxg+IuLZU2f+ENqhtC6zz5HYO7LvUfL3VP6TwNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
	b=5cRhiyWpjj9iU9XyyTCRHqWgAZXE6x7YMmjwj0EFRi7J15o25w9JQGM2KIjzIlKrytdn
	 VdY6LeU7TtDnNVhMdNIBJ/mPK5itf5NyDr5PkJEV8v+1f68yYOxGsbUdEtugadcd+j5rS
	 i0WgKjmRmeFd8xOldJKyBLD7wpkNJEyBqUmmjAHKwjO42NfBrS0gT1NmMiYpK+N/5mRXk
	 HSWlY5UVkSwDw8fELCAz7U8aM+0hnskf3fjlv/UX91Omi9OS7FtUZkZDmPebD3MO/MZNF
	 8EQbrZK0OEePdxjAep4GTeClQh/1+WR59kpjvCHsUlo1FNt6ZHRncLjSRdwzTOnCMug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLovzUcd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E43606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E43606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLovzUcd
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5572d0ab22so4738866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:25:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754350; cv=none;
        d=google.com; s=arc-20260327;
        b=bi4lmM3d6wdH4bg09jST/aubTRtkQl1SF6jVR8dtiYOAMyN/ioZPgPLvDpICPx+g3x
         1iCryQoVJwTMKYLfKp/PwGmcyuJO9yBLNHhEhObCmPkqillEhOjzDYBxrJEF4dUJEWTn
         kUf/xarz/eIjZkAOO3qhuz1jNzWm5s4qNIPoP+Dvu6LiYwkRZTSHlXSV0TjI8qmBUevi
         l6qmKP+vhPvXvltijRylHQ+GGL09tkYacO9EMgjSZ4+z3UJw1azLwlWwhrBq2dYvhk42
         7cz9Hx3d/Gh+91gA2s7evLpk1LCC4i27mwbKsEEYOHQIyV9uqV7UQ8eiy2PPcwODpngM
         UWdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
        fh=zY5mznY6cITAMJxQuKOJTdqGSNsfv85vMv8yDxplkNI=;
        b=cXPTFqeLBTOdsZFKC5Xbc+nTqGLqxDTh2G2Z1AbktTqgcxPXC7WNGz3DUZnYpm1z2b
         FBJdiodpBqga3GJp1dnDKLkTd780/oC4kztvO/YxQSN/ixaFgJf7nCgbQa9uNqGEWyse
         RWQuPxqLufBAtSUVlSkHSIfYU/VLFx5PVkP6Ho9/Ir1jHWE01VPuGqdrGWvuvgYAgw0x
         3tSt/VL7cbKltnE0kCRWPViIN5Dscm6Xb7eiL9Z9vQ4qOldIwr6dJZ+9EG53FRaCxJGS
         +61ZUISV5RVQhg4poSWrfRX2mVIbwQubE04sUjpxKyrJN1CxegLpn4x0ji1UnC0L9/zK
         EMpg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754350; x=1797359150; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
        b=SLovzUcd8QuQmgzjv9UYcCvabojd88gUsbva3UHUN+iGICx6wCo8/j/CIce4FECYcH
         DsyNBjilXDsrHFJAEHYZ1y9e2Kqj7/AL0AtxqCD+sAfIxj9UAaZjeoc9F5GKD00Af0MS
         IaAdtNbSftJgKasylYFXlNYcEvyQhJbAZ3cCDCs64BG34h0v9xCS2uCcgDAcznLtN7zc
         itB914XH0rEyhZQ/d82bt0aMCXt4W3er8TXFwJoVaM8+y2qL4itiFfYMtAjXA06a2YXZ
         UfY8ZDuhjx2vUca+nL5dKaAqzWiwLwi02+b+D0zTriDzHfAR3eYluUJ6xmNE/Jvh+UeI
         tznw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754350; x=1797359150;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNEQ8jz7KHzYz/VIbz7jZ2+hcAzsoZ88BHbgZZyDZQ4=;
        b=ApJMp2b9h8/zH891PcIdRrNXp2eLfXo8IPx8G66AeZgYVr8qIhBESJEDbsklYJpScV
         qkOcFI+O+ctOsQuaZdBC9wttUujY/+GlyFtFDqKLShVegGPF65Zmizxm0h762x3ziXjS
         sjpZIWXbjnYl37vLxIfuP6i/VGxksK0CDVu88JjNHxZCGs18OJF9Gf4yVuAreehYDfoQ
         /lTd8XvVzKMD7s5phHFHFQFttrY9iJKPUAIxu3m1a94RjeE8Qx1zuOmHZ1CnsyWqZ23Y
         4ZfCHpq9v/RovxmEDAozl9m7SMVwYZ7kuVoqv8ZimNl7d7kQIfO7PyTr8zzF2P6DZ2cs
         nEVg==
X-Forwarded-Encrypted: i=1; AL+hErH/dtRD4ut5V9f15U8epKm6vaqWZdDHFcwJbu4BKtv3z3ej25xKbqUjdpHHj4+0COWKkDHqQH4kBOvDUII=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdZTEb0648oxWIBjSmZiEJ/RU3nhBzW8GonXe8vwyiikSRfNRr
	AjW2j7JTWMH+A0yowiP2IMjDBmuBw2pDV0A8qg9wLaTgWnK4d9lQmJbBJc9YjgESAMypvxMb9P/
	FrOuTcMSwEH33+5Nnt/nkWajY9YjwULI=
X-Gm-Gg: AZFdTZfiOblbOz6w8ACYRS81MCrK61ghTJBPTW0rSDzoJR8atyQU9vP2nvuv7jst6qk
	Xu/ivL1TXKTUankkPsiBy9AAsqWndEShhaLls0ZPIEFnbRqyj0IoxMMYul0svvB6Pu0ZeLyuxZf
	GR1jxtgjZ8TqmokQFM+EK1g9M/CpdyBOXYeeAHYutg9YNMz7zZTbgCJjK2BPBc3YfN30wMzPT2G
	p/95GU2rwF85zXKJmWkIHWqApK5ZYwwUKV3YlmXVA4jPs0qMX6YuQRljI0f2H9uWvaa0/c6fyIe
	Lvt5G1qUq7U2tTijcLfOgyL7Cofht9dLUTFG3nTYoMSA1T8pHkR9i9Iiaei7ClYCYTun9yoJMB5
	O5YlmCO5Se99Jww4YZio2lVbxrHRa3lLKexK8aT/MPaZlQKiwYmDoYfq6XD3Cm6F88J0khca2XK
	Ny1JWz8qaJlx6jSmimr7QJJl1PHqwnqd2k9P360OB0dyel93P9
X-Received: by 2002:a05:6402:4506:b0:6bd:5e2e:7b40 with SMTP id
 4fb4d7f45d1cf-6bd5e2e82a3mr2766036a12.8.1796754350060; Tue, 08 Dec 2026
 10:25:50 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:26:13 +0300
X-Gm-Features: Aa3M54pzf0nOfAzD4ZyZsxWeglZR0ozGrR2FTVsxFC8PoHlLZ2hxGqpxcFcCFZY
Message-ID: <CAMnMt5YBtp1=C1b0E7UOSmTPGxmMFN+TR5zzxedin+2YO38g_w@mail.gmail.com>
Subject: [PATCH 6/6] netxen_nic: batch RX free-list removal under rds_ring lock
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 04c355f15da0f18f5a6a05f66df24aaf9b027cb3 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 20:24:15 +0300
Subject: [PATCH 6/6] netxen_nic: batch RX free-list removal under rds_ring
 lock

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

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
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
@@ -1646,8 +1646,6 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
 {
  struct netxen_adapter *adapter = sds_ring->adapter;

- struct list_head *cur;
-
  struct status_desc *desc;
  struct netxen_rx_buffer *rxbuf;

@@ -1709,11 +1707,9 @@ netxen_process_rcv_ring(struct nx_host_sds_ring
*sds_ring, int max)
  &adapter->recv_ctx.rds_rings[ring];

  if (!list_empty(&sds_ring->free_list[ring])) {
- list_for_each(cur, &sds_ring->free_list[ring]) {
- rxbuf = list_entry(cur,
- struct netxen_rx_buffer, list);
+ list_for_each_entry(rxbuf, &sds_ring->free_list[ring],
+    list)
  netxen_alloc_rx_skb(adapter, rds_ring, rxbuf);
- }
  spin_lock(&rds_ring->lock);
  netxen_merge_rx_buffers(&sds_ring->free_list[ring],
  &rds_ring->free_list);
@@ -1805,101 +1801,77 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  return done;
 }

-void
-netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
- struct nx_host_rds_ring *rds_ring)
+static int
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+      struct nx_host_rds_ring *rds_ring)
 {
  struct rcv_desc *pdesc;
  struct netxen_rx_buffer *buffer;
  int producer, count = 0;
- netxen_ctx_msg msg = 0;
  struct list_head *head;
+ __le32 dma_size;
+ u32 mask;

  producer = rds_ring->producer;
-
  head = &rds_ring->free_list;
- while (!list_empty(head)) {
-
- buffer = list_entry(head->next, struct netxen_rx_buffer, list);
+ dma_size = cpu_to_le32(rds_ring->dma_size);
+ mask = rds_ring->num_desc - 1;

+ list_for_each_entry(buffer, head, list) {
  if (!buffer->skb) {
  if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
  break;
  }

  count++;
- list_del(&buffer->list);

  /* make a rcv descriptor  */
  pdesc = &rds_ring->desc_head[producer];
- pdesc->addr_buffer = cpu_to_le64(buffer->dma);
  pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
- pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
+ pdesc->buffer_length = dma_size;
+ pdesc->addr_buffer = cpu_to_le64(buffer->dma);

- producer = get_next_index(producer, rds_ring->num_desc);
+ producer = (producer + 1) & mask;
  }

  if (count) {
+ if (list_entry_is_head(buffer, head, list)) {
+ INIT_LIST_HEAD(head);
+ } else {
+ LIST_HEAD(done);
+
+ list_cut_before(&done, head, &buffer->list);
+ }
  rds_ring->producer = producer;
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
- (producer-1) & (rds_ring->num_desc-1));
-
- if (NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
- /*
- * Write a doorbell msg to tell phanmon of change in
- * receive ring producer
- * Only for firmware version < 4.0.0
- */
- netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
- netxen_set_msg_privid(msg);
- netxen_set_msg_count(msg,
-     ((producer - 1) &
-      (rds_ring->num_desc - 1)));
- netxen_set_msg_ctxid(msg, adapter->portnum);
- netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
- NXWRIO(adapter, DB_NORMALIZE(adapter,
- NETXEN_RCV_PRODUCER_OFFSET), msg);
- }
+       (producer - 1) & mask);
  }
+
+ return count;
 }

-static void
-netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
-      struct nx_host_rds_ring *rds_ring)
+void
+netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
+       struct nx_host_rds_ring *rds_ring)
 {
- struct rcv_desc *pdesc;
- struct netxen_rx_buffer *buffer;
- int producer, count = 0;
- struct list_head *head;
-
- producer = rds_ring->producer;
-
- head = &rds_ring->free_list;
- while (!list_empty(head)) {
-
- buffer = list_entry(head->next, struct netxen_rx_buffer, list);
-
- if (!buffer->skb) {
- if (netxen_alloc_rx_skb(adapter, rds_ring, buffer))
- break;
- }
-
- count++;
- list_del(&buffer->list);
-
- /* make a rcv descriptor  */
- pdesc = &rds_ring->desc_head[producer];
- pdesc->reference_handle = cpu_to_le16(buffer->ref_handle);
- pdesc->buffer_length = cpu_to_le32(rds_ring->dma_size);
- pdesc->addr_buffer = cpu_to_le64(buffer->dma);
-
- producer = get_next_index(producer, rds_ring->num_desc);
- }
+ netxen_ctx_msg msg = 0;

- if (count) {
- rds_ring->producer = producer;
- NXWRIO(adapter, rds_ring->crb_rcv_producer,
- (producer - 1) & (rds_ring->num_desc - 1));
+ if (netxen_post_rx_buffers_locked(adapter, rds_ring) &&
+    NX_IS_REVISION_P2(adapter->ahw.revision_id)) {
+ u32 last_prod = (rds_ring->producer - 1) &
+ (rds_ring->num_desc - 1);
+ /*
+ * Write a doorbell msg to tell phanmon of change in
+ * receive ring producer
+ * Only for firmware version < 4.0.0
+ */
+ netxen_set_msg_peg_id(msg, NETXEN_RCV_PEG_DB_ID);
+ netxen_set_msg_privid(msg);
+ netxen_set_msg_count(msg, last_prod);
+ netxen_set_msg_ctxid(msg, adapter->portnum);
+ netxen_set_msg_opcode(msg, NETXEN_RCV_PRODUCER(ringid));
+ NXWRIO(adapter,
+       DB_NORMALIZE(adapter, NETXEN_RCV_PRODUCER_OFFSET), msg);
  }
 }

-- 
2.55.0
