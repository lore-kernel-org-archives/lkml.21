Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740829;
	b=oOYQM0A4114C3oNB+1QgwwpK9SYzIg4nXZERh6+DY93XGs3L16pzevAdZhaQY5LpT1yS
	 ozGCBUsG0LC6hBReSJwgPKhe6EJVl6wQ7+sAEx9Azh+9KV5/t0DS9HJEtXXNocN/UhSvJ
	 nKzWmUQcFE9UwhN7mhD83F/w5TKFgliSW+aXBwlIAUAmMxbeh1eqMQhEdWKpE5o1gIbc1
	 n1+76uuWX10On4n/jbBCldmvscIpt2yZIVaU8mqc3M1POLC0ngFLSQDzLj4g3p1/4Gt+g
	 TzWvwZ6rP04vW63x44qSB3I6nBe2V1D8jVkoGpAmna/GTG278PsrImNdw7bvjtxihWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740829;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=tEx1L2g5A3EO2QOVNay05lG1+ysLia3z5ml12i25Nwc=;
	b=POMa9drD/AYP0rc6kLxSOQpPzxV8Dhw8b1Xcxz7g1CxEppkYVdDpK75bIG2Hh+qYKV/k
	 JUhW05E50TF+nqnY1MerI6Dbc5LS5rcnrlaHJ8neF9m0jq5FqfNBWFDABbjaJyjf/Aik8
	 CFJcsBYDpR4+o+WYFqn+ambyZKvc7tgnX7G1qJXMmUiID+bxVGX2tb0wnsusAN2YAhAZH
	 trNY9PBRcNWnmudhjLp4EN98s/voZwyv5KI9jSFpWMbazBMR9U7JOukcHQqMpv4jh6oPK
	 VQsSGUsxjfmOtwMqEnPY2sLy+MMxQfS4p6JRJnwcfg8Ha/0glcBlCzUz+1IOa0WHe4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xx5nyOkQ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707C1606A31D;
	Tue,  8 Dec 2026 14:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Xx5nyOkQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 33B8EC08C96;
	Tue,  8 Dec 2026 14:40:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 655A960259;
	Tue,  8 Dec 2026 14:40:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A2B1511EA1618;
	Tue, 08 Dec 2026 15:40:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796740823; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=tEx1L2g5A3EO2QOVNay05lG1+ysLia3z5ml12i25Nwc=;
	b=Xx5nyOkQ45VQeuVEgKjwtbbpq5yrGEY7Su75oEYknp/FRjz7HGVDji8pyDsh40cH/ADVDN
	eF+C7NINZS+g9He7wAM/vr1OOqItaF+E6ZO1c4IffpAGthMWWqkPzYMHU89yjxs/+zVQ32
	3/2YYiS2LY4OV3Fk2Bh0v4zuiyT55T/P1ImX5cqaJfE03qMgkYTXEprBBdgce9pZdokaDt
	iL/1JnMnzzMKaxK1EPYVOEAJs8mVLyTKkfwY8n3yUjWdwtr+HJF96POekkg3MNYgwzomP5
	jRrhhl2fTFeFg9YIfpn/4NOiYSAdw1DQnpD2IuA2kzMNz1YrQFlTOggXDCidQQ==
Message-ID: <3f4048a6-6a54-4f97-be54-2b7e225cc9ec@bootlin.com>
Date: Tue, 8 Dec 2026 15:40:08 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 06/12] net: phy: phy_mux: Support SFP cage ports
To: =?UTF-8?Q?Nicol=C3=B2_Veronese?= <nicveronese@gmail.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>,
 Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>,
 Russell King <linux@armlinux.org.uk>, =?UTF-8?Q?Marek_Beh=C3=BAn?=
 <kabel@kernel.org>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 Christophe Leroy <christophe.leroy@csgroup.eu>,
 Herve Codina <herve.codina@bootlin.com>,
 Florian Fainelli <f.fainelli@gmail.com>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 =?UTF-8?Q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Simon Horman <horms@kernel.org>,
 marcin.s.wojtas@gmail.com, Daniel Golle <daniel@makrotopia.org>,
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>,
 Frank Wunderlich <frank.wunderlich@linux.dev>,
 Pietro Ameruoso <p.ameruoso@live.it>, Aleksei Sviridkin <f@lex.la>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-7-maxime.chevallier@bootlin.com>
 <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <CAC8rN+ApTHr4wGCVZy1i4xxtk_FrKuyV_9VSO7qbrEVOa6yt3A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/8/26 15:06, Nicolò Veronese wrote:
> Hi Maxime,
> 
> Thanks for the series. I have a design question on this patch.
> 
>> +static struct phy_mux_port *phy_mux_choose_port(struct phy_mux *mux)
>> +{
>> + struct phy_mux_port *port;
>> + unsigned long id;
>> +
>> + xa_for_each(&mux->ports, id, port)
>> + if (port->has_precedence && port->available)
>> + return port;
>> +
>> + xa_for_each(&mux->ports, id, port)
>> + if (port->available)
>> + return port;
>> +
>> + return NULL;
>> +}
> 
> I understand that the userspace API and active port selection will come
> in a later series, and I'm not asking for them here. My concern is that
> phy_mux_choose_port() and the workqueue state machine put the selection
> policy in the core now, and that policy is specific to the hardware-
> switched case. Software-controlled muxes will need different policies, so
> hardcoding this logic and planning to correct it later seems like the
> wrong direction. Changing the core's structure later would be harder than
> settling the structure now.
> 
> The example below is only meant to show the structure: the core keeps the
> port list, availability and activation, and each mux driver provides its
> policy and private state through a void *drvdata pointer. The
> hardware-switched mii-mux-auto driver would be the first user, and the
> later active-mux series would fill in the optional callbacks.
> 
> Here's a rough sketch of the interface, signatures only:
> 
> struct phy_mux_driver_ops {
> /* Called under RTNL when availability or mux state changes. */
> void (*update)(void *drvdata);
> 
> /* Optional: called before the netdev is attached. */
> int (*prepare_attach)(void *drvdata);
> 
> /* Optional, for active muxes: userspace asks for a port.
> * Return 0 to accept, or a negative error (e.g. -EOPNOTSUPP). */
> int (*request_port)(void *drvdata, struct phy_mux_port *port);
> 
> /* Optional, for active muxes: report whether the driver can
> * switch to this port. */
> bool (*can_select)(void *drvdata, struct phy_mux_port *port);
> };
> 
> struct phy_mux *phy_mux_register(struct device *dev, int max_n_ports,
> const struct phy_mux_driver_ops *ops,
> void *drvdata);
> int phy_mux_activate(struct phy_mux *mux, struct phy_mux_port *port);
> struct net_device *phy_mux_netdev(struct phy_mux *mux);
> 
> Would this structure fit your plans for the complex port MUX work? If you'd
> prefer to keep the current structure, I'd be happy to understand why.

This is more or less what I have in mind for the rest. The choose port
is really for hard muxes, and will be replaced with a real iteration
and more callbacks afterwards.

I didn't want to add unused ops at first.

The mux ops I'm planning are :

struct phy_mux_parent_ops {                                              
        void (*attach)(struct phy_mux *mux, void *priv);                 
        int (*select)(struct phy_mux *mux, struct phy_mux_port *port,    
                      void *priv);                                       
        void (*deselect)(struct phy_mux *mux, struct phy_mux_port *port, 
                         void *priv);                                    
        void (*detach)(struct phy_mux *mux, void *priv);                 
};                                                                       

The ports report their state to the mux core, which can then select/deselect.

it made no sense wiring that into this V1 though

Thanks a lot for taking a deep look,

Maxime
