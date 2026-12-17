Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522336;
	b=NmfRxaILACGl4uLztfzOgog0K+njxQkEw597E2P5Rr8mH0wYrRXOvTg56wTtf5pFjXc1
	 eGNp+FxHCXtPq0z/hyTil7mos89BXNYNyJkvJLCaTxYnIIE2v4v6gArgWfG8tFIG3hJm2
	 24zIxTIo7e4zC4ipBDgtKd7Dp3HolzCxhbJW20L6+EIw5dLPl94CfmrIQgEyvZNlysAVa
	 Pqk00rugVA3z56FE8pKDR6i1FogUH5KTcKNclsylxZk/0oWi6Nx0Zqv3d6vNBkgLr3MdI
	 SOcHSWpdE1bH/BQDNnIOJvA1dm64WW6kWI/6qEfK5b1xy31+9ad6fcsJZ/pvJgfWo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522336;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B1iRk2XnCTixhUq/jNMsEAL4/2BNJkGdV99t+d78JR4=;
	b=XFKOTYD/KbpvPOsbe47Eg6a2a9t6dbQuO3dFr7nwzwU9Ucm+g9D+b+ZMji74dhrRX2Zk
	 h6d87vsu/GNi1thAhVmQa/YYgk22QpM5NCQ5ZvSgRvlI6RT2AGg9k4OQabaaAjnaJn/2X
	 WfPyg7bBtUJODP68IJfQXgBXSdWm4AyYp4JHhFiIBSe0jB6b+ASaZ7KDrRgFcVe/pYdMB
	 A3F7Z6V47lvBjV+nqeIaOx9v/UIr9F9SvlODCpxZRUwH8kgUAGS0FWKtjUnPX1dAn17u7
	 k4TQILczN5DS+VecsubXmhrdemt94fyrFReNrmmssRGwGA0gKzEaGvDKydXI0wp4VnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7kX90Rn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEC3606A31D;
	Thu, 17 Dec 2026 15:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7kX90Rn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4901F000DA;
	Thu, 17 Dec 2026 15:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522335;
	bh=B1iRk2XnCTixhUq/jNMsEAL4/2BNJkGdV99t+d78JR4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N7kX90RnrH4SYZFVOP3r/W2VOH/vvM7ilRI7n3bLT8u9pU/qAtR2LwadLDhVwFUlW
	 ErSaiYh0T3HWeYay21hC/QWL2Dwk0VAv34dc3Vx4TamdCPWHZwuw3uAVXjIaB4dFla
	 sugR5miGKeU2ZHaiNKmHiSvgShcl9CxdDDvbrLYnh0UZH+d0PQtHqlBruGz2oozJb4
	 Jb68y7USlocR23d/zBvwAEssZtkmdNkshuFzByWDorZy3hRuxQ7Ku8L1/rt+r7Jd6d
	 vNwhD/Cx6O46GcPYEWyGzkjmhCqg6sTyvNVf7wvaXPD5nSBjm3sxKDfMkP7DEkAUXz
	 4nfJLzb4MgbxA==
Subject: Re: [PATCH net v2] bng_en: add the 800G CR8 and SR8 PHY types to
 bnge_phy_types
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 15:45:34 +0000
Message-ID: <179752233466.3147.6255348744794363657@kernel.org>
In-Reply-To: <179730623930.3231201.14266343274211646282@gmail.com>
References: <179730623930.3231201.14266343274211646282@gmail.com>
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

- [Medium] The patch fixes 800G CR8 and SR8 but still leaves 800G_BASEDR8
  (0x3d) unmapped, and the commit message's reason for skipping DR8 does…
- [Low] The commit message says "On an 800G CR8 or SR8 port the media is
  unknown".

--

bng_en: add the 800G CR8 and SR8 PHY types to bnge_phy_types

This patch adds 800G_BASECR8 and 800G_BASESR8 entries to
bnge_phy_types[]. With them, bnge_get_media() returns BNGE_MEDIA_CR and
BNGE_MEDIA_SR for these PHY types instead of BNGE_MEDIA_UNKNOWN. The
800G LR8, ER8, FR8 and DR8 types are intentionally left unmapped.

> The 800G row of bnge_link_modes[] has CR8, SR8 and KR8 entries. On an
> 800G CR8 or SR8 port the media is unknown, so bnge_get_link_mode()
> returns BNGE_LINK_MODE_UNKNOWN, link ksettings fall back to the default
> speeds, and the preference for the installed media in
> bnge_set_ethtool_speeds() never matches.

[Severity: Low]
Is this accurate for CR8? bnge_get_media() returns BNGE_MEDIA_CR for DAC
media before it looks at phy_type:

drivers/net/ethernet/broadcom/bnge/bnge_link.c:bnge_get_media() {
	switch (link_info->media_type) {
	case PORT_PHY_QCFG_RESP_MEDIA_TYPE_DAC:
		return BNGE_MEDIA_CR;
	default:
		if (link_info->phy_type < ARRAY_SIZE(bnge_phy_types))
			return bnge_phy_types[link_info->phy_type];
		return BNGE_MEDIA_UNKNOWN;
	}
}

So a CR8 port whose firmware reports DAC media already resolved to
BNGE_MEDIA_CR before this patch. The new 800G_BASECR8 entry only changes
behaviour when firmware reports CR8 with a non-DAC media_type.

The SR8 part of the description looks right. The CR8 mapping also
matches the other BASECR entries.

Could the commit message be reworded so it doesn't overstate the CR8
impact?

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> index 3b0dfcf273762..dca72ba6575a6 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> @@ -50,6 +50,8 @@ static const enum bnge_media_type bnge_phy_types[] = {
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
>  };

[Severity: Medium]
After this change bnge_phy_types[] ends at 800G_BASESR8 (0x39). What
happens on an 800G DR8 port?

Firmware can report PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEDR8 (0x3d),
which is also PHY_TYPE_LAST. In that case bnge_get_media() still fails
the bounds check:

	if (link_info->phy_type < ARRAY_SIZE(bnge_phy_types))
		return bnge_phy_types[link_info->phy_type];
	return BNGE_MEDIA_UNKNOWN;

The 800G PAM4_112 row of bnge_link_modes[] has only these entries:

	BNGE_LINK_M(800GB, PAM4_112, CR,        800000baseCR8),
	BNGE_LINK_M(800GB, PAM4_112, SR,        800000baseSR8),
	BNGE_LINK_M(800GB, PAM4_112, KR,        800000baseKR8),

So bnge_get_link_mode() returns BNGE_LINK_MODE_UNKNOWN for DR8, and no
code path ever produces 800000baseDR8.

That leaves DR8 ports with the same symptoms the commit message
describes:

- bnge_get_link_ksettings() falls back to bnge_get_default_speeds().
- The supported, advertised and link partner modes list
  800000baseCR8/SR8/KR8 instead of DR8.
- The installed-media preference in bnge_set_ethtool_speeds() never
  matches.
- bnge_update_speed() never matches an 800000baseDR8 request, so
  advertising 800000baseDR8 sets no speed bit.

The commit message gives this reason for leaving DR8 unmapped:

  "ethtool has no 800G LR8, ER8 or FR8 link mode"

That reason doesn't cover DR8, because include/uapi/linux/ethtool.h
defines:

	ETHTOOL_LINK_MODE_800000baseDR8_Full_BIT	 = 95,
	ETHTOOL_LINK_MODE_800000baseDR8_2_Full_BIT	 = 96,

Would it make sense to add an 800G entry that produces 800000baseDR8?
One option is an 800G LR_ER_FR slot with DR8 mapped to it, another is a
DR media class. Otherwise, could the commit message explain why DR8 is
left out?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179730623930.3231201.14266343274211646282%40gmail.com
