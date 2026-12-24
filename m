Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108643;
	b=r+DeHr/jPnGpJ1St+RhBFufL5ON53gyYuH+4gJpPkOxp3vbU+9g0b/5XLK/V9qyuom6X
	 u8wo7J886yIVIUQ5MAdhWWVPGLhTDi+XOGDioZPIQbHknEQI2Tc1EeoDjRZYSoVFiQF8v
	 aD+sM2WA7nVgfaPdBt/yY+UZXXPHYvS2zoDlkRrXcvRo4gOdil8fDqCC8bpF0pIcT+RFB
	 SD9BdSwXrE/xjsmebh8svXzeEzgiW9bSDwVD1heptsrQFHufommASQ3KpXXLK5oPhDGuv
	 KaxAb/AKGiKOgle0zONHs4u83P9hAjClThCetL2dSyxgwp6MggMp2ywjOmWURxwht0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108643;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qm2e2hWd5hAJdl4+kC2e43gmWSuVQB7qzyLeCye7yr4=;
	b=b9cZnfRro8AzTjaH+5TsFhmdYiGnpYi0pBwyPG/0d07RqiW7ZLqkNVPELljWkR1aYvzs
	 ZCAuChDx2F0L2Nt3+5JSDtBwaMRPdxIK23aOj705ELTA/dy62ib+EpphQMnUZ0QAra3IL
	 /g9PMNYSRT91mc/6bB+9wyeYf9aacOm5cjOsSk8BnBfnaRL90DqnV+ZmZ9p/IHSLGCEYJ
	 sRvOSWdhsNi7g/ZLlcIxtPLxRDTDpg9vOkBWxakE+UpKV55z3rUFSyE4vdots+smywRqn
	 tu2uiY2xqqxjoSFiLbRCTOUIOM4C1xORfqZETEEtbPTYL5F2HizK6A7otS2+0OoSEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iFRcAoTG;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D31C606A31A;
	Thu, 24 Dec 2026 10:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D31C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=iFRcAoTG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=qm2e2hWd5hAJdl4+kC2e43gmWSuVQB7qzyLeCye7yr4=; b=iFRcAoTGronZitGm7WXGkplSrQ
	oFailQOQnaob+uNxU9f5Q4YQi0rfHtNiGEpqioU9CAdGMzvLiv0KZ07VNZxsiQtji6fxbM/HwdEPg
	+87hSo4gntd9NAzAThKONUIkjHOgqK0Hrh33TMlGIz58fnF4/gq5Dk+JEU9YdzVUC8bo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xggCA-006tVc-7f; Thu, 24 Dec 2026 11:37:14 +0100
Date: Thu, 24 Dec 2026 11:37:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>

> >  static int aqr113c_get_features(struct phy_device *phydev)
> >  {
> > -       /* AQR113C does not correctly report 10G in PMA extended abilities.
> > -        * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
> > +       /* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> > +        * haven't been read. Set the MMDs needed to read the abilities.
> >          */
> > -       int ret;
> > +       phydev->c45_ids.mmds_present |= MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
> >
> > -       ret = aqr111_get_features(phydev);
> > -       if (ret)
> > -               return ret;
> > +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
> >
> > -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> > -                        phydev->supported);
> > -
> > -       genphy_c45_read_eee_abilities(phydev);
> > -       return 0;
> > +       return genphy_c45_pma_read_abilities(phydev);
> >  }
> 
> Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
> now it totally relies on the PMA registers reporting 2.5G/5G/10G
> correctly in case of C22 access for a C45 PHY.

Looking at the driver, the aquantia devices do often seem to get this
wrong. I suspect this might be down to provisioning in the firmware
blob, and provisioning tends to be per board. So there is some risk
here. I really wish this provisioning would go away, so we have
consistent brokenness, but Marvell says it is necessary.

> It does not bring any benefit instead it raises risk if PMA registers
> can't report correctly in some corner cases possibly.

What happens on the platforms you have? Is your provisioning broken in
different ways?

     Andrew
