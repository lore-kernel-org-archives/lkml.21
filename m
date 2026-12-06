Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596690;
	b=dZJ8koqTIXr0ecvAyAHQP2CnDyVTQ6ZmdJ/Vhwqgcw8z1jKRvb3HEw6OQCIgPOx/Qe7U
	 Lyfgm+mqZaV4mMpGBC3NyrWTxbYaW3HbBkqo+cQA7shjLNtj87x8uLjsYfzVsNszo+1UA
	 /rRGQbTFJR4x+J1zYnLCiT2tUSWqdkBNB3FJkE+WakLYncUcPz3ZaKhssj9QXO0R8L3FH
	 ebUTS6OR1HAJT0XG5G/xFYkT26kKGsYcYO+KdPF1bVmDrdJeQaIxBmddufFueqvM/Lf7I
	 AJv+6fBg5zhc69cfnfZI0DaGShaxW+B4dFr7Af/RLvA89mWmGA6SvjB9G2lHdSjlGag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=z7po7AUYI5HaVCum8DpvsemodzPy9tZ0i0n1f+kj9TI=;
	b=c/d1ey5AKPAmBCQKwW6D9XekBMwdCaNyUdRjExhsFLJ5B2y+tA37u9pi6T2fFoHoVwVq
	 4w7nN4Eth0KjZtlffxIKg4DKWNOHWXl86TkSoOiiL2HZYASzGM6pEi6QDv2Kq+JtIwTV1
	 AdqlBzOmZe9oOwb92YlT+oLw1wLAUatFlRCI2E91wNakzDK+cNHU7f8kEXDwDMq9HRoDr
	 s0kkrWWTMaCCn6ag9OB+afJmP0LNWt2i3woW2apw3x6oj6QAZNdIAAMo/EQpertWuvzq7
	 iIJ4GgS63ZTpscvUtGkFJPbjYw/gPWRtx2MXUqrsneatHxTpiEX3pqxjNUe5ragd1ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/StYUYQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5180E606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5180E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/StYUYQ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2780368a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:38:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796596689; cv=none;
        d=google.com; s=arc-20260327;
        b=BhMDOcSJ0OnNffmFiAnNQtKqOHaxHEhV+2BEcHVEMYH/1mdrLNWSrEtSu5SXnMuKOO
         gfw6wHqsn1JMu56YR0s3MMU+vR1i7HuF5koyB03l/xOG9A1NAK5enj6oLTAFNqxsPp+v
         p1kWUofqpHbB/KKJuCT+/YhvZXkMPfelEBUAL5ExBG7K8LrubEa3ZkPrwD48ELoiJeAv
         IQ46ivwCOmn2gik1XerNCc0K5IYqSYvUN0UaUdQmZHbO3wj8x5OICQ7C3sGidZsf74VZ
         OqdIAmQoTnaa0GBNciJhNrhSDoJePc339DXaw1pzIGa6h4TjPwnqw/rVRQg6EbSdRZjk
         kKDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=z7po7AUYI5HaVCum8DpvsemodzPy9tZ0i0n1f+kj9TI=;
        fh=ymMnZVYH/6iyhiRl/8a3WNIgU+ojNHtBCPvtwxdtnq0=;
        b=I/0pTmqTE/NEAm8Nu10NYDWzthkAV4yzivVzBAVFJ6ZVtNAvYycum2jiBbDpD3+7th
         CCLC/O6xZr9FEpKKS6JVxEkvpc/Fa3CK4KKQqpVZeLJH7lnkWuwmUm7n5kSIuH/m+c/a
         nVGrh0mdyFxju2P+2EgGR0K4sAt2L5DK0CW6/URdg7SFHKSJBVAkjMUB4Zgh9zd6tVdo
         JWvP3SXaQQUYNTSq064qgXAhDeN1D9AO0YorLNo1Vgr8KqS6GMKGI8UK9sC7XiIGrFGv
         YKPnaA7cuwpMuCMnlIRd19l5MGEQO4cm5B/eR8ldilIuNpmpK2qrI495b9TxOAfPsGtJ
         BU9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596689; x=1797201489; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z7po7AUYI5HaVCum8DpvsemodzPy9tZ0i0n1f+kj9TI=;
        b=u/StYUYQAKTCgf4mpxMtiD0VIv8uCLBtlSyn0nWEO1VJdGjvyPnWL2yHQuNF6ybBMt
         cjsFph7M6LFZ8jRM1EalFcSFV5EqwmDmBBz+AkjVToAscFkOJXQreOKt+VHzfT6y3JTQ
         spMwQVDm1Ca3C4ZpJkfJWfHJrDwsEQzrKivvj+cKwRmzOBIBem27Jy5VyjeKJLsuOnha
         enLxJkxhRnEry55i+MaA9bfBO6WmzVu1umqKoERp04RYievbVde1+2/te9rte4VHdtMP
         kuu6pPF030/u8HEX3PCeZI52Snc995nXvvA4N2Km9VpY06GNVoeUmfZ+IaNIuwPWl8NJ
         Z+Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596689; x=1797201489;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z7po7AUYI5HaVCum8DpvsemodzPy9tZ0i0n1f+kj9TI=;
        b=ak5MVW2RnuQxmc/cuPHX5XmdXnM32UeQrZ429TuamAL0qtIXj9HsdpQi5pKZDoNAzL
         wC70XSyo6CJEMPiwkPm0TxKHKut3eZMk2wgP0Dx46Z7pNXgYAfOQeNgQPAxkGpIr7F5m
         UEh9WSuMtSiqelgwBQd9naoWnsBs7A/wyGJDlMS4PVXp8JweE7aTcVl16A5pbOHfQFtS
         Y6GKREaanxwJJb7kg0RiO/HvBfEaphqfeWzIR+xwRTz78dnOBlmyOU3ImtqfAd3xD03s
         /zOzV1Fz9h+3Y3i3RriNxCTsiwS2uDxSdv/VVK34HxqwGJWuG7vOuRxQDcxEerJMVqXD
         wgNA==
X-Forwarded-Encrypted: i=1; AL+hErFWV6SH6xMAd2Fd7HpZimqNSbKVvv4AxnQr9ZZM9gnYpLbRybUvLGdrvgx3cdN4hmvFUTogBScNYkwyYZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH70TuVhOjet1FhF/4w6yA529vSF1juRMYZgB0qUcvnVT9UuUGF
	Ei5lsihzV/E/PqqAWlMYadkmyn2XXOjbxX/jOCnSDKbwt5KbRVzYvzFQb2X9zH37y8Q2vPIB+nt
	TsQXavXbGI/3oSZUy+mjd4SOZ1jjTkx8=
X-Gm-Gg: AZFdTZcKukXPUI1Gy/FMlMaM/ztiJ9EWIQk4St8dvWV9aQ9X3heKG7Rw9sp1vJgi3V4
	VdBo2I9zhaoWHbhYMr6JF/cn3zSxKbiGV7dF5pbJOcTz+A/I5jkb0plO0kNvUweqBnR/ZDgOQfO
	bs4Wrigjzp2AYgenIv7blq2VLyhzJiEu6bn2b0IxZ86dm4rJNDvQ1Nk23scDBNBY6gJyHcsSYwT
	5gcTSN8HXgQJJQlFdHd7mwZZNgCOMG3AKmUpxsnvqE1XuBAmNZ9/J4wshEtNSMHRIkNXvFyOolN
	JimOHnEYaS/uYYH4un/Za7XN7PgCpw1NDO3tyrMiSmVifggNu2xNEePEMVxsDD9oqAgCmKeeAno
	203iK7PmFseJ30T9b7BrvY49dHtseMXe1HFoD4qywlQev+YURadBqWpf+uNgjSU2S9Qrj0UD4SN
	/N9/aeNmEX5qcKsyGHGS5ODRNwVh5SgQFDaKH1yxbWDVHyk7Ag
X-Received: by 2002:a05:6402:1ec9:b0:6bc:6c5c:c785 with SMTP id
 4fb4d7f45d1cf-6bcc125cbf0mr4287942a12.7.1796596688583; Sun, 06 Dec 2026
 14:38:08 -0800 (PST)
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
Date: Mon, 7 Dec 2026 01:38:30 +0300
X-Gm-Features: Aa3M54rg5fIr-J8VwWas3w0Y8ZeSiVChPUcO0b0Z9L0nLXlLDhdUdo4XYybgxts
Message-ID: <CAMnMt5aPwsqk2S1g67mMqBuMWHpwb9TAJbHdUkY1bWbG66MH4A@mail.gmail.com>
Subject: [PATCH 1/4] netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	GR-Linux-NIC-Dev@marvell.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From 4514cc7f2bffd3b7b93646c95063d1073cece319 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:51 +0300
Subject: [PATCH 1/4] netxen_nic: add BQL, xmit_more doorbell batching, and
 napi_consume_skb

Add Byte Queue Limits (BQL) accounting and netdev_xmit_more() doorbell
batching on the TX path, call skb_tx_timestamp(), and switch TX
completion freeing from dev_kfree_skb_any() to napi_consume_skb()
with the NAPI poll budget.

Also reset the TX queue BQL state in netxen_release_tx_buffers() and
ensure the doorbell is rung whenever available TX descriptors drop to
TX_STOP_THRESH so a stopped queue does not leave descriptors invisible
to the firmware.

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
 drivers/net/ethernet/qlogic/netxen/netxen_nic.h     |  2 +-
 .../net/ethernet/qlogic/netxen/netxen_nic_init.c    | 13 +++++++++++--
 .../net/ethernet/qlogic/netxen/netxen_nic_main.c    | 12 ++++++++++--
 3 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
index 3d36d23df0c6..a8100bf19108 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic.h
@@ -1762,7 +1762,7 @@ void netxen_nic_clear_stats(struct
netxen_adapter *adapter);
 void netxen_watchdog_task(struct work_struct *work);
 void netxen_post_rx_buffers(struct netxen_adapter *adapter, u32 ringid,
  struct nx_host_rds_ring *rds_ring);
-int netxen_process_cmd_ring(struct netxen_adapter *adapter);
+int netxen_process_cmd_ring(struct netxen_adapter *adapter, int budget);
 int netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max);

 void netxen_p3_free_mac_list(struct netxen_adapter *adapter);
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..1f490a2d75a6 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -142,6 +142,9 @@ void netxen_release_tx_buffers(struct
netxen_adapter *adapter)
  cmd_buf++;
  }
  spin_unlock_bh(&adapter->tx_clean_lock);
+
+ if (tx_ring->txq)
+ netdev_tx_reset_queue(tx_ring->txq);
 }

 void netxen_free_sw_resources(struct netxen_adapter *adapter)
@@ -1730,10 +1733,11 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)
 }

 /* Process Command status ring */
-int netxen_process_cmd_ring(struct netxen_adapter *adapter)
+int netxen_process_cmd_ring(struct netxen_adapter *adapter, int budget)
 {
  u32 sw_consumer, hw_consumer;
  int count = 0, i;
+ unsigned int done_pkts = 0, done_bytes = 0;
  struct netxen_cmd_buffer *buffer;
  struct pci_dev *pdev = adapter->pdev;
  struct net_device *netdev = adapter->netdev;
@@ -1762,7 +1766,9 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  }

  adapter->stats.xmitfinished++;
- dev_kfree_skb_any(buffer->skb);
+ done_pkts++;
+ done_bytes += buffer->skb->len;
+ napi_consume_skb(buffer->skb, budget);
  buffer->skb = NULL;
  }

@@ -1771,6 +1777,9 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  break;
  }

+ if (done_pkts)
+ netdev_tx_completed_queue(tx_ring->txq, done_pkts, done_bytes);
+
  tx_ring->sw_consumer = sw_consumer;

  if (count && netif_running(netdev)) {
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index 67d9bf69f8f2..03e20b0defd4 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -2115,7 +2115,15 @@ netxen_nic_xmit_frame(struct sk_buff *skb,
struct net_device *netdev)
  adapter->stats.txbytes += skb->len;
  adapter->stats.xmitcalled++;

- netxen_nic_update_cmd_producer(adapter, tx_ring);
+ skb_tx_timestamp(skb);
+ /*
+ * BQL plus netdev_xmit_more() keep a burst of skbs to a single
+ * doorbell. Always kick when the ring is close to full so a
+ * stopped queue cannot sit on descriptors the firmware has not seen.
+ */
+ if (__netdev_tx_sent_queue(tx_ring->txq, skb->len, netdev_xmit_more()) ||
+    netxen_tx_avail(tx_ring) <= TX_STOP_THRESH)
+ netxen_nic_update_cmd_producer(adapter, tx_ring);

  return NETDEV_TX_OK;

@@ -2343,7 +2351,7 @@ static int netxen_nic_poll(struct napi_struct
*napi, int budget)
  int tx_complete;
  int work_done;

- tx_complete = netxen_process_cmd_ring(adapter);
+ tx_complete = netxen_process_cmd_ring(adapter, budget);

  work_done = netxen_process_rcv_ring(sds_ring, budget);

-- 
2.55.0
