Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435530;
	b=5HjTr5/+z2XsG34KIJk7c/MfcD9Hbw5DEGatBnjmNqaQcYY2z/BjNdUmJgDHczlWHrWm
	 PMplzM52iUoOHSnd1YzIjfBRFWqqBHhm/DF+J+u0skz7+Bfr3/uEYiAJ+3UAkJeMFYYTd
	 GgAp2yJsCxSFPbJ3KCuEvs8CsUqqizVrfU8SKhcNOdyJfsO/NWGaiPikv6VePd5kYLuep
	 FLCGBjnv/9HbEA5sO2FuWes9BOQPIUGiLb0dSGciQ27fKipB0ge9vBpP/P6bPBcB6oaUJ
	 o9thwQsbp9+JRFuKMtacQ2p3DjlIehdw4UssL+pAkZQHKWRg1CdVhseXEc8i4Kkgy6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435530;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UoMvZ7RcxYlzoh8U8UAmw2VU9PKMCm2fvEcoH3RUOOE=;
	b=ZATUDAQYvIatv7vkaiI2upRUWmLzfV85LDbzOF89p72c3RqoCabwI98hD5rlFzP0hBCr
	 AfO60yt5EyFFA6RqdeerWBJybVliepMZgBEGiUPe8RBpnGmxgXnY6VBKpy9L3mEj0NcDZ
	 JLfhJFmV0zysuhGEcslhVTfe7wjdhpD6v/zBxQxaQTnnTqpih9zlcbTdiWYa7HGIoY9Z8
	 ajFGqezwobX/Vx9y8ToqGVlY6r04wSu4nO6ddMjzKVKpH3IKVj101BLHC8A8mwZjv1hIx
	 pUJLBgFwE2t46HAFClmBsUhn6agVy64Rw4KoOKpjBbIrQH+n7dw5y9eKKeK82OOdRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvyjIFmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A96606A31F;
	Mon, 28 Dec 2026 05:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CvyjIFmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2956C1F000DA;
	Mon, 28 Dec 2026 05:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435529;
	bh=UoMvZ7RcxYlzoh8U8UAmw2VU9PKMCm2fvEcoH3RUOOE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CvyjIFmG0rgA1xmbzFXUjWeujHBYKttdT3x9AaqQFpWoHndSZef6fkmtt+H0KsD5U
	 mjjHfoijOAnaXHfCU4qBuCxGTT9M8NdkSaK3zI/1kY+WME3xY2MqcdB0X0O7gJjq04
	 AzUKt5y5sQpbzpecvn/QRlBWhPgwzP0ILawaepFEdoVZ7NRyA9K5dv8nJ0Je2A7wE3
	 U3lDvfYQdFYofts5JNKrL9zgnJKNGAXQDD5lFcbFnZ8SWj6kNhaEFjUOgTckATMaQw
	 187P+JOypD02AVlqlpUovtagK1kQAuljPH7IjeRnobuck7cMW0NRzmtzRkJqtPMz9S
	 1UzbkZJdah50w==
Subject:
 Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
From: netdev-bot+sashiko@kernel.org
To: shengchao.guo@oss.qualcomm.com
Cc: kuba@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, hongmei.xu@oss.qualcomm.com, netdev@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 05:25:28 +0000
Message-ID: <179843552871.179043.2552975627739680788@kernel.org>
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] aqr113c_get_features()
  (drivers/net/phy/aquantia/aquantia_main.c:1137) returns the unfiltered…
- [Medium] aqr113c_get_features() now builds the speed and Autoneg
  capabilities entirely from live PMA/AN registers, but nothing…

--

net: phy: aquantia: read AQR113C abilities from the PMA

This commit replaces the fixed AQR113C link mode list with the abilities
reported by genphy_c45_pma_read_abilities(). It also sets the PMA/PMD and AN
bits in mmds_present so the read works when the PHY was found via Clause 22,
and keeps the TP link mode set explicitly.

> diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/aquantia/aquantia_main.c
> index 312bae4927a8f..a3c57350d0d7f 100644
> --- a/drivers/net/phy/aquantia/aquantia_main.c
> +++ b/drivers/net/phy/aquantia/aquantia_main.c
> @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device *phydev)
>  
>  static int aqr113c_get_features(struct phy_device *phydev)
>  {

[ ... ]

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
Does aqr113c_get_features() now also report backplane modes in
phydev->supported?

The commit message says:

    1.11 = 0x40fc and 1.21 = 0x0003, i.e. 100M, 1G, 2.5G, 5G and 10G.

0x40fc also has the 10GBASE-KX4 (0x0008), 10GBASE-KR (0x0010) and
1000BASE-KX (0x0040) bits set, and these are mapped into the supported mask:

drivers/net/phy/phy-c45.c:genphy_c45_pma_read_ext_abilities() {
    ...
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
    ...
}

The fixed list being replaced had none of these modes. They would now be
advertised by default and reported to userspace on a twisted-pair port.

phy_ethtool_ksettings_set() only masks the requested advertisement with
phydev->supported, so a request for just KR, KX4 or KX would now be accepted
where it previously returned -EINVAL.

Neither aqr_config_aneg() nor genphy_c45_an_config_aneg() can program those
modes. Would such a request clear every BASE-T speed advertisement and leave
the link unable to come up?

Assuming the AQR113C has no usable backplane media side, could the three modes
be cleared after a successful PMA read? If exposing them is intended, could
the commit message say why?

[Severity: Medium]
Can these registers be read before host-loaded firmware has finished starting?

If no firmware is running at probe time, aqr_firmware_load() loads an image
from nvmem or the filesystem. aqr_fw_boot() then releases the microprocessor
and returns immediately:

drivers/net/phy/aquantia/aquantia_firmware.c:aqr_fw_boot() {
    ...
	phy_write_mmd(phydev, MDIO_MMD_VEND1, VEND1_GLOBAL_CONTROL2,
		      VEND1_GLOBAL_CONTROL2_UP_RUN_STALL_OVD);

	return 0;
}

aqr_wait_reset_complete() isn't called again after that, so the sequence is:

phy_probe()
  aqr107_probe()
    aqr_firmware_load()
      aqr_wait_reset_complete()    <- -ETIMEDOUT, no firmware running
      aqr_firmware_load_nvmem() or aqr_firmware_load_fs()
        aqr_fw_boot()              <- returns without waiting
  aqr113c_get_features()
    genphy_c45_pma_read_abilities()

If AN STAT1 and PMA STAT2 still read as zero at that point,
genphy_c45_pma_read_abilities() skips the extended abilities and returns 0
with no speed modes and no Autoneg. phy_probe() then does:

	if (!linkmode_test_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
			       phydev->supported))
		phydev->autoneg = 0;

Would that leave the PHY with no usable speeds and autonegotiation disabled
until it is probed again? The fixed list didn't depend on this timing.

What these registers return while the firmware boots depends on the hardware
and couldn't be confirmed from the code. The driver does already poll in
aqr_wait_reset_complete() and aqr_gen2_fill_interface_modes() for values that
aren't valid right away.

Could aqr_wait_reset_complete() be called after a host firmware load, or
before reading the abilities here?

>  }
>  
>  static int aqr_gen4_config_init(struct phy_device *phydev)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224051715.1129100-1-shengchao.guo%40oss.qualcomm.com
