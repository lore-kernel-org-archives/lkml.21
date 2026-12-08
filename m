Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754175;
	b=gr/MmGMRWA5bbmTsPjoHbT+OSBPal+kT/SpCbz6MtGuyfSHuetQV2CFEGdARUoVVirVj
	 CVEoqAOEyAipBJ9awF6QwO1gSZyNo3/yGlEZC5wS/hKhsrmFu/A4rUN12Wwh+QM0G7I3q
	 7Huat1rAlK2hxonwHoDywUo8o/pl9j6R8pDG8od6DF8brwED/hY2rHEABEtOyeVcsX+3q
	 xrpG02qb6hfA7y/sQwVtU3ItGDfhkDhqidwKytoq1w4p0GoCpmBf2XAlg3ZEuTXjle8E+
	 VR26UJ8r7e6jWwIGqBVfIfnr3/6N7OKmiXVwcsDgcvPVL9iwD8W9z9d7mjM/8xjPkxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
	b=u68rv4/2qr6KmWlmkjBfipdkxBK4UxMgV5IalODax3z5ITjPn5WU+MZfo1sJwYT1bYc+
	 bT7MSaeNtY1gvGi2MfUA8//4bLqF0Me8Ox28lK/O9BdiNK/mxtk4kSovCCnfpKQOiLUJn
	 ioGK7ZWf0/LgK3j9ewNDTzgt8oqjTqtk+rQX/Pqw9pfYR8X0P4Eyt+bt2F0tbYyHS+jeH
	 TXj9E3I0M3bhxBoYriVMrgSVVvt77YPwDGCaogfMWAz/x0qFLlO7xezM1XK10EEO9dpci
	 6VLvqKfr4e6F239GVn18CvsrNNP8RyL/NStow+H8x/45lysSoYA6i7jmvYKXfXV/QsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAma8uiM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B28606A335
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B28606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAma8uiM
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso68939a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:22:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754173; cv=none;
        d=google.com; s=arc-20260327;
        b=InsG56IMx7VNX+xcPqi2ub1C1kNNWAjjJcwa8o5wF4KGzVjG9VIvTA+xO/lPKWluMa
         ORZyRClepqY+NI/HZCmNmhmmOLXlq0QSAYWoSBQn/3+D65ADZKeBCBaPnIjeOp/+uRLE
         PZZ4Cy6qv6zqDNvya5xZ2cG/aEPABtoBgrb2ZSZORClqi2PtRsVBRDLNvst/kBJij9rR
         cQjHLrtFrz7RR/LDsN4ffTxL3k5l9Pg5G6Vr7mLXVH/PPGRC+wQUP9L9bm9UMsZUG/qC
         imthIsSY/uMSHO13v//tDSe13gqDZ/xO63uwHCNFq0ggg5EdI5nD6WexPCoec+YvBqvY
         Osug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
        fh=rnb6bYlNz14mAWpmPiNDfWdswxdSjbAHyMCFQ2ofVn8=;
        b=BIbVDKobX16bcQgX2qDJTrX81jjIOnhb9fcHLrH+EvzraOE0y1suynLe5gCyYT6wwg
         DXJBrHyp4LzOHn0h3OcVawONz0Tmwu0cgCPezKlct0KPIl9XUavOxc4hZgMoRUNB6VH+
         L21abK3ULfbhLesT0s4ocZe5mdzRao4PG4Mw6PUQsyZreA3+G8JQy0XZYbyXj9l0otbI
         SAF6ZBqa6/GHtZW37p1/o5zCtN0l+yQodRCfl+VDOk98t3QOqIsCLYXIfDQbXlk2HvBB
         Khya1aL1rMt/h7tKY6G5iOjoAmzJupsf4U9skrlZ8FwS803PhZO2QyeVGTulOjWbfGCg
         9PYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754173; x=1797358973; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
        b=OAma8uiMN3qu6ZxElzyrujQgkfT3dPvgWwYtmlg/fy2NZujMXQTER44J0J0WwkpLex
         QM3TDqZa3XbA2EkzD7AAokYHbuPdETGYlB+4CxVUgihsmVyrRx10ndVJr3wU/J4JpU+z
         afi1J7wr6LcjFVCoiyrhfKfeXj2GBQVWOtRd2rutYJxBJSJ9xannsneg8Ez1xaPL12y+
         xmbO39PgpPDPhqu4QpXVLqassmWm8bRh1p3D3+hQUXX9X3FiByec4t/5hGOmzVmuLMIb
         LPD3YTIvxpy3JmlXcuXmGSdWCappwikz5mRBh2pIFh2qq9HCAdAZacoIEG2CSVmrIbDk
         ogkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754173; x=1797358973;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKzwVkQq7iOo7wF6/POSQ/4FOSlL1CVPaK8KYWBYT5M=;
        b=pbiiBUSnPh+S88kqcSeVmYIZS4Y8A8KOTb6HkSbkcBvyzdXWNkujrLbxfGr31/rv8A
         wmgcRuMbhfiSsIeKBXFkyr8KICSVCEAVjSAD/p9vSzrWbuYWpiqDzFewYFQRmYwmhv+u
         9j+PbveXdKVPfKJARQ6PhADEgrnQjydwWOlkR6HguUK4YmHIfQd9Gi0oxFipuNrCgWlv
         111okMBay0UFbFaBqMcGfTTiz2MnC3CqpXPJ+UvKk0n2bPGB6v6esRbeZHSwdJouGWpr
         cvTjCNt36zN3CKUbQPKMVYj86qYnj9VElrSmZaSLI9Wk+mNIX39hYt7I/GwuRXzIjaRZ
         msrA==
X-Forwarded-Encrypted: i=1; AL+hErFArnBB+jlhT8e+CDxf+hOdIxZtoi286ysY15qYD2E5wju3uuUbasPWAaB3iEDe73XIOnbMd3iCsh41bHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+BJd3KNBiW6sq0506oJ8bQ2Qlv33HcV5ok+Ej8LxL2+eqPTc5
	11Iuz6D2pyFCCGvl2vSbHEzeTmyILlSpYxDurt0IqeqyiCP6dveupu4SWKTxqbXGOU0LXwjvdGc
	e/gsudswrfACYOond5CudeLu5hYfR9MU=
X-Gm-Gg: AZFdTZf5HRPaSpYkb6kvfK+FZ/707EYQbUfgFlTcNg6AxltUWOsnGwT7JjYZH3Cz6fV
	KnWd9RkyiMaHlw/i7XLc8EN7w9QzixjZgQN8pgl9Hi8OzKG1GSv4RQX4ysd81Pg9CebIkY1c48u
	ZmKveo/IvXf16p5juq8DKWOXty51cm1zNBvEbK4kVk7Kglt1yGQhgPO8yQIm+q2KTXwT5v9P+4t
	P5CuODzu/NfDtn5oAix9pyruDjp4+W53nTWo6uJ98XXzMZRjakkXXTTxWU6CNvsUUN2LG40ATAF
	QpAB0WYY1gvv0PAUhPV6zXnNCHDIZ5K3Feb2pJweihVwCpM4n7O0ShMF0Xtu/zlB3fsQ4tmVSl6
	HFOcOsIZa3HQLwEqh4H/YzKCbxtPxdXrNEWeD/9FkDTYzhekdB9yHGNURbxTEEnjjkzTYzSj6xZ
	4HCwc6UnaVvwzkY0XEmc2XcImy7h0wni0v90rUWbnY1f078APU
X-Received: by 2002:a05:6402:52cc:b0:6bd:7b93:6b93 with SMTP id
 4fb4d7f45d1cf-6bd7b936fe9mr1264372a12.45.1796754173448; Tue, 08 Dec 2026
 10:22:53 -0800 (PST)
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
Date: Tue, 8 Dec 2026 21:23:17 +0300
X-Gm-Features: Aa3M54roVN_JnI-mMbz7cdp7yPmM4BjuART6PpCaGMfF4utsuKHiwjs5-63ZxPU
Message-ID: <CAMnMt5byqUY0zuyY1kursmMKgqxk5U8WSDb-wVLHbXORuJEK1w@mail.gmail.com>
Subject: [PATCH 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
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
Subject: [PATCH 0/6] netxen_nic: performance optimizations for NX3031
(HP NC375T)

This independent series optimizes TX/RX datapath CPU overhead, lock
contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
(tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
firmware 4.0.596).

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
