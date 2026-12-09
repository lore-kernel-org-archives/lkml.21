Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796804451;
	b=yyzAsArrKk+XX07hPwgbmnyuDxXEcEGXdmbo50ICLrgDWiB8GLHVYR/6kenZZZ7QodlP
	 174vmuE1ytnl9HKjpmvp5nYMJEutXoYT1lCsbf3NX6IOVeUXbzb6eFOl9CUZyuog9KwXD
	 zwDw3iJAJY7LvSQfxFGqgq1llCMMqwL1EPhoqHK8AWJ3L+Kdmk+1RHSCzQTGMDL77EOI3
	 cQs1JpBTD/ajzBTOkj4+l38IVw1+R5z323zQgGb3VUdP3GntkZKlFgTdxkfUjPkXkj2SY
	 Hprk/Eg5HkQQvM7KQvUfRe8OwHKySz8nLyr/O1dvyaKJ+j4pKG5izKxdiUWjgUJpOlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
	b=USbQpilspRiPr2ajlQTYpfxFdxED8q2NY3yVozeO7UwcHbH1exLSrur0pWG9xq1RClMm
	 PLqSVBHFCLgeu1IX+H0GehMBuz4ccnXHqqW51XqCpxmygEghmfHHN+k8dPeR+tu6saSBo
	 Q/4wjKF88V9ZAIcybwxNgfRlvD/f4NZiLne8CfOCHMuS5NTy1inI/p6ZvcK1FAKGMpIu+
	 5IV2lFHgNdawoP+o9hhrYfxI6noUDMZtJHq2oC2alYfDcyjbA/su/8gWSE+56wrYrFbib
	 OVGdowITb+2STRtKY6Ff2HN2RbStyC+bujj/PWSMWM/MDN29l9LGDJhFldMBm6nxp8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1dR5xRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE294606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE294606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z1dR5xRC
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-677bc4704cbso487691d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804450; cv=none;
        d=google.com; s=arc-20260327;
        b=r53y3PafkrqgDlJ/0RB55zohfZQHOXs2LaIT9wjcJpY/W1LCRJf8LpX9Ej4zXILkke
         G+uw3SVY3yMv2ly9fVweRfhe5xBLxGxZE56HaknikxCuahA5jl1aJobxoUC7xI/sg8NR
         WWjGsF9w467EYZWRh1Y6ulDJfj88g33h2+2sWBuZgFM+gykZa3cCHNrr3SiZUfuqIeUM
         JubFq9voM6JvC9p5W/+XM0LdxFzTPi6v9gux070yYa8JX+OYErmi+8CkZYDoTwXsEJjS
         XUir6jvvoXr4wgRs+tTWt8G6JgPSW9YUtsdwhBY0I30Wqse7OgyyNhIcAx6XpeHfjyzp
         07JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        fh=IBNRDcujbx1FmLw2TAoZdJTm0hbsqFEleDUIHgk48Sc=;
        b=cOntZB0ttJUT8Ss7Uv5AUr0OdB8jAl4MH8gUfu50IU9YVaHrURcrDbAO2EwjJq6x7Y
         sfgjUb2jiig7Tw3IydTBdliRuYHutuaCW25dxUVHuoUYM2TjQXyOQAde2Ok/U5stoyja
         IToHukP0Pi4005aN3ktxG+9GmhLDWeXFiJE2EiCf8ah40+R58K+MmKyJ1OPV8+PrMPBJ
         1phkg+xt1fo6E4MP9c1iX8aR0nl0nblifV3pqaUguEdQD20hTu7sZoTRS6Xua8XbjKkZ
         d2IuPuUD6XrteR7ckGDSWHti8MgXGb9Zt5Dw1ErnmGVCWiqAcnTce5sPcjB9mfbWxAM/
         di3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804450; x=1797409250; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=Z1dR5xRCXnhEBjtf5c957OjBcgMFU7K74v1wtQ7hDNtFuVyYZKRqwcmKTs/a6A5yRk
         LbskXyrl0VkvnSoW/TOFhmdkBLPn4OXnD6Sv+5c9JvQQDKYEw6yGUc312q/UexARlbFX
         TBLa14e93ZMmR2dRoA/bjRkx5FkVsWHqO1V0HymEk5cCihq7PhVEuK0eE0tlR/w/Upqo
         y82ioW0n0/nlx1kbmzc3makc6uhy/w4+Aid8XErDJR+fbhgK6x/HdCEldfHW3kIyWw3k
         i1cH7fhqma1uusvXRKzw82HX+ueR7kBlFBP8uvn9vN9F1vtirAA8eb5nbwAWDUCr0mzC
         f1Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804450; x=1797409250;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=uRg6Yvi4bcpSuJSqMSLXqauWPVSt1SE28dkLRGnt4oUZjoOiMrCTYYCsy0Tbq/G9pM
         VD+bewY82zYPDhIA9LcEUtuB0JNcQGp4RIwZ6yw3pZsBZGTvdlFECQCS11WGPGuVgwwu
         CAhY5Uqh83NjRk0b+txIpurLDTyM6nHaT2KLokZmEZbdBkJeGNaRiNN4ZDnwffGuHxO3
         1cPRLbefSsO9RWYSjMNmyyB0L8jRX5psBto8UVh9tVtRSllvkT7SLdNAhYrgC1o0yxtT
         +Ybqt5KOmhB0MtP2v4/ebv5oWeDFo1Unfzo8fPKOkkUXBErzmHQ0kJSWrS+jelhztdO8
         U2vw==
X-Forwarded-Encrypted: i=1; AL+hErEm8KrjQQzvhsWT8zieoCgG1ZH+YLbYJLQ9YRhpLCidHw2Mgjb0Qe0thA4HEBubg98ttOPrl0tB/mqbctg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Jdp4b+/TXEU/0N21OrPjKYUrGU8oMYltwOcC/Oh3cRAmUtjde
	SJVTYdjDqP+wBHi3G2MFjaG9KDSTTdzb5nn9AwYjaPLgsHYcx+HCKxSGVwJjk4oB4kC9LKmaoxF
	YbqqzAyyug5peb87RTVaXHptInT5izaE=
X-Gm-Gg: AZFdTZcrahWKzaNAdnKx+jlDEkHpbDeLBJMwFfn/yQkfwoEbJPXoX5x7ftc9ryn2Hef
	aEIoImGhTI86tqnqjrTH+7/40up5NZgT8eDWR3NF3llv1xhXqbbjkpov3a34ne9k6GzBN2pQ3Wu
	d47LPXLeoP6ZeU8qCcUadB4cDvAZoY/6iXlb0SLI0FlLTEgXITb0Q2omhPsbaOx3T8FXZNjjT7E
	4WqevAUZqUI9uuGvOeHRwot4B/PYmg/ExvnC8TLday3ZK/5PLlwd8uv2C0x0+M8bS/KYtCtGvck
	73BsTnoe6LHkxibx3IzcbpeQ4rJUowWTFz55fDhdNJxE/0fecUEnkWBYjTltP102VL6xu2Kj7bS
	kC2AfI9L8CUH3Ri4WT8OSIChHjUcfs68QEmWn8hMWeVEHroCX5MKOBwqL9OQsFHs6k1fjlfFpGN
	5gdxG6p+zcd2p0XCREKknGbwjo7xc8hlI4pvGv6gcLnjbisNiB1tsy5/Vh/bbqHudVoKonLNS5S
	krxZCorSOBY5rvFgA==
X-Received: by 2002:a05:690e:1304:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-6802db9b8cdmr674770d50.138.1796804449688; Wed, 09 Dec 2026
 00:20:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:20:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 23:44:16 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 03:20:47 -0500
X-Gm-Features: Aa3M54rcTcM9Ylo_T_yjPBeQI5girr2KO-AeO2P2Dh5qsIgpi-O8-eoVHd8Qh5s
Message-ID: <CAKb52UTBguhB8QDtfjTD2DKkGE7V34N0tK=YYDAaMHoWDds4ZQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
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

Hi Andrew,

> Normally, we would not hard code knowledge like that here.

I've removed the address check from probe. The five per-port analog
settings are still indexed by MDIO address, so config_init checks the
table bounds before touching any registers. An address with no known
setting returns -EINVAL. This leaves discovery to MDIO and avoids
applying another port's calibration to a PHY described incorrectly in DT.

The tuning tables are now at file scope, and the Kconfig entry is sorted
by its prompt in the MediaTek directory.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:19:59 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> >  MEDIATEK I2C CONTROLLER DRIVER
> > diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> > index 30e9d22c8d1a..c52a25c98993 100644
> > --- a/drivers/net/phy/Kconfig
> > +++ b/drivers/net/phy/Kconfig
> > @@ -366,6 +366,16 @@ config MOTORCOMM_PHY
> >  	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
> >  	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
> >
> > +config MT7620_EPHY
> > +	tristate "MediaTek MT7620 Fast Ethernet PHYs"
>
> When you move this into the mediatek directory, watch out for the
> sorting. It should be based on the tristate string.
>
> > +static int mt7620_ephy_init_shared(struct phy_device *phydev)
> > +{
> > +	static const struct {
> > +		u16 page;
> > +		u8 reg;
> > +		u16 bga;
> > +		u16 qfn;
> > +	} tuning[] = {
>
> Strictly speaking, this break reverse Christmas tree.  You might want
> to move the table out of the function.
>
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
>
> Normally, we would not hard code knowledge like that here. If probe
> has been reached then one of two things have happened:
>
> ID registers are address 2 and 3 have been read, and match this device
> driver. That means there really is hardware here which this driver can
> drive.
>
> There is a node in DT, with the compatible set to indicate this
> driver. Now, that node could well be wrong, and all reads which this
> driver does will return 0xffff. Bad things will happen eventually.
>
> We might put checks in the MDIO bus driver. That is a step closer to
> the switch, and it allows the PHY driver to be reused by a number of
> different switches which might have different numbers of PHYs.
>
> 	Andrew
