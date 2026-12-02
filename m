Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251808;
	b=eFM0hLO37QYWCuyeAN6faZQKV5FG7U7JJYbf9wZKg/GX2d/Aiv2hMOa6c4jy/8PeLLIT
	 zIfomJ4I31RtiPh8tu+KubGXtRJT8vwcY2JxoXRGX0T8vRYETvXmA7+UZgqwIrYlk1eHH
	 Yz/Q9uAMcnMlvN7t9PQd8Lo0hJq2QC7z9S3k343AW/3rDx78WSQrKR7ymREm8R93iWB3+
	 b2/M53j+5XDrtJOj8B9df5L8/kwxd+30DXHWlkIbjuu2GgkAYnjRyZONYeuQWx+n3RdTl
	 aFWUjbkaNCdwTUbz4JrWTLpDZayPxKV6wypEEp71ODu/fd6fOUIxxzCkFf62+MaIQDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=uSP+OeHP1uiisa+s4LgfD6UDgLsCw+2draA2JCi+RVtPmjdM8xL4xdhm0w7spEwmRGTF
	 Hj7CnP90YV1PpJIskjVRJ7VSVhbp57ZJ1s/ndNExZfZdYDps17nb2igCcfXusX/cwZxu/
	 4MsaCqXIGnjehGRR13/JX5GM234qlFfEn1DSI9LqEMQtxqbeQwp9kXuiy50NrNTH6i2X8
	 UNgmjUrLwRxxXD7Ua9nG1ZXTBAwYjYp1mHLprxvs/lgZwFW8aFvOcQU4KtPRyg59cooIv
	 WMLztLpOwz3pmfB6BY7sKJaL05ALd18XMKiSMFl2pCmV2jLuLgANvxl+lhp3ns7VWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAlRdxRk;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD41606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD41606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAlRdxRk
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-14394530ec6so9627303c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796251807; x=1796856607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=fAlRdxRk48F1GYvvVQ7Q2v+S94S7bWF+5fXT314kiwtPU4BLb3eQniJ21NKlHurOto
         F4pesKsdGinuRZBNJtW4QRhYHroIY4gfnmgNk89GjnvPJYQAigQT0KUOJopu6vc7UhU0
         eIwgYN3kz28yuMxOm01fHz4v798Upern6hM4iTMzwiD1u1l4rbdVIckVyxK/BfkZqRRc
         zaD4g429GafFbct5DBpQzAGWH99QB/tjr60s0aLVdT8rr0KQkOrKRkjkxdbR0eOQrkbz
         fWiu++7ZGWE4JnlAJNCK4iOghJXRBiFDSHf4zTJXRMkVOhJrrb1r8ulvSRYQKEvQxsmv
         TeXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251807; x=1796856607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=MgJ2gyjNBjuNx5HTC87DkmAk2HrZ8WsJKT+Q4WZLXtAc5wil8qCWAfbRCPbM0gdtb6
         z8pWkwHmBBm/2etTXC/2/H+7ejNDQV0vkqSm89edIKt0nLg0lQoMc0yhTeyjejix31z9
         LrVR/IzDW4n7ljH1WMzSTH1NF13zDHiyFz2zXz0Ar73ub0FdbNymSCGNHvD8ovNQ4J7b
         ldhjJanJUCloFZGMdnkZzhyECA1bf6MD9GsoiACi/0GdS5dwvWNpY9dtUGict17btqED
         gQ5JRJ7oORocW3i05dUmUZm/8/I5wR6K6WIM48u0YhCxzEDlx/7QmrAcQJbrxMTlp8Nj
         mjrA==
X-Forwarded-Encrypted: i=1; AL+hErFmrtA38oXSLGT/QnHpDcFoVGkGKxkgfjzz0rYKadUAQIuEHDyBJ5o/agAjQ0Yu5ZndHBeLlOGCZvDfXNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z//YkXhxG5CVdMcZpj6y23lxqeORnK5Dk3PGkBh6xLl44KctPP2
	Z66Au1bqqreupYpZPSMyxj822bL+hHxVtg5CRHJNsU64NbCL/GorJDSV
X-Gm-Gg: AZFdTZedfIDZpcWbW0eSV3P2DjwvlKMgP24ZS4sh4uRMFKIfhKD6fRJ1khj2oZWP/PK
	oS7A626jKq4Vwe/iiGVFeJjXGDTP91iMrDdij+x3zzhEiaGitxmpkz4HRghLshr9k8KbHXjDWwb
	bYh6rgSpfhLkZsPmLT5oC3pPaDa3H5rdVOrIGl51inA9IWzNhrlSMdLdAO89eS34HzR8o8CWyoQ
	hg5RrBE72RqZ5hWx4fgx5TngO9FZa3bhPYJZRjVv8iFvAbp3nGEBxSTcMQsbCtIj4GFjk+A8p4B
	Z5z8cw1xHNWprE37DwrVAqQ1CNl+zBsaPSWmDlAGoW3fgJfc/CaXKMEaEA9uWx1FfXjNzwCin1H
	Dj2D2lIGTxev8VDOnJlFdt7LeLUyqzbjPBAP1IQE2K2tKMbhRqyFtyh1UTu2ryBJyiTIdMtck+h
	OIPyZHTIXtn0aGT4JgMamHNnj8M45sSzdNS6Q8jjWw30ml1OGYLv9RLZA5ZgXWjKCYD/GZr8fBG
	o5n8sfCdxA1BGEbnd3kibvdFJfnHHZ9a+rdF2Y2WRYOZ4Nqx0Clk73P8E/lEgZ5EHR7gMKsdUcB
	mPLbainw6jWU+vHyKaQyiLlYLeteuQ==
X-Received: by 2002:a05:7022:3c07:b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b55689e9b5mr34532599c88.13.1796251806570;
        Wed, 02 Dec 2026 14:50:06 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88:d294:66ff:fe95:a98e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm151770048c88.14.2026.12.02.14.50.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:50:05 -0800 (PST)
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
Subject: [PATCH net v5 01/10] net: au1000: recycle RX descriptors on allocation failure
Date: Wed,  2 Dec 2026 14:49:48 -0800
Message-ID: <20261202224957.3043478-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202224957.3043478-1-f.fainelli@gmail.com>
References: <20261202224957.3043478-1-f.fainelli@gmail.com>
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

An skb allocation failure retries the same completed descriptor forever
in hard IRQ context. Return the buffer to DMA and advance the ring even
when the packet must be dropped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 8682323d693f..cd25248f4e3a 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -788,7 +788,7 @@ static int au1000_rx(struct net_device *dev)
 			skb = netdev_alloc_skb(dev, frmlen + 2);
 			if (!skb) {
 				dev->stats.rx_dropped++;
-				continue;
+				goto next;
 			}
 			skb_reserve(skb, 2);	/* 16 byte IP header align */
 			skb_copy_to_linear_data(skb,
@@ -820,6 +820,7 @@ static int au1000_rx(struct net_device *dev)
 				pr_cont("\n");
 			}
 		}
+next:
 		prxd->buff_stat = lower_32_bits(pDB->dma_addr) | RX_DMA_ENABLE;
 		aup->rx_head = (aup->rx_head + 1) & (NUM_RX_DMA - 1);
 		wmb(); /* drain writebuffer */
-- 
2.53.0

