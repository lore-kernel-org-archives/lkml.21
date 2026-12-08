Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754234;
	b=lUUDbI5lNbgFnh0qmOgm+9ta87af6gkoaqz4ugLE1E62hcMquqzpEAfc59zqidi7xHbk
	 FfTcAyyYGSqW97YLg1Qwf8NvqAwnhfQazE63xeTeuc4svnvk9T1hRrsWZ6l1ffLZWqEF2
	 VZ/DEpBCftSa7VgnGgpdPoXHsiI4aytTdbJLv0BWKz1W6rInBUzMmQfPHHc75H6xPx/Je
	 zjprXJb5byCcW4lk8y300W6Q25Udklq5DOIshEjqLRSnpjOIbG/LwvRlqa+tjlOiLlCKX
	 dcpCtD//fLXmJMqEjqctkS+lV8H3Sn+gSvfA5LZhLV+QrtUAvEZ00XelawkRTseylwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
	b=kedJaPY6UHfEvY99x9hxM66DkXlILx6g4ppusRMZOKLoJHpP6mlhSwdRp0sUqyekKgjc
	 3SLENqjTaXnaI5zR5E1y9FztTCeD719OKIs9tGap2IXYZZP6e7tKWsSYo/mnBBhxUboiu
	 rV6M3pAb/Fpfof2r837IeXIxlhjAF5QrG/BB/UcPNIYDuol5vw2qbSQ0YBGsQcxXo8JZk
	 /IMlv7PU+B41ickL0wVbK49p0dc3xb7kMDHWLi1QZ3aSAKp0tLGiRnReBYN1vF49Dcgou
	 HcSuMe5iC0goqKeF4STtfgZynpwyP4naWKHlDgXuS5uyqJ/2GwizvVQocpMEyQ6ALWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FMJF//Ln";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BAD606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BAD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMJF//Ln
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so73686a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:23:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754232; cv=none;
        d=google.com; s=arc-20260327;
        b=WLzDwqYvdr5Ncm5BVkJ43HJx+1PsIcqYw6EOtRJuqZ/AOH3I523PiUKuX3toXUxLi0
         EZresBfm4ZLa0BwVf43AErTmlGZHP64a8OrJlciFPucEbRTF5r76sP8bir3kSoQMXDjm
         vxbUbHPYCjJC+mzS8J0GEFJtPQvpve+6N3FtCKrliZdUwxKIF9zRsPMzPPwfmZVXGV2e
         SvUjIl1qRI5EH//iq+bVa/bC6avv0cbG9d2Fug6/43sq0xBDKF0gd0RQTc2YVGJBsdki
         3toGq2k49ujpNMt8p07zh2XntJwJlbvIzis74rK6INuWGoB6RSv8zqIvV9aMGQPJVVdz
         iZCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
        fh=6Agg6cyqB7vzbEoNwbS/9uy4zoqJgJgA/hOmM7Beh/E=;
        b=KR7REWnQOs3afCr2/WyF5fd2Jt9bObHKa6dxAhqFlLST8Pzh0Ja3Nieo4WjFTxHUy1
         dccQNI5oyge2011wC37cAwpMtE7svgg8ofA5gw758NvWMBu5A7/mGX0cyUPiIw3W1Qr6
         nmGwrI6KxNf9j04Wk+gSstcQQFKSmmfEG8wI4H+IMnsqVojCoWEHOh5wnjoFwYdTXUFK
         dsY+vzrLuBQwa4X0xm1QskH7zAw4m7jJVEkpsyx+GEfnNx8Stkg32ELH3DGDZxG+iZJZ
         KPfIkA6LinZGRfb77k+386dbwrVjYxvs2uFAPXYl5bBLtzkjAC6jvEQICcf1tISQo6Td
         c3Tg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754232; x=1797359032; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
        b=FMJF//LnW2FXxxLENUH2KEW+PwRD7TfQxFEixh3V8MkavIzltVfyXtGugsVuISYvD7
         y9H/ykzgv6GL4sK4NdG8wophLjPHo6NFh0WAd5+GQH0SFWMj9+z9fYutOD4qoogQH7Lo
         BkdK3jwov8Nor/vtgN3+6HC+zjqRbyEtSMtMA2QtNpPY2f3WbZZiMrHWoy80rEssCFwC
         l5SNo6b09CSMFCglJfGvavFWx7de064lqJUH56PA3xbKGSOrBIA4uUiK2YHq/vfM6apD
         Ws6rC+iZICyQSPWHCgDemz7ZC40kaqGbJf5zOZVlz2FtCTjgiZBh6ZHN0f5u6amDJkQW
         MKyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754232; x=1797359032;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHrzroLt1BjprS5ipX6u86fIHeOvmDBNDbjmhmHM7+0=;
        b=ih0Ps6nN/6ZIWQbQHag24xvJrs7haQffm0BQTNDfxQ3nX5BWY+hjtVsY4/cIhXHvsw
         aBqAABSMBfizb3B4Sl9Qqd/uzaLqidJpVQBWXqJx+dmh7ygcQvALAzdgDJUCxkNyle1/
         MyWwgIRY3ttBAWyP8EFSFLRVBUOok1Lpj4gE0YabPHi3LYlVYiLD2sonCMLwNCwEr3Tk
         mw4hEMKHhPqzJb/0vEktM4OoEAH0VGS7A0Y0CPtfnJyMNBK9OzeWVvyI2TJlNfGuaM+3
         H9fGcF8jNt/GONDxav7Xtu3w2CFWcUUxHy5Z2/zy/LtuQGiLQ/OE0TBU3dIsLPonkj4B
         DQzg==
X-Forwarded-Encrypted: i=1; AL+hErFt1JO9YG+YIeP2kxX4+iXY8Dtj4pKLvAC5leaR4ppTY7T/ann5ARWSIvxaWe+aXWcBLP2Yi1Uf+JlnEYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uELgaZbfTVQpXd8QgOZ6q/lxJylQtBX8frC/I3tm7N2z7VGnyUc
	FD2V9vFsfwR9lNdLFipPJhhOrtJMryNBA1g1lz0dDp+udB1OkoEMyYJcJZapXrVE3IxTnGPdnmC
	WJ/NiX11o41nqyQkxTQMTXARJE+eZdDQ=
X-Gm-Gg: AZFdTZdCuc8JuOw1tiQaq9gFlrbOztjfF2+9iM/cFRAX1ZMfF8skgI/VK4dJl8Z5eWO
	nTJ5Z8FOq+OAi3JdNxG4uWmuTQQsFHBfMCV5vwHehhHXuIYrlzh4Sekv1HpsRkKQhccwgFvFDEW
	pIJyJlqxJfVuJgCclsm3BfN7ERuzNnX9CH3TejmF/n8JMHmDWVyPakwCH2Nq289e4gN55T4mNP0
	ROgEuwgzeWe51TLb1V0nC7FXwcelBuOI27v0ybEHU+SBKQXI47xZ0qktzU287McjGjLDXkpsfEb
	ovEeUbRXdk8X3G4gBvEGbWgULjGBn5Lci4F+jNQVGVHxZ8ZyNZIlcghZDErGKYp5TeL6G2DGRoJ
	jGUi6F4H2E8Yi5trk+OL14ADf3ga5sUl7BggIKN/lH+XnUDfTdFUP//Lcx1KiFNUbycQqK2WZb6
	y0fDQ71jHWRAYaLqudQjMLjxz7FHWmq+IxYh+BuE1eJkuVlEEU
X-Received: by 2002:a05:6402:548b:b0:6bc:186f:6486 with SMTP id
 4fb4d7f45d1cf-6bcc163ad87mr7736578a12.30.1796754231959; Tue, 08 Dec 2026
 10:23:51 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:24:14 +0300
X-Gm-Features: Aa3M54rBIS0USpwQblpBWqRZaAPrf5ggkKfttL9ogtdYaxAOa2aBBOTIIKxhXoM
Message-ID: <CAMnMt5b-r6A7o=SLadiHDqacc-u0gVFchofrphMEY-HL14m7Cw@mail.gmail.com>
Subject: [PATCH 2/6] netxen_nic: allocate ring structures and buffer arrays on
 device NUMA node
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 8ab194bfa667c4fdc737f28292312d5b0e7e7ca1 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Tue, 8 Dec 2026 19:07:31 +0300
Subject: [PATCH 2/6] netxen_nic: allocate ring structures and buffer arrays on
 device NUMA node

Allocate tx_ring, cmd_buf_arr, rds_rings, rx_buf_arr, and sds_rings
on the PCIe device's local NUMA node via dev_to_node(), kzalloc_node(),
kcalloc_node(), and vzalloc_node() so hot descriptor and skb tracking
arrays avoid remote NUMA memory traffic on multi-socket systems.

Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
192.168.5.1 (10s runs + 40-packet ping):

  Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-5)
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.461/0.602/0.701 ms 0.452/0.531/0.720 ms
  ping mdev                      0.068 ms             0.040 ms
  iperf3 TX 4 streams -P 4 (10s) 905 Mbps (318 retr)  902 Mbps (485 retr)
  iperf3 RX 4 streams -R -P 4    649 Mbps (9 retr)    656 Mbps (12 retr)

Back-to-back 6s single-stream comparison in the same router window:
  Stock: TX1 619 Mbps, RX1 389 Mbps, ping avg 0.627 ms (mdev 0.135 ms)
  Patched: TX1 650 Mbps (+5.0%), ping avg 0.527 ms (-15.9%, mdev 0.041 ms)

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c | 11 +++++++----
 drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c | 12 +++++++-----
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
index 8bc4e2b69569..006793d8d72b 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
@@ -184,8 +184,9 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)

  struct netxen_cmd_buffer *cmd_buf_arr;
  struct net_device *netdev = adapter->netdev;
+ int node = dev_to_node(&adapter->pdev->dev);

- tx_ring = kzalloc_obj(struct nx_host_tx_ring);
+ tx_ring = kzalloc_node(sizeof(*tx_ring), GFP_KERNEL, node);
  if (tx_ring == NULL)
  return -ENOMEM;

@@ -194,7 +195,7 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)
  tx_ring->num_desc = adapter->num_txd;
  tx_ring->txq = netdev_get_tx_queue(netdev, 0);

- cmd_buf_arr = vzalloc(TX_BUFF_RINGSIZE(tx_ring));
+ cmd_buf_arr = vzalloc_node(TX_BUFF_RINGSIZE(tx_ring), node);
  if (cmd_buf_arr == NULL)
  goto err_out;

@@ -202,7 +203,8 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)

  recv_ctx = &adapter->recv_ctx;

- rds_ring = kzalloc_objs(struct nx_host_rds_ring, adapter->max_rds_rings);
+ rds_ring = kcalloc_node(adapter->max_rds_rings, sizeof(*rds_ring),
+ GFP_KERNEL, node);
  if (rds_ring == NULL)
  goto err_out;

@@ -253,7 +255,8 @@ int netxen_alloc_sw_resources(struct
netxen_adapter *adapter)
  break;

  }
- rds_ring->rx_buf_arr = vzalloc(RCV_BUFF_RINGSIZE(rds_ring));
+ rds_ring->rx_buf_arr = vzalloc_node(RCV_BUFF_RINGSIZE(rds_ring),
+    node);
  if (rds_ring->rx_buf_arr == NULL)
  /* free whatever was already allocated */
  goto err_out;
diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
index bea714563a07..62a265f577bb 100644
--- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
+++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_main.c
@@ -145,11 +145,12 @@ static inline void netxen_nic_enable_int(struct
nx_host_sds_ring *sds_ring)
 }

 static int
-netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count)
+netxen_alloc_sds_rings(struct netxen_recv_context *recv_ctx, int count,
+       int node)
 {
- int size = sizeof(struct nx_host_sds_ring) * count;
-
- recv_ctx->sds_rings = kzalloc(size, GFP_KERNEL);
+ recv_ctx->sds_rings = kcalloc_node(count,
+   sizeof(struct nx_host_sds_ring),
+   GFP_KERNEL, node);

  return recv_ctx->sds_rings == NULL;
 }
@@ -168,7 +169,8 @@ netxen_napi_add(struct netxen_adapter *adapter,
struct net_device *netdev)
  struct nx_host_sds_ring *sds_ring;
  struct netxen_recv_context *recv_ctx = &adapter->recv_ctx;

- if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings))
+ if (netxen_alloc_sds_rings(recv_ctx, adapter->max_sds_rings,
+   dev_to_node(&adapter->pdev->dev)))
  return -ENOMEM;

  for (ring = 0; ring < adapter->max_sds_rings; ring++) {
-- 
2.55.0
