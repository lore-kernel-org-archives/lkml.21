Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355510;
	b=srYDFpD60VrjCY3TMcyneyVECXz5Z0tmC6nSEHEGvLZXbe8l1Q1wd8wqucr6fbNUXpOu
	 0XDeS1OSL8XB0Hu7av2jrVPR/zvl+8TNk5cj3XSmbPywxoZe1TtR7hCcZG0IMFloLYMrL
	 rSMntAlR5It8XZzDihY+CBjUt7M3HdERRUMy5oLEbG/U6y++oAGVckkQR9FVGhpSRBogF
	 3QyndqWijrc6Ee+G5n/s+adb8dQq41s8qp42rQ0pL/MvPX8//CTdjVQKpdPnssczY7ryY
	 5/rJWpqTunTwqrwq5FAR+ZCy+fo2m0wLuIDsjztZM+mZz/r87KHd3ArRyoR/KALov4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355510;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WnVTDIugPIfyDqyS64TftCgEAeKW0WBYDjwU5Ztvl1M=;
	b=xqUx1gTw22DSHuSJzZBSXpi0nDvFTSoDBa51+mg94swKmegCfmpzr0NIgN6G0aEyUlcZ
	 hIYyUN9f4QcA+F10jiTGbvL6w3iPrYeLqLCQzRRyvByjWmft606ALWHNdUWHxScd+v0CQ
	 JF8p6r2d5Bxrry0bocY+7zY9XyoAybHCtiqFiu8KAa638P5PK8hgKz9xxHgmUeSvLLrrn
	 PDZ+xunOZ1HJXA1WXSNskuazFBImD8MnTrvKMX4Tp0sMnUehcJ5WNVYc+8aRQUECRasUn
	 Suz/gyeK6wsiYaysc/FhjTeFP5j0f6PLBIf+LXNXNwGvPwFYzvHKMPZy67KSknt3/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIIcyww4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5353A606A31F;
	Sun, 27 Dec 2026 07:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIIcyww4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9E11F000DD;
	Sun, 27 Dec 2026 07:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798355510;
	bh=WnVTDIugPIfyDqyS64TftCgEAeKW0WBYDjwU5Ztvl1M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dIIcyww4lzO/azj87B/IWc2/bpQNO8xtkzuID7DhPhlcEqzfTveXFHRrmHVreY3l2
	 xxnqGnZeKJjgG/BDxNhTVnPhQISip/fne8Jwz4CqksRxvEyd68E9prqYLB41Jqqvg2
	 s30ax+Ka5umriW2LiW/5ysWWy0rJdiuSRoDt+TjRO/7MTLDLvXOJ+GlACBHtKnfyKt
	 7ArAorndzQRwxF85gipqLTqqWE0ayfIJBLZs6zBuFfXkQWTsD4kXYDKCf7r0Dfp0ji
	 5AGRtE7laBpOXfxjWXdLh6sVuJ1xMjnzp3CphRKRIhbSyI1lvUDj7aj1xb/Y7Ybj4d
	 1yBwZ8a1P6kmw==
Subject: Re: [PATCH net v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 07:11:49 +0000
Message-ID: <179835550903.179043.14062134097661684885@kernel.org>
In-Reply-To: <179800892337.3074526.7902873349824461875@gmail.com>
References: <179800892337.3074526.7902873349824461875@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Mapping 800G_BASEDR8 to BNGE_MEDIA_DR makes a DR8 port stop
  reporting 100G NRZ if firmware sets the 100GB NRZ bit (0x20) in its…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  bnge_get_all_ethtool_lp_speeds()…

--

bng_en: add the 800G CR8, SR8 and DR8 PHY types

This patch maps the 800G CR8, SR8 and DR8 firmware PHY types to media types
in bnge_phy_types[]. It also adds a DR media type, with link modes for all
PAM4 and PAM4_112 speeds. 800G LR8, ER8 and FR8 stay unmapped because ethtool
has no link modes for them.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> index 3b0dfcf273762..d2a0218f90d91 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c

[ ... ]

> @@ -50,6 +51,9 @@ static const enum bnge_media_type bnge_phy_types[] = {
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEDR8] = BNGE_MEDIA_DR,

[Severity: Medium]
Can this mapping make a DR8 port stop reporting 100G NRZ, if firmware sets
the 100GB NRZ bit (0x20) in its speed masks?

The new DR entries cover only the PAM4 and PAM4_112 rows, so
bnge_link_modes[100GB][NRZ][DR] is zero. The speed is then skipped for both
the supported and advertising masks:

drivers/net/ethernet/broadcom/bnge/bnge_link.c:__bnge_get_ethtool_speeds() {
	...
		link_mode = bnge_link_modes[speed][sig_mode][media];
		if (!link_mode)
			continue;
	...
}

Before this patch, the same port resolved to BNGE_MEDIA_UNKNOWN, and the
all-media fallback in bnge_get_ethtool_speeds() listed 100000baseCR4, SR4,
LR4_ER4 and KR4.

The set paths still accept the speed:

  - bnge_force_link_speed() allows forced 100G with 4 or unspecified lanes,
    based only on support_speeds2.

  - bnge_set_ethtool_speeds() accepts the 4-lane 100G modes of any media type
    and sets the NRZ bit in elink_info->advertising.

Could a user then configure a speed that a later get does not show? And if
the advertising mask is read, changed and written back, would 100G NRZ be
dropped from autoneg?

The commit message says the lower speed DR entries are there so that a DR8
port does not lose its modes for those speeds, but 100G NRZ appears to be
lost in that way.

It isn't clear from the source whether firmware ever sets this bit for a DR8
module, but the driver doesn't exclude it.

ethtool has no 4-lane 100G DR mode to put in the table. Would a fallback for
rows without a DR mode work here, or a comment saying that NRZ is
intentionally not reported for DR?

>  };
>  
>  static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)

[ ... ]

> @@ -582,41 +587,48 @@ bnge_link_modes[__BNGE_LINK_SPEED_END]

[ ... ]

>  	/* 200GB PAM4_112 */
>  	BNGE_LINK_M(200GB, PAM4_112, CR,        200000baseCR2),
>  	BNGE_LINK_M(200GB, PAM4_112, SR,        200000baseSR2),
>  	BNGE_LINK_M(200GB, PAM4_112, LR_ER_FR,  200000baseLR2_ER2_FR2),
>  	BNGE_LINK_M(200GB, PAM4_112, KR,        200000baseKR2),
> +	BNGE_LINK_M(200GB, PAM4_112, DR,        200000baseDR2),

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but is the
link partner speed mask being decoded with the wrong bit layout before it
reaches this table?

bnge_update_link() in bnge_hwrm_lib.c stores the firmware field without
converting it:

	link_info->lp_auto_link_speeds =
		le16_to_cpu(resp->link_partner_adv_speeds);

bnge_get_all_ethtool_lp_speeds() in bnge_link.c then passes that mask down to
bnge_encoding_speed_idx(), which only knows the SPEEDS2 layout. In
include/linux/bnge/hsi.h the two layouts assign different meanings to the
same bits, for example:

	#define PORT_PHY_QCFG_RESP_LINK_PARTNER_ADV_SPEEDS_100GB       0x800UL
	#define PORT_PHY_QCFG_RESP_SUPPORT_SPEEDS2_200GB_PAM4_112     0x800UL

If firmware fills the field as hsi.h documents, would a partner advertising
100GB on an autoneg link that is up be reported as 200GB PAM4_112?

With the media mapping from this patch, that would show up in lp_advertising
as 200000baseSR2 on an SR8 port, or 200000baseDR2 on a DR8 port.

The partner's PAM4 abilities are in a separate field,
link_partner_pam4_adv_speeds, which the driver never reads. Should
lp_advertising be built from the two link partner fields using their own bit
definitions?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179800892337.3074526.7902873349824461875%40gmail.com
