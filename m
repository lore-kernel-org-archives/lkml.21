Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168228;
	b=wywtsdp8bQPJlzvGCunhSAKEA+06j+Ppwg0vPhCAwA+ynJdvT6pKxvStoe3R1bAu0QsK
	 IZ2q+nUnMO0eOTU2hMarTyomZ/a5wZzgydqdB7v+l4XqAnWGLfbr3gHmsFxjiJZeFYc8k
	 oQeOtXF9gHtZH2qcSGyN77uVNcU+wiWecOK5DJffy95+7jYpuKmjfuelD+dVXABg1iF5X
	 FEvp/Luyx19a6aVJTQWkuxTJjrQMU7aIDcp/7mLh0qJhLzHo8Ma25I77lnVEgjlGDIEC8
	 gChh6ff2zCt7yKs36oHGIx7kMwBGmWR76qxQsEcR9ImWRy2O6jLo1EtK0fD0nHngNqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168228;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8Bx877naJpLhjGRvZyvPGKxRYmLLZ1p4xrNQkVfYY9k=;
	b=JYTnD5lQYyfq/QYx1widT/Nq2wJAjtKG70EGSWy7Da1t/TPjSamdyjWiDncH60vh8ygd
	 +10l+nwqXMR3xOebfbOryQxAOFUJUuVO1BRKVBND1w7oPpWloEz6a5d+mRQ7Ez6EWaK56
	 +0V9+NINqbPbUjDEsfqswQ9MH1UF84fCDtuXSbep9L+z3UJHkNOmGGGlK9MyiXxXCHoLt
	 Yo5gjxnEos9lOVeNJyKcBUQ8dcNH04N+OMkBY+nML4HngUzMVLOrtdbz5SFfgc6JpTEr+
	 vvSkyjrb2O88v712yM/ytSoV15Px2+YTtE8L6ivB5pFAt/NUpmaDbid6Su3iE6cYymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abuZLhAR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD0A606A698;
	Sun, 13 Dec 2026 13:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=abuZLhAR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72E91F01572;
	Sun, 13 Dec 2026 13:23:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168228;
	bh=8Bx877naJpLhjGRvZyvPGKxRYmLLZ1p4xrNQkVfYY9k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=abuZLhARZ3UFENp9ivycAc1IJlpWtR4+HuKe0f36ak42Z5RvPFiBqm2RYPfh91Ly8
	 P9N7Gw1qy6fiMZl4dWqDEtR5qm+xh+Ywnggxuc0MIt70ZEzicjKk7JSF/pEdit1+QW
	 kdfCNv+dsTTdgTXFXb5O1GIKp8Y4k/pUsmp44hns4AeFHhYV1499L/s9QJOpcXLMwK
	 ioW/9X9GSKVCZ+W8v9454Q22kI3V9hX7LJ0HkHuSwB0lTDXqVphzQ6uhstx6DC6wVn
	 NCBccQ1VxBg7NjNvvQKV56hk35xZVmTHkwpFClZf42rKwDOeasMI1QErE+T/ykL9R1
	 bioLSR+75xSPA==
Subject: Re: [PATCH net] bng_en: add the 800G PHY types to bnge_phy_types
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 13:23:47 +0000
Message-ID: <179716822737.3136.5403661526006480334@kernel.org>
In-Reply-To: <179707933665.2595447.7615587290635743770@gmail.com>
References: <179707933665.2595447.7615587290635743770@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch only fixes the CR8 and SR8 PHY types.

--

bng_en: add the 800G PHY types to bnge_phy_types

This commit adds entries for the 800G PHY types (0x38-0x3d) to
bnge_phy_types[], so bnge_get_media() no longer returns BNGE_MEDIA_UNKNOWN
for those ports. CR8 and SR8 are mapped to CR and SR. LR8, ER8, FR8 and DR8
are mapped to LR_ER_FR, the same classification the 100G to 400G entries
use.

> diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_link.c b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> index 3b0dfcf273762..0d56e8290eac2 100644
> --- a/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> +++ b/drivers/net/ethernet/broadcom/bnge/bnge_link.c
> @@ -50,6 +50,12 @@ static const enum bnge_media_type bnge_phy_types[] = {
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASESR4] = BNGE_MEDIA_SR,
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASELR4] = BNGE_MEDIA_LR_ER_FR,
>  	[PORT_PHY_QCFG_RESP_PHY_TYPE_400G_BASEER4] = BNGE_MEDIA_LR_ER_FR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASECR8] = BNGE_MEDIA_CR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASESR8] = BNGE_MEDIA_SR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASELR8] = BNGE_MEDIA_LR_ER_FR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEER8] = BNGE_MEDIA_LR_ER_FR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEFR8] = BNGE_MEDIA_LR_ER_FR,
> +	[PORT_PHY_QCFG_RESP_PHY_TYPE_800G_BASEDR8] = BNGE_MEDIA_LR_ER_FR,

[Severity: High]
The 800G LR8, ER8, FR8 and DR8 entries map to BNGE_MEDIA_LR_ER_FR. Is
there a matching 800G entry in bnge_link_modes[]? The 800G row only has
CR, SR and KR:

drivers/net/ethernet/broadcom/bnge/bnge_link.c:bnge_link_modes[] {
    ...
	/* 800GB PAM4_112 */
	BNGE_LINK_M(800GB, PAM4_112, CR,        800000baseCR8),
	BNGE_LINK_M(800GB, PAM4_112, SR,        800000baseSR8),
	BNGE_LINK_M(800GB, PAM4_112, KR,        800000baseKR8),
};

So bnge_link_modes[800GB][PAM4_112][LR_ER_FR] is 0. Every 50G to 400G row
has an LR_ER_FR entry, but the 800G row does not.

For these four PHY types, when media_type is not DAC, bnge_get_link_mode()
reads that zero slot:

	link_mode = bnge_link_modes[speed][sig_mode][media];
	if (!link_mode)
		return BNGE_LINK_MODE_UNKNOWN;

and still returns BNGE_LINK_MODE_UNKNOWN. bnge_get_link_ksettings() still
falls back to bnge_get_default_speeds(). The installed-media preference in
bnge_set_ethtool_speeds() (m == media) still never matches an 800G mode.

Those are the symptoms the commit message says this patch fixes, so it
looks like the fix only works for CR8 and SR8.

Is the following part of the commit message accurate for 800G?

  "Add the 800G PHY types, using the same CR/SR/LR_ER_FR classification as
  the existing 100G to 400G entries."

Can this also drop 800G modes that are reported today? Before this patch,
phy_type 0x3a-0x3d was past ARRAY_SIZE(bnge_phy_types), so bnge_get_media()
returned BNGE_MEDIA_UNKNOWN. bnge_get_ethtool_speeds() then took the
all-media path:

	if (media) {
		__bnge_get_ethtool_speeds(fw_mask, media, sig_mode, et_mask);
		return;
	}

	/* list speeds for all media if unknown */
	for (media = 1; media < __BNGE_MEDIA_END; media++)
		__bnge_get_ethtool_speeds(fw_mask, media, sig_mode, et_mask);

That path reported 800000baseCR8, SR8 and KR8 in supported, advertising and
lp_advertising.

With media now LR_ER_FR, only that column is checked.
__bnge_get_ethtool_speeds() skips the zero slot:

		link_mode = bnge_link_modes[speed][sig_mode][media];
		if (!link_mode)
			continue;

As a result, no 800G link mode is set in any of the three masks, while
base.speed still reports SPEED_800000.

On an 800G-only port, supported would contain only the port and FEC bits.
ethnl_auto_linkmodes() builds advertising from supported, so "ethtool -s
<dev> autoneg on speed 800000" would no longer find an 800G mode. Writing
back the reported advertising mask would also drop 800G.

Since this carries a Fixes: tag, stable would pick up this change too.

The ethtool UAPI has ETHTOOL_LINK_MODE_800000baseDR8_Full_BIT, but it has
no 800G LR8, ER8 or FR8 mode. Would it be better to add a matching
bnge_link_modes[] entry, for example BNGE_LINK_M(800GB, PAM4_112,
LR_ER_FR, 800000baseDR8), or to use a separate media class? The other
option is to leave these four PHY types unmapped.

>  };
>  
>  static u32 bnge_fw_to_ethtool_speed(u16 fw_link_speed)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179707933665.2595447.7615587290635743770%40gmail.com
