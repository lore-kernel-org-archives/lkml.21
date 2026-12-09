Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804448;
	b=0moHjV6SA0WBK1e5tVAv4HCvjIYjWA8yaVBkC1AIHwCpiHmB581yxKjW0rVpqNH3eBYJ
	 smmjPlJaqBHJrczTdegQGV7IcJVuNm8LJKuGd/2nKQSDA247FCC/6KHAnn8/pwAzEh+pK
	 Q+xQUU9V+pSnotVxXzT+okYgbPDCmMScfTIIonkP47yr2/Meb5cif4q97pWAS4tDbYOFx
	 7aNxvNbjcmFRvBQw7p/ULMHstQxF+eFxxSMmJ7UEWGYkqlf3YqNZrRT8cMzeKc+ZHtuFn
	 pQAslui0I4hY/YztxKrIJssXDxlT0JtgqC8QY1LNMF1EzbN9HG1Wv8kU7GAYjxmCAsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
	b=aK2iyAkqPFZhg3ZcaFkrKiZledif3zLv64J9SDIJUZrocCPpqNb2fWBh05bfn9XUoRsL
	 /z5sPYOZaZo6xWfTmKu57Z2DtkBms6S36sl5A+LfpeFTfuo6AR+BlHI9OszLyiw4v1mML
	 rqdcEg3eNZ4HmWinoA0GGy5ybCMPia8a/LBG9B+2LB2BlODzmlEH0H1bUBACKceMge6ms
	 9n38PJ5fS/bBPPSN802NUu/YCf5fBrFqdkVk3frJAdIHsK84HA+FP51x8bjYy9WW4AFka
	 UutrfJ6rq5cIeh+yzRRHYyDjY1spIDtmRfyxHPdk6/EBNoP59edk+xbdybFKBiMQ0mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8omYoRS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0219C606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0219C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8omYoRS
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67df3b1ca06so805418d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804447; cv=none;
        d=google.com; s=arc-20260327;
        b=UTgUACtonDkg+Ok72mJkTxvN7Vr56KuDj7edNK8Jbc2ceUwTpTnyFwyX6x85s0mHW8
         mwIdGSeE1HPZzdaG+C/Y4AvlZ3cTuFw29zFSLqYL2fH3fNE3s6fUsZGXdcxCt1Nh3Xvg
         L4TWR7m9KER7CzkDoQebQ95V/NXWnrR5SuaOKbDXNR6SFWhYDdEBrzdA9Gj0jvi3xWIT
         SUEMnJ09G10jKbRbuhnwpXWugY7i0QrHJpLb1Az8Ytvn1MSLTd8cdiI9W2bb/3hbK13D
         MHFzLeJ6oilFH6nxAO3LdDKAK/Cm06YYDCz9O0mm+ndCgFdV8lNYuG7glQhSGniT7DzD
         b0tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        fh=7MgqUEXaISAb5GWi/d+6cf2WGPNfq2w/Yxw7r6lrF04=;
        b=s2/xoqrKBfEHbcoAO3dxnTfZy0AG6NZIlXUE02rMp+ooyCynkdYqw+wgOL5mN40cfy
         plBm3AI0qUBFQ7uSRK9hFt6LCNrtKf6h2iqUIdG9AZxfAOZ7c1zx1Kv2enl5K4N2/zLB
         BtEhm8c1ztAkLChHPT1J67Fvz2nkVMiOnXnY3CcWFUUIP2OWPwjkvIEtrULYGiT++yzK
         eRTzNsBReS61m4ZyWv+j/pETPPWbpw2+J4JvWpmpskwbDLki9rEVQy4gG48U86f9fR4p
         yteprBciv4o7+foBZJh8sdIRjWCTuhBrYXXsxig1P72LzEeLqAFTvkiDjBLo+RCJzfO7
         Ji2w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804447; x=1797409247; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        b=E8omYoRS5IN5oNSPIMz78/oLuL4tKeDDZdmfQqw5QXq762ev0DlNRFx1wUuE1Ra/Xq
         NbtnFz/iJ4GJbVWhGtIHmB+jVyRjWUB+ma3QNPQGG9GhY1yz/hTUhafg1DMT43itlfUM
         zg06oAeCvjDX8CAv6+OF1GupzJ99IWaS8c/fr+r3HAma8n+OFJ+R78WhTE7rC+nF6lRG
         Cemu2ZSntp/gmcFto0qGw9S32clVj6uEWVx3fmckB4CihQTg0E+gyeLTYAvHae5hkkUH
         OjjRA4qAGXeO92rF07TmRjkP0aVidE6kwKqax2D1OQzwWJy0q1K4lZ3HzkQEr9cH9YsI
         Yvtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804447; x=1797409247;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        b=WfFhwMJjRa6hbMcbxWbb3wm4YtGD5wxZB7G4Ciii5uePGskeREb+OBCKCBTrQLddeq
         e1pSMprpBMSznvLPjkPBbyaowNU8CVAj+boxsAkTLBL4Xk8wKdKWedf29f6JGcpT8k+r
         65nBTmwh7cTQKSfb80UQMeBqbLF0AqJdgbjeirpkJ/AKUR0P6cbvsEMoceOxnkHO4PQt
         gr1tve6Ze9a87ogYkjEr4ZIxM9hA1CrEcVo/KAc3RHEiK59za0JZ17UcfcgjD9AmmNeX
         cjfp1HmHBUR0SHrW/SmkpILlHeChmnKFGGbKWdVj+LDipL4urcwMe4kJq6nKD2py9WEg
         EzFg==
X-Forwarded-Encrypted: i=1; AL+hErGub8SiFF557nauMgQp42FtR/DEeNIPKIjk5ciXh+KYYPMyK16dWBCKPO8q/KG1ybNnO6OxWhAtKJT0qPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z81nqn8R+LLN9JqPXVaz0zuboNEpOKW0voUWfDwH8R1IreWOxE+
	6K+2iKNU4Hi3kV33COmmDfBsfu2sIYoc0dAhRnjeaNP41x3cOwgBg04KYZr5jkf767oNjpAIlYo
	OxTM7fVdQoRiR36kjCaElUyICb1wNqKg=
X-Gm-Gg: AZFdTZdIv7BXsRLzSJdNm10ZViyfvUz02iiD4jyXtvoz4U9mbIBBnrxn6ERanAg6sIq
	nvoZHYdHi0kkv2NbnYnCrDYn9CxqXfVlZw7CdfYCeDsroUMN1LymNUrhLm5zUnokVRQcnZRhiCd
	EI0SzZNJoLoWJ7Vj9p8avkwZ2tLS3RoIPn14cqUN4RCPSTscjLK8gpRHTcdzAzylBtEWOeoItp6
	Nkg/VLI3fyCDLTBnuEI1r/zznu/9NlmDQ2L3C9TKopiInV3LOVerzvfP5tQo6pLMHZoWRmKgvYW
	JlUUfTd2+zBWDyGzOwSuMtbnIAkwo7ByaptzuOuW4xGFMuxkP+d4164te09IwfQi/7jOBCTSGRp
	pC2Slei/I/hef6VcAFrMstThqVVUV2ysdBVD9EaF/wN9CdvApzoTU4SvGU/y0W1qzqsDQYsyyY5
	OGHfPXz1qLR7cAO4aj39s1NtKNuxw5Ur/8sCrC3YalPhZaO5vE4uYiorvGZYusY7FLhK6ZBaTjE
	uwpoOIperFxvRZvHS94opato1bPELsBP9ngTl8=
X-Received: by 2002:a05:690e:13c7:b0:67d:c167:18da with SMTP id
 956f58d0204a3-6802dad938cmr1005291d50.21.1796804446911; Wed, 09 Dec 2026
 00:20:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:46 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:15 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <axiZXDT3muhpVkrU@makrotopia.org>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <axiZXDT3muhpVkrU@makrotopia.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:46 -0800
X-Gm-Features: Aa3M54pQBnSbRTfXSeJqL4MknIvJ2fd10Mj-WiVM5T5lbzfAglhEOUNul03CN18
Message-ID: <CAKb52UTEjL_7eb9R85dArtksyQvq1y5gp=TYShC-szSCZn1Tzg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Daniel Golle <daniel@makrotopia.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Qingfang Deng <dqfext@gmail.com>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

> Did you actually see the shared init failing, ie. are you sure the
> retry is actually needed?

I found no shared-init failure in the WE826 logs and have no hardware
case for retrying it. I've switched v2 to phy_package_init_once().
The package lock covers the sequence and its return value, so a second
port sees the same MDIO error if the first port fails partway through.

I've also moved the driver under drivers/net/phy/mediatek/ and used
match data only for the BGA variant, as you suggested.

Thanks,
Gleb


On Tue, 08 Dec 2026 23:57:16 +0000, Daniel Golle <daniel@makrotopia.org> wrote:
> Hi,
>
> see my comments inline below:
>
> On Tue, Dec 08, 2026 at 08:33:26PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> > tuning values that depends on the SoC package, written partly to global
> > registers behind PHY address 1 and partly to each PHY.
> >
> > Add a PHY driver for them. PHY package state makes sure the global
> > registers are written once; the sequence holds the MDIO bus lock across
> > page selection, restores the page on errors, and is only marked done
> > when every write succeeded so that a failed attempt can be retried. The
> > per-port part uses the phylib paged accessors. The package is taken
> > from the SoC information.
> >
> > The tuning values come from the Ralink initialisation sequence used by
> > OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> >
> > The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
> > have not been verified.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  MAINTAINERS                   |   1 +
> >  drivers/net/phy/Kconfig       |  10 +++
> >  drivers/net/phy/Makefile      |   1 +
> >  drivers/net/phy/mt7620-ephy.c | 175 ++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 187 insertions(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index b6331b007ae7..be89e141c5c8 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17057,6 +17057,7 @@ F:	drivers/net/phy/mediatek/mtk-ge-soc.c
> >  F:	drivers/net/phy/mediatek/mtk-phy-lib.c
> >  F:	drivers/net/phy/mediatek/mtk-ge.c
> >  F:	drivers/net/phy/mediatek/mtk.h
> > +F:	drivers/net/phy/mt7620-ephy.c
>
> The driver should be in drivers/net/phy/mediatek/
>
> > diff --git a/drivers/net/phy/mt7620-ephy.c b/drivers/net/phy/mt7620-ephy.c
> > new file mode 100644
> > index 000000000000..a07d1b47bfda
> > --- /dev/null
> > +++ b/drivers/net/phy/mt7620-ephy.c
> > @@ -0,0 +1,175 @@
> > [...]
> > +struct mt7620_ephy_shared {
> > +	bool bga;
> > +	bool initialized;
>
> Drop `initialized` and use `phy_package_init_once()` instead.
>
> > +static int mt7620_ephy_config_init(struct phy_device *phydev)
> > +{
> > +	static const u16 local[] = { 0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313 };
> > +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> > +	int ret = 0;
> > +
> > +	/* Retry failed initialization; do not retune the other active PHYs
> > +	 * when one port is reattached or resumes from power down.
> > +	 */
> > +	phy_package_lock(phydev);
> > +	if (!shared->initialized) {
> > +		ret = mt7620_ephy_init_shared(phydev);
> > +		if (!ret)
> > +			shared->initialized = true;
> > +	}
> > +	phy_package_unlock(phydev);
>
> Should be done with phy_package_init_once(phydev). Did you actually see
> the shared init failing, ie. are you sure the retry is actually needed?
>
>
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return phy_write_paged(phydev, 0xa000, 16, local[phydev->mdio.addr]);
> > +}
> > +
> > +static const bool mt7620_ephy_bga = true;
> > +static const bool mt7620_ephy_qfn;
>
> Remove those two.
>
> > +
> > +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> > +	{ .family = "Ralink", .soc_id = "mt7620a", .data = &mt7620_ephy_bga },
> > +	{ .family = "Ralink", .soc_id = "mt7620n", .data = &mt7620_ephy_qfn },
>
> Keep it Simple:
> 	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
> 	{ .family = "Ralink", .soc_id = "mt7620n" },
>
> > +{ }
> > +};
> > +
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
> > +
> > +	soc = soc_device_match(mt7620_ephy_soc_match);
> > +	if (!soc)
> > +		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
> > +				     "MT7620 SoC identification unavailable\n");
> > +
> > +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
> > +				    sizeof(*shared));
> > +	if (ret)
> > +		return ret;
> > +
> > +	shared = phy_package_get_priv(phydev);
> > +	phy_package_lock(phydev);
> > +	shared->bga = *(const bool *)soc->data;
