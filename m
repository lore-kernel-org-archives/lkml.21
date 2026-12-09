Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814864;
	b=CxlUNbr/7l0mwtHjg0Dh9GQaJSL3ZmYJu8oOSrOeYDrMVHoiGg30huOzgsd0eDwNxFl8
	 qujl5mk4m1JLZUKVE/85ZKU1tZYxzazG4mhPwUhjgbFWKmOFoYX3UkEaNYloyc35+3gTb
	 BPqM9SbgQH8h4AMHkvwVxU0byPyqRSZtHvA2Lv6qLpr3EZJDiuE58goYH8Y9Wcy09n5q+
	 AKvYqyyHyQ0PVrfzUeqOCKbmXLTDbL6T6TD8VFevWThdv7yCS1UfjSyl+3OqMfHEX6OYs
	 Kg6YFjvOUQ1Efc9CEtfl4DE3KA05JF+CmeTUjskbV6CCCE+Ex+/HzscewaR4z6m6eTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814864;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=urLkU2rxd7+KmDL56yZxXmtg45aN80dUTqIlLoZm5YY=;
	b=DKqetlvYYR76p7uWtUrYMacgxnWVRbpd4tlglkstPhFnxnt8H7rFTmcut2k0MeGzmIvD
	 WYO75eAIbT+XNJKexyJjYhcUVQZn/caiyDgFfqHOdvQE9WtEuvtav5GLm0a7Oq2o2NdBK
	 Mymy8E48XfRwq9F0LVMnsPe+SkBBQcLL1kC3sMB9Pm92NOXchDDbHWUpACssYk8Mwgf96
	 tlvhwEXOXkcyK3qGjcFv40FPAt5vmbZF0mtCLLb1OXw/iFA/goovIrp46f0q6HBgzLsPI
	 myGKLSbMSaadmvHbnmKc/vUEUwyyNu7Ym2Oi4Zm86jktCaKBcYmx/FUBYaZHVzAPLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsIBx2E9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F411606A32D;
	Wed,  9 Dec 2026 11:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsIBx2E9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441071F0092B;
	Wed,  9 Dec 2026 11:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796814864;
	bh=urLkU2rxd7+KmDL56yZxXmtg45aN80dUTqIlLoZm5YY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZsIBx2E9rSiHt1nNPHImT+IgIGOnZqBDFzPH1lYJz2io4TlvJnQyBawoNcIZx3SP6
	 +lE0iuuSTq6KQR0Op0RKAn1d4eFAUMPqsBi294eY6DWFyYrwDJyIvA1kJ2qV2NVk/E
	 4UJT70f9LHh3Ii0KK1z+vT3FOIyQVeU6FOsqFQIpFfGcvbRsLKIKMea6hiLeB+7w1H
	 D/2wdMM6asvjzdoqOWPLovab/2yNNjjINYUi6L4Rn2sWiD0NY/N2NhA7m8pi8yy4/Y
	 4cj8K24ltHCFasJigQn41GpxDhXlXNk9JgGWKqiSwZBBwHErYzYuzQuQT5AWqvCFSR
	 k2jTM6keLRP+w==
Date: Wed, 9 Dec 2026 12:14:14 +0100
From: Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
	Gregory Clement <gregory.clement@bootlin.com>, Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Christophe Leroy <christophe.leroy@csgroup.eu>, Herve Codina <herve.codina@bootlin.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	=?utf-8?B?S8O2cnk=?= Maincent <kory.maincent@bootlin.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	=?utf-8?Q?Nicol=C3=B2?= Veronese <nicveronese@gmail.com>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
Message-ID: <axk2gdWw1w_WudUN@solitude>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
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
In-Reply-To: <20261204110622.1106492-13-maxime.chevallier@bootlin.com>

Hi Maxime, thank you! This looks very good. One question below.

On Fri, Dec 04, 2026 at 12:06:21PM +0100, Maxime Chevallier wrote:

...

> +	wan_mux: mii-mux {
> +		compatible = "mii-mux-auto";
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		port@0 {
> +			reg = <0>;
> +			sfp = <&sfp>;
> +			takes-precedence;
> +		};

SFP port takes precedence unconditionally on Omnia revisions < 32.
On 32+, it takes precedence by default, but this behavior can be
changed. I am thinking what would be the most practical solution here
after PHY mux supports changing the port from userspace:

- keep the `takes-precedence` property in the device-tree, and on boards
  revision 32+:
  - remove the property
  - add descriptions to the GPIO pins that configure the precedence

- add custom `mii-mux-turris-omnia` driver that takes care of the
  revision on Turris Omnia

What are your thought about this?

Thank you again for working on this!

Marek
