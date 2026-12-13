Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162762;
	b=4IU/Ck6mOWMVd4PFwY+9+qhmOfZePn98VAXVLD6l9S+B3ybjIWhsm5pHabfkKGfJSyUe
	 KdnISXD+lnRltiQnlZbviio43wT7qaj2XRGmWmXBwy30JKm589Bi8JoXyqNzlYGF9xxaY
	 lwr/SU21mETCqL/SlUh+cYelJdToT8nc1lArXKHFYAp/crKLHudZrpxAdClrHJ+VY5VqF
	 2lAXhqhJmvMQ2QzZ78cXY81bvh0ROp12KZRYiPSNWS1IXvpwo4owmyV69OFaGcAa6gPvo
	 9fIYVQVldCPmoRxN3lMoqxWaZUs1QQ76O/bnkwxmNzZy+CZiT5LM5XfihJGa/aogutg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162762;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sXkq+vPKu9XkFmaLBERvy+tbcZgWTQs8C0RX0IClsH4=;
	b=YLVXyx0MOYcGWQ6EbGt8m3ClbbcETrip4orytCo3azUoxpagmMYBHjk50JlIbOG2/2h1
	 gW9Aprruf01DOGrSbhBMmRJhnHbpG8pfenbp99b+ackS0rFnq7JS6lClOZLlOjz12KfEE
	 Ahi0YKZBm+msgqDXOd/F3AEVSkuZOkRluHRNxBSXFBK+rZ3euz7V7ZULFQwBRdnS+PyjS
	 JIenp6kNsnewdyc4Ti7hTNFci/qHjJSycqopXRFX/HoyxPGFClCtKD3dnTNTPd3G+87X3
	 4wALwMIDaPvt5BLgm1U5uMm6/y/U/6Yo+fNMQOwgb3sX6bvQWIyyneZ7SPfre1nSUmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WvbP/68z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51062606A336;
	Sun, 13 Dec 2026 11:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvbP/68z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9881F01565;
	Sun, 13 Dec 2026 11:52:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162762;
	bh=sXkq+vPKu9XkFmaLBERvy+tbcZgWTQs8C0RX0IClsH4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WvbP/68zqax4LY7t/7CiJ+mNaaayOQFcxq342miYfVHIPUiLAI8zc7DCb49+b4x99
	 zFjK8Q9giZqB2S5yy4ByETzps6YemdqmBYy9+6Hec68COVITDCPDBtggpw4MSjCt72
	 J1NwGIzzEEKPh46xdW/ieHH725z6ikeY3SxqVbfNzn26+1U8H1qu9E/jPAmFKBdRlN
	 JSQ5KiudVIgaU/IK0NtyT82KdzeXB5R0dfahTid3lOA83JGxIzEMvQu5V4k2Yf8TUr
	 v5yOhls+gItjnTQf3AsSTkzvXefUNxe+3vV7UpRR642Dcwb6grEyp0wdmUT3fLGgPU
	 UfJhv5WGbhIdw==
Subject: Re: [PATCH net-next v23 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Sun, 13 Dec 2026 11:52:40 +0000
Message-ID: <179716276058.3136.1306509013916003880@kernel.org>
In-Reply-To: <09cd394f-d932-4abd-9a07-9308da24a283@yahoo.com>
References: <09cd394f-d932-4abd-9a07-9308da24a283@yahoo.com>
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

- [Low] This patch moves the kernel-doc block of the exported helper
  rtl83xx_port_fast_age() onto the new rtl83xx_port_fast_age_checked()…

--

net: dsa: realtek: rtl8365mb: add VLAN 4k/IVL for family D

This commit adds two-word CVLAN pack/unpack helpers for family D and a
switch-wide IVL/SVL refresh. The refresh runs on vlan_filtering changes
and walks only the VIDs tracked in a new vlan_4k_used bitmap. It also adds
rtl83xx_port_fast_age_checked() so L2 flush errors during the transition
can be seen, and it adds rollback of the old 4K entry when a write fails.

> diff --git a/drivers/net/dsa/realtek/rtl83xx.c b/drivers/net/dsa/realtek/rtl83xx.c
> index ad42c05d0a88d..b727628d72e2e 100644
> --- a/drivers/net/dsa/realtek/rtl83xx.c
> +++ b/drivers/net/dsa/realtek/rtl83xx.c
> @@ -538,7 +538,7 @@ void rtl83xx_port_bridge_leave(struct dsa_switch *ds, int port,
>  EXPORT_SYMBOL_NS_GPL(rtl83xx_port_bridge_leave, "REALTEK_DSA");
>  
>  /**
> - * rtl83xx_port_fast_age() - flush dynamic FDB entries learned on a port
> + * rtl83xx_port_fast_age_checked() - flush dynamic FDB entries on a port
>   * @ds: DSA switch instance
>   * @port: port index
>   *
> @@ -546,23 +546,37 @@ EXPORT_SYMBOL_NS_GPL(rtl83xx_port_bridge_leave, "REALTEK_DSA");
>   * @port.
>   *
>   * Context: Can sleep.
> - * Return: Nothing.
> + * Return: 0 on success, or a negative error code on failure.
>   */
> -void rtl83xx_port_fast_age(struct dsa_switch *ds, int port)
> +int rtl83xx_port_fast_age_checked(struct dsa_switch *ds, int port)
>  {
>  	struct realtek_priv *priv = ds->priv;
>  	int ret;
>  
> -	if (!priv->ops->l2_flush) {
> -		dev_warn_once(priv->dev, "l2_flush op not defined\n");
> -		return;
> -	}
> +	if (!priv->ops->l2_flush)
> +		return -EOPNOTSUPP;
>  
>  	dev_dbg(priv->dev, "fast_age port %d\n", port);
>  
>  	mutex_lock(&priv->l2_lock);
>  	ret = priv->ops->l2_flush(priv, port, 0);
>  	mutex_unlock(&priv->l2_lock);
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_NS_GPL(rtl83xx_port_fast_age_checked, "REALTEK_DSA");
> +
> +void rtl83xx_port_fast_age(struct dsa_switch *ds, int port)
> +{
> +	struct realtek_priv *priv = ds->priv;
> +	int ret;
> +
> +	ret = rtl83xx_port_fast_age_checked(ds, port);
> +	if (ret == -EOPNOTSUPP) {
> +		dev_warn_once(priv->dev, "l2_flush op not defined\n");
> +		return;
> +	}

[Severity: Low]
This isn't a bug, but the kernel-doc block moved from
rtl83xx_port_fast_age() to rtl83xx_port_fast_age_checked().

rtl83xx_port_fast_age() is still exported in the REALTEK_DSA namespace
but now has no kernel-doc. Its exported rtl83xx_* neighbours, such as
rtl83xx_port_bridge_leave() and rtl83xx_port_fdb_add(), all keep theirs.
This is still the case at the end of the series.

Should rtl83xx_port_fast_age() get its own kernel-doc block?

The new Return: line for rtl83xx_port_fast_age_checked() says only
"0 on success, or a negative error code on failure". The wrapper above,
though, reads -EOPNOTSUPP as meaning the l2_flush op is missing.

Could the Return: section say that -EOPNOTSUPP is returned when
priv->ops->l2_flush is not defined?

> +
>  	if (ret)
>  		dev_err(priv->dev, "failed to fast age on port %d: %d\n", port,
>  			ret);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/c445d2af-893b-4249-ae28-765837afb33f%40yahoo.com
