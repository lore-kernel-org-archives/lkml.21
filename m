Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512258;
	b=IcdkJZrnbInTtgB7Dw2EWK1rxPKnyYf/8lB9zXIidFtqK+mFaPP6mvrwUKVuTdCo/NP/
	 p+7IE7F/TJ+TyIny2OSmWo1QAkSWoxCDQP249+rgJ3RWMxbPgQYpFG9PMeQAPRfGYKgOT
	 XvPPvwyPquiGn3AsiSFC44p5s/ivargEWyYsFG4l+LAqghRq9rHypPvOqLsL5OzTzVCxn
	 CKMkhoysZa14sVzq6MCkGyuWbMU/bIwXYXf3Mup77JxdJvX7f3Np8bE+i/U1vXnJ4VweJ
	 RHJjZfrkarxZV9Bt9XABAzXTFVps6ROiaegIwuNVcPUCnuwLUN7os5TklZE2PHVKsqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512258;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u/KiJXiNlXd/iTnnyFi3jFceiurpgG5LMdqSeY0V3qg=;
	b=cUC1CNTlMQFp92UXTWU2ZMgLjp7bvLGhU4TltPZYbSGFckcEQXXo4JS4uLmdFRQv1HhE
	 owKztj26Ndh0oYW8DQyyb+XsICZduLaGZV0frzUp48rJjnahZFBzWgl+naTusOgdPT6t2
	 zaAf9SSWmkEyTzmi6vJwiNVS5ytcmqTrUNkbMbbTnv81xaW9bzFlXc2UMzvP8gKCSsh1a
	 SZSwa6K/VNHf/hM8RjrCrzogU54uIN4vff7janLwJFCxbkd7rauW6NOroPkKtQ/RKBKPL
	 C8VusyCdjzS9bmcOhg7KC+ids6X6a3DqEtV30E9D+ambuIeSUKp+9HA1kFqUsJ/diYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnEhjcC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E131B606A31F;
	Tue, 29 Dec 2026 02:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NnEhjcC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1D91F000DC;
	Tue, 29 Dec 2026 02:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798512257;
	bh=u/KiJXiNlXd/iTnnyFi3jFceiurpgG5LMdqSeY0V3qg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NnEhjcC4zSRGzbGo68M2UxJyKxsZyHc/g4wyxZWjM5bjGJZ4UvtXckiWuFchIch3K
	 GH1GwiKZjTR/WWzgg/6avk1dRGEODYFc1xBFUeQsEg9TeBcfYmGqLcGHvYBi+bVlre
	 QTnT1QwP2LerUnH/4b8f/QVdINp2EEdZ6tz+vhhBJ049TW2dHn8TdhPSmM3BLuM3lG
	 X9bQtmgr2a5ipaiR/jOFGOumOjieNuvfX7g0gMcbYm03uN83dph3aE9Ui/vV2pXUSa
	 P5dTWHsFZHy7LAv39U62vv6s6JySGb1Z52MP702RMLIjYpiiYoeR/70QAd8i7UBv97
	 J9/5acTTlOujQ==
Subject:
 Re: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from the PMA
From: netdev-bot+sashiko@kernel.org
To: shengchao.guo@oss.qualcomm.com
Cc: kuba@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, hongmei.xu@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 02:44:16 +0000
Message-ID: <179851225643.2435140.18089726308780788365@kernel.org>
In-Reply-To: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
References: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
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

New issues:
- [Medium] aqr113c_get_features()
  (drivers/net/phy/aquantia/aquantia_main.c:1137-1147) returns the…

--

net: phy: aquantia: read AQR113C abilities from the PMA

This commit replaces the fixed list of AQR113C link modes with the abilities
read through genphy_c45_pma_read_abilities(). It also sets the PMA/PMD and AN
bits in mmds_present so the read works when the PHY was found via Clause 22,
and keeps the TP port bit from the old list.

> diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
> index 312bae4927a8f..a3c57350d0d7f 100644
> --- a/drivers/net/phy/aquantia/aquantia_main.c
> +++ b/drivers/net/phy/aquantia/aquantia_main.c
> @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
>  
>  static int aqr113c_get_features(struct phy_device *phydev)
>  {
> -	/* AQR113C does not correctly report 10G in PMA extended abilities.
> -	 * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
> +	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> +	 * haven't been read. Set the MMDs needed to read the abilities.
>  	 */
> -	int ret;
> -
> -	ret = aqr111_get_features(phydev);
> -	if (ret)
> -		return ret;
> +	phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
>  
> -	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> -			 phydev->supported);
> +	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
>  
> -	genphy_c45_read_eee_abilities(phydev);
> -	return 0;
> +	return genphy_c45_pma_read_abilities(phydev);

[Severity: Medium]
Can returning the unfiltered PMA abilities from aqr113c_get_features() in
drivers/net/phy/aquantia/aquantia_main.c add backplane link modes to this
twisted pair PHY?

The commit message says:

    1.11 = 0x41fc and 1.21 = 0x0003, i.e. 10M, 100M, 1G, 2.5G, 5G and
    10G.

If the register reads as quoted, 0x41fc also has these bits set:

    MDIO_PMA_EXTABLE_10GBKX4	0x0008
    MDIO_PMA_EXTABLE_10GBKR	0x0010
    MDIO_PMA_EXTABLE_1000BKX	0x0040

The generic helper in drivers/net/phy/phy-c45.c maps each of them to a link
mode:

phy_probe()
  aqr113c_get_features()
    genphy_c45_pma_read_abilities()
      genphy_c45_pma_read_ext_abilities()

	linkmode_mod_bit(ETHTOOL_LINK_MODE_10000baseKX4_Full_BIT,
			 phydev->supported,
			 val & MDIO_PMA_EXTABLE_10GBKX4);
	linkmode_mod_bit(ETHTOOL_LINK_MODE_10000baseKR_Full_BIT,
			 phydev->supported,
			 val & MDIO_PMA_EXTABLE_10GBKR);
	...
	linkmode_mod_bit(ETHTOOL_LINK_MODE_1000baseKX_Full_BIT,
			 phydev->supported,
			 val & MDIO_PMA_EXTABLE_1000BKX);

Nothing clears them afterwards, so they end up in phydev->supported, and
phy_probe() then copies them to phydev->advertising. The old fixed list had
none of these modes.

Neither aqr_config_aneg() nor genphy_c45_an_config_aneg() has a way to
advertise them, as both only program BASE-T modes.

If userspace asks to advertise only one of the backplane modes, the
intersection with phydev->supported in phy_ethtool_ksettings_set() is not
empty, so the request is accepted. Would that clear the BASE-T speed
advertisements without programming the requested mode, and possibly leave the
link down?

Should the three backplane bits be cleared after the PMA read, or the new
modes be described and justified in the commit message?

The old list also provided ETHTOOL_LINK_MODE_MII_BIT through
phy_gbit_features. Only TP is kept here, and the commit message doesn't
mention MII being dropped. Is that intended?

>  }
>  
>  static int aqr_gen4_config_init(struct phy_device *phydev)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225023230.1236116-1-shengchao.guo%40oss.qualcomm.com
