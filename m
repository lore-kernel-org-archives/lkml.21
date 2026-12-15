Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306563;
	b=125wKG73RB5E0LE9nA8vRMs16zW7aOa/AioM5LDdvFE8WuVFOJJL1tSpHC4z6FS9T7Hs
	 dIHmIhdZ4tqa/+p/v2U3HptCAI7w48EFl3q4Bmbtnt/0bKPXkgXau/1txcQnQFrujw5W2
	 pu0WGJqDRQl+jjZGhNwj2ACIyEHZEGNM2GTtNzEQGZvhMJKxk25xPHChSAOutvrKq9AFj
	 AvI/USAonj/hZ6PYP3DEz47My/tg8Dl67NsFdjdd2vaD+Gl5i5D/9m+FDpLs1+CLt5zgD
	 Z0vP/OBbfvvDC3eJbvuqjBQ5DOEWWEg0gQfM47wliXc+TU2NKhr5ZUKvxVGZJAebVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306563;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wXYj71RfRrv2pZgoXQ2tGZ9KV0TydX/8vcw13EysMSY=;
	b=PqQhJ5PQPQKxngsz7Jb+IGqV1aHdLCUqvp/QmQfgNMhSizUipKK3mc67AMMM8OJeuUXM
	 tN/MlueLOwa/BDdftkmwXYvw9wsSdB5xL5a5+k3IjJh39wFGNNzCf0RyU7PuQaYQhizPy
	 lhNBtIdIVUPjo+iqs0RlJlniCC9ZskGYTgLH8OUN3OiUyiAMar2EgPhQeZNHStjKgPUsb
	 ntTQlFwkDuB9bp/Z6AkdaB1vmVpnXJP5Ei9fa2DM4GP7it1uDboZ2uvm1P3HdrllBstO7
	 vNhevvJGRnW2CfHmTquakf1LEwakmzDUqDms9tqkuV3RsE6En+Bqv9k/Jj4lWLvRYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYxM8xq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1EC606A322;
	Tue, 15 Dec 2026 03:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYxM8xq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B79D1F01566;
	Tue, 15 Dec 2026 03:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306563;
	bh=wXYj71RfRrv2pZgoXQ2tGZ9KV0TydX/8vcw13EysMSY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mYxM8xq5xibhuBlXmr1lKbzc01wLbDFNdo1LNA2nBwKALgkhZgSkef2UXGzaKTn7o
	 D0SogP5qYi3TbCE7cPiQ/liXtrXwat13woeKERENCIGS/zf52gV6aQ/X+rq7Dv81bi
	 Oecn53AKfEIrkG2yLxGWq3eSQck6m8uzSDkcZi9bMqlOJHwoAwciKIaXUbFIqARqNx
	 cJyquj80KrezHJ8Ykf8fBGbiaJ8Hn2zW+4ItI2i8yklYJw9WuayFkNXK5pwstnpUsZ
	 22lx84Z4LzGP3HnZJfTohJOUyvDsxTlDEOI41rSXmMbHhoaGtuxxw7zrvIWoyMuPEd
	 sGT8C0ZZFKLHw==
Subject: Re: [PATCH net-next v22 10/15] net: dsa: realtek: rtl8365mb: add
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
Date: Tue, 15 Dec 2026 03:49:21 +0000
Message-ID: <179730656199.3136.3551110386317740268@kernel.org>
In-Reply-To: <21bf7934-9ce2-435e-b2e8-d357d03dbd90@yahoo.com>
References: <21bf7934-9ce2-435e-b2e8-d357d03dbd90@yahoo.com>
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
  unchanged", but the patch also changes the SDS helpers that family C…

--

net: dsa: realtek: rtl8365mb: add family D SDS13 PCS support

This patch extends the existing RTL8367S SGMII/HSGMII PCS code in
rtl8365mb to cover family D switches. On those switches the SerDes is
reached through the indexed SDS13 window. The patch adds family D tuning
tables and SDS_MISC programming, and passes an SDS index to the
SDS_INDACS helpers, which now serialize each transaction with map_lock.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index c300eaa030b09..00ebad43e11fa 100644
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

[ ... ]

>  	/* Wait for the indirect read to complete: the engine clears the BUSY
>  	 * bit once the data register holds the result.
>  	 */
> -	ret = regmap_read_poll_timeout(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
> +	ret = regmap_read_poll_timeout(priv->map_nolock,
> +				       RTL8365MB_SDS_INDACS_CMD_REG,
>  				       val,
>  				       !(val & RTL8365MB_SDS_INDACS_CMD_BUSY_MASK),
>  				       10, 1000);

[Severity: Low]
This isn't a bug, but the commit message says:

  Keep the existing family C path unchanged and select the new behavior
  from the driver's chip-family metadata

Is that accurate, given the changes to these helpers?

Family C also uses rtl8365mb_sds_write() and rtl8365mb_sds_read(). With
this patch, the RTL8367S and RTL8367SB SerDes paths change as soon as the
patch is applied. That covers rtl8365mb_pcs_config() and
rtl8365mb_pcs_get_state(), both called with index 0. They now hold
priv->map_lock for the whole SDS_INDACS transaction and access the
registers through priv->map_nolock. On the read side, the lock is also
held across the BUSY poll, which can last up to 1 ms.

The last paragraph of the commit message describes the serialization. It
doesn't say that it also applies to family C, or whether it fixes an
existing family C problem.

There may be such a problem. In MLO_AN_INBAND mode,
phylink_ethtool_ksettings_get() (under rtnl only) and phylink_mii_read()
can call pcs_get_state() without phylink's state_mutex held. That call
could overlap with phylink_resolve(), and the two transactions could
then interleave on the SDS window.

If this is meant to fix family C, would it be better as a separate patch
with a Fixes: tag? If not, could the commit message describe it as a
defensive change that also affects family C?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/4ed49960-855f-4c31-b009-3ecb9ac7fb5e%40yahoo.com
