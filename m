Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906386;
	b=gg9O0psklHhjGcwNCsIyO+rz22ZJcqoN9dz1uwTBi5Ho2Wf5eKwL2wnqS24QeaX7XQ58
	 TdmT1cXuQJm6yiTDYSs3xBBVIgbXroeva82GPuK4DGC9ypFLJ283LuFNlu6J5Dcvpe1a1
	 48BDN0pOrIcSPeyGh8lnsEMLPcZEHyGNAMHz5Oh/tI8MMxsQdgoqDriqFpOTXvmyjB/GQ
	 Im7T4dVu/kNxwwbYhuT+FN7nn3q8yFl7qr/JCm4rdzWou3OSHWoTsv91Qmnbs3PxRiXMk
	 NdBSGTZlubjD9ldXlWV1So3olgcGtvkbcl5b4M/HMA3FErXUBhMST95YUk5bZvs+9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906386;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=XO4C6Y+l1H4f2HDY1jMXU4ar+9Bd/M4KKk3JspGuhJo=;
	b=iK93FVNComchlDlu0Zl0s2Qef+7oYmazhWH9yz6MfsDakOaW8q+Gutza58S0MqHojpyy
	 U9RAfHIs7mCEMZ9zfu98B3xdKLchqD9VtEC9Lj2FvNVPEhC4BX5hgZqxrsWPBHDGXVuLr
	 rt5CypVkB2mmUoPbGf5EcM2a28Kv9Exc3LsUfiLp0ZZ/GUaGoD4tZf07TUUZCw9T6zI4G
	 ZhMymD+FeriQTOsHiL5zt1J6M4CRxz4mS6/ISb2ijO7IF4WR4B1dIdfhHxq2l/x0J6X1m
	 hYd6m4LUAhs09HhD2dWs/eEe2Py8e+RlAd2y4hQJJj8RznHq4lYJy/GU70NfWJHinoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFfJzufe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF16C606A68D;
	Thu, 10 Dec 2026 12:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFfJzufe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22F21F00A04;
	Thu, 10 Dec 2026 12:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906386;
	bh=XO4C6Y+l1H4f2HDY1jMXU4ar+9Bd/M4KKk3JspGuhJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nFfJzufeDP/se5GD3BJezDeAikDDumpdIbXASPrM2rRFEfmEOzkYILA733LE06I5Y
	 ELmLQ23qC/h0OYbKLpkmh80+Ln0riKlocaIM3oC09EzYrQAMzwS8lXG/VckiOHPb3H
	 r3Dy5qK3gI+j7U15L/rE7p5kQMAcNY0RpS58DxuV4qxzUMyM2VBDgHZrke0jVTP64E
	 pIwVN2ZH/UJ4+OwM6/Yv4OzkLxZvnBxlX3g0wbliQdklWxXWTxPccjjvRrRhtVnNMn
	 i+p3DfO2Wn6p0Vqub710vgzxncrvKTpz6u+WcwTH4gKtayhAxCR/IYKr879LsIkt/m
	 JwhezHKKeFfWw==
Date: Thu, 10 Dec 2026 13:39:36 +0100
From: Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, 
	Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>, davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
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
Message-ID: <axqVb6gEUMpzE13C@solitude>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
 <axk2gdWw1w_WudUN@solitude>
 <699e75e2-447c-4b5c-9922-5a2632b9ff04@lunn.ch>
 <cf1da36c-832b-4c9c-82d9-213e7d939e89@bootlin.com>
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
In-Reply-To: <cf1da36c-832b-4c9c-82d9-213e7d939e89@bootlin.com>

On Thu, Dec 10, 2026 at 09:02:37AM +0100, Maxime Chevallier wrote:
> Hi folks,
> 
> On 12/10/26 00:06, Andrew Lunn wrote:
> > On Wed, Dec 09, 2026 at 12:14:14PM +0100, Marek Behún wrote:
> >> Hi Maxime, thank you! This looks very good. One question below.
> >>
> >> On Fri, Dec 04, 2026 at 12:06:21PM +0100, Maxime Chevallier wrote:
> >>
> >> ...
> >>
> >>> +	wan_mux: mii-mux {
> >>> +		compatible = "mii-mux-auto";
> >>> +		#address-cells = <1>;
> >>> +		#size-cells = <0>;
> >>> +
> >>> +		port@0 {
> >>> +			reg = <0>;
> >>> +			sfp = <&sfp>;
> >>> +			takes-precedence;
> >>> +		};
> >>
> >> SFP port takes precedence unconditionally on Omnia revisions < 32.
> >> On 32+, it takes precedence by default, but this behavior can be
> >> changed. I am thinking what would be the most practical solution here
> >> after PHY mux supports changing the port from userspace:
> >>
> >> - keep the `takes-precedence` property in the device-tree, and on boards
> >>   revision 32+:
> >>   - remove the property
> >>   - add descriptions to the GPIO pins that configure the precedence
> >>
> >> - add custom `mii-mux-turris-omnia` driver that takes care of the
> >>   revision on Turris Omnia
> 
> What's the GPIO behaviour on newer revisions ? Do you directly select
> the mux output ?
> 
> If so, there's a GPIO mux coming up in the next series.

...

> Turris Omnia (old one):
> -----------------------
> 
>       +-------
>       |      |
>       v /---SFP
> MAC - MUX
>         \--- PHY - RJ45

Maxime, I am confident that your board is revision 32+,
I remember I specifically sent you such board in order for
you to be able to play with this.

Turris Omnia (rev 32+):

    +----------+
    |          |
    v          |
   MCU--+      |
        |      |
	v /---SFP
  MAC - MUX
          \---PHY - RJ45


So MUX is not controlled directly by MOD_DEF0 pin from SFP cage,
rather the MOD_DEF0 signal goes to MCU and MUX is controlled
by another signal from MCU.

By default, the MCU just forwards the MOD_DEF0 signal to MUX,
for backwards compatibility, but this behavior can be changed.

If you have the turris-omnia-mcu module loaded, and the gpiochip
registered by that module starts GPIOs at index 512
(you can check this with
  cat /sys/class/gpio/gpiochip512/label
 it should say
  Turris Omnia MCU GPIOs
)
then you can use GPIO 54 of this gpiochip (gpio 566 system-wide)
to control the MUX:
- GPIO 54 in input mode: default behavior (SFP cage takes precedenc)
- GPIO 54 in output high mode: MUX muxes to PHY
- GPIO 54 in output low mode: MUX muxes to SFP cage
  
You can also use the `omnia-mcutool` utility to control this.
First check the revision of the board:
  omnia-mcutool -v
If it says `PERIPH_MCU` under `Features`,
or `*-rev32` under `Board firmware type`, you have such a board.

Use
  omnia-mcutool -h
and look for section
  `WAN port / SFP cage control options (use may interfere with kernel driver):`

Examples:

  $ omnia-mcutool --wan-status
  WAN SerDes mux endpoint:          SFP cage (automatically follows SFP module presence)
  SFP cage module detected:         yes

  $ omnia-mcutool --get-wan-mode
  auto

  $ omnia-mcutool --wan-mode=phy
  WAN SerDes mux switched to WAN ethernet port

  $ omnia-mcutool --wan-mode=sfp
  WAN SerDes mux switched to SFP cage

  $ omnia-mcutool --wan-mode=auto
  WAN SerDes mux configured to follow SFP module presence

Marek
