Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088349;
	b=tgAlkUpmSPwIsNdGxJGV9WM6dtHznov47Bs2U1tYt6DFi4WDwV0AshN8vZNC41gY3CKV
	 zDB/cx6uXpILi3pqPCCpQ/awoBsZrn6sKJR5RG3xQN5blF3fZ5MSniyX87IV2MpaOeOnw
	 2serSFDYCUhAX44QVh0LgLLFKjCle/utipiVjKbheIeBBU3CbCjQrgaAB/yzYve4GxDXP
	 Rc4y9wXwJUex32oMTkEaLKk2AzjWGaYm9YsDZ2v4dTU2E6vjSEJvwUFI0wMwDQNWj8pjn
	 /dXqzEaaDbHvX8Cw9LJ++dFwHhLw9YXLWDL3aEJnxVB77307T1tZX/eyHCI//e614Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088349;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LkgAf+T0Q2pxQTGSmX5cCHmzEJyEewKKLP/yvQ8VJ7U=;
	b=U8bgn8YdnXlYGphvunv2egLaxYJyoFflBuU6YaZCpMGi0wC2+CFMEPWCbssVhwP8Eu/0
	 D8B/v29JhXvdiYbqx7t1/6wiiAl8H97CMFJWjPCKWZY1HW3aTMSR1nUE20/ZAnsmkhXie
	 dZftkseDbUo6grSZRpHq114dctvFCFSpGdFWQTSUw2d0wr+BQwU8O9FvFZABUkY6zhGzn
	 tWUWhQxJ96Cy1mgEYM5KU/KdvYdXAB2KKnPmnrkvGl/gQDTA4I4ICvkpBae+uDgMALSCi
	 lmtn4Uih18EYRS1xehSHC1zvzY/Ckg751oBp63dr27qFbyR11UieleIgsT7nw40umcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vBIoCuP6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506D0606A31A;
	Tue,  1 Dec 2026 01:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 506D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vBIoCuP6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=LkgAf+T0Q2pxQTGSmX5cCHmzEJyEewKKLP/yvQ8VJ7U=; b=vBIoCuP6Bnzdn+cn4gD/tGBdB1
	xxWUjB02G4gZLn2n1fabgFZlaaWcPq0lHmRqpGdV/9aCtqqZqBYT1Qpu9HSbdPDZtu/sECaaDnPV3
	OJs7eVXM2MuEdeNITejzkuWWhj0UDv0iQjYNJtml8hB28UwZliHVTpPVCMMRnAkUIv+U=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYCcI-002Twf-Kx; Tue, 01 Dec 2026 02:25:10 +0100
Date: Tue, 1 Dec 2026 02:25:10 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Javen <javen_xu@realsil.com.cn>
Cc: Vladimir Oltean <vladimir.oltean@nxp.com>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>,
	"maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"daniel@makrotopia.org" <daniel@makrotopia.org>
Subject: Re: [PATCH net-next v4 3/3] net: phy: realtek: add hardware
 timestamping for RTL8127a
Message-ID: <907fa080-bc18-4c1f-8b52-b06b892cdaa5@lunn.ch>
References: <20261125090217.1198-1-javen_xu@realsil.com.cn>
 <20261125090217.1198-1-javen_xu@realsil.com.cn>
 <20261125090217.1198-4-javen_xu@realsil.com.cn>
 <20261125090217.1198-4-javen_xu@realsil.com.cn>
 <awathfkR13ZQH6g9@lxl00025.wbi.nxp.com>
 <15f473435a41440da45c6d070edc1128@realsil.com.cn>
 <07ddc9e6-2604-47d4-9e68-eedfaa4ee142@lunn.ch>
 <43e9de91177b4ffaa7b1c22c45109578@realsil.com.cn>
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
In-Reply-To: <43e9de91177b4ffaa7b1c22c45109578@realsil.com.cn>

> When both mac and phy support ptp timestamp, and the user has not
> selected a provider(dev->hwprov is NULL), the core uses the mac.

We try to keep policy out of the kernel. It is policy to decide which
stamper to use, so it should be userspace which decides and sets
dev->hwprov. This is however a new feature, so we need to ensure it
does not cause regressions with older code. So that is what this
phy_is_default_hwtstamp() is about. The Marvell stampers have been
around a while.

Since yours is a new device, you should be using dev->hwprov. I guess
it is a reasonably simple patch to ptp4l.

   Andrew
