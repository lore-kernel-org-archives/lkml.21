Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506554;
	b=def2Ny0ADwA5x+qMv2u+6Mobys2WSjiGAGKMB99086hupSkhW3Lh71nooPh6ssVNZcgI
	 ezdyFUK77Fhp8/p2tw7y6dPABfJIdYicwq42SAIkRF6J9tRqs8o0Su+OBm0kfxoxzDvdN
	 JBiAiN6i8ev+EcqVw8BEZftbkA5mWrHl3OLASUR93A334hiOfBpEb/Fh9/OD7XH8uZwSr
	 f0nqHtWqDtj/UpFa/5HgXM9Bi5dV/7fP8tee+XvjaJX1WZtzwvzQbUIdX2wPRYYuHOHUr
	 FTWk1hpyASRxsSjj3urO85+fTsKMNLh3+dyt480B0R8wE8JvadEfTJ2LnEBqgqTnWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506554;
	h=DMARC-Filter:Received:DKIM-Signature:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:X-Sender:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=NxPRZRCNpIWIam1t0AldXUW+wugho+IJuUO2HDhSVZA=;
	b=4KR40kQ+nBYWPjoOwwdPnHTQYUJ55lbYKBYp7UBC/RNUdpObVHI4R0akwy7D9HrALBdp
	 6kJxX8ZSgs6FFJ/M9JgPkQA9L8trhryoA8pkaiittKKQJRpJsAi3Z8pVzW/wuiS1u9MzC
	 tsw/yltqm9pCD/2yseA8DEQ+q7SfaxsPfXQIrTkmvtOE0sdZk5TFiM2K6cKp5ocHzUoGW
	 P+K2Eo8x2wc8NYyheh9eZyv8eimvkFi9Q8H5wl0iz7Qt4RemhjrGtbwJABoH7tIyxzb3X
	 gYfWybpziipEUQjTZgBFrRfz138ommVepvIJws3lTAPxQoKNGjXq3EsY9Qzvt54BXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=dAtQMJTr;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8A1606A6A0;
	Thu, 17 Dec 2026 11:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8A1606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=dAtQMJTr
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6AD29A0044;
	Thu, 17 Dec 2026 12:22:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1797506551; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NxPRZRCNpIWIam1t0AldXUW+wugho+IJuUO2HDhSVZA=;
	b=dAtQMJTrUnNIvSIhs8Nh/Nra+HrXw7RVCy4sc49G7+Z8QXh6iq/PPPbTA5YbhMT3zHlFZu
	NyARoVqUbwGHuocVZjD2DVLacuV1MujlJ2yjGEGRIxfTq/VILz1B5W6K3eAssD3Mh+0EXW
	EXGPiwNJ4PVNgNOGWJY0YaOW6sUdGTExsRA2T76gJh+p6/KSGbVBnF6iH/DoeEhkjCU3dV
	LRZBnq5/V+q0z8wO1ewdJVsr4s/B4EXijN2h+PmjG1NuztjhDQJgAzjQrY972CfaRDV34n
	LbEdi5Jspxx4al1JQtxJD6bSGHP91Po38y18GvVgnF9IEHKfzWuwv/GMrSqQZw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:22:30 +0100
From: Nicolai Buchwitz <nb@tipi-net.de>
To: Tristram.Ha@microchip.com
Cc: Thangaraj.S@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 o.rempel@pengutronix.de, UNGLinuxDriver@microchip.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: Skip VLAN table programming when
 fixed link is used
In-Reply-To: <DM3PR11MB87363EE7E4C2A9012E9487CEEC5F2@DM3PR11MB8736.namprd11.prod.outlook.com>
References: <20261211025146.12851-1-Tristram.Ha@microchip.com>
 <e9432012950127c8e2faaf0a3d6168ba@tipi-net.de>
 <DM3PR11MB87363EE7E4C2A9012E9487CEEC5F2@DM3PR11MB8736.namprd11.prod.outlook.com>
Message-ID: <52e7553e67509c18e187fabd91e2284a@tipi-net.de>
X-Sender: nb@tipi-net.de
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

On 16.12.2026 00:29, Tristram.Ha@microchip.com wrote:

> [...]

>> What operation is impacted? With a fixed link this only runs on open 
>> and
>> resume?
> 
> The setup is LAN7801 paired with KSZ9897 switch, which is mentioned in 
> the
> driver.  The switch cannot be accessed through regular SPI/I2C access.
> Now a new driver is introduced to access it through IBA, which uses
> Network frames to retrieve register information.  Because of that when 
> the
> MAC is down the switch access is also stopped.

Makes sense, please put that in the commit message. Since the IBA driver
isn't upstream yet, this looks more like net-next though ?

> [...]

>> Fixed link isn't always a DSA conduit though. Without promisc you'd 
>> lose
>> the VLANs after reset_resume. Maybe just check the filter bits in
>> rfe_ctl?
> 
> Fixed link obviously can be used while a PHY is present, but currently
> lan78xx_set_fixed_link() is only called when a PHY is not found.  I am 
> not
> sure specifying fixed link directly can activate the skipping.

My point was that no PHY doesn't mean DSA. Without promisc the VLANs are
still lost after reset_resume.

As a DSA conduit lan78xx is always promisc, so the VLAN filter is off
anyway. Checking RFE_CTL_VLAN_FILTER_ and RFE_CTL_MCAST_HASH_ in rfe_ctl
would skip both writes in your setup, without a fixed_link special case.

Regards,
Nicolai

