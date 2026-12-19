Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678181;
	b=e53AbV6RZI7tg0Zn+hthZp+LWyb2muJOgh7rEJWGfQf9fwfohmw9YdGa4vlp02PMFi07
	 5X7H5LWmlRkBFGLtD/8H8bREjAs0qpySB05+Ib2ci4cFqp7q6/7cstptPRRhkghgdOsEL
	 Ds6rYuAQ9dj3Jmmb9LTVCSPqO/gwOnYcubSoUpA5pga+iRlccVenPjiKfPWvYoziwSnhM
	 i+DnKFBu2XVDj0i2W/g8ciD6X1rJ8q816wVY0QB3FyKZBbBm+yij8Rh7leCguok/iuCr8
	 yz5w3mobtHgyDielNOes1ffSnfBiUSo0Gy+ji+4wdHrNBrqt5wR7J6cEoOuZYqC0C1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678181;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/5BHkFBxJWR3BiyvMGKdR0WFg/+Gxc7ETVu3SvrfZxc=;
	b=oNUoy0K+V8OcKZsQb45to7mthtwjITegLMutDsB8IsEwSIRmbjxo5kfX1HiC9iP2CraF
	 YQQb8sg4lZU93nCDPWtWJsiJcZPJOqwtXgeOAqfavudmKhGSzt1qM35G0gcHGY9izU0Vg
	 rFrmJDIsyMJHIACrfuj2WYOoHqcbvQ7lk2nPbbb8S4vlS+FKSfO4lzEu3eWd3/2wtNNkL
	 EuTuRHa6x3GtlAl7b9fKng80mWVIa8boBbuI7j/Is9nD/yws+Z5pmfqNCbufbAbVVbkXg
	 cNqr/7ScBHnv53Yg8iLuO5VDeIsWXxyOMrXuQuCqFdez0cx7BXMk7nEbHSqX3fHyQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="cO5syI/Z";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FAE606A331;
	Sat, 19 Dec 2026 11:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8FAE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cO5syI/Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/5BHkFBxJWR3BiyvMGKdR0WFg/+Gxc7ETVu3SvrfZxc=; b=cO5syI/ZKN/ZqAlAZy0Lpiywlg
	sm1qj6zhMvGVw68YWz0/cU3qpJiVTV6ZHuVplgqn1PhWIhFg6qRF83Lb99kObn4BFAeIt4JxyqqfG
	bFECbeyRUeCAtaDmQVjtoV4Jah3FgLWFYvzouuKu8fJiVSIskyilDBUBkY3+PlpJtltQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xesDA-0063y5-3L; Sat, 19 Dec 2026 12:02:48 +0100
Date: Sat, 19 Dec 2026 12:02:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 11/13] net: ftgmac100: Preserve pause frames on NC-SI
 fixed PHY
Message-ID: <a4d6cf6c-5aea-46e9-9670-252529b6593e@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com>
 <20261218085656.3904602-12-william@wkennington.com>
 <8425e305-fbce-405f-98ee-9e3b1d1e3f76@lunn.ch>
 <20261219070145.2228505-1-william@wkennington.com>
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
In-Reply-To: <20261219070145.2228505-1-william@wkennington.com>

On Sat, Dec 19, 2026 at 07:01:45AM +0000, William A. Kennington III wrote:
> On Fri, Dec 18, 2026 at 02:20:33PM +0100, Andrew Lunn wrote:
> > > +	phy_support_asym_pause(phydev);
> >
> > I cannot say i understand what is going on here, but it seems odd you
> > set .pause = 1, .asym_pause = 0, But then say
> > phy_support_asym_pause().  Does the fake negotiation used by
> > fixed-link result in symmetric pause being passed to adjust link? Can
> > async pause be configured by ethtool --pause?
> 
> Using phy_support_asym_pause() there was a mismatch with .pause = 1,
> .asym_pause = 0. I switched it to phy_support_sym_pause(phydev) for v2.

Which i'm not sure is correct. You say in your reply the hardware can
do asym pause. You might never get it via 'negotiation', but if it can
be forced, then you should declare the MAC capability via
phy_support_asym_pause().

	Andrew
