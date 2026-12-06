Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575880;
	b=WqCCLg0qI8Bhd1XOHKDr7Y9aHd6Y7Wu57X6Qutku391lLc+35vpqQbd3WCfBZcohyksj
	 U/8EddmRcp1zw9oSnXKY4G1a5JkmXUiZo0Xhwg5Evv5Ilvsf0LHorWAmMxw8BRJnz374M
	 UG/Cd+bLtdpVp+5c9PtYEoOKdMLuOZcfITZndCvZZDWXc2SGF0h0Z+V22qk+NxKodjkhG
	 1+USVxDyd8FiFOEHDwJ/vq/io61nNgUJQQsrdqTreGdDAldo1AVdENXGYE8Gue5zZ2r+f
	 cFZBdnQRQfVUvIIldM2Q9mr3M1/tAmyaYdHVrlFgiYdtNUTiYtE1BqCso3sInTe6yog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Of6mmr7ENcQIasb0+vFpjg5tTNET3LoRqhlILrzC3Ww=;
	b=yVbRLL+6CUAc9j0ZkfERgtlLvhwyBOOblnHpvLmF080y7oo3lQfCsbFmcAs+z25hJUgE
	 wF1K/byu/02S0ran0WW27d28ZE9YXPdtAAyaT+QM2nAYhiK5MXn1TxdN7ARjX2TpSv5Ea
	 GlnBkfZnLigvZ5R55j5mawmmMprVVW8bGDeq9cjKQuSlSrzQncKRazicRRxoxvydOvxn3
	 SSiA974n43wqOes8mB/rZvf6aqwUW/+F3ngT9kaR2b70YVZ9uOvFxWRy+W3Wt9AN5GzZo
	 FWfZ7PEXzagRvh/uA6dbhcFuqIXw6Q+c+Rsmji+2SmcUtPUCvQGJ4iwm2l83wWwHzwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Iq+6BJ3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E7606A31F;
	Sun,  6 Dec 2026 16:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Iq+6BJ3U
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 43E7420179C;
	Sun, 06 Dec 2026 17:51:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Of6mmr7ENcQIasb0+vFpjg5tTNET3LoRqhlILrzC3Ww=;
	b=Iq+6BJ3UdMO4DFUsZAh0z2mxOpg+rSV2YRQbC2QnSQLxzWFFz2PbuHdCiMZnTr1G7YveL7
	NNCrXvUvZ5hAC/s4AbPzuQcEOIVv5G13NO3U9XVd9AGFkkIZkVxPQ0w62BKGqtqgy7ggtc
	jrRlHiN42Nvz6ZH1AgRW3PSDfkiJTe/ePqDBduf8BN/fHXFGLjp2BOE8vGeJva3vMkFRJB
	H7oMX8jkeDRYcHV/WrFz6WnamCSdRSGlaKCM2xKm3KSPBRYJE38R9LUYaXt7YLyfG3L/p7
	/cwuVZAvrJO85ebGrKTlL4mwY/Z9j8e62659zFZ+F06H7BDt37H+1Fa85aHKVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796575878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Of6mmr7ENcQIasb0+vFpjg5tTNET3LoRqhlILrzC3Ww=;
	b=SWQnRrtuJ1Y+pFJpA6Di4nSNb10nr7djG5GGwUxQSEwQGGgqTlOHjZW/vHTYDQ7OeVOWje
	YHpZNAllEk7ZaMIe4Q4f9wHHycVl9UA7k6zmnaLp+LYORdRP0v5gid5Q0WtSS/HHZ0YZOO
	iMVxUxfngIPmYBmni8CqFXrbZWVgyblaDQ6e8XtMiBx5WZMTen1Me3azOjB6Lf8UPMPAxr
	6YPZWIFyQM8diSYzvTwrRzpc6PZWYxeo357B2XVinAt38qWGhexPKpXgZLEkgSAsw3JuqL
	HeWMNUhR8GHbvjyXr6hJua9MocpENC0ooV4taTQhwzvzHUkOCViSLIVY/1EOXw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796575878; a=rsa-sha256;
	cv=none;
	b=I9j+QEDWu9dwXD7ZCA0Uimnt8P9Fd4IbT+jE9OO3MXTYrRq4JFjA5A7AfMfqn5tt41O4Nt
	qhwHKCqN9w6Fr++1j0Xmwp3qUr6Z7bfDbBWLf+E66lapAyH11q3Z3nzBGUZ5T0fyfTY6BQ
	eYNh+SSNspDSF4xKhJm9gCv9IdHnrm/bTsnn3hRds6AvYc52GU3u3Q2SZM6nX3pUoxUOZ9
	qu6aJD0VCEzCv32sxSyGjCzLqisxq1toqmmRHCloPQcnwqisHlYIYEGMPaGXi+mZLYfaSh
	gc0kn24gnOzTOCPLroA6rKBjS6oAJQ8jrb9Kf7N9a7+mGQ6BjvoPqDsvTKz7Yg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1058)
	id 16F7A1BF919; Sun, 06 Dec 2026 17:51:18 +0100 (CET)
Date: Sun, 6 Dec 2026 17:51:18 +0100
From: Oleksij Rempel <o.rempel@pengutronix.de>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: netdev-bot+sashiko@kernel.org, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, roman@damex.org, maxime.chevallier@bootlin.com,
	thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Phil.Edworthy@addsecure.com,
	devicetree@vger.kernel.org
Subject: Re: [PATCH net-next 1/8] dt-bindings: pse-pd: ti,tps23881: Add VDD
 and VPWR regulator supply
Message-ID: <axWShgj4dFtRrIV9@pengutronix.de>
References: <20261202-feat_tps23861-v1-1-7d8320369817@bootlin.com>
 <179630770202.3146.9149495969686010628@kernel.org>
 <65035acd-20a4-46af-bc6d-6cef5b10b5af@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <65035acd-20a4-46af-bc6d-6cef5b10b5af@bootlin.com>

On Thu, Dec 03, 2026 at 03:55:50PM +0100, Kory Maincent wrote:
>
>
> On 12/3/26 15:21, netdev-bot+sashiko@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 · High: 0 · Medium: 1 · Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchwork
> > know by including "pw-bot: cr" as a separate line at the end of your reply
> > (one such reply per series is enough).
> >
> > - [Medium] The binding adds a controller-level `vpwr-supply`
> >    (ti,tps23881.yaml lines 36-37).
> >
> > --
> >
> > dt-bindings: pse-pd: ti,tps23881: Add VDD and VPWR regulator supply
> >
> > This adds vdd-supply and vpwr-supply properties to the TPS23881 binding.
> > They describe the 3.3V VDD supply and the 54V VPWR supply of the chip.
> >
> > > diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> > > index 0b3803f647b7b..6e1438e5eb32a 100644
> > > --- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> > > +++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> > > @@ -30,6 +30,12 @@ properties:
> > >     reset-gpios:
> > >       maxItems: 1
> > > +  vdd-supply:
> > > +    description: Regulator that provides 3.3V VDD power supply.
> > > +
> > > +  vpwr-supply:
> > > +    description: Regulator that provides 54V VPWR power supply.
> >
> > [Severity: Medium]
> > Will this controller-level vpwr-supply get mixed up with the per-PI
> > vpwr-supply? pse-controller.yaml already defines a property with the same
> > name under pse-pis/pse-pi@N, and those PI nodes are children of this same
> > TPS23881 node.
>
> The VPWR for the PIs and the chip are the same, so IMHO I should keep it
> like that. I will add some note explaining it in the description.

Agreed

Acked-by: Oleksij Rempel <o.rempel@pengutronix.de>

