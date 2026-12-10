Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946005;
	b=Cd++kFUtxlLhOD840zwmVgwDzvwZIX/dTEuHbp28Wj9m/YIkvCVu3CHq6SaJQq6fPmkU
	 AjqEMRcbBDeEWnaitdpzTRSiE8JUBA0Xqh8rK8a4ikvNqi0cdojS5ag+Q67LeEa7hhBsH
	 Phl+1A6boj6p4dD02aDsYWou0Kh5lWPupCpI97Ottr1IyITrDQHt1sHjlbHzlz/HxWwYR
	 KYB4khyEecpmKb9wbLZN8aFD0G6cJUunp0MqrS1fYHbxlVniiPWRI73ttKR02WjWoDl9F
	 2aV31ALcshV7mQJHbEfskqX3jrjyictrypWu7IN7Fte52hUhEdXZHdqHp9+wJ0buSPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946005;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1ARinUptECP2IA8iG9gFF6hA2mWytsYgnWrXcFVkmTg=;
	b=SKdlQl1IbTDAqCGUSn7CzjxB8YxS+tg61Y8EN4P9V0YJipvfXnoSJmPBsqMj0dqzKqX4
	 YkfRK9SS32JWFI21pZCqojKg9PUrdn1sTu4iri+oBIGjN3sNMKV7SG+GOuiQ+1gt9hDnJ
	 PVkZPCAgmF+rfIv6jVbDE3n97gMxMXKR2hH3COp9MugWSaRQbDSU1ngs5O6+ScS53vmlr
	 LPgtvOvl2kiN3ROQU0Hi9YO3KKgpqzfm4FHjwXMpWMgaF9DvjXEQ+j6FDTfU4pp9LIvSJ
	 hRWDce9AtbW3CT3khduptAK07of3tD79qPFNIz6eIf++JPUaPgENGvdWiQVrj8LV0HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eQwfky1/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F92C606A696;
	Thu, 10 Dec 2026 23:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQwfky1/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABE1F1F00A1D;
	Thu, 10 Dec 2026 23:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946004;
	bh=1ARinUptECP2IA8iG9gFF6hA2mWytsYgnWrXcFVkmTg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eQwfky1/XkpEhnhMVAn2pr/aXEtXP0SJ+ZgrmgoHRVrOz7cutI8mZSSaX5aRg4baw
	 xNKW7t9Rx5+eZEAprWYsN5Cxj9/2YkwH4GDLN8QaesRSDpuIKnxkjPDlfLMvqPtbOO
	 umIqHQggaECrjMPavdyMIFcH6yhyOEbaBzwd67YHTJHEVbyh0JUytDB3+PmcLERv1A
	 tm5RCq/JITbDPtMLitvCGVfEOdcmlGYv55GAnf6H//j6BHkQ7DTYd976J++ljpYE8k
	 bYlo9R+oJl+d+Cj0ZoqfwzZQP1goi3LOBGS02xwotdJ00ap4GiKma20fKZAGBLLn3q
	 BSvJrG8OVLyMw==
Subject: Re: [PATCH net-next v21 12/15] net: dsa: realtek: rtl8365mb: make
 L2/LUT access work on family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Thu, 10 Dec 2026 23:40:03 +0000
Message-ID: <179694600320.3148.1292218368688227871@kernel.org>
In-Reply-To: <427bed5b-8ae4-43e9-9988-8c21782fc54c@yahoo.com>
References: <427bed5b-8ae4-43e9-9988-8c21782fc54c@yahoo.com>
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

- [Medium] In the enable branch of rtl8365mb_d_pbfid_set()
  (drivers/net/dsa/realtek/rtl8365mb_main.c), PBFID is written first and…

--

net: dsa: realtek: rtl8365mb: make L2/LUT access work on family D

This commit teaches the rtl8365mb table and L2 code how the family D
(RTL8367S-VB) LUT layout and table access differ from family C. It also
uses the family D port-based FID registers to keep an offloaded
VLAN-unaware bridge in FID 1, apart from standalone ports in FID 0. It
also turns on the lookup-hit isolation fallback and limits
max_num_bridges to 1.

Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-6708118180

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index 201382cb70a7c..e79b77baa5e22 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c

[ ... ]

> @@ -2423,6 +2450,54 @@ rtl8365mb_port_set_vlan_egress_mode(struct realtek_priv *priv, int port,
>  			RTL8365MB_PORT_MISC_CFG_VLAN_EGRESS_MODE_MASK, val);
>  }
>  
> +static int rtl8365mb_d_pbfid_set(struct realtek_priv *priv, int port,
> +				 bool enable, u8 fid, u8 restore_fid)
> +{
> +	int ret;
> +
> +	/* PBFID is ignored while PBFIDEN is clear. Write PBFID first when
> +	 * enabling and PBFIDEN first when disabling.
> +	 */
> +	if (enable) {
> +		ret = regmap_update_bits(priv->map,
> +					 RTL8365MB_D_PORT_PBFID_REG(port),
> +					 RTL8365MB_D_PORT_PBFID_MASK, fid);
> +		if (ret) {
> +			/* The write may have reached the chip before the
> +			 * transport reported an error.
> +			 */
> +			(void)regmap_update_bits(priv->map,
> +						 RTL8365MB_D_PORT_PBFID_REG(port),
> +						 RTL8365MB_D_PORT_PBFID_MASK,
> +						 restore_fid);
> +			return ret;
> +		}
> +
> +		ret = regmap_update_bits(priv->map,
> +					 RTL8365MB_D_PORT_PBFIDEN_REG,
> +					 BIT(port), BIT(port));
> +		if (ret)
> +			(void)regmap_update_bits(priv->map,
> +						 RTL8365MB_D_PORT_PBFID_REG(port),
> +						 RTL8365MB_D_PORT_PBFID_MASK,
> +						 restore_fid);
> +
> +		return ret;
> +	}

[Severity: Medium]
If the PBFIDEN regmap_update_bits() call fails here, only PBFID is
restored to restore_fid. Can BIT(port) stay set in
RTL8365MB_D_PORT_PBFIDEN_REG?

The comment on the PBFID step above says a failed write may already have
reached the chip. The same seems to apply to PBFIDEN. For example,
realtek_smi_write_reg() clocks out the last data byte before it checks
the ACK:

    /* Write DATA[15:8] */
    if (ack)
        ret = realtek_smi_write_byte(priv, data >> 8);

So a lost ACK returns -ETIMEDOUT for a write that has already landed.
The callers then unwind as if port-based FID were still off.

In rtl83xx_port_bridge_join()->rtl8365mb_port_set_efid(), restore_fid is
0. The join fails and undo_self_isolation runs, which would leave the
port standalone with PBFIDEN[port] set and PBFID 0.

In rtl8365mb_port_vlan_filtering(), with vlan_filtering == false on a
bridged port, the failure skips past undo_pbfid:

    ret = rtl8365mb_d_pbfid_set(priv, port,
                                !vlan_filtering, pbfid,
                                prev_pbfid);
    if (ret)
        goto undo_egress_mode;

So PBFIDEN is not restored there either. The bridge stays VLAN-aware,
but lookups and learning on the port would be forced into port-based
FID prev_pbfid, which is normally 0, the standalone FID.

Would that bring back the bridge/standalone FID 0 collision this patch
is meant to remove? Would it also break IVL lookups by VID on that port
until a later port_set_efid() or port_vlan_filtering() call clears the
bit?

This code is unchanged at the end of the series, in "net: dsa: realtek:
rtl8365mb: add support for RTL8367S-VB". Would a best-effort
regmap_update_bits(priv->map, RTL8365MB_D_PORT_PBFIDEN_REG, BIT(port), 0)
in this error branch, next to the PBFID restore, cover it?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7e21a9eb-14f5-40b1-ab9b-c88434d294e9%40yahoo.com
