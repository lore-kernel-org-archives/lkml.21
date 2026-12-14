Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216081;
	b=pv8OgIsEgoqlTqRjKcCD4Qat9gL3M4A+aczrtJ1iFkKGFr+hk9RNW4zcVgPb0AKPCX1F
	 fttDICWpy9vt+WS5Cn9sR+DEDAS0GosmtmSphwhnuCJxG2R2ddU+T7geAEgHktVnZopWa
	 Fi/SmTPthSNlO2CxzSIn3ZeROCvdfWjx9+Z4dCoHrlQy6Zp71km8ODoRdl8PyZef/KotX
	 77oz6kXWsc+9PeDRWRp9JnaVMtk437V7K6KZ8QGEWuc/+pkaQi7tCXcx9XulQmBPeWwA5
	 IVCGiS6UCO1IFCm3yrLtwAAbpc8alQsGWPJR3Hqtfx84f2cE63oFkOWuyfspfEBqgwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216081;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xIGxC/1c7IoqidkAcl02Et4TsOA/0dbyHv4d0/brB3c=;
	b=cOOAMQZr8qKnHPLaLLq0Gen4zE4bhFvkGWj/4c1FWP0pBCLvuTV9idLON6m+QtoAXptW
	 NILtXCeYh+wrNXTw7iX+6pAzujxBAafvseEPnDpKSFbADXAu4kKaGu1SDum6wbWG8RU+T
	 XewOZKPDxrHshXOP3CCWDegYanD8zou+/4QW9u9Snx3upyKjEJT6rE8fhVCAkJbf9xWRq
	 zL3pyIBvgTvYZSinvrxEZrsYVsxtvYwpaMxNmkaSvpMuoyKkVrQak054uLw8C7JeQ2q73
	 i74Vf3vvK+ipigIpzd7x0/N3Gd989SuxWP1uOsSjMdhnAR0Z3dH3JjDmKHJq7bFoqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiszA65A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89E8606A31D;
	Mon, 14 Dec 2026 02:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiszA65A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45BC1F00936;
	Mon, 14 Dec 2026 02:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216080;
	bh=xIGxC/1c7IoqidkAcl02Et4TsOA/0dbyHv4d0/brB3c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DiszA65AHCiTOy/5sNVgAePfDMxootCUC+qRovTEvTrUQ3nV9r194nixJq3FH8Fny
	 CAUkNHmE+t83CD5Hg1CgjgglFWMLcS6wK7li2WO1GIYSvuPPL5ieotP2KIFL84B4WR
	 La+BbVL2z67QIzMwENZlju/Xi9uNyhN+jCYtYrNTub8cKkPZWWYKRHD/fCX9f/Ai7V
	 /0DzjEjmQiAMqLXEW8/xslvbb+RLaFjPy4MnPBEA73Iie3BR26WOQJZuOcKR90tCd/
	 +ROiOJvIjMXH8lkaCvRpp5ARo2ittKpekY8gLrkv4fbwNW1YU9GRc4P2axhqVqXIzw
	 M4iavoNR8Dn2w==
Subject: Re: [PATCH net-next v1] r8169: use new Tx descriptor format for TSO
 on RTL8127A
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 02:41:19 +0000
Message-ID: <179721607936.3136.11540311377688024527@kernel.org>
In-Reply-To: <20261210020726.607-1-javen_xu@realsil.com.cn>
References: <20261210020726.607-1-javen_xu@realsil.com.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says that on RTL8127A, TSO traffic "may
  hang the chip" with the legacy Tx descriptor format.
- [Medium] For TCPv6 GSO packets, rtl8169_tso_csum_v3()
  (drivers/net/ethernet/realtek/r8169_main.c) puts no IP-version…
- [Low] After this patch the in-tree descriptions of MAC OCP register
  0xeb58 contradict each other for RTL8127A.

--

r8169: use new Tx descriptor format for TSO on RTL8127A

This patch moves RTL8127A (RTL_GIGA_MAC_VER_80) to a new Tx descriptor
layout in which the GiantSend (TSO) flags are carried in opts2. It adds
rtl8169_tso_csum_v3() for that chip, and rtl_hw_start_8127a() now programs
MAC OCP register 0xeb58 to select the new layout.

> RTL8127A should be used with the new Tx descriptor format, where the
> GiantSend (TSO) flags live in opts2. With the legacy format, TSO
> traffic may hang the chip.

[Severity: Medium]
The commit message describes a chip hang that users can hit today. Should
the patch carry a Fixes: tag and Cc: stable?

RTL_GIGA_MAC_VER_80 has gone through rtl8169_tso_csum_v2() since the chip
was added. That path puts TD1_GTSENV4/TD1_GTSENV6 in opts1. The chip was
added in:

Fixes: f24f7b2f3af9 ("r8169: add support for RTL8127A")

rtl_init_one() also enables TSO/TSO6 by default for this chip:

	if (tp->mac_version >= RTL_GIGA_MAC_VER_46 &&
	    tp->mac_version != RTL_GIGA_MAC_VER_61)
		dev->features |= dev->hw_features;

Without the tag, stable trees that support RTL8127A would not pick up this
fix.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..011ce0d57ecb2 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c

[ ... ]

> @@ -4365,6 +4373,9 @@ static void rtl_hw_start_8127a(struct rtl8169_private *tp)
>  {
>  	rtl_set_def_aspm_entry_latency(tp);
>  	rtl_hw_start_8125_common(tp);
> +
> +	/* enable new TSO descriptor layout */
> +	r8168_mac_ocp_modify(tp, 0xeb58, 0x0003, 0x0002);
>  }

[Severity: Low]
rtl_hw_start_8125_common() also runs for RTL_GIGA_MAC_VER_80, and it
already does this:

	/* disable new tx descriptor format */
	r8168_mac_ocp_modify(tp, 0xeb58, 0x0001, 0x0000);

The commit subject says the chip should use "the new Tx descriptor format".
The tree uses that same name for bit 0 of 0xeb58. Here, though, bit 0 is
cleared again and bit 1 is set instead, under a different name ("new TSO
descriptor layout").

Are bits 1:0 of 0xeb58 a 2-bit format field, where value 2 selects the
layout that rtl8169_tso_csum_v3() produces? If so, could the comment in
rtl_hw_start_8125_common() and the commit message be reworded so they
agree? If not, is this the right bit to select the new layout?

[ ... ]

> @@ -5049,6 +5060,33 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_private *tp,
>  	return true;
>  }
>  
> +static bool rtl8169_tso_csum_v3(struct rtl8169_private *tp,
> +				struct sk_buff *skb, u32 *opts)
> +{
> +	struct skb_shared_info *shinfo = skb_shinfo(skb);
> +	u32 mss = shinfo->gso_size;
> +
> +	/* Only the TSO bits differ from v2 */
> +	if (!mss)
> +		return rtl8169_tso_csum_v2(tp, skb, opts);
> +
> +	if (shinfo->gso_type & SKB_GSO_TCPV4) {
> +		opts[1] |= TD2_GTSENV4;
> +	} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
> +		if (skb_cow_head(skb, 0))
> +			return false;
> +
> +		tcp_v6_gso_csum_prep(skb);
> +	} else {
> +		WARN_ON_ONCE(1);
> +	}
> +
> +	opts[0] |= skb_transport_offset(skb) << GTTCPHO_SHIFT;
> +	opts[1] |= TD2_LSO | TD2_GTSTCP | mss << TD1_MSS_SHIFT;

[Severity: Medium]
For TCPv6 GSO packets, neither descriptor word gets an IP version bit. The
IPv4 branch sets TD2_GTSENV4 in opts2. The TCPV6 branch sets neither the
legacy TD1_GTSENV6 in opts1 nor any opts2 bit. enum rtl_tx_desc_bit_2 also
defines no IPv6 Giant Send bit.

Both existing layouts mark IPv6 explicitly: TD1_GTSENV6 for TSO and
TD1_IPv6_CS for checksum offload. NETIF_F_TSO6 is advertised and enabled
by default for RTL_GIGA_MAC_VER_80. So TCPv6 GSO skbs reach this branch
through rtl8169_start_xmit()->rtl8169_tso_csum_v3().

Does the hardware treat a packet as IPv6 whenever TD2_GTSENV4 is clear? The
rest of opts2 looks fully used, which would fit that design:

  bits 0-17   VLAN and LSO
  bits 18-28  MSS
  bits 29-31  IPv4, TCP, UDP

If the new layout does need an explicit IPv6 indicator, could IPv6 TSO
frames be segmented as IPv4, or hang the Tx engine? In either case, could
a short comment here document the intended behavior?

> +
> +	return true;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210020726.607-1-javen_xu%40realsil.com.cn
