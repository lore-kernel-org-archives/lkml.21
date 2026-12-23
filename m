Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012288;
	b=nEJs01DpZ9L9BjkTz/FUyRUr3eEebaJBQ4IuZDjSBTgtwjm5hcwho+JAO3BQi15eIxJC
	 7DidiVsFhxs6ZF38CiEHIjRwYS3K5y/jCdInGKtp8A/IrrmgkohlZFNqkH6BhCdWy9g54
	 +raLXrS9DQsbXjSYug+DltunlyqJuyuuOoU59TS4ZzbyVTUDjvcvSW3Nm2G+WGlgr4ejg
	 dR0yo73AADoUvtceXcr1A5X0KXHvQMLmzoKE81XWPlyYWnY7Pkd6lD+j4O/VicSxKDnUV
	 Rfz06K571QGJAGU5KsfGGb6FsjHuHS63cSHnQbcNwGieuyfTpDwLV1KN+oiu6MbXeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=EgdW0FR0+bdckVuXzoafCha+YGDvsLvh2rL/84U3EYY=;
	b=ntBTIhIRtXqUoR/NQ88cvoxlUoZfWH4P/lFIpPdir9T+NqrvrNv8jl3zKWj9V/09Uil7
	 VQC6OSbJkFUD/iIq/Eg9oEXHhVetL9c/dLjAPHP/u9oRNtwiJAtvoEq9JQfmT30yjqtFt
	 u82Q/HTs2LGfuCHsvG78yNx071jnlhiLxA4AaqVTSUIVZc0AIMVEu724N5ghdooCUAtzL
	 j2GwsFRrI2nBH9Ut0GtW/gQZy+ZQnhLhNPmCFu7C2dOw50TOxcOrEB2PPZBYFynKEvRWN
	 +rfZwbmPz4Ik1WDDZ6YK/nxZPEbN8RWUlIkXu5rEcDy3yl3q4PjNeXVTo/a21RNHbPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7ZFqhO4;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969CB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E7ZFqhO4
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso666792a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012287; x=1798617087; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgdW0FR0+bdckVuXzoafCha+YGDvsLvh2rL/84U3EYY=;
        b=E7ZFqhO4bHvJjuZYZfy3SZBxWuI0fPbPocVnzJlgg6UrEZ7OkVtevvQVvik9PEacUi
         16HK0JE34WG+Z4FqB3arzqI8YkUNZEVUIhjPsCfcvnvqds+Q4OlXiMylvn+XeCMgydOZ
         D2bHCdH7K2ttNy7GH1MxVgvEli7KautAwCs0uep98dreBB/y3n8YCNU6V/xEmaV/b9tN
         2KpU7Eo6Z2H4OmQWd9WM5b5Ubz03HnD9+J8Jeh9Gpvfri+efTzsppaLmWrt1bRO9gXsF
         ldQaZZmb9fP9X+0en9rGISszNTt2hlT6xZ4vF8z/OgUabaRwerl/i/5BDa8joGWwtrTE
         Katg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012287; x=1798617087;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EgdW0FR0+bdckVuXzoafCha+YGDvsLvh2rL/84U3EYY=;
        b=RMRi9rSkmpPwuq4CRo9cTU+3s95JwX10TAENY0ZDuw0x1sn0GNuF/9Y3/cT2FYECc2
         YKWprCAPxLo17R5lM8E+fvPfsVtxG+KBIs+oDpAKjTRMWqXIXMxxxvfDIJM9gFPdJXUh
         vXMOU9pL6r3rvFuOeFzi7mjs8rMfPFm+lw5ZGzYUL6dZWdCx7ZHGsr2NE8TI8WJmYWkK
         HntnmV1dFCymLMhdRA9iYSFHNaM+HyoiFxChddEHJoLGx8FZ/lL0fYH4Gw2ipadAmSVf
         w7zM5UBQLU+cdFEFcgRb1Yoc4wUm+lzVCLY5Pu/ktt2qT45S6bWpY0mLm8+6njCM9Xge
         mERA==
X-Forwarded-Encrypted: i=1; AL+hErFY2F564W+XyHy3CQ7RFK4Pr0HONcuC2nFGM1LA6yvMon5PwL8QLXy3b5E7sxBg6v8bzndw5gv5/agarl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoBOfroiWqj81Xz8BewUEJIQle1HcIbPIK9Kky5vbYU1CXotPU
	TRUlwH296Fel9cTDJbu+1j1FUWWpINyv2WhRoNgfeyqe+Bjn7y9tCWGh
X-Gm-Gg: AZFdTZd/ON8GNEAxQllj5HUyRvHl0m8yK0kHH7vc5VvhDWKo9Tog7stxjYXfGLJ7N60
	g/A8BgclH4B0Z6lARspMINAGKbCNIrh0ivM/ihTkHja9pGRTX2ZhDUssX2u4d+U6E8PMGUfwRGL
	kxi5TNLpJF8PLf1i0xmWAT8KPwT6I6JqvHz0tUsqEZ0m6yfUQgpBQDvQ414Eqk4nsRCCs5fp0+C
	7OTRjyg4+rtxjhZqbHrB5gjKrTqzNLX+6+BVmE/t/+MTb40b5NnUMZLEb+r4fB/lgil9bIYA1Sz
	ShLk4YZ/IDJi94LjsX+5BEF9ZQBHpuqoMGw8+rvbpUe9yhLfRD6WX9Qtpv7sOA14OVNQjEFjz1I
	MmA1mdJHqLSwvM4mjO0YJEGFQ4WU1jn3VO0hov8XFBQooYiMoq3wkoA61+505J+uSAEg/75F9No
	FaIDd2u2I+Peol/AwmkX1e0+pisRqs19QgMGJ68KOXl7rfDyicieIrOKx7Xb257U5mCm9AqLVy5
	c2b3ZJj/KXBgZJaMHRwdFgTkBTdTJd8LkqCeJp5CSzzt78DBi9VgZaCusDUSVpV1jChRRuhE2cG
	ar+LwcQaIoDUrNEK1nOrmn0VfpPuh3zxD5K7E8S9YeClbouKlYjpBmzIykJrVw==
X-Received: by 2002:a17:90a:c56:b0:3bb:bfe9:5884 with SMTP id 98e67ed59e1d1-3bbbfe95c2dmr3094055a91.7.1798012286768;
        Tue, 22 Dec 2026 23:51:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm13051757a91.3.2026.12.22.23.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:51:26 -0800 (PST)
Subject: [PATCH net] net: systemport: Stop RDMA and UniMAC before freeing RX
 ring on resume
From: Alex Guo <alexguo1023@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:51:19 +0000
Message-ID: <179801227981.3131752.13658350696527818514@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

In bcm_sysport_resume(), RDMA and the UniMAC receiver and transmitter
are already enabled when tdma_enable_set() is called. If enabling TDMA
times out, the error path jumps to out_free_rx_ring, which unmaps and
frees all RX buffers while the RX DMA engine and the MAC receiver are
still running.

This only happens when the TDMA enable times out during system resume,
but incoming frames can then be written by the controller into unmapped
and freed skb memory. bcm_sysport_fini_rx_ring() expects the caller to
have disabled RDMA, and warns "RDMA not stopped!" otherwise.

Disable the UniMAC RX/TX and RDMA before freeing the rings on this error
path, in the same order as bcm_sysport_suspend().

Fixes: 40755a0fce17 ("net: systemport: add suspend and resume support")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    - PM resume (SIMPLE_DEV_PM_OPS) -> bcm_sysport_resume()
      drivers/net/ethernet/broadcom/bcmsysport.c
      -> bcm_sysport_init_rx_ring() :2822, rdma_enable_set(priv, 1) :2832
      -> umac_enable_set(priv, CMD_RX_EN, 1) :2852, CMD_TX_EN :2857
      -> tdma_enable_set(priv, 1) :2859 fails (-ETIMEDOUT, :1631-1655)
      -> goto out_free_rx_ring -> bcm_sysport_fini_rx_ring() :2874
         (dma_unmap_single + free skbs, :1725-1735) with RDMA and MAC RX on.
    - bcm_sysport_suspend() (:2732-2734) and bcm_sysport_stop() (:2087-2098)
      disable UniMAC RX and RDMA before freeing; fini_rx_ring() says the
      caller must disable RDMA (:1717-1720).
    - Trigger: TDMA enable timeout on resume, i.e. a hardware malfunction.
      Rare, but the consequence is DMA into freed memory.
    
    Similar fixes:
    - 25c1f6111034 ("net: stmmac: stop DMA before freeing descriptors on open"):
      same shape, DMA engine left running while rings are freed on an error
      path; adds the stop before the free, matching the normal teardown.
    - 0f7ba7bc46fa ("net/sonic: Fix some resource leaks in error handling paths"):
      seed fix, error path missing a step that the normal teardown has.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/broadcom/bcmsysport.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/broadcom/bcmsysport.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcmsysport.c b/drivers/net/ethernet/broadcom/bcmsysport.c
index bc88a27da16b..a25a73ccf9e2 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -2859,7 +2859,7 @@ static int __maybe_unused bcm_sysport_resume(struct device *d)
 	ret = tdma_enable_set(priv, 1);
 	if (ret) {
 		netdev_err(dev, "TDMA timeout!\n");
-		goto out_free_rx_ring;
+		goto out_disable_rdma;
 	}
 
 	phy_resume(dev->phydev);
@@ -2870,6 +2870,9 @@ static int __maybe_unused bcm_sysport_resume(struct device *d)
 
 	return 0;
 
+out_disable_rdma:
+	umac_enable_set(priv, CMD_RX_EN | CMD_TX_EN, 0);
+	rdma_enable_set(priv, 0);
 out_free_rx_ring:
 	bcm_sysport_fini_rx_ring(priv);
 out_free_tx_rings:
-- 
2.43.0

