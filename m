Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754289;
	b=pG+jF5aC5vMd0c78LVd4UqgCIuy50hMr/gzOjQBBohnjhpLe7PugMkgkPvTCvZUsEFye
	 dC9mFI8hxEkWaA2SR0i5KBV+QXwBZmWF80JHGwIkyvrVgxIusXfWczHdoFIT8PEygRDgY
	 k+m93xxffH7nYbXOKaI7qPQuf5jX1+50B2qcXvEGR2wkNuDYCVLYks/nsdTwkEdXusIU9
	 b93iyhN4l15S11PIlttLUV58CwoTEoRVSXylMDz8I+J+PTND03xPJ9KQTOoL4LwnDfXeh
	 EJMr9m6yDpI2fqF6qRGvIMWVyVTcVmFpkAgpkc6YmdmdG4xJt4Hj13hf9da0AoLlgUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
	b=jneVM79TuS9kakGtw8W8BdD8vaUs+F6+H5DioQxwvNPw1yjBggbNQgS2Jp0cXn2ys+3a
	 iTn9aJ3rwLDe2XCe86slEIuSwgNfbiwlEB0pbGSK7ADIckllqpSM6M42V7olINV3r/hg0
	 iqQb3HXQXe5YUH7+mRbmBNVZy9KHWX3VGZMR+lJlnf6L5bsfxhU9l4muNfg/tdKv5pO4X
	 c0NUscFcx3gsI2cuD5h32gBQx4IkxXyl2keCcHQ2toCOAdmhwMYiLd+x3MnD9lbIbojE4
	 zi7nIh0k1BaADQ5ZQ1nKpg0z5M52bkBYMX1cdfoEmt6cmmUfo+OFa4E7BPtA/6/jvAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQcDGBIR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53CC606A6A0
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53CC606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQcDGBIR
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso81563a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754283; cv=none;
        d=google.com; s=arc-20260327;
        b=Kwu2fRCQ3MqhjX0s8mOueUDI8hoUezkRvITusp6lWYtOourMjHYxKGkGzAzLpslDEU
         XY4Ad6CXHZiUcgqUjzsc90vJd4eJfbgG/gvzzaW6Be5g3/1pmMcVAa7ylEDkNi8Ui8Cb
         8LCp1bWycMeAqZghqq2sysiJLeWSvFJ2jqKL4TU/dr4b5vpV+pR1cbzhWGCx/+ka2aYF
         qkLKpssgDk4+qo2OJ9xNINPi+5ID4ml8xCjSAtsPIPpJE7AMk1Bx6CpefbHxiTCmJpbm
         nStg33X5SUuZWZrteHumMrvmRfkFjzJo+MuQKhEdfwBtpQYe6U3rgvQjaxbVkVkWT9ux
         rf0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
        fh=1LjFi983uCjQZRtoPKq7UgGfoe7tt/P0gmGVht/ogf4=;
        b=ClCapJoNW2BVyzHQ01K2D2YOTWp9UXWOXjlbSgsuMAqsHtXLDwXENMJNRzIgmC3j8q
         96k3s9h8TG+eIRx5R1CADQonfCIOGyWbWdTp+iHZtToi/5YZuLuCL3iQ+qLI1o6uDtKH
         ZDp/2iKk9Ot8RrB7rWoOuiux9geKaJfP2vMaBwwJgozZZtXz3HwD/0kb2+t7StL9ywIp
         UWhrRdoFZUhs7X6UJx6eWjDDmd4KXZiddxMSe6Hahum5a7KYXOfSYZMGZPadfK6HoVAa
         SJZWrR8PaMiwaAeIum9/7wCkBuGQmKzh5TTNmE+q91//PP4sNP5rB3F/Box7XxeOZ0nG
         l17Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754283; x=1797359083; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
        b=CQcDGBIRlV25h4lgTz5k/itYjRnHeOtQYfr4WoebxWQVNY/G9YJ2gNhEmcsrEkOklO
         IFGR4XFlTWxUbmCYx0LMe20uHj18smJyrYA3kZVgSIWSqXToL90tmMVPkmrlkeqq2nt5
         gwOMwDVolbHJVArZiUm/azJpcppMkP8beIM0fMnqAAS5Bf0KNNaRZGTt8nNVrNHWS5Uc
         3ECBWCgvb9Y3RctiYIsalowJPao8tijotuBs/7DvIXlC1AiEdDqBlwKc8KhnTm73UYlP
         HDeBuwwiOCY9EETbp1nrPtLTCRwtdBCoFGvFdCTUBTLr3GrjIGKnmhtpt6RMCXPIJhW3
         zI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754283; x=1797359083;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSd1NB1BOd5djVHmeFBUaxOi925/SQd7TxIWMFysPsM=;
        b=YvYBCgqOXuWp3BvJ0wS6l4Njdrvd+d/frL0xdI3vU+4uxzkrqCCNEj/EUk8ETHM/4R
         GrduHOQDuEFpUh9uuq+4Pl7sPka7MbLV3oUj+OXoB51J6dhIKwkilBOEJEOAoFIy0kp9
         M2k6q7+jniTxwnzA7ovFXa3KkRsY71jGz9Oiu7oK4KbLVojHXZp+HQJJtZEPjQ+OffpE
         9YMHchfJqSjG2V7TQAH4M1CHY7X1Cx60cjuVRtiQToEBJT51hLx/hLPf+9WQLjJzdXoo
         6Upi2twObnvZo88XrXtpW8rjVESEymDq8IzseoHlo+h+y2VVNbEUPF6r6JyFdzfab0Ce
         S4Ig==
X-Forwarded-Encrypted: i=1; AL+hErG82BBoEEt4OiLv/z08KdvF2TH5p5L7OiPdsyFtmWsPW5XwSF3y7MndJtfIH4t3RIqvJzc38isM+j4szKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG45db+rlBQbB/GiALwmjfWh1FBbqbDHDnAHEtE875NBSdHuAhJ
	E1fOSQYNUQmyfwhk6NDp2Xog8A8WYTUUUvT92lCWBgdlN5pk6dIvdjim29oR3K25GLmjmNVU9Pf
	v4TJLwrybBMG2sc79DpTjHJy4n8/gXFk=
X-Gm-Gg: AZFdTZc1O9uT/p5G9CTXE0iMXH5/s2QLGAWhwRr+Nt2I1lje8+98u/GN+W/pBlwDxb+
	uqp5z4JMQ2pDvLkMvrVNWu2kOMSMmrr5yC9QX09nVZbtTldyE6eR44BfwpMXn5dtGFgEWfF6EI2
	RzgNOqrc2KWsNsLIZrt3fDgsbG/I1y1sACyVI154OJ7FvuyhoLN4ycHeT8RL5y3m3jcyg4MR/lj
	c91Sexu8OP6WLr2add9OI6m4izoBdayiqqDBz0RnBUDXRU/msb1TzzWHfAxQ4k4hqKsEVH4pux8
	Pzy/2/mtqWMgfnVUalLyd7HPedo5DP4u9D5nyQ6O8x91S/ZVF6rH6gw/Gkurqaji+J8ZRnlRMqz
	ispkr+DnW12YbHn3OqimiRoSQ0tSHCkt3QW9dofY8eqZYfTmlEwuAIdIX1t6m4p+fmOz7VRqgF+
	sLSa7o5CqdAySo7NpDMVggoDegSjKNPKZ5Y1PBH0tGLe6dlOvO
X-Received: by 2002:aa7:c793:0:b0:6b6:f5b0:88b3 with SMTP id
 4fb4d7f45d1cf-6be5d6f16b7mr12767a12.3.1796754282935; Tue, 08 Dec 2026
 10:24:42 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:25:06 +0300
X-Gm-Features: Aa3M54pyQApby8u3B_EckcppEnqx3Frn3_ugOp-WinF5q4dgMq43zwx0KWgo5KE
Message-ID: <CAMnMt5bx5UtjcBxFyH9q5jc_OTv+y_sWy=cyT68_t7E+jeJeXA@mail.gmail.com>
Subject: [PATCH 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 5e9928298b46a13b74c6fd3de36931ed03ede9de Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 4/6] netxen_nic: coalesce RDS ring locking and skip idle ring
 cleanups

Eliminate redundant spinlock acquire/release cycles on RX and TX rings:
- Factor out netxen_post_rx_buffers_locked() and call it directly under
  rds_ring->lock when splicing sds_ring->free_list[ring] in
  netxen_process_rcv_ring(), avoiding an unlock followed immediately by
  a spin_trylock().
- Skip locking idle RDS rings (such as the jumbo ring under normal MTU)
  via list_empty_careful(&rds_ring->free_list).
- Return early from netxen_process_cmd_ring() before taking
  tx_clean_lock when sw_consumer == le32_to_cpu(*tx_ring->hw_consumer).

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-4)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min          0.461 ms             0.434 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (recv)      922 Mbps (recv)
  iperf3 RX 4 streams -R -P 4    649 Mbps (recv)      674 Mbps (recv)

Back-to-back 6s step measurements in the same test run:
  Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
  Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954 (1 retr), RX4 626
  Patch 2: PING avg 0.426 ms (-35.3%), RX1 620, RX4 613 Mbps
  Patch 3: PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps
  Patch 4: TX1 642, RX1 393, RX4 635 Mbps

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 006793d8d72b..c8b383be1897 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -28,9 +28,12 @@ static unsigned int crb_addr_xform[NETXEN_MAX_CRB_XFORM];

 #define NETXEN_NIC_XDMA_RESET 0x8000ff

+static void
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+      struct nx_host_rds_ring *rds_ring);
 static void
 netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring);
+    struct nx_host_rds_ring *rds_ring);
 static int netxen_p3_has_mn(struct netxen_adapter *adapter);

 static void crb_addr_transform_setup(void)
@@ -1718,10 +1721,11 @@ netxen_process_rcv_ring(struct
nx_host_sds_ring *sds_ring, int max)
  spin_lock(&rds_ring->lock);
  netxen_merge_rx_buffers(&sds_ring->free_list[ring],
  &rds_ring->free_list);
+ netxen_post_rx_buffers_locked(adapter, rds_ring);
  spin_unlock(&rds_ring->lock);
+ } else if (!list_empty_careful(&rds_ring->free_list)) {
+ netxen_post_rx_buffers_nodb(adapter, rds_ring);
  }
-
- netxen_post_rx_buffers_nodb(adapter, rds_ring);
  }

  if (count) {
@@ -1744,6 +1748,9 @@ int netxen_process_cmd_ring(struct
netxen_adapter *adapter)
  int done = 0;
  struct nx_host_tx_ring *tx_ring = adapter->tx_ring;

+ if (tx_ring->sw_consumer == le32_to_cpu(*tx_ring->hw_consumer))
+ return 1;
+
  if (!spin_trylock_bh(&adapter->tx_clean_lock))
  return 1;

@@ -1863,17 +1870,14 @@ netxen_post_rx_buffers(struct netxen_adapter
*adapter, u32 ringid,
 }

 static void
-netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
- struct nx_host_rds_ring *rds_ring)
+netxen_post_rx_buffers_locked(struct netxen_adapter *adapter,
+      struct nx_host_rds_ring *rds_ring)
 {
  struct rcv_desc *pdesc;
  struct netxen_rx_buffer *buffer;
  int producer, count = 0;
  struct list_head *head;

- if (!spin_trylock(&rds_ring->lock))
- return;
-
  producer = rds_ring->producer;

  head = &rds_ring->free_list;
@@ -1903,6 +1907,19 @@ netxen_post_rx_buffers_nodb(struct
netxen_adapter *adapter,
  NXWRIO(adapter, rds_ring->crb_rcv_producer,
  (producer - 1) & (rds_ring->num_desc - 1));
  }
+}
+
+static void
+netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
+    struct nx_host_rds_ring *rds_ring)
+{
+ if (list_empty_careful(&rds_ring->free_list))
+ return;
+
+ if (!spin_trylock(&rds_ring->lock))
+ return;
+
+ netxen_post_rx_buffers_locked(adapter, rds_ring);
  spin_unlock(&rds_ring->lock);
 }

-- 
2.55.0
