Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325125;
	b=XtjJkuOn93pMY+6BPY+4KNAZR0TzC2ewobvTimlJ/aviDSp8suPB8n8/6ADkzKdmvFAh
	 mIGNpZRDJjFgjTB1bLtGK5RhyCZsJXFr5YETBKDpbOz+wlV1VxMW3Srx/36nhFL//b8Um
	 4w9zZmon+mTjmD792C5ouIdHQb66pfy6u/fiqhD0ajDuH1p1f3oi/r7o+KTzI+CQfTKId
	 rMTT96r8eDlTZAqPe/Wjt7vrKj1yml43w5lBNbxVPYyIaFTIWjVpsNZz887SZgfw7Wl/6
	 Kz10t3nrN8EeZsq53PV3plkuTfgZWWyG5TYOf/Vh5ZuZTxVPXbpI0MbKzHimepjcTjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsaRwyHbkyeg39yjHFkg6EMR5YI+a34cWwQz2KhQKjQ=;
	b=hqGXd5T1cjg/nnrhkpwv+Ur/kmSoRH1r9NGfC8L+9b/GuqteZqQlhkWs6mROa25FG+V1
	 hy+FLI+NdWo2z8m5xdksG5KtzezMiuxsuzruPx9Lx9pGLmSNxBnc8KKC131brGiKWGfvu
	 dcOVSEyQRjnTkMDpcxWDev5S4tYZlRhPdioe/O2WS+Z+eSl3ddXWA/RLAQ5j0YF0HTI5i
	 pfJbftT+XOk6d5eGnFxORF+yUbnoxLIPrzAmb8a6KWSj/MvbUofPYo78ReLH5bbGXGkaD
	 bKHw4Ga/GfwAts5p1uduqH718L5DdD7PLg8Z6shJKH1zmmjFz9H75GwaDqkqkp7JHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmjZlxZ5;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7611606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7611606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmjZlxZ5
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso87935166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325123; x=1797929923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsaRwyHbkyeg39yjHFkg6EMR5YI+a34cWwQz2KhQKjQ=;
        b=nmjZlxZ5pQj1bRyC+3xD7uBfYp46zVaQjyZRSJWRbyde+/60qxkeQxQGgFdPz5Ctv8
         YyC5hNEgLPqlEoVOFbqTAEJF6vxTNnyEGY76Xw241ftNxSDxXqSXapHGDd1mGcikS2m6
         h1FoDZ9FVwdDVxe/VnpTOpTJwhHhLJkYPFvbCPWwfTETqasfjX4YrgqpFxd2COwXjs3U
         cfzgWajWBmsQwcfrq2ovpn7bxnnHgZwJ1vbQqettgNzOsD0/Np+zRCAP31ktLVEy+w0/
         lDt37qKkvovFuOuZDW46D8yk9VVuwxYrPpAbn5MO+OcYd/meKTmi+8wr6NESKk1d5/t4
         wviA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325123; x=1797929923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsaRwyHbkyeg39yjHFkg6EMR5YI+a34cWwQz2KhQKjQ=;
        b=GMLQgJOQUqyt1/+RoogQsr8+Z2C/6AzHmgrFl2VEz35Rix0ynNanAk5AW3p7IvO4FW
         +Gp26uSupYf4Ss/KSHKaaMdAsZ6XKFGY5I2NgQXm3PTZmt5+A9wgRpSeJBnC/OF+AyTC
         lTcog3kark9HrAgDfjKrLaFp+rHYoGjGLezw8eX0N+ekn2CM4sv8cR+IQ+EypQynF390
         Hm+1rGw+OExqZwhONoSfsUMriFcs+j/9M3KWe0SGjOZjSl/wbZGVqor+uvIxVc7tGRyx
         duaKChCAGPf4Qqsym9lYIuvhtdtwJkq7ifZEwKA/DRFsf9DsIg8AwnXZwaRpjYkjc9gx
         6/ig==
X-Forwarded-Encrypted: i=1; AL+hErG+3WUhJAp8vDWNSc1/rQQGaVQVGjab+dl4jWMOCD9/qH9Fx/40fUCz5j8vkvsPTErFJDLHIAACMalXAI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Ziy9qqGyQ8UY5Ij3CsJIc9sHO9u+CZ0zdUagc3mOgkQ2VNzV
	/eDsW8qqHSMjEnnXt8t4AQLJGT9PEj4Ka6RO8CRr3U4jj+aK+vgCWHav
X-Gm-Gg: AZFdTZcdakIVMb7ztfBC+x90b6XgtT3IGoHth7RIMesNbueJ0FB+jjMMhlhh5tjeaZX
	sgDtGrG3cjgYJMNeN2MqbnZe32q0Vd3SzxgfzH5GvXdpi4AE4SQW/ttMTH+Dq171ec/+jyD9GAK
	zHwdVaX3r2xQ8njPqF843IdVSsZ0c9i+O3EoHObJ0/pLfT5lG8wXcYmBleJR5Gz9orFlji/obVQ
	Vxd/jnOfTgwS//GXPkEelcv2tSPMXo+qw/ti9/jjNH4aT9oox5JBzHPc75dDz3wUYKQ/qCbP4mS
	Tkrc1x+Dr01OleHGIBWrtBtKaXOYIHzV04YJ1os2uW5PgY9T8OHOozpm1cl0ikiysxbZsL/n9fR
	4weulmj36KdzJ8JrU+6zBwJCnbi+wDuA9bYI4/aecfsd3MimoWDcjYFuHni6B6BBal/+05kyUoZ
	ZzChsjIrA+Aj6KtmmbuZnIboaDbWMnkHdVKV8dJNgB9DpL655ngVaBm9+WfCpvQiITY8lG0ksCV
	DTxMIqwCKTei/+8v1jde1IqHGy50V9jBdLG+z+vsPnEZ2O4rKMW5KmLbyfYVGuVmB16q2gRLJ9B
	zq6mDh8/q/AhdSpaFDnTFXHya2zZp+rBO2O+hKXMO8tRHNV/Yymeps4gyDUI49G7CP8aRyU9SIF
	ajI+nNxnqpQlzA12TYfuuN3egVOClsRup5PrKIR68
X-Received: by 2002:a17:907:8521:b0:c50:62ca:6f7 with SMTP id a640c23a62f3a-c564b36687dmr110321566b.25.1797325122935;
        Tue, 15 Dec 2026 00:58:42 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ece1sm33637166b.37.2026.12.15.00.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:58:42 -0800 (PST)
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
Subject: [PATCH net-next 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
Date: Tue, 15 Dec 2026 11:59:07 +0300
Message-ID: <20261215085913.21936-1-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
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

This independent series optimizes TX/RX datapath CPU overhead, lock
contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
(tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
firmware 4.0.596).

Note: This series is independent of and orthogonal to the earlier
netxen_nic series (PW #1235074); it does not supersede PW #1235074.

Patch breakdown:
1. Use RX-only NAPI poll for secondary MSI-X rings (sds_rings[1..]),
   eliminating cross-CPU tx_clean_lock contention on TX completions.
2. Allocate ring structs and buffer tracking arrays on the PCI device's
   local NUMA node (dev_to_node, kzalloc_node, kcalloc_node,
   vzalloc_node).
3. Inline P3 MMIO doorbell and status consumer/mask accesses
   (NXRDIO/NXWRIO) instead of indirect function pointer calls.
4. Coalesce rds_ring->lock acquisition with buffer posting, skip idle
   RDS rings via list_empty_careful(), and skip tx_clean_lock when
   no TX completions exist.
5. Fuse TX DMA mapping and hardware descriptor population into a single
   pass, and stop zeroing frag->dma on every TX completion by gating
   netxen_release_tx_buffers() on cmd_buf->skb.
6. Batch RX free-list removal via INIT_LIST_HEAD()/list_cut_before()
   under rds_ring->lock instead of per-buffer list_del().

Live testbed (eth2 192.168.5.244, 1000Mb/s Full -> OpenWrt 24.10.5
MIR3G MT7621 at 192.168.5.1):

  Test (eth2 -> 192.168.5.1)    Stock      P1-P4      P1-P6 (Final)
  ------------------------------ ---------- ---------- -------------
  iperf3 TX 4 streams -P 4 (10s) 904 Mbps   914 Mbps   934 Mbps
  TX4 TCP retransmits (10s)      391        442        2
  iperf3 RX 4 streams -R -P 4    696 Mbps*  655 Mbps   673 Mbps
  ping -c 40 -i 0.1 mdev jitter  0.041 ms   0.050 ms   0.037 ms

* Step-by-step A/B measurements also showed strong single-stream and
  latency gains on individual stages (Patch 5: ping avg 0.553 -> 0.396
  ms, TX1 628 -> 722 Mbps, RX1 389 -> 615 Mbps; Patch 6: TX1 725 -> 749
  Mbps, RX1 423 -> 604 Mbps, RX4 664 -> 667 Mbps). Candidates that
  regressed in live testing were discarded before final formatting.

Herman Semenoff (6):
  netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
  netxen_nic: allocate ring structures and buffer arrays on device NUMA
    node
  netxen_nic: inline P3 MMIO doorbell and status register accesses
  netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
  netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
  netxen_nic: batch RX free-list removal under rds_ring lock

 .../net/ethernet/qlogic/netxen/netxen_nic.h   |  19 +-
 .../ethernet/qlogic/netxen/netxen_nic_init.c  | 174 ++++++++----------
 .../ethernet/qlogic/netxen/netxen_nic_main.c  | 140 +++++++-------
 3 files changed, 163 insertions(+), 170 deletions(-)

-- 
2.55.0

