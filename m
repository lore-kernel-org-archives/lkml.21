Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122446;
	b=t6rCTvFsa30HCGwHjUW/cHmxoE6JWDbP3W53oSACdOG/NkOJxISSk5MzozubtIF4gItb
	 GD77R2Gs7iaE2FTyCw6FVQ8TSWpK/N3VD9LAg4W+Yq0xRKoLKsIUldkiA5y8f/xxG2tmP
	 JQR2oywo136tetVtM6vFB+Hibg2hEmNy/DzsAy7MX1mTRpRX0Gbo42mT3j7DkIJdyulqn
	 uejaS21JsXJr1umVunj5plTQe055XMdXdHn3I6cT5l/DlYRBJJG+prAlVq/kWP4YwfZKT
	 0VtCKfN63S/ab7eYb7bliY98hEcYMvbTv1F+N1p9vHkKMwzPAL8HwcUjuySnHS6Dl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122446;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/Ekv+xBAka2gPCve13C+xT4k9A1vG7ZSeQFuMES3XsQ=;
	b=5F+aBFW4oe1kyM5iYto6xjlaDNo0wyc+uhDsRyfkgG4OtWQTJ0bIHSpwdUa8tJ2gvcYg
	 kJPkdnNKuFs0uTyjUzYVLgp2xHolq7+4cKFOIKVJm25r43pMM+oBlw0egcdJyc7Ny5V42
	 PjVTeucjCdqksgelF3RuzBGiIPH08PB36SUoOysZ9sAm623xsrx0NUIR/62OMuS/kC5zN
	 F8Ziu0TMwLpvidrafwERzVOHx1q4jEvEsY6Xd0+JMKE4gZ26mXtTdkToXsFD1glKgoeJK
	 dxcm8WqoyvNfQfVq/hnq4mywgZES6Qc3kc4BtdypiPh0U7/VBOf7NAdMfWxqtmUxalg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ioMqQQkl;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65470606A31A;
	Thu, 24 Dec 2026 14:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65470606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ioMqQQkl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/Ekv+xBAka2gPCve13C+xT4k9A1vG7ZSeQFuMES3XsQ=; b=ioMqQQkl3DvA3+OkJqUqPx9Kga
	xMwpP1wCw8E4rHiqgE1TlNiLAtTPxwV19ssjEKl4B4NQRqzsMVb44J5NJ4iVnhnaoPhZCOi7RBbHF
	XzQkAn5QtZ5ca/ja/XIqw8aQnR7CmQxajzrSZB/CSo3oqBt8sPJ4qqEDMTmq/5vRvUu8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgjmf-006uzJ-V0; Thu, 24 Dec 2026 15:27:09 +0100
Date: Thu, 24 Dec 2026 15:27:09 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: John Morkel <john@morkel.me>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
Message-ID: <60bc3a0e-715e-4d63-bbb3-1e7cc2c537db@lunn.ch>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com>
 <20261224123049.34460-1-john@morkel.me>
 <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com>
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
In-Reply-To: <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com>

On Thu, Dec 24, 2026 at 12:31:43PM +0000, John Morkel wrote:
> Hi Christian
> 
> Thanks for your work on this. I'm working on an out-of-tree GPON
> driver for the AN7581 in my Quantum Fiber Q1000K. It uses the same
> SerDes as your pcs-pon instance.
> 
> > +additionalProperties: false
> 
> 1) Could airoha,an7581-pcs-pon leave out the "mac" reset?
> 
> 14/15 requests "mac" and "phy" as optional exclusive resets, but
> the binding doesn't allow them. This also came up during review
> of v22 [1].
> 
> OpenWrt's an7581.dtsi sets "mac" to EN7581_XPON_MAC_RST for pcs-pon.

You don't need to worry too much about what OpenWRTs .dtsi file
has. Before such a file gets merged to mainline, it will need to pass
mainline quality standards, which might result in changes. So we don't
worry about forward/backward compatibility with out of tree DT files.

Also, in theory, out of tree drivers do exist, but for mainline we
don't care about them, or take any account of them. Only once merged
into mainline does backward/forward compatibility kick in.

     Andrew
