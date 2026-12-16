Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453304;
	b=fdzbT/f1Sptk67k66tiuaqIfS8ylJZpGmfD2h9KynWsGOFhf7qQEYj/8BVvbO1LBWanA
	 NTW7EwdsFOc/xQKAvPq8gR8pxsU7OlyKNQ3fsjSKBugJTsqCyk80E2QHfZiQ9hB/NK7mO
	 Gf5anItG22oTMuW1YTZuPI3zt3YIfOwTfygoRcoA9+28HbSp5h9HsPi+jiqRtn7xJXu2u
	 HeiFBIwBJLKdhTGaeH2bZZHtJn1s4IVTVJ/8BK2/FBDEx6nAcManv6HoTxZxOMGqyfLSe
	 iJC0Ynh4lQ9r/5hjqH+l1TbknIVTDkj25vN8ZU2IjQxE6EujXsXV/e09d2l4z5X8DMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453304;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=kUft6AyymQLrOGIveIibJ0RCm5afPfEJjph5MCQwVm0=;
	b=IZGHFyHNb4uPZZVoIEGTOuzEDITSuq58P7mAtY8L3jA46A5DAi2R6yh+cEG9ijFA6mTD
	 C1Rifz05O/u1uRpk+WeP4RbFUui/7/E1VGt3vg4BHMieVfvvhXOWXr0B/yd5xo4ejpXC7
	 FxzRlUUO9XJoOZgAfYmMKOyHfc6p4YQrHoyVGkm7DFdrWTpwaAjVD20QGnAMduQ8bJsTD
	 fyG6DbTLt9VLD6hTKAvWXciweaMuOyFYmzexiLIR7zogPlJuf6l5tZH+Wry0P5rQ6/ixm
	 6HXLV9NhjayDRqMn6ORrO5X/uPtCTHmXvccNnbVSW1EdaLptbpgtXCZyTJ8n8nr6X/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1wZlqRxE;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D7F606A329;
	Wed, 16 Dec 2026 20:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D7F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1wZlqRxE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=kUft6AyymQLrOGIveIibJ0RCm5afPfEJjph5MCQwVm0=; b=1wZlqRxEn+M1UIvgxYsq5hwtO+
	prFY/NAHwyqkt3HGH5tMyAXk27LPoH1/EN5BrqLRqiYM50+oprnK/ezGHclrGjxl4iaRj5JSCXPLc
	cotthAyJC/XWtMR0nT3uDND45dEttwtdsi1cx8vHJK0VF58AX+DsikF6yUBuoq/sltk8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdvi0-005ZIk-Bn; Wed, 16 Dec 2026 21:34:44 +0100
Date: Wed, 16 Dec 2026 21:34:44 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v5 2/4] e1000: use phylink for a CE4100 fixed
 link
Message-ID: <29c5921e-c863-432b-98a8-bdb660ad52a2@lunn.ch>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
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
In-Reply-To: <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>

>  static int e1000_link_test(struct e1000_adapter *adapter, u64 *data)
>  {
>  	struct e1000_hw *hw = &adapter->hw;
> +
> +	/* Under phylink the MAC's link is forced; ask phylink */
> +	if (adapter->phylink) {
> +		*data = !READ_ONCE(adapter->phylink_up);
> +		return *data;

phylink manages the carrier. If there is link, the carrier will be
up. Maybe use that here?

    Andrew
