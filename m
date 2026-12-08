Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691904;
	b=APEy9xAd+SsqCRBWRjuBuNDLRT+bE/9N7GguaNQ/hxb7KXyxT3/Bg21L15Pro2m83fRp
	 +xsMIsl1gZNar3JQ8aG8in5VvLmUWnNRdQJzqT850rKN/ljoitj81LckNVvn6X5HTVgaA
	 sq6DPCGLOzBs8b4uQ3DxdWcd9sceT/nlxYo5m7sLtI666qB660HX9uEsENOw1sY3Br7MB
	 VG1KVR2jT3w4qsWpkWIyksWt4QzHAvbQUMkgDLUR0G+qHXz3tPvfU6AzKhKqLRBXS2fC7
	 1hIQRuSFOKgZX2WFDxT0pMogMpTCpZOEDSBgrG/+5AtjtCzew2shLM5H/YcJ0wHleMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=xQN5lYREYByEwQA+yCownWW4mrC/JQd6H+5VPDB+vnmq7ubjHwUc221gjN7sB4J8Ybgn
	 X4z0c7kaIfsaCxn8SgmWlnCHaF9v5PEC96ykkfLnXLJH80BW2C8o1BBy2mlRLlavB9m/a
	 6ZK5jCJPhhx+Aat8U/0lNl55yERap8gcRz/OrLIXtiiOSS3FH7rcstkgZffHFJ5bA3ihD
	 3R/p+0FRSvQ/+nxyvdhwomWSxt6m4iKtecIKhFdvxbCNbsi+IxCh20EhazyiKEy+FRTns
	 wLXch8Xoi8nX7X6sK9fR6UgA+qNnA/9l759AeH9HDD2GR5ma49LHsbg3WOXiyyJLyCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyVhHO1v;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D2FA60A5BCF
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D2FA60A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyVhHO1v
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6622331c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691904; x=1797296704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=SyVhHO1vCA9tSbPo7oduqsxqw+69F0j0T4MsrdL8IDm+/u2X0+D+kJr6o5TxcoO6tN
         9qEgAs/E+5Y1NWubui/WqifDkFqAxcA/kOUkSl2PevUFPP4smGVvpkoGZsBiAlReIEd7
         T8beD4ALrxwakReQ45kvq91KJK0gim6RLC/Nfb9ixQRCwyKSOdbQo+4lMqkTsItAHxcV
         Un0+cCPVl4luuWC3ylU7z62WxEYiO1Uf0emc4YUxu4uaExlOIFU9sh6PIxkjI6xgm/H+
         qPaMeRKuJZ5TVL7JE4TrUcg4njnA8CIsH1DGj4kyJEdYTvtfBT8k4siRI0AdDBFXjxXz
         gIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691904; x=1797296704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=giPqz3vYX8/F3R2wRi7nSLJzT/2QhYyAVviwdtoL63cgkLk6QhyaNVTcCURa7qEHrZ
         p46gucWMghL197YK5309fdOJbOj8DomZsyUL4Z9BBlP7YzogXyU/j7xXMc+TEK+u77tD
         B7cUmcL0p4APiKqMBYU1QtN0wNfUjm5Xtdun2y3AvTfDaQbjb8/DgG7qdPRnD0uLt46P
         qU2/f1YSX+54WNywecOHXov0CLno+m4Xxh14UuPideuBx0DF5GPWukPpazIFK0bsGaLS
         DYXUEOD+wK3x82CgGFul2kkIe5hSz0yIFMTeTLFkICOBfMo7Cg6LLEnMPxIxtffy/z+I
         +VTQ==
X-Forwarded-Encrypted: i=1; AL+hErHE1Xfzy3/dXt/0Fb3TmHxTnmyPpKieIk8drgb7ESJDBUv59Y1IvcIh3YKigrbfffEFIh5dO7Uy+KO5GaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/du2NflUja3vqDZXxvA3Uhz/fn9ldo1pU1B3xUn8IRxJI8omW+
	ixleputwsFJ6Vit4Uuaxqv4oX8/elxSmZwfGc9r//WVvgfWmq7Ufeyys
X-Gm-Gg: AZFdTZf7+MVakm50nShdBhKLEVyOhh02yaMdSB2yTo62iBY+CqiPGDAHoyqkIEiJBjm
	aTFStxLL63cTNJTWJbK1bjto/Ce4ho43GtRXsFBYnvXphdyW8Jp08StgwMNQkXHPLdBsF9UKF3F
	arqQAFpIsVnS/vA6hAfLb+ySTexTlzD58k6MdV/U3smGvWF33haKVp2FaCPmE2UiQ1e/GfZ9Ol2
	12xYgMwOY5kuLeyd8iFYfB81PKNlxMI9hRZp2BfBeJjhlXXM34W0hAmK6xp8zFnWwK/86bqmzuq
	8Q1FRMJy7EMSajAu5tEfIZdc9id66DiYdBXWotteAriP8juGhheb5it74simtI5ZF3WTcp0rSqY
	3OMfCgD+NzakdnTkXYLIVBL8zyNaDKY1opoevwdcS0bxmZ9TJ8PrMMGiwmk7WwZVL/R1GVj5bbX
	PQDz8Yv7QO4cIQ1JUDY1rQO6b4IRMS62laTEkyaqJIX1P9uNmlWqnPyB5I0nZ7S0my7FStTMXsV
	IYzBWMH8cuqLOZpekwWOk9Ne4vmRR6RozM2iRY0bPpNCMdxQPmEdGUYU4SdtCA+FLrVE27wZbgX
	PlNAPkmi
X-Received: by 2002:a05:7022:b153:10b0:1b2:558a:d781 with SMTP id a92af1059eb24-1b5d70644a6mr11345961c88.5.1796691903398;
        Mon, 07 Dec 2026 17:05:03 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:02 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 07/10] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Mon,  7 Dec 2026 17:04:45 -0800
Message-ID: <20261208010448.2916600-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

The MAC DMA engine updates each receive descriptor's address as it
transfers data. Clearing the descriptor control bits during reset does
not restore the buffer's starting address.

au1000_init() only set RX_DMA_ENABLE on the address left in the
descriptor. After closing and reopening the interface, a receive could
therefore start partway through its buffer and overwrite memory beyond
the allocation.

Reload each RX descriptor from rx_db_inuse before enabling it, as the
receive completion path already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ea2766343d51..ec28ed33bf69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

