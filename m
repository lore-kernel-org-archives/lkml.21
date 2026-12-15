Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308170;
	b=ey/ugd3/837tw4HMiDsKCAxdNdLXcllXJg16p50GdszRCuSd8I3lVlmzucjIA3Qn3gF3
	 Hg83IiV6hPrDFEidmQowNjwPzGTQm3cynCctaIXlhgKaONl/y7SqSunfgv3zfW1ot6mAY
	 vcbZcWZsTNmQSRskO666V4NOIEHzOhWp5ogs1F8XkCiO6VhESyjhvZILpeNCBPAfLM8Tn
	 vrCCtsxl6XX1/5rxmYAUPqNNfH8/tgTxl8CGvpWRKQm3XSRaxWob7th6wLcIws1Btlfek
	 4Xbe1IYx88uCodtnpxGt4dPDDgRhNbYrVcuRhQspN8xSTSe0iuYFJ5UNrDV2n9j3zWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Content-Type;
	bh=cdQgLkvE34wViO1IYEMaU7ijw2tXebn3I9qKg6i2LTU=;
	b=M5Jdmn9AqLAMPMje1zJ4SbklFVOMOUCklK+EjdsDYw58M0iGYqLI5PDNl7VKki1VGrDL
	 gddPRyqZ1xXT/onW1+v49g/oy/X1hzRhlSUMiKUX8xzOxxWvRnoHd/uZiCIrx+nMIW/cy
	 D1wWw18E/4GHpoMn91sUXn1mmUmctzVP8Uuks/0PXZo1W8vQ98goUPspyQLwWO97jboMl
	 YWTBObBEXBi8sMsOvxtUOjwZn+BaNwqY4x4mxTxccOJ3QpIeZaPSx+OUL6LNtn818iz9x
	 93gljlH9CBIjhbr8P+w3IjnCFNbBZa4D7TDkjVWcyk3QqtPY0zl+wqce1AM6tqhhHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCc5xWf1;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CD2606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kCc5xWf1
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac9b7e31so3387971cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797308169; x=1797912969; darn=vger.kernel.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdQgLkvE34wViO1IYEMaU7ijw2tXebn3I9qKg6i2LTU=;
        b=kCc5xWf1pX+ng2KmOohbFU/VTSt393+mRrp5PlNcRYrSEw2jkyEbI/g8wv4YpB2eoG
         TFn14EHa8wXXNPJNPCmjJoFT1HqJSOVWI1SXkoFoatvFOn0xgiLEsCHDRXRnZmxptRAI
         fA6SflJ2kZmLLfCDf0Siz2oveBJxYljxtmqoh8Ov/ypGXhlrl6mheesnXqPY9neqHn/U
         Jda0xuO8lvZuGh/vLetcFISmW7GUekuTkat/WYPyArnyMRN+6FLrW7XcyycT5eVqPNVJ
         YfBLCV/proCOq7Lc+9cEia+1DcJ0MtGsIt4g9l8+TSPS+A07+E1UcC5MRnKmhTEl+ihF
         JnYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308169; x=1797912969;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cdQgLkvE34wViO1IYEMaU7ijw2tXebn3I9qKg6i2LTU=;
        b=jgtJpRw4mjrlzAR7l2DqjUIDzSZV3f/N9W5PsQFYqFrG7He2w8rvs7Pkv6VsV7T23w
         5DkKeZC4F0FHkIGs+n3LMeB0DNcVEubnaCVlUbgL6oRVh+ACG5bZ/+OpV98uDStW5ERp
         dG3LHfJTaIN1R6kDGMl+KQSTq7V9OsqOV4yycZoW9r0+U6esa2qQ3sHm6IVNaDVZ33dl
         NkPLAo8Mfp3SABjYd1QwwcJQ9KXq+Oye7iZ+0QHq39u8+Ii4chZgyHLEJm3d8dqUnz7K
         S+/wVD4P/S5mHLW2Gr0h/yIvlUYH3lB130YQBqLURIE9BDoH217q0LhdpG4fjabV3KmL
         TcjQ==
X-Forwarded-Encrypted: i=1; AL+hErEwHkR9379Ku2bvqVztPYL9b0D51YAl/Ue8OJONb/CNdXRE+9PgooRrke7HO1dIuWBKenNIzKkH2xaw4jA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SN0dcTzJpWwgqK5mVNeSxqv/jXPb1lZqUtl0si5L1/lU9kTlu
	dseFjopvP3y9vnNiZB62fB7YedvuSP4FcEjZLx45/SpwB2PqAXYT3f0vy44MyHq8YeNft6aJmNn
	cE8oDCw8HpA==
X-Received: from qvbkk24.prod.google.com ([2002:a05:6214:5098:b0:923:e3c9:120f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5a50:0:b0:55d:bd82:16b3
 with SMTP id d75a77b69052e-5602ff8f48fmr19424981cf.77.1797308168632; Mon, 14
 Dec 2026 20:16:08 -0800 (PST)
Date: Mon, 14 Dec 2026 23:16:08 -0500
In-Reply-To: <CAMnMt5byqUY0zuyY1kursmMKgqxk5U8WSDb-wVLHbXORuJEK1w@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAMnMt5byqUY0zuyY1kursmMKgqxk5U8WSDb-wVLHbXORuJEK1w@mail.gmail.com>
Message-ID: <willemb.26689da6b97f@google.com>
Subject: Re: [PATCH 0/6] netxen_nic: performance optimizations for NX3031 (HP NC375T)
From: Willem de Bruijn <willemb@google.com>
To: Herman Semenoff <germanaizek0@gmail.com>, Manish Chopra <manishc@marvell.com>, 
	Rahul Verma <rahulv@marvell.com>, 
	"GR-Linux-NIC-Dev@marvell.com" <GR-Linux-NIC-Dev@marvell.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="utf-8"

Herman Semenoff wrote:
> From 04c355f15da0f18f5a6a05f66df24aaf9b027cb3 Mon Sep 17 00:00:00 2001
> From: Herman Semenoff <GermanAizek@yandex.ru>
> Date: Tue, 8 Dec 2026 20:24:15 +0300
> Subject: [PATCH 0/6] netxen_nic: performance optimizations for NX3031
> (HP NC375T)
> 
> This independent series optimizes TX/RX datapath CPU overhead, lock
> contention, and NUMA/cache locality on QLogic/NetXen NX3031 adapters
> (tested on a quad-port PCIe HP NC375T, PCI IDs 81:00.0-81:00.3,
> firmware 4.0.596).
> 
> Patch breakdown:
> 1. Use RX-only NAPI poll for secondary MSI-X rings (sds_rings[1..]),
>    eliminating cross-CPU tx_clean_lock contention on TX completions.
> 2. Allocate ring structs and buffer tracking arrays on the PCI device's
>    local NUMA node (dev_to_node, kzalloc_node, kcalloc_node,
>    vzalloc_node).
> 3. Inline P3 MMIO doorbell and status consumer/mask accesses
>    (NXRDIO/NXWRIO) instead of indirect function pointer calls.
> 4. Coalesce rds_ring->lock acquisition with buffer posting, skip idle
>    RDS rings via list_empty_careful(), and skip tx_clean_lock when
>    no TX completions exist.
> 5. Fuse TX DMA mapping and hardware descriptor population into a single
>    pass, and stop zeroing frag->dma on every TX completion by gating
>    netxen_release_tx_buffers() on cmd_buf->skb.
> 6. Batch RX free-list removal via INIT_LIST_HEAD()/list_cut_before()
>    under rds_ring->lock instead of per-buffer list_del().
> 
> Live testbed (eth2 192.168.5.244, 1000Mb/s Full -> OpenWrt 24.10.5
> MIR3G MT7621 at 192.168.5.1):
> 
>   Test (eth2 -> 192.168.5.1)    Stock      P1-P4      P1-P6 (Final)
>   ------------------------------ ---------- ---------- -------------
>   iperf3 TX 4 streams -P 4 (10s) 904 Mbps   914 Mbps   934 Mbps
>   TX4 TCP retransmits (10s)      391        442        2
>   iperf3 RX 4 streams -R -P 4    696 Mbps*  655 Mbps   673 Mbps
>   ping -c 40 -i 0.1 mdev jitter  0.041 ms   0.050 ms   0.037 ms
> 
> * Step-by-step A/B measurements also showed strong single-stream and
>   latency gains on individual stages (Patch 5: ping avg 0.553 -> 0.396
>   ms, TX1 628 -> 722 Mbps, RX1 389 -> 615 Mbps; Patch 6: TX1 725 -> 749
>   Mbps, RX1 423 -> 604 Mbps, RX4 664 -> 667 Mbps). Candidates that
>   regressed in live testing were discarded before final formatting.
> 
> Herman Semenoff (6):
>   netxen_nic: use RX-only NAPI poll for secondary MSI-X rings
>   netxen_nic: allocate ring structures and buffer arrays on device NUMA
>     node
>   netxen_nic: inline P3 MMIO doorbell and status register accesses
>   netxen_nic: coalesce RDS ring locking and skip idle ring cleanups
>   netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass
>   netxen_nic: batch RX free-list removal under rds_ring lock
> 
>  .../net/ethernet/qlogic/netxen/netxen_nic.h   |  19 +-
>  .../ethernet/qlogic/netxen/netxen_nic_init.c  | 174 ++++++++----------
>  .../ethernet/qlogic/netxen/netxen_nic_main.c  | 140 +++++++-------
>  3 files changed, 163 insertions(+), 170 deletions(-)
> 
> -- 
> 2.55.0

Please repost this 6-patch series with an explicit [PATCH net-next]
subject prefix so NIPA presubmit checks run, and clarify whether this
supersedes your earlier netxen_nic series (PW #1235074).

Also, the patches did not show up in a single thread (see e.g.,
lore.kernel.org)

pw-bot: cr


