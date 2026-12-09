Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793231;
	b=XLGlPR2/eiSnuxn7+WsH++e2MR1WiJhQT3zx+Ocl/Xop1z7Zcn4OLNMGEe54PltrV1QT
	 bTGj3avAOnnzTotR4CZ7IKQ9SFi18K6mN1gObkyPIKsPzZBaqHgU5RYBCr7hUIfFCa7gf
	 oYU8tUuMJMrYrnqAHJXmftbrkG+wo6nrgk0Dt2WIysKBx50+99mC2ZRN9W3vGs45zlJCX
	 2aOSDjFavlDYtre+zsXmoqVr4CoSmBo0+zXBymeSih8Te0e4QbpPoPltPczJzx7Xh+9Bk
	 eeE0E2nATblG4OHUJg3WLgCcH5Dpj5y8BSiAv0O2vavuUv9G1R9aTYRgYNosxzZneBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793231;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=43XshGTN6er82hgjAMn1OoyJH5+3czuApGWnw/0E1E8=;
	b=QOGWwJcI6Fzg9tVvRxjXYER3Rft4eXcciT0poONNDCBV6/oX9MURAXd67fqlZnCW+/3m
	 kcmdnBv/H3tKVSWTCKpkvi8crCRzXd5C3WKOR/Kfdt8Xzio1hoKly1ch564QkIyOjIE09
	 GgMbFj9OIaofsxIIfrXGHCK46fnZT0Zc3qMUSdNa9IcHztkzw+D8glaKBrBbWALkMHDr5
	 o0XGZY8nSqMBc7yPZthHDWHPsZ1mkPN0NNvFzUjV1vq1vxSfdphK//+x6Ft9sR/1oVtT9
	 zFt2Z5s5VvOqOod1Ib5zpQIyWxkiwpL3QVtW0Kdjn74ue0mWEw9wYd33T1H+a0mdlqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G4v4ue/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F5B606A68B;
	Wed,  9 Dec 2026 05:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4v4ue/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722D41F00A10;
	Wed,  9 Dec 2026 05:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793231;
	bh=43XshGTN6er82hgjAMn1OoyJH5+3czuApGWnw/0E1E8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G4v4ue/Lp6sqS5oHklQGML9MLaNk/CWpF6jcxn+bvqNB/ntfmI6hyD7FkVBvOWtxN
	 JF2v457EvxhSBO6Ku992hePAnPwYi+jZvzaGWfIeI5drwAgcds7MwQqWyeepVkdQ9Y
	 r4aJRVmUVrsUqcuWf1sXkuqf8mOFH3Cgx7mlVMhhaeuoG257x+sh97hAOSLQPIbMSk
	 ni6bGYYqPKrMHVAO0yuIUw7syT0NptHMwTdWPEqCV5C4kAKdkSzQZ/A8czYuHQziGu
	 RDR+HbSz9FvDKBrMu0j/SLIajiDakSCRA03jB1k4nivnkDxlh/rnmW0tv4sZlgT1HA
	 Wyj9V/yEXZi/Q==
Subject: Re: [PATCH net-next v2 4/4] r8169: enable Giga Lite on RTL8168H/EP/FP
From: netdev-bot+sashiko@kernel.org
To: hskim@dilluti0n.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 maxime.chevallier@bootlin.com, daniel@makrotopia.org, nic_swsd@realtek.com,
 andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org, javen_xu@realsil.com.cn,
 bjorn@kernel.org
Date: Wed, 09 Dec 2026 05:13:50 +0000
Message-ID: <179679323004.3148.5612162358150259448@kernel.org>
In-Reply-To: <20261205-giga-lite-v2-4-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-4-5b84410edb9f@dilluti0n.com>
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

- [Low] The patch adds a new row, `{ SPEED_500, COALESCE_DELAY(5000) }`,
  to `rtl_coalesce_info_8168_8136` in…

--

r8169: enable Giga Lite on RTL8168H/EP/FP

This patch enables the Realtek Giga Lite (500 Mbps over two pairs) mode
on RTL8168H, RTL8168EP and RTL8168FP. It does this by setting
RTL_PHY_F_GIGA_LITE on the PHY and MAC_500FD in the phylink capabilities.
RTL8168M is excluded by XID.

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 1da64c6e39e26..59a6c3a5a6451 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c

[ ... ]

> @@ -2290,6 +2292,7 @@ static const struct rtl_coalesce_info rtl_coalesce_info_8169[] = {
>  
>  static const struct rtl_coalesce_info rtl_coalesce_info_8168_8136[] = {
>  	{ SPEED_1000,	COALESCE_DELAY(5000) },
> +	{ SPEED_500,	COALESCE_DELAY(5000) },

[Severity: Low]
Where does the 5us base timer unit for 500 Mbps come from? It looks like
the 1000M value was copied.

The row is needed. When the PHY reports a Giga Lite link,
rtl_mac_link_up() sets tp->speed = SPEED_500. Without a matching entry,
rtl_coalesce_info() would return ERR_PTR(-ELNRNG), and ethtool -c/-C
would fail on a 500 Mbps link.

The scale in this row is then used by rtl_get_coalesce():

    ec->tx_coalesce_usecs = DIV_ROUND_UP(c_us * scale, 1000);

and by rtl_coalesce_choose_scale()/rtl_set_coalesce() to convert usecs
into IntrMitigate ticks. If the real Giga Lite tick is not 5us, wouldn't
the delay ethtool reports and programs at 500 Mbps be off by a constant
factor?

The hardware comment above struct rtl_coalesce_info only lists timer
units for 1000M, 100M and 10M on 8168/8136:

 * For the other
 * bit[1:0] \ speed        1000M           100M            10M
 * 0 0                     5us             2.56us          40.96us
 * 0 1                     40us            20.48us         327.7us
 * 1 0                     80us            40.96us         655.4us
 * 1 1                     160us           81.92us         1.31ms

Should this table get a 500M column so that it matches the code?

The commit message also doesn't mention the coalesce table change. Could
it say why the 1000M unit applies at 500 Mbps, for example by citing a
vendor driver or datasheet, or a measurement?

>  	{ SPEED_100,	COALESCE_DELAY(2560) },
>  	{ SPEED_10,	COALESCE_DELAY(40960) },
>  	{ 0 },

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-giga-lite-v2-0-5b84410edb9f%40dilluti0n.com
