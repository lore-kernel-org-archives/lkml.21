Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684928;
	b=L6ayUjowPKxWpo1TLvQjlBwljtpByqd14qwhGpfyW9rcwiLvUDfiAYB/p2X3my8EahXr
	 AJFw4m6p9HrmJuStnpPQmrezV9xnrysGN5eGVfRbnC7xvV0t6HE5ket/KzN9YqWKsrA81
	 sOI++EUCE0mOo9viNWLv4wA4NS161BH/9LRtWiW9dBJVRaWBYYVW/WM8a0WuxOrOmEirz
	 oAlVtVQeFtoBuYJJ9GU1FhuVe8PJDPfKrqKeNTKHpZCWgykYPhG4EsAFe+EyyqsAzIlU9
	 fmSm8z0hmc4PiE1MmwR73klCC6d4zaN9XnNv2a8S2uAzA1qzNBk3O4EVUW6Cqo9UzMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
	b=t/yjPrOlUZaVrApTlyvIgeQlsHrjfIvy28a2jjVs0ZjTeQlPzUyIRW2Itxg5qmJa6evo
	 +tUxQEZn+Ap768hoUwjD1K+u6PuvwvXYQ+S6yrHdLc19PLFtHYf8D/H4OuNjdzHQoQauc
	 oDTsL2drtAe6P9Lkym5YWKPlX4IBnrXyHR30QMDA68x8n+JF1IzE0az3xNX3BYSIvW3VH
	 tJILcZiMN1pbwyhNU7N84rVfw8zliqJpbCYJwVHTVqLXMibSvKOvCCw5M+Ihbq7I+G2o4
	 vuuhrOwN0BrJnotvP6ZehY4V3skH11zDUnT9t/Pr/dV4oiHlP0JZUSnL/hkRCgocB3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IP61bDh7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95658606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95658606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IP61bDh7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4967890a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:08:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684926; cv=none;
        d=google.com; s=arc-20260327;
        b=q3/XGcWp7okCWnwHRIO2qyhDDZeVzpGm1bCaJt5R7bSPSzXMaBkKhyWLpNCNPz0X8k
         IZUGLCRXT0lZhSonxGXBfUIwlhNWR4DSgILlaJh5Nlyr+3AxpjH1VS39wX/3ccYCLczV
         KF/KILkzqT550g7dUV3QmGjVVmVt73EDxx69de4bE859k5whBrTEV+DLYkQF+Acxp6wM
         K4DOgBRati3EJSsUW1a//e7P3BUmefQ9k6MrvHJeBkp28tfKxr1er/ug+B5m8hXeY8Ad
         zIm/UDT7jNT9Kax8U/1y2DgdjmIz2vjmYAE5iUnoAMesOInW8H1unEAMSHqq8G8b2JO6
         80RQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
        fh=yrjGWLJsRU7rQE307oqhG99vaZ7vRaaWTYb9s0AH+d4=;
        b=TiaN4Y8QRtyxKRv/1i2Njr6/meWheRwtWHxHXb/Uq31oT0diiAi+23Eyu+yMyG+p4L
         vAzgDlWkJdNB9ENIyc12lowKjGz6Uvpcs0iS/9dpmeSU2OkGaLWLkK1y+DC8mlzlzzjv
         EPjGqHr/mo4Ktc6rn9F7vH5P4stW1q6jj0R/CF1FEKZFDo83Izy/1WVZgF8WSnKYDuQf
         VoUA+tzCBqlPwyWkul++0lodbPmTWPmkf2FT6LvRkL2NZi45AsrKrGaMz749VdTbf+tK
         5FB4accgfzKUiRprPDIJxHN+MzIkyq0UKvYrkVjjFkq6Nv12K4BzPu9hHPRNbQgWmaHq
         5osQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684926; x=1797289726; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
        b=IP61bDh76sTSvnIG8zAfO9xohglhG4y3riJ221XOH1G/gR1tZyZipX5161mHssEiT/
         MR4OZ8zzNyflPipiatnNncY9imqmtLknTakclzxe7OH0Te4HLmrJTjJELnfNSlPAGiGO
         D+ZpzIelhh6DXIuup0P2ACszAVegJmi8Ks/DuMihyfYN5TF7rbuC2q+8Jy9zhvUEUCnE
         YZ+zFVZ6JfT03vccJmXWz1qtXBnuaxzejJedzYve1IdPvFH2j0KZVIRYX3/BdVxhFrsd
         ay3K1OIWs6QM4VelyzXFJ/Y0qM8vbbuEdTNEP8nCnN3A2eNmvCNp2Cz24a+c/dRLG6iF
         s4Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684926; x=1797289726;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yE7IdOsCRqNgy7VU+1k6qhtCdtUpKpzaAb1EhlfBrus=;
        b=qCILYE+vFAWo6FmnLV+yXmCZYsiFASJYWezY+aGJKvhZjgmUgcV4nlk57Ab+NwwvyZ
         OFGJtAdgqBIc2Ah5rKlh0a8whYYzixKjLcUD+DUWewOX5RVG4fsJLgxjzki587Xa17kL
         XIlwFRzFfPaQgg+ZHQpeQ2qBygMf+3OIrbYV/JsKFvsq/qmLQW26VMqdtxY+MevNIoHS
         AGmW2z41FeJYGRqblOJnamQlUHcDbyC53XkaUUj9WwpaHAzzckAIpw8n4jE5ZnSnE5MN
         5UpwewwrxWQS3hQLLoSFFoXkSeKwYOUEuPvwQQ0J3HqLinJtw9Pto95LCjY73BArHOGb
         O1qA==
X-Forwarded-Encrypted: i=1; AL+hErFbfr7NzI17E63jZIU/X+a4s09tl1R3LYUa9/R0pgSe/PMJ+/G6IfzDdz7rXc+tx3XZ9a6MdzTAVkWc5zo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWojGN/tHwmgj2Foj/3hNkKexQ2/fZZHrNaSLQR6nd5BDwDIKt
	rRQVloeVnQpyogzweJL5IamCgWeH6RW5ab1nqjSAVTxFjsrUKoyDg8EXYb1vRoq1nsTmzpJVsh5
	3hFeMtvvOsHTWWvz3FBOAl3XxfGNn80I=
X-Gm-Gg: AZFdTZeHIXqV6ZW0QDXmuUmT7dOtU5cEflKGHQykiMDQPUCsQqA3O75IiD75mn0+0vt
	iW6qeIOwKmhkOq4z5HdFYCAPVQvNdAnaMTwyK0m+QtSoYMdJo9sc66P3YbfJ/hgrES/NKXN8Otg
	pDit2C0oyDYEWWlkaHgUAQdlWvKkLVjx2NBT2J4QZjkhr4OHsqKyFBXi07BiOk6Mh5iI2zOdUoI
	1LGchO5Ll1Svtr4b84RJRHRJHHairX14kvQvI0NS9ASbofVuQU8yiEaG/pXygjTIOJwluNofkfm
	HgJ85eFtZ+0YU1u7f5JsVEX1Yqn+UbyujXqeAN/dgYxAmbO8/SXIqqfgxfmTStUjXtdsFTUp4ss
	dq99FgTWT+GYP2bRqJcAsWgmZai9ldRZ5lv0jimuZlLWjR0OxGcBkS+rPZyXTbqTiGlRrxiWmm0
	2+1A2rG0CtkV4M/9TDtV0sEqKb3sCsAFsC22Izat4ttX2z7mmN
X-Received: by 2002:a05:6402:2812:b0:6bb:20c0:48f1 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a34dmr6753435a12.31.1796684925939; Mon, 07 Dec 2026
 15:08:45 -0800 (PST)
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
Date: Tue, 8 Dec 2026 02:09:09 +0300
X-Gm-Features: Aa3M54q1gCKeLdPwPQP83_xd5Mc6MOdN04A5wMBL7wvoUdNVRkoLDqKhE3SOJjE
Message-ID: <CAMnMt5Zj9y5BmdKP=StmG10HJ9SH8AjG6ZqU4ZiXsLyZhZSHWQ@mail.gmail.com>
Subject: [PATCH v2 0/6] netxen_nic: TX/RX data-path optimizations and helper cleanups
To: Manish Chopra <manishc@marvell.com>, Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From 0c802cb6aceceeb6d63ef3cef31b377bf7bd0019 Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Mon, 7 Dec 2026 17:21:13 +0300
Subject: [PATCH v2 0/6] netxen_nic: TX/RX data-path optimizations and
helper cleanups

This series optimizes the netxen_nic TX/RX data paths (tested on a
4-port HP NC375T / NetXen NX3031 adapter) and modernizes legacy driver
helpers across 6 small, bisectable patches for easier review:

1. Add BQL accounting, netdev_xmit_more() doorbell batching,
   skb_tx_timestamp(), and napi_consume_skb() on TX completion.
2. Use napi_alloc_skb(), add tunable rx_copybreak with DMA buffer
   recycling, extract a shared netxen_rx_csum() helper, and prefetch
   the next RX status descriptor.
3. Order RX status descriptor and TX hw_consumer reads with READ_ONCE()
   and dma_rmb().
4. Separate TX and RX counters in struct netxen_adapter_stats onto
   distinct cache lines via ____cacheline_aligned.
5. Check napi_complete_done() before rearming interrupts in
   netxen_nic_poll().
6. Replace deprecated printk(), strcpy(), sprintf(), and split DMA mask
   calls with dev_*/netdev_*/pr_info(), strscpy(), sysfs_emit(), and
   dma_set_mask_and_coherent().

Changes in v2:
- Split former patch 3/4 into three separate patches (3/6 DMA read
  ordering, 4/6 cacheline-aligned stats, 5/6 NAPI rearm check).
- Only call dma_rmb() in netxen_process_cmd_ring() when
  sw_consumer != hw_consumer so RX-only interrupts skip the barrier.
- Drop redundant dma_wmb() calls before NXWRIO() (writel() already
  orders prior coherent DMA writes before the MMIO write).

Benchmark results (HP NC375T / NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full,
peer: OpenWrt 24.10.4 armv5tel Linux 6.6.110 at 192.168.10.1):

  Test (eth2 -> 192.168.10.1)    Stock                After
  ------------------------------ -------------------- --------------------
  ping -c 40 -i 0.1 min/avg/max  0.134/0.163/0.451 ms 0.132/0.163/0.466 ms
  iperf3 TX 1 stream (6s)        321 Mbps (229 retr)  328 Mbps (240 retr)
  iperf3 RX 1 stream -R (6s)     479 Mbps             470 Mbps
  iperf3 TX 4 streams -P 4 (6s)  356 Mbps (534 retr)  364 Mbps (312 retr)

Herman Semenoff (6):
  netxen_nic: add BQL, xmit_more doorbell batching, and napi_consume_skb
  netxen_nic: use napi_alloc_skb, rx_copybreak, and descriptor
    prefetching
  netxen_nic: order RX/TX descriptor reads with READ_ONCE() and
    dma_rmb()
  netxen_nic: separate TX and RX stats onto distinct cache lines
  netxen_nic: only rearm IRQ when napi_complete_done() returns true
  netxen_nic: convert printk, strcpy, and sprintf to modern helpers

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  12 +-
 .../ethernet/qlogic/netxen/netxen_nic_ctx.c   |  25 ++--
 .../qlogic/netxen/netxen_nic_ethtool.c        |  17 ++-
 .../ethernet/qlogic/netxen/netxen_nic_hw.c    |  28 ++--
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 130 +++++++++++++-----
 .../ethernet/qlogic/netxen/netxen_nic_main.c  |  95 ++++++-------
 6 files changed, 185 insertions(+), 122 deletions(-)

-- 
2.55.0
