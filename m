Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162765;
	b=NzXgne4KS66R53dqnkLlPLRHY8wJM8j5R0gDcWUZzbDpUOTcFeoGrHIIUDML/2VGoad6
	 09m0mtvxJNzIpQtOkHf3LmOVj1JKYQ+bDdP9+aWJIUg05D5+zlvczVWNnSv7f+ARhKjl/
	 SRPPy7YMqxGa2lnxKN5TWUpXTY9oRxU0gMyl1slJw6sLxBWAMkEh1NANuDXIDnvh0wleo
	 T6UyhPC+WRQqCH9f0/9dK2sUhvWuOd3ZM57gRUnJWtHMxhFTQuujLSHQZRjEZ6oWzlrFa
	 PIPotuX6J+jKtdJGMwypAEXXj47CTzwfHrf5svoQNwa8qM8+4DKLkets/h/sJJ1ATxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162765;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yP5iKKLivSgSoc7AXsyz8BOPcUywSqNr1owh92olMFI=;
	b=RtMqV5G/luzwNJMDMhzosnFPbXwHQbN6n8Reeyf1ffLbvyW7WCPYkWSAf1RglsR9vSb7
	 XS9NB4fX+lfMu2DxgXHNcsAcs/kY02IWxcjXRCIpbRhc7E0nvtKSZ/biNCi4Dk+nDPDTz
	 MgTsB3DIx0mql3b6G+T1wIbuf95FAmLdcKJ/gz2D+AYdJGBry2dai3dc0v8/2CBmwA+/Q
	 EFc/Pf1oDTBtRP55mZTiWr1TbxE8w6vlGkMhJZfmC31y4GQ/1MxzH6R0f0aQ9x4gl+UDB
	 3AiRQyyyGltmPo4tounQO7g9Yo0WXQ20mqT1dqYFaHz6rcFWOJ87B66I09z7cTmoAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWd76aPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB68606A33A;
	Sun, 13 Dec 2026 11:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWd76aPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1D2D1F01568;
	Sun, 13 Dec 2026 11:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162765;
	bh=yP5iKKLivSgSoc7AXsyz8BOPcUywSqNr1owh92olMFI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WWd76aPl5HtyK1isVlDzTrro7PAiizLk0213hl0N5IsfZlk0unYwqKacUybZt//Lx
	 HzF5yvqTA2zdow+HtoH11Q9DMcByaBgPeqdlklbSv/rVLU+gtWj6H9ZbreZs8Bn6Hy
	 R2dlJzV4Sv5jr938C7kkGDYK7zD6Gmk/XEFS5Xw+bkD74GkYlqD3QfL1u87Qh+t9ob
	 dnzTsgf0mVqw44dYCyTMDfDiAQQxIzbBC4jKnM6Dw7lDbsMnUw2N+eogm1Tv5RgtDk
	 K6UlrQckTj8c4C/CPwBZsa+y7lAb226W4Aarr0pvwAHaYpgoN5h775+m6DDldD9ADx
	 AVTcBTA3DQ08Q==
Subject: Re: [PATCH net-next v23 10/15] net: dsa: realtek: rtl8365mb: add
 family D SDS13 PCS support
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Sun, 13 Dec 2026 11:52:44 +0000
Message-ID: <179716276423.3136.1213986937342442082@kernel.org>
In-Reply-To: <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
References: <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says "Keep the existing family C path
  unchanged", but the patch also changes the SerDes indirect-access…

--

net: dsa: realtek: rtl8365mb: add family D SDS13 PCS support

This commit extends the RTL8367S SGMII/HSGMII PCS code to family D
switches, whose CPU SerDes is reached through the indexed SDS13 window.
It adds the family D tuning tables and the family D SDS_MISC programming.
It also serializes each SDS_INDACS indirect transaction with map_lock.

> Realtek RTL8367D port API distributed in the TP-Link ER7212PC v2 GPL
> release 2.2.3 (dal_rtl8367d_port.c: SGCfg[] and HSGCfg[]). Keep the
> existing family C path unchanged and select the new behavior from the
> driver's chip-family metadata, making the implementation reusable by other
> family D boards.

[ ... ]

> Serialize each complete SDS_INDACS transaction with map_lock and use the
> non-locking regmap while it is held. The data, address and command
> registers form one shared indirect-access window and must not be
> interleaved with another read or write.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index f176726e92826..1987e4dda782a 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c

[ ... ]

> @@ -1380,68 +1421,97 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
>  	return 0;
>  }
>  
> -static int rtl8365mb_sds_write(struct realtek_priv *priv, u16 addr, u16 data)
> +static int rtl8365mb_sds_write(struct realtek_priv *priv, u8 index,
> +			       u16 addr, u16 data)
>  {
>  	int ret;
>  
> -	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_DATA_REG, data);
> +	/* SDS_INDACS is a shared indirect-access window. Keep DATA, address and
> +	 * command together so another access cannot retarget this transaction.
> +	 */
> +	mutex_lock(&priv->map_lock);
> +
> +	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_DATA_REG,
> +			   data);

[ ... ]

> -static int rtl8365mb_sds_read(struct realtek_priv *priv, u16 addr, u16 *data)
> +static int rtl8365mb_sds_read(struct realtek_priv *priv, u8 index,
> +			      u16 addr, u16 *data)
>  {
>  	u32 val;
>  	int ret;
>  
> -	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_ADR_REG, addr);
> +	/* Serialize the complete indirect transaction, as in sds_write(). */
> +	mutex_lock(&priv->map_lock);
> +
> +	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_ADR_REG,
> +			   addr);

[Severity: Low]
Is "Keep the existing family C path unchanged" in the commit message
accurate?

Both families use rtl8365mb_sds_write() and rtl8365mb_sds_read(), and
neither helper checks rtl8365mb_is_d(). On RTL8367S and RTL8367SB, the
helpers now hold priv->map_lock for the whole DATA/ADR/CMD sequence (and
for the BUSY poll and DATA read), and they use priv->map_nolock. Before
this patch, each access went through priv->map on its own.

This affects every SerDes access from rtl8365mb_pcs_config() and
rtl8365mb_pcs_get_state() on family C. The CMD word also gains
FIELD_PREP(RTL8365MB_SDS_INDACS_CMD_INDEX_MASK, index). Family C passes
index 0, so the value written there does not change.

The last paragraph of the message presents the serialization as a
requirement of the shared window. It does not mention that this also
changes locking on family C.

Could the message say so? Could it also say whether this fixes a family C
problem that was actually seen, which would need its own patch with a
Fixes: tag, or whether it is only hardening?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/c445d2af-893b-4249-ae28-765837afb33f%40yahoo.com
