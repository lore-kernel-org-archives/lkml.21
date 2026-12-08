Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691895;
	b=BHcICGVn2yEk5CEWL31ThHiMfIZ2D7oOP0zeFibWxv4tCZQfFP40QexQ/WQLY9r7rurn
	 Nd+unLUIQ6pPRy/SCXREnPFLYRPpL0ZGlw7BFFgSPHMo5ofkRx/W+fOsGZemMWIEUCJQx
	 W6Y9p07AttzZW2bEo5b6fccvd4kbpmzY53FXCxFdwxDqLrT84rDWd8fWd5TxQFczSpTUx
	 jFcHFGQRJQpIArkTXGTFIus8gFSAobJfmDHUogrzD7HgVt/zwOM1uOdpqfNUbN3xJymwu
	 F8jDkvsb512H/EU75/PCtcPKWuKMR7C+RM/GjYBSl2tZSD54O/ixVFFQXCEUY2kUBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
	b=tkl/rGIZoOS3GtmFO5E6Yerj8gM2bCEbXvShcOd+AVmnut+WWByCUpgU914cvKXZ2lLm
	 JT+kRDt09saNGLdDmwuDD0EAW5x0csEStw4TYeUIwrxTEzqaiIsYsHNKHff/aHopn8RBW
	 uE6wVsNgk091wAIwqixvrUgSWPms2y9OSIbOGCF6nSyyPhNxEaVwQWZnTluaVrVYfdwAw
	 Ix0NXjOpBQEVcLa3v6OByeWvrpNkQkToohMF8dlTjp9o2cdbAWyyBYJgPb+IyoE8QIqJF
	 W1pkCS+/0OQpS4KVxO7sqoU4/QGUxvdQI5l3luAarPocakAoByX445aUwe10TIUw4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeJpv4Vt;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063AD606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063AD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeJpv4Vt
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so5258395eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691894; x=1797296694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=xeJpv4Vts8Hbsg5BcXx/m/i8E+jEFg8OwVvk5WGOC4Pi2mlNPLcaFa9Sg35yXAx4J3
         plShSXTpJGpndrHHaOMr3m9is0bs3UOAtCWTpoPteWQxY8L3knfOyD087EbHg8Ug9Xhv
         LsErMO9uxXvZszAC/uRJMFjrX5jqpaFLkx4QFPTQib7jVPbdQ72JnCgVKnvuSJEMTT32
         ZOLTAWK4rYPN8LJ/zlobjNHvLkH9TIFXr2PMgAKvLjKKnKIKWHCs8pbOqjVg/6M1ouMS
         Cv70y8M64BHOIUiletVUTvmzxD7cxDiDUzLRStdsfpZ8eTGnTzVileT6FCVXhdxv4Sqn
         CdPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691894; x=1797296694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNBORuDiGSVGuUOIXn7BbAu7MHN3Q5Zp2XhkKw3PhSM=;
        b=Z0JIgwEFf1Ak72CMgyxAd/c5pg8e2IpRngwScbV1nH7WtAOKNrZQit8WcdufY83nkN
         s9GF6ABbc7bM3iGiZNSJ9ixv5u9NXYrbJsOaquM9sbPTB4Wu2JsaTFitCclAW9VlvZ4P
         5EG0rZF6oOjoV/pViiz8lfNuvloiHidVaiNDpONnHoS+4Gy56atOAlbFieTnmLhqAj93
         izE5TDMPvVMwvK3CVRG37RI130JA0FL93JU3iMQ5hv7Cud/p97IBSyE/9KkXUr16UFai
         /l4Sj2u7CVxv34c/kWGebKAmm+dm6IMzM3M6uXJza7bYCvOujgFfu4K5A45iVu8jJp3k
         eRqg==
X-Forwarded-Encrypted: i=1; AL+hErEiQBpxDCfhuIUZLlPVOBiKS8b8ysEXTCGmrs+xaxFwoNe3XEKmG3IB4iaqczqbtInyCCQLQH5GUibCzU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uElz5+riL996tGoABfaG85J9457Y77Up3wG1tYRvH5L05P37RAY
	MppK4BUOBnejD8nZUKsZ9QW85lU+sUD6AqEjQRBIx9X9aSYL3/I2I2k5
X-Gm-Gg: AZFdTZewFn3pKZMZTaqi3AX40midfc+yzN3jHJtcAsp9XZVCVp6E9m354hsoRCKrlVa
	PBarpy5BLvsiCO+0uZho+fpJ8goiGVHmTrbmL03/ck93eAt6IPPIU4lstMmwlnCcqYHENgit+GJ
	aLSxdWfsp1p6GgTgwAtz+wWPktlbDfs6weUM7FCJOAFZOWAKeR59cs5jxuQ/Z0DFds9YZ737YBX
	frIE9Hv5PH71RDzLvAVrSYcvJMznAtZk96ubz1G0UjrMsJt268m6dN7GJkk8557++z7hpkVuEBV
	a61wE+bcQj5H93h+ubfNQozGZZSrHu/5JHQ8dQk+OxaYvWx0DgrNqsZErLSLvorFGP68G3P+rLX
	q+hTlfOJr4+HuUIDvdV8bK1rGYENcDd1FkN3884GYT4sqqznEMr/aORG5AtoJLxfAa8LWTawBzA
	T7tUNUWibc3GowkCQBrgX7vQHaGQ/0vzbrgWctzK8y1CSfYHOgBGQi4fmpofOF2XIUq2AJt4cxE
	ovEtua2svm3WHPo3oiRqUl0oeVbrfBnoH52ix99iPEDaXCGJk8CH05Q7RdN/brYRkXFRT64LlOm
	HeW9wUHOL98gE+wYcygE4vagJVm+WQ==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-387521bed53mr16968036eec.23.1796691894010;
        Mon, 07 Dec 2026 17:04:54 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:53 -0800 (PST)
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
Subject: [PATCH net v6 01/10] net: au1000: recycle RX descriptors on allocation failure
Date: Mon,  7 Dec 2026 17:04:39 -0800
Message-ID: <20261208010448.2916600-2-f.fainelli@gmail.com>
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

