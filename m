Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576082;
	b=VaObn5Ny349aTUiKAW/K2DRJcQvHVh4WRkVXT1NBEZyDw9FBKXaX5i9PUrqEA6Brzjs3
	 7TtBVoak7JJFIOC0Goldvh0RuUzFllWNc2T/8/OHFpLG/B2XOA9RW4TfJDntFiVf3L5wI
	 9VpdpwEzjkAtWdktPyayjgXs/mje04A4BKNCiOdgHsEKNa4HaLSBuGGxjLicIgJ+YPyy8
	 3n8HN9j3z2hhX7mZBB4lTIPjxXVmFPqS235Zc0XBtLwuyqm1idjl9p8fUg2MopRRMv2F0
	 2UC3Qb+H+kb7mbjtjjLnE1MGqKaap1wNSax5HlE8OPy7akLFKCzFXaFGdlssUG9hmEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576082;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5hgrjmJ9Ixzg2NMrrPyHwCgfLyMJaV8Mtih/aql14Rw=;
	b=1/tceUxKCZgq1xCU8uoQ00Zmwb5RRugXLVqQED5CDdchTxddgVrbwSOcaXaCaz0jSLqf
	 Nh5uz0yc+749U2lMxVA3vW6n4CIwCiplmP+mO2NL4Ma4Bn4/PvL2abBkAP84VaslGj3BM
	 NDPiy1zvoVk0pEi/w7N+yz+xEkgahpYVqzmeUfR1YWFGJmA2JIkp/TyuSilMz/nNH8CyL
	 vkmr66C6NR0BMWS343d4KZtVek4W1JWq7WJbtctJnNNeRcucK678K+XFzUlNogudX01/v
	 sAogrLnX0EdeTEkFNQAW1VmP4PsyaEzAkJi/Y8/96PhcSbjLiuwau3U/2oEJoBuUlUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayoqSGnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BDB606A33F;
	Fri, 18 Dec 2026 06:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ayoqSGnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8DD1F000D9;
	Fri, 18 Dec 2026 06:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576081;
	bh=5hgrjmJ9Ixzg2NMrrPyHwCgfLyMJaV8Mtih/aql14Rw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ayoqSGnw3F+n6e/dc3/4QIlN4mt1g0SRUh3DYTxg6PWI/sv5pIORghOc1khC3Hs2u
	 dUD3BrUqwj23l/1iUjCyoBwniXXmDQIVoABVjHzVfDwfRCZV27AdS68Rw3zY8q+gTf
	 iyyaGFKSjwPhnXA+NVBfY2uLz0Dnr30OBs1K/yt2qyOGMSNaoKrtEoFFGuHvCiwRUO
	 VCZeD3mofSq7f6yy1if/kOg+IzqSLC47MgU3X3e4yTbhrdUm2VbQAu/a8oFf0QCy5C
	 O/NM2F+nx1bOyjsBgrFFbXT81dAZLWt3wzeiRJw+wBq1i5xJzS1r7p+akWb3WhGk4z
	 LgjxOq5Pb7xng==
Subject: Re: [PATCH net-next v19 2/6] net: dsa: motorcomm: use max_ports in
 series for port bounds checking
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Fri, 18 Dec 2026 06:41:20 +0000
Message-ID: <179757608014.3147.15601420810228314685@kernel.org>
In-Reply-To: <20261215064004.2133749-3-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-3-kyle.switch@motor-comm.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says "Validate max_ports against the size
  of priv->ports (and the u32 width of phy_mask) before using it in…

--

net: dsa: motorcomm: use max_ports in series for port bounds checking

This commit replaces the hardcoded YT921X_PORT_NUM with the per-series
max_ports field in the internal MDIO bus read/write port checks and in
the phy_mask setup. It also adds a validation of max_ports in
yt921x_mbus_int_init() before max_ports is used in GENMASK().

> diff --git a/drivers/net/dsa/motorcomm/mdio_bus.c b/drivers/net/dsa/motorcomm/mdio_bus.c
> index a4062e6b0f000..e4f1f0cb3853a 100644
> --- a/drivers/net/dsa/motorcomm/mdio_bus.c
> +++ b/drivers/net/dsa/motorcomm/mdio_bus.c

[ ... ]

> @@ -167,7 +168,13 @@ int yt921x_mbus_int_init(struct yt921x_priv *priv, struct device_node *mnp)
>  	mbus->read = yt921x_mbus_int_read;
>  	mbus->write = yt921x_mbus_int_write;
>  	mbus->parent = dev;
> -	mbus->phy_mask = (u32)~GENMASK(YT921X_PORT_NUM - 1, 0);
> +	max_ports = priv->series->max_ports;
> +	if (max_ports == 0 || max_ports > BITS_PER_TYPE(mbus->phy_mask)) {

[Severity: Medium]
The commit message says:

  Validate max_ports against the size of priv->ports (and the u32
  width of phy_mask) before using it in GENMASK().

Is the priv->ports part of this check missing? This condition only
limits max_ports to BITS_PER_TYPE(mbus->phy_mask), so it accepts any
value up to 32. priv->ports has YT921X_PORT_NUM (11) entries:

drivers/net/dsa/motorcomm/chip.h:
struct yt921x_priv {
    ...
	struct yt921x_port ports[YT921X_PORT_NUM];
    ...
};

This check also runs only from yt921x_dsa_setup(), and only when the
DT has an "mdio" child node:

yt921x_dsa_setup() {
    ...
	child = of_get_child_by_name(np, "mdio");
	if (child) {
		res = yt921x_mbus_int_init(priv, child);
    ...
}

Before that, yt92xx_register_switch() has already used the value
without a check:

	ds->num_ports = priv->series->max_ports;

At the end of the series the YT922x setup path also calls this only
when the node exists, and yt92xx_register_switch() still has no bound.

Suppose a future series entry sets max_ports between 12 and 32. Would
the DSA per-port callbacks then index &priv->ports[port] past the end
of the array, into eee_ports_mask, meters_map, acl_masks and acl_blks?

The u16 cpu_ports_mask and eee_ports_mask also can't hold more than 16
ports.

The in-tree values, YT921X_PORT_NUM and later in the series
YT922X_PORT_NUM, both fit, so nothing can trigger this today.

Would a static_assert or a runtime check that max_ports is no larger
than ARRAY_SIZE(priv->ports) in yt92xx_register_switch(), before
ds->num_ports is set, match what the commit message describes? If not,
could the commit message be corrected?

> +		dev_err(dev, "Invalid max_ports: %u\n", max_ports);
> +		mdiobus_free(mbus);
> +		return -EINVAL;
> +	}
> +	mbus->phy_mask = (u32)~GENMASK(max_ports - 1, 0);
>  
>  	res = of_mdiobus_register(mbus, mnp);
>  	if (res) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215064004.2133749-1-kyle.switch%40motor-comm.com
