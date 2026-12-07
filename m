Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684955;
	b=gN7o+OxO72XXQOaNlBM7bnpyHZmD27knJ9ydHOqHScTDkyIAejNgOOm58SaQhw8Q97yE
	 z7XJP5CNCLMy3b6MlY6ALdWIJnrByLQkCny5V1luGir+7jMjeIdQ6E9T6FcL4JiH0A67C
	 PpSON6ClQdhpGApheDVsEnz8HbdEieWMSGbGS7kXXus27TN6HKyLhTbaWwwVGHhVpE7x+
	 j7t51C6FNLQCX8Qsd9ey1TjO365X0GzNbwSUFBUFdIY4cONb0Pf0dwxDAG7d9GIdqc84e
	 Jy454OHZmv/hq62CMB6uu5NyT/NNHGBJ7uLk6g7aQbrULkLu9UaTrDUsiuzbnL9tGzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
	b=lK77rHG15Vi5TjZDvKRyfFvvhjTaW/LIcUpL82qa2+Qcm+VXhOMdzoGYDNqXc8L3tI+k
	 xGUWtH4+WgNkL22zh6Z99Ux7G1Pc2mnzTwc8t8bc03QjB/FPFK5gutCYhPi9+K2SMzkRF
	 vbiGqN7plfLmW4H2dweGXLcblmSrQiumVPYUxBDUTdQrzFq6rv/t8omh2R4Gm4bw2Noi5
	 C2uGAR0a1j9gfqv76CGCph/O0dPrs5dYT/Lk8QVTsHlnQCUXA4nBRr3hPidKI0FQ0DD5O
	 jzUjDddjTctPKi7JKkrPMME8woFeQYaITWu/7B/0AlnmsUObdEJsOZsWE5XIALZE0Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoFCjtqs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF00A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF00A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JoFCjtqs
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so316782a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:09:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684953; cv=none;
        d=google.com; s=arc-20260327;
        b=nvfFvshCkbU8mdZK01gFL/WC0VhbbCu7xYWH4NckBz+4DutCwEcnEurSzTjWdegRMz
         q5jaoulX8tSv2/CQi257o3tKb/mBS+wI11saHLUaJSDuwcelQuRfsrN0R0oqfjxV2p7Y
         c16kC2M51DxRIwe2a08X3L8Wka0aouTKlWuT3IoS58v4NYl+ybtOHHP1qdtvfgBNH9be
         YPK0+RcnTp+m+V0v4aWnC20toxtwADx5zHDJrXj4KtzEnPfBxslKszmwV7rLKRYCPqLe
         rEhlKLiwwtQurDVkunteukEhnK8QN2bM3e6myqq0zsyBj5WbAmW/XGlga58T4nc6J1dM
         DWdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
        fh=fFulkPhjmt4ZPxhTVNj/xFAsCYMW6aAZGIU7tGY0TZU=;
        b=nkbRXAhUmZsFhSU8wEmUS0aOFy5cY3M6VYDEK1yWIo+BCXP4QdUi8uWYqqdiXNj/zV
         si+gRVCdg0VeOCUh1U5lEXHb5otfqjsrRMhzbMUchB9/pyajSjrTg3vWVR9DzwgwbfZ0
         ach8//gbZGVLTU8idbOhX443kTXnAFWea7Tc9pWMuRJdo8aHYllZPpmb/U1yx0zTRzoS
         I6x994xzfMvvg3XIdb+7C309llQrH+dVg/OeYxvO0GFT566RSZpRHRLPZC8rVKlwWkGV
         fsnieCIOoXN1C5MEfyiyCztiPxdD2EsmzG+ZUSYa8IHQmZ2FCFONbkIW/t+0gVjzM5bK
         EGGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684953; x=1797289753; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
        b=JoFCjtqsrbDnZjHSPJK7t98n7ozC/YS6zQETrBvxzsN9l9yrJUl7zQU4aulSb6hpet
         mdlVONe+stji750yUJEnFofAdrQdPJ4IGejL7uW8dt+zZCI3rwif82Eibojixj2WyL97
         iiVsnET+x87oPBKC0/79j7tDVN0X1d82B9R8LlzLNJ5ms9V/agejh6713vvo30ssO6bc
         ZGjkEuZU0x6T1Szt6CjY6kgJhqT+e34adofiSZH+ZgJpU2YbsDNA7M5lS9KKUX4uov0i
         fac+6n3qtIW6NcFC1v5ceM3UApME+DRxpzqB4TUFFvOKxQKqEwJ5CKiIAxAm/GybTRBE
         FewA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684953; x=1797289753;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+nYXnY0LolBgNzo7GL1eWIU1MbfYcPeRevwT7voEXl4=;
        b=hDkrPteUZOyaE7OQYI/4kkNO4p1aBUGjuVvAtGoUFYrVTM3x1+9qepEmwisd3hKXT6
         LWwPsKok4VOjx62VJwdgqbEJ9VZlCX0shAC5ppiJCPGxrN/+jlYIwkY9tANXoLYzvDkp
         9cMHbT/4t9dwCdxKIZZ6cPJrCTjHyzieQtjjcOBiQaIbHYerr6TLsfWUtdRPZq9mEyXW
         GrLAusUua7gCLO43ZugYOMD1D7cMz8x8L04TqWUIoQsFzzl+1HknLlt0aPj4vBea2Q/f
         Z3td28WXVQhQoCAq1O2fVLoM0MvD5e2cm+JnF7U7gb3vt+g9uQqS7MkUs4H/g8v3HXef
         P/bA==
X-Forwarded-Encrypted: i=1; AL+hErHC5G5neQaxYf9/+adq6z4+C/35DwXbRtng/46aTd0g/X8cNJCBbkgQZRiOtw4zUlco88I2WK8eBYlzrY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQgPAqFoLe36yuRxK1VMbhABBttPBUpuA7mAY3Cag757A/LwLL
	3d/q0GAp7EO+JI2TJhqaQrgMS/kZ+tXSJQVmcU9zsyYor7AtGFeg8iJxIJM+PPDnwvFi0+b5DvO
	lcdFwFA0UJ0QVaR8/EVEZCelWjeqwoLE=
X-Gm-Gg: AZFdTZew7r4T2bKxeSGzT3avkDkbalHZP4m5RTbqASJqmh1PjOqSGqHx3goTKdwqwqd
	88P82bLNYBDCs4f0DaS10QZyYTICHkwk099EVPHWrku8Sslp+CWj9T9VK9Pv6N6VFEPnlrCDyR/
	UfiweCdVQVkUyMVgs3icxtPg9BOoeaV37yoVhlhxRyUztp7+Fq+tGWoRRgUXsXoBHpogdp9JkEO
	M+TpuqhzqJ2xlVhGcOZ5J2nXZPtAyfB1TWenknRhKqeM00ZY5zyPK2ZshB1lqr7PLYzqbpMQA7d
	fIRqiVh6Gy6rNLvTF0UnYqCarkXetmphkDGh2c1Wxvhu3bZdWVFv9Z1V39Af2FF037NxgMKekKa
	CQvnhh4kVnVrVeskFoiqI4nVbFEs0SgaaClq93woEYUqLX539JYpB8KuVcQHTph6QbItVZ6jO9t
	Li/dZ6gW1MLHX5NRoqhBGO7hYFgaVIitnb5+bjwAdS5IX3b5oK28PllrtdYmOHUGLen1JM1g==
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id
 4fb4d7f45d1cf-6bcc0bf952amr6118887a12.6.1796684953108; Mon, 07 Dec 2026
 15:09:13 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:09:36 +0300
X-Gm-Features: Aa3M54pssPd-4pWckFBWtCldn7klOXjAr9bScaPH3TxpMpYx4-_uCrAa489kZfk
Message-ID: <CAMnMt5a2GwYme9Qi7bd33WhupG5c_+Evjzd8+_q4Ta5Tm+6e2w@mail.gmail.com>
Subject: [PATCH v2 1/6] netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 4514cc7f2bffd3b7b93646c95063d1073cece319 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 6 Dec 2026 22:37:51 +0300
Subject: [PATCH v2 1/6] netxen_nic: add BQL, xmit_more doorbell batching, and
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
