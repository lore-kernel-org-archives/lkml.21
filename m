Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130989;
	b=ENl+PozUbRnnc6Q83gISE6ycn9afDpYV7jcaNqFbr78GpuVgb8tvSPvcDzdTEn6LTIUC
	 MYBweO8SSnfq5dGDaAKnJbgBIlJ4LJezrcujtxibB2TQgzJHK4omrqcThFGbE28k9K9sa
	 L7QeDIsmlKkJnnnzkhanP71YPgDwQSIAzp9oni0vO/chSAkqr32mIakepQWvQY8xOLVvr
	 0PJJzImgz0k4J+sLpdDpsecSDgoJJlF8OBPBqZpsB6Od58yiStTCFMlUfhEmIk9ihbCZp
	 qjvgl+IjN7RfSOFEKWtGNmv74TIPTd197k0GmYVby5vLoUy1rICH5QfNEWIZYyhTxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130989;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=kheeB73KBIT4MyFa3nDpP9+Xa8LtU4f0RsUsAgD41xk=;
	b=JhXkf+Q+Bi9gClPoulNsrfUBulLtyODPQ0Kne/JMGygeo5Hnpih7cEAwHD6nSh/1XGkn
	 8A1YKBFmIHQEtwqJrjs15Ft1MJh0+OC/r5+wWvuS9L0TWOF9qxQsdG/n0TyIYPNuKEJ69
	 AmVs0PvaodS4Hs2VLhMj4ZB3r/qqlhyqGcOF0km84Ib4ws1qv81uBuVpnM87CYh3t4wEd
	 /ymrXMhbwmcL+BTJ2JjsUAJ6Yq4cIRh6fCW1O/AjyqY1gK84eeXatjzEEeqBoCsf71RNT
	 Ypl8rAkB+a3F0t/3bu9wlMfpHRTDyDXdRlu3zRgqI5vmRt4i3EGY6OvPlBLFGlhbg4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aWuZtiHb;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E581606A32A;
	Tue,  1 Dec 2026 13:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E581606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aWuZtiHb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=kheeB73KBIT4MyFa3nDpP9+Xa8LtU4f0RsUsAgD41xk=; b=aWuZtiHb26JGww1OHCW4W4LBKe
	noysdC9qrtFPx0I6xFlFWp5prNmDLI0oeD4658SHgaYK6OXCZz8RZJ5Srfbb97DjJjE8oBnAf6X6T
	lTaV9rXvLZLgWouG3FvDQ4w0+3HXauxPvZVeH0SteINVwneZeZ9GA/6UYd4CswR/juKQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYNiL-002cVs-Mq; Tue, 01 Dec 2026 14:16:09 +0100
Date: Tue, 1 Dec 2026 14:16:09 +0100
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
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next 1/4] dt-bindings: net: add the Intel CE4100 GbE
Message-ID: <50513673-92e6-409e-84db-7f3b5c45db83@lunn.ch>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>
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
In-Reply-To: <20261201-e1000-phylink-v1-1-21e6f1c816a0@telaak.dev>

Nice to see an intel driver actually using Linux networking subsystems
to driver the hardware.

> +    pci {
> +        #address-cells = <3>;
> +        #size-cells = <2>;
> +
> +        ethernet@c,0 {
> +            compatible = "pci8086,2e6e";
> +            reg = <0x6000 0 0 0 0>;
> +            phy-mode = "rgmii";

It would be good to add a comment here:

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

This works well for MAC/PHY pairs, but not when it is MAC/MAC. I
assume you have the switch inserting the delays? That is O.K, but
having a comment explaining that stops DT developers trying to sneak
passed a phy-mode = 'rgmii' for a MAC/PHY pair because there is an in
tree DT blob doing that.

Thanks
	Andrew
