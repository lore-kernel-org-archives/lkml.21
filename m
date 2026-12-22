Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908082;
	b=ahGHI6gE/Fpi/77y4iXjysefP8dTr28IlKnOMy6Szfu8Nj0bxAKojmj7aVLk+SqrVJm3
	 3yuS1h/kWPBo+K9rieyKRlMQ1cdUslXVXnugkekIjVhLsOpFcIbly9+XNeOuNP8f7/02v
	 FHSuuyex57zMHJEL2II5Y4OStFqefcHXbejXS0hIh3n1gGraX9OVsGAp1G9RxAgGngTYR
	 eJIdLHCSTAIsXRoCA9OZbzxyiteNg3sVv14YMmUHnrQUmgBuCkQ9Pa+fXLJl8oyHpUHe/
	 G0hBNsUFwnyJHifnUEHQo0MB/J+T/AcdOJMQwlCK7jgwH8HfqJTMfVuhe89hfIa+SGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908082;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2WndcXDS5cNflez5kRyE7cmXRGAnDqa14FnUB5ul9bg=;
	b=xEKmBF9048NrE1nBgPemvE6qNpkFvoJ62aiZB5h+mEw29aTRqbEpcaKK7cnDMH+uGzt1
	 vH8MBCJHAQczUu7W3Hogxkz36qyD69eanbLdndy2LQgpuX1lC9PxtTwoPHYvFcoS0FhN6
	 gLbZKs6NJQQIUTmnGtxEjXuUk+Vv4SWzQYx7zFsHOynlPzy85Oqli3QbuAQ50fjWnR6El
	 N51o4RvdUxF0VaAs06i6jmaHCcM2YIRSwbsKX9Q/2lspwjko0Kt1Z5OIH/zxpHGj49S11
	 KhwKvSXauCKZskTdeK/+HvSX40LxrOLV7OevcrgTrC4wlDxxOixL0dIOzno/xnqVpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ovGZzIdQ;
	arc=none smtp.remote-ip=95.215.58.9
Received: from mta1.migadu.com (out-9.mta1.migadu.com [95.215.58.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB7E606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB7E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ovGZzIdQ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YoigthE9mhnK/i0bgrVQHNdB17KfwMCZRX4TVa4MnlE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797908079; v=1; x=1798512879;
 b=ovGZzIdQxLamJsNWhYiiecgxXFmuo/qtnsqdplrO+t3SNdjCC41bTHaKtgqTA/tAgHh9scQg
 AMcQJfmU1eCVKprCptUEGT56VCZHjEx+GEwjF9zGFsjG40EbXkPQgb1aCQSxUBRw/ZfRVPatJPz
 UwYM0bQd/jLLe3csQU32ShAs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 641d157f446b365f;
	Tue, 22 Dec 2026 02:54:38 +0000
X-Mizu-Trace-ID: 641d157f446b365f
X-Migadu-Flow: FLOW_OUT
Message-ID: <f294e08c-b290-41b8-a920-3962e45159bc@linux.dev>
Date: Mon, 21 Dec 2026 18:54:34 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] forcedeth: call nv_disable_irq() outside np->lock in
 nv_set_loopback()
To: Keqin Zhang <2024302183046@whu.edu.cn>,
 Rain River <rain.1986.08.12@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <179790171360.243262.2506138150114285040@whu.edu.cn>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <179790171360.243262.2506138150114285040@whu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

在 2026/12/21 17:08, Keqin Zhang 写道:
> nv_set_loopback() acquires np->lock with spin_lock_irqsave() and then
> calls nv_disable_irq(), which calls disable_irq() -> synchronize_irq()
> in atomic context with np->lock held. Meanwhile, the device interrupt
> handlers (such as nv_nic_irq_rx()) acquire np->lock, causing a deadlock
> if an interrupt is running concurrently on another CPU (as well as
> sleeping in atomic context).
> 
> Move nv_disable_irq() before spin_lock_irqsave(&np->lock, flags) and
> move nv_enable_irq() outside np->lock (including on the early-return
> paths when loopback is already in the requested state), matching the
> other configuration paths in this driver.
> 
> Fixes: e19df76a1113 ("net-forcedeth: Add internal loopback support for forcedeth NICs.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

The direction looks good to me. Calling nv_disable_irq() while holding 
np->lock is a real deadlock and sleeping-in-atomic issue, and moving 
both nv_disable_irq() and nv_enable_irq() outside np->lock is a clean, 
minimal fix.

Thanks a lot.
Reviewed-by: Zhu Yanjun <yanjun.zhu@linux.dev>

Yanjun Zhu

> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.
> 
> Thank you very much for your time and review.
> 
> Best regards,
> Keqin Zhang
> 
>   drivers/net/ethernet/nvidia/forcedeth.c | 7 +++----
>   1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/net/ethernet/nvidia/forcedeth.c b/drivers/net/ethernet/nvidia/forcedeth.c
> index f0218a0eab5c..e8e2aa34ddc4 100644
> --- a/drivers/net/ethernet/nvidia/forcedeth.c
> +++ b/drivers/net/ethernet/nvidia/forcedeth.c
> @@ -4864,15 +4864,16 @@ static int nv_set_loopback(struct net_device *dev, netdev_features_t features)
>   	u32 miicontrol;
>   	int err, retval = 0;
>   
> +	nv_disable_irq(dev);
>   	spin_lock_irqsave(&np->lock, flags);
>   	miicontrol = mii_rw(dev, np->phyaddr, MII_BMCR, MII_READ);
>   	if (features & NETIF_F_LOOPBACK) {
>   		if (miicontrol & BMCR_LOOPBACK) {
>   			spin_unlock_irqrestore(&np->lock, flags);
> +			nv_enable_irq(dev);
>   			netdev_info(dev, "Loopback already enabled\n");
>   			return 0;
>   		}
> -		nv_disable_irq(dev);
>   		/* Turn on loopback mode */
>   		miicontrol |= BMCR_LOOPBACK | BMCR_FULLDPLX | BMCR_SPEED1000;
>   		err = mii_rw(dev, np->phyaddr, MII_BMCR, miicontrol);
> @@ -4895,19 +4896,17 @@ static int nv_set_loopback(struct net_device *dev, netdev_features_t features)
>   	} else {
>   		if (!(miicontrol & BMCR_LOOPBACK)) {
>   			spin_unlock_irqrestore(&np->lock, flags);
> +			nv_enable_irq(dev);
>   			netdev_info(dev, "Loopback already disabled\n");
>   			return 0;
>   		}
> -		nv_disable_irq(dev);
>   		/* Turn off loopback */
>   		spin_unlock_irqrestore(&np->lock, flags);
>   		netdev_info(dev, "Internal PHY loopback mode disabled.\n");
>   		phy_init(dev);
>   	}
>   	msleep(500);
> -	spin_lock_irqsave(&np->lock, flags);
>   	nv_enable_irq(dev);
> -	spin_unlock_irqrestore(&np->lock, flags);
>   
>   	return retval;
>   }
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046

