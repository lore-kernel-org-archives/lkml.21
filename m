Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477686;
	b=bPcC0oRDPx/LPCelOUVjdkpSCXkZPLom3dBmGIAtV4n6qNn678WfTGFGWQ2sbP9jMPrQ
	 rE7JCloVT7MCHcwCWB8KgIqyvGTAiUXK3C/VN2oEpVoEKzh6h2Da7rKxD9eTctc0/Rcjc
	 qghTBT8MXc4WpMN3z0HNb6WgY6tQ7fQSeKAgC22ZRO+SvguAGZr+PlFEwABEQI74d07Xr
	 6ZD/RIryNNP32zet+bwy6gpJFP+OFt3MgJTSoknF/CIoEWszw95oqeap2590GnMtRar6h
	 kv/J+kM+1VyA0oD9nxdtAIZLxVIJzpqk7UBu2LN5JyKVSMyH6sQSw5BQV845MgCkF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477686;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hc6mfEcjf1sGCNjW0lh7+U+FzMaOuzcE6M4GraO2+2U=;
	b=U7sNCU/Zl+Wb9CGza7oQabVv1TToZi+Av1ZsXdBThQ/xY27vt/82CIcVGOgkPi7SmPxo
	 AMbTkfh5qW/OH02G3im4C8HmMPBh9JK4KpZucHPRprrGTJkkyGTucE5+kT+GVFYFXxGAr
	 6p+MFRovBcDK7u/514H/EOORKykaSQBHaW/PNTHosvgcvgMKBwweKYjlwyTrCG2we7k/a
	 tm6BoZRmxq4WHnR6HUVKCgSdoTR583vZOYJgGwHtnNRahyZ7TQbDOFCc+D8pzT58Ft2MN
	 ODb3318RbKMcQz0iQpe/CPWAB9MhmLgqleZ62yfdy7r27555zTE0Mcp87OpOoRkiKdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ewf4nvUa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FB8606A68A;
	Thu, 17 Dec 2026 03:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ewf4nvUa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B9E1F00936;
	Thu, 17 Dec 2026 03:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477686;
	bh=Hc6mfEcjf1sGCNjW0lh7+U+FzMaOuzcE6M4GraO2+2U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ewf4nvUaNCOt5KBhUDuVmT9DYkuxAZofmMQyhNLMmkw0UorUGgRezjIEEQmBkFO34
	 d+Pgk0XamsRd7Dw2tV4QyFSySMhzRQMb10gnWDh//Dxj+3GJxKkJGndEfIOxlyh/26
	 l9D+blqBwGtIN+m6qgLNGUKa/+TFMRpW/MACMt082BNQEdJDd+RNgDK7J8cyw7KvBA
	 fKkimqf2uKQ4PcPw279Cz2VS+RcYDkN3d4F6p5kERbX6w5aEid9Fm8M6deMoVpLNXn
	 xs0KTSSGCoUPDGMCTT+M9xZE/PYgO3Enhu2vuSitkmOEZV4El0gTsXL8WW0Ft+BocF
	 F0AutdhGealNw==
Subject: Re: [PATCH net-next v25 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Thu, 17 Dec 2026 03:21:25 +0000
Message-ID: <179747768521.3147.9139865406927867943@kernel.org>
In-Reply-To: <56864ec2-9fd4-4175-a290-52621d163116@yahoo.com>
References: <56864ec2-9fd4-4175-a290-52621d163116@yahoo.com>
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

- [Low] This patch rewrites the shared apptrust error in
  rtl83xx_port_set_apptrust() (drivers/net/dsa/realtek/rtl83xx-qos.c) to…

--

net: dsa: realtek: rtl8365mb: use PCP numbering on family D

On family D, this converts between 802.1Q traffic types and the chip's
PCP-style internal priority numbering at the register boundary. It makes
the qos_set_untag_pcp hook optional and rejects PCP apptrust when the hook
is unset. It also rewords the shared apptrust error message in
rtl83xx-qos.c.

Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-7067296792

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.c b/drivers/net/dsa/realtek/rtl8365mb_qos.c
> index d422955f112cd..a525fabdf2e43 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_qos.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_qos.c

[ ... ]

> @@ -531,10 +551,20 @@ int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
>  	if (n != ARRAY_SIZE(rtl8365mb_qos_apptrust_src))
>  		return -EINVAL;
>  
> +	fi = rtl8365mb_get_family_info(priv);
> +
>  	ret = rtl8365mb_qos_check_port(priv, port);
>  	if (ret)
>  		return ret;
>  
> +	/* Without a configurable PCP for untagged frames, the switch cannot
> +	 * assign the requested PCP before 802.1Q priority classification.
> +	 */
> +	if (!fi->qos_set_untag_pcp && trust[RTL83XX_APPTRUST_PCP]) {
> +		dev_err(priv->dev, "PCP apptrust is not supported on this chip\n");
> +		return -EOPNOTSUPP;
> +	}
> +
>  	for (i = 0; i < n; i++)
>  		any |= trust[i];
>  
> diff --git a/drivers/net/dsa/realtek/rtl83xx-qos.c b/drivers/net/dsa/realtek/rtl83xx-qos.c
> index f294222987eff..37b84504cd187 100644
> --- a/drivers/net/dsa/realtek/rtl83xx-qos.c
> +++ b/drivers/net/dsa/realtek/rtl83xx-qos.c
> @@ -196,7 +196,7 @@ int rtl83xx_port_set_apptrust(struct dsa_switch *ds, int port, const u8 *sel,
>  
>  		if (slot < 0 || slot <= prev) {
>  			dev_err(priv->dev,
> -				"unsupported apptrust order; supported: dscp, pcp, dscp pcp\n");
> +				"unsupported apptrust selector or order; dscp must precede pcp\n");
>  			return -EOPNOTSUPP;
>  		}

[Severity: Low]
Could this new message in rtl83xx_port_set_apptrust() mislead users on
family D chips?

The front end only checks that each selector is valid and that the
selectors are in order. The wording suggests that pcp is accepted as long
as dscp comes first.

The same patch makes rtl8365mb_qos_set_apptrust() reject PCP trust in any
position when fi->qos_set_untag_pcp is NULL. Later in the series,
rtl8365mb_family_d in rtl8365mb_main.c sets only the iprio hooks:

static const struct rtl8365mb_family_info rtl8365mb_family_d = {
	.family = RTL8365MB_FAMILY_D,
	...
	.qos_iprio_to_hw = rtl8365mb_d_qos_iprio_to_hw,
	.qos_hw_to_iprio = rtl8365mb_d_qos_hw_to_iprio,
};

The RTL8367S-VB uses this family info.

On an RTL8367S-VB with CONFIG_DCB, setting apptrust to "pcp dscp" prints
"dscp must precede pcp". Retrying with "dscp pcp" then fails in the backend
with "PCP apptrust is not supported on this chip".

Both paths return -EOPNOTSUPP and leave the hardware unchanged. Only the
diagnostic is affected.

The updated kernel-doc in realtek.h says hardware without a configurable
untagged PCP must reject PCP trust. Would it be better to keep the shared
message free of any claim that pcp is supported? Another option is to
reject PCP before the order check on backends that cannot support it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/9d1c4cee-d768-44a5-8a5e-bdd666391f53%40yahoo.com
