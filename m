Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857592;
	b=eRxO4Kj5H7Lc6TuWnj5xbgmzMNEB+DcPlu9qV8Fj34U/fM9fXdI3AyN7bO6QsUUVMjZl
	 qIrFvjRwoc0wy7JoKfPU0ngyn4LZGgr1FrZi63iS/pH0EiNQ6FHaCxiegOqWgO4yeFg1U
	 zewAYBc2rtoorZPlMGZnA7gq1WqVI6fNHt3RO8s8hW8S5e1QTTDGzdWPQFeyhWJz0Zg0g
	 N/l9GGpZYGqNo/KGjxmxP+hX0R5eXQtYdl84qTLEbc00ZhGSgYv1P2838hDpic+rzc6Qp
	 zQJz9pvpeBV7X54rlyMjAHn4mYLWdIRmXRntZDiHwszb/jrtnGhhRX+3vKqOCp54R8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857592;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=zYy1MVD2pw1WLqd8mKpvNaAGieNUtMhXaOWLCtBBro4=;
	b=Ju5mgOI/2M3WUFfPNw1JLD/1+qmtKInMbTAgGpbkISL7k63CBhHwRveJ4C4GL0dwyi03
	 rC5SYMAkHmEmSP/xC+D/ERcKz4sfIq49Hu9uLxnvXxCQnxiq++RG8ERPsmSnhhqwxIqzg
	 fucwiYk4jINzFPcUUpP+OcMWABlcL3PXAq+0t0UTaAvyDjhQ7w8pUr6yN/mX3ZyfLkarN
	 xm+oKhJU1fjnthn0AoDp9ZidYGGOQca4jePm/suXinqnsZrzCZNbJ4WkIpIqij+dd2A3h
	 CYPGdjA0fWtDje2mD8x/2LKPnBQpZsOnop8WMJyoaXOIQGUd32ur6Z3+NJhEjT+9cWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QUr9QOeS;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36BB606A681;
	Wed,  9 Dec 2026 23:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36BB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=QUr9QOeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=zYy1MVD2pw1WLqd8mKpvNaAGieNUtMhXaOWLCtBBro4=; b=QU
	r9QOeSuSRaXddAA90o8b6jt3wHM/UoW9lewgNR5hHsxY7OMu1b7C6FNdS8LXVrSlhC0HdHTRHctsi
	uKvSa20Y96SffAXz3+2g9PbqnHkziPArJMjz5rLdmmviFs58CsPXJe8T1WHnZzu7RvfUWwD03Pdmp
	9qugq7kHdO0h1WE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbQjt-004ET7-Q8; Thu, 10 Dec 2026 00:06:21 +0100
Date: Thu, 10 Dec 2026 00:06:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Marek =?iso-8859-1?Q?Beh=FAn?= <kabel@kernel.org>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, davem@davemloft.net,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Christophe Leroy <christophe.leroy@csgroup.eu>,
	Herve Codina <herve.codina@bootlin.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	=?iso-8859-1?Q?K=F6ry?= Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	=?iso-8859-1?Q?Nicol=F2?= Veronese <nicveronese@gmail.com>,
	Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com,
	Daniel Golle <daniel@makrotopia.org>,
	Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
	Frank Wunderlich <frank.wunderlich@linux.dev>,
	Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
Message-ID: <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
 <axk2gdWw1w_WudUN@solitude>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axk2gdWw1w_WudUN@solitude>

On Wed, Dec 09, 2026 at 12:14:14PM +0100, Marek Behún wrote:
> Hi Maxime, thank you! This looks very good. One question below.
> 
> On Fri, Dec 04, 2026 at 12:06:21PM +0100, Maxime Chevallier wrote:
> 
> ...
> 
> > +	wan_mux: mii-mux {
> > +		compatible = "mii-mux-auto";
> > +		#address-cells = <1>;
> > +		#size-cells = <0>;
> > +
> > +		port@0 {
> > +			reg = <0>;
> > +			sfp = <&sfp>;
> > +			takes-precedence;
> > +		};
> 
> SFP port takes precedence unconditionally on Omnia revisions < 32.
> On 32+, it takes precedence by default, but this behavior can be
> changed. I am thinking what would be the most practical solution here
> after PHY mux supports changing the port from userspace:
> 
> - keep the `takes-precedence` property in the device-tree, and on boards
>   revision 32+:
>   - remove the property
>   - add descriptions to the GPIO pins that configure the precedence
> 
> - add custom `mii-mux-turris-omnia` driver that takes care of the
>   revision on Turris Omnia
> 
> What are your thought about this?
> 
> Thank you again for working on this!

I've not looked at this series....

What i do know is that the Marvell switches have the ability to
connect some ports to either in internal PHY, or an external SERDES,
which could be connected to an SFP cage. The mux will select which
ever interface first gets link.

So there needs to be a reasonable degree of flexibility here to
describe different devices behaviour.

	 Andrew
