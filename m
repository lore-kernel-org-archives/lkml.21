Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038447;
	b=DlNA58JSFupV2UDNIC+vuDJZLCKdsMm73bq3te+J9mZFY3l7e0Ltg9JOzDxp+sJSyTPt
	 e1zHYxmaHRoSH+xRvLahyRu7yIEy9NPV/yWv3utpP+wU0oYAsUXJmAvXfwFWuVM36Na84
	 DQwK0P911nKY+v2TQN6t1r9oUZjuXOCgJ6yeSbgd/nleT81KoFbVOn8k5893Y4UkdQzOp
	 5HbWzyhTQZ1IIAG6uiP57l02fud9eEGGpK3ChvEUqWA66Mw8rzuH2DD86CkOQdn/htKBD
	 AM4ma9IIDcumRHoUs4YkMK47lMOXEEEPrjqSuSidNcYCYSLVGsgpvpPeCd5CF8KmP4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038447;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jFLNgRPEFFnQvqjCGrLei3vN6lTxOZ9y9O0axdKDPSs=;
	b=D4hLOZ6NFyixNHjjB8CRasxJJgMMLWJtbOOduzmudV2cWD+kEDYw7TKUcsIeS5AULOlG
	 ATOk4xwRKgtA2ti2E+M7GB01IEii5K+OSZFjAaAhOXShGMNbwKqqkkINL5ZV/u4tXkjii
	 ZJlNKx9ycBYHlO1B+uSk3I8YGH5ilsrcKIHjRaMQa8DjpGL+Zir2YDIWxhvKvW8cjlpZw
	 xlPmEhDSiIxu7BlI3/EtQDaSkpTP77VCGfEIR1CmBEJwi4B4/dMKLnf++l6Akvug276tz
	 2nvroheRqv/MCBBTGjH1OilfB7MD72czyhdk5XeywPfYKII/XyELyIxwX+qgCuLkcgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ8YLrWq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F82F606A31A;
	Wed, 23 Dec 2026 15:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZ8YLrWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A311F000D9;
	Wed, 23 Dec 2026 15:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798038446;
	bh=jFLNgRPEFFnQvqjCGrLei3vN6lTxOZ9y9O0axdKDPSs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HZ8YLrWqNhSfd1aEONIHiGzFeZvwJSZNDZaSG+kFrnHgiJgVBmAYcA8Pkqna1jg1F
	 QRIjbjCete3FdSam1mbB1qzH2Ib1aNC5jLxDWDTHUw/1tvyycZcznaa8R/f0xPGoR4
	 acJKC/MZKRVahxUBf+nVRmf6dMpZ+7aHLQMXt8VJ8qHrzqHR8LseBEFpT9MBswcJVw
	 KZL+i8f4Ixxi5G/00MVFmmH8SUQ4DyuhO8IkO1thgJMZhcDR4lmEtwGwgeQFBWzp2e
	 HaK6aRnO0ldO913AccICjRp4oBrJ7ElzMFwisFoilXpyWThkyLnrgiDZA4KJL+vcVE
	 TbF1nZsXaVmCw==
Subject:
 Re: [PATCH net v3] r8169: use new Tx descriptor format for TSO on RTL8127A
From: netdev-bot+sashiko@kernel.org
To: javen_xu@realsil.com.cn
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 15:07:25 +0000
Message-ID: <179803844566.179043.7182457489084788332@kernel.org>
In-Reply-To: <20261218033916.588-1-javen_xu@realsil.com.cn>
References: <20261218033916.588-1-javen_xu@realsil.com.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new check in rtl8169_features_check() (`if
  (skb_shinfo(skb)->gso_size > TD_MSS_MAX) features &=…
- [Low] The tree now describes register 0xeb58 in two inconsistent ways.

--

r8169: use new Tx descriptor format for TSO on RTL8127A

This commit switches RTL8127A to the new Tx descriptor format by setting
MAC OCP register 0xeb58[1:0] to 0x02. It also adds rtl8169_tso_csum_v3()
to build TSO descriptors in that layout. Finally, it disables TSO in
rtl8169_features_check() when gso_size exceeds TD_MSS_MAX.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..daf4dc4504a68 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c

[ ... ]

> @@ -4365,6 +4373,9 @@ static void rtl_hw_start_8127a(struct rtl8169_private *tp)
>  {
>  	rtl_set_def_aspm_entry_latency(tp);
>  	rtl_hw_start_8125_common(tp);
> +
> +	/* select RTL8127a new TX desc format */
> +	r8168_mac_ocp_modify(tp, 0xeb58, 0x0003, 0x0002);
>  }

[Severity: Low]
This isn't a bug, but the two places that write 0xeb58 now describe the
register differently. rtl_hw_start_8125_common() is shared by VER_61
through VER_80, and it still has:

rtl_hw_start_8125_common() {
    ...
	/* disable new tx descriptor format */
	r8168_mac_ocp_modify(tp, 0xeb58, 0x0001, 0x0000);
    ...
}

That code treats bit 0 as the only control for the new format. This
patch treats 0xeb58[1:0] as a 2-bit format selector, with 0x02 meaning
the new format.

For VER_80, the "disable" comment in the common helper is now wrong,
because rtl_hw_start_8127a() overrides that step right after the call.

For the other chips, suppose 0xeb58[1:0] really is a 2-bit selector.
Then clearing only bit 0 would not guarantee the legacy format if
firmware or PXE had left bit 1 set. The driver code doesn't show whether
bit 1 means anything on 8125/8126, or whether it survives reset there.

Would it be clearer to write the full field (mask 0x0003) for each chip,
and update the comment in rtl_hw_start_8125_common() to match?

[ ... ]

> @@ -5187,6 +5234,9 @@ static netdev_features_t rtl8169_features_check(struct sk_buff *skb,
>  		if (tp->mac_version == RTL_GIGA_MAC_VER_34)
>  			features = rtl8168evl_fix_tso(skb, features);
>  
> +		if (skb_shinfo(skb)->gso_size > TD_MSS_MAX)
> +			features &= ~NETIF_F_ALL_TSO;
> +

[Severity: Medium]
This check isn't gated on mac_version, so it changes TSO behaviour on
every TSO-capable chip, not only RTL8127A. Is that meant to be part of
this patch?

It also seems to fix an older overflow in the v1 and v2 paths. Commit
4abc3c04810b ("r8169: improve handling of TD_MSS_MAX") removed the
min(mss, TD_MSS_MAX) clamp. Its reasoning was that rtl8169_fix_features()
limits the mtu, so mss can never exceed TD_MSS_MAX.

That reasoning doesn't hold for forwarded GSO skbs, because
__is_skb_forwardable() skips the MTU check for them:

	if (skb_is_gso(skb))
		return true;

So a GRO-aggregated skb that is bridged or mirred-redirected from a
jumbo-MTU port can reach rtl8169_start_xmit() with gso_size > 0x7ff.

In that case rtl8169_tso_csum_v2() does:

	opts[1] |= mss << TD1_MSS_SHIFT;

and the value spills into TD1_IPv4_CS, TD1_TCP_CS and TD1_UDP_CS.

rtl8169_tso_csum_v1() does:

	opts[0] |= mss << TD0_MSS_SHIFT;

and the value spills into opts1 bits 27-31 (TD_LSO, LastFrag, FirstFrag,
RingEnd, DescOwn).

The commit message only says:

    Also disable TSO in rtl8169_features_check() when gso_size exceeds
    TD_MSS_MAX so the 11-bit MSS field cannot overflow into the opts2 TSO
    flags.

and the only tag is:

    Fixes: f24f7b2f3af9 ("r8169: add support for RTL8127A")

The subject says "on RTL8127A" and the Fixes: tag points at the RTL8127A
enablement. Stable kernels that have 4abc3c04810b but not RTL8127A
support would therefore miss this fix.

Could this check go in its own patch that explains the v1/v2 overflow
and carries a Fixes: tag for 4abc3c04810b?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218033916.588-1-javen_xu%40realsil.com.cn
