Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146763;
	b=Vpest8cdy4eB9jdb8jWKZW1cp0ggLTBkakEeHRn6okeX05IwcZ7Ee4NPcLafj/O4RKsq
	 WkMFyAKfHmuGaDlOkk2AJyY7DNQMZzLKN75iMIxgK3BlYfYrJs61jx1g+m8lS8AyRqW4S
	 F7GPLUMBSPv6FKaAySecK0esG/0LgTtmaEBLOV51oymzojvAQEfvqWjBXyraj1Wxkq324
	 5OjkBDKTWh29QSVMCNvXzs1Snfr0CJD/bTnqL6Otxr9NirX6dwFVkgHWuqkyETFFjya3w
	 xdaXqBkuq0klnlfwiynVFdACrJLaXcu8b1G01YZY8cqE5VWw3cu9GDX8IwOxl0EDfZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146763;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=aGCgj/7RbDuaoIIgL+SH6LJUFLu4ORBTZ9lNkDw31kA=;
	b=VP2tKbMNu2nfa7dhsxBupk41kmiPH5kEmPXDMmbrCb5Mm3F3ZoMDifSLTuh7PtjKWSGE
	 WAoo2kDag9KVWdElekGP25H1VUOGDKP2gMov1X7Zg+KpUPGRSEwaMf8ZW3a/vDT3I9ypB
	 tZF6dcQ2CWggPMhpO9tBRF+XmLG9Gxlymg7ST8Zk3M+/rBNM8WCz9IHCd2CXnGCUawc8F
	 vSYSawevHSg0wB0HpvteUVhLuV89X9u4dS0jld4G5YDeOxK4SipKHmLpcKFv4vizrvc0m
	 3N73G2DcFiGKseAJ5GgIGruD7P0ZHCK/PMkD572S2Wn4HrR4g5g6cf0oLSNsQWidbJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="dQyEc/t6";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA931606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA931606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dQyEc/t6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BB0C14E4197F;
	Sun, 13 Dec 2026 07:25:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6D31060887;
	Sun, 13 Dec 2026 07:25:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4AAC11ED1C5A;
	Sun, 13 Dec 2026 08:25:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797146753; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=aGCgj/7RbDuaoIIgL+SH6LJUFLu4ORBTZ9lNkDw31kA=;
	b=dQyEc/t67gG5iu6GUxCkcfKBN7g8CB2t5xnluhTYcKBqolyrd187axXfttOqT6JPVwHD8m
	tCHAk8DLbkQpNGQZ9R+N8XNeq1AdJkwG1mgNo7BLdPHFOKWcdIG766D97wCGEozl2a4OYk
	HHbDJq2LvnuWyjkCZ2qvkP9GByjg8TQO5yNWFS0Elo7kMXmZWFtCr3dvLcRPUVCDG+fymK
	AKP0meO8hgkLuBOztORTcGflEdCiXbLVLfH1gWVk+/0mcbvN0udd9sGp6o5Zd98dfr3a/g
	rcryKbJpd+Y7KpTsC2OMTAtXYwohwbanTwdKB9u1h9REEQW8C34N9H2h9hjcDw==
Message-ID: <0b4a74e4-5592-4cc6-8369-af4e31ca1f7f@bootlin.com>
Date: Sun, 13 Dec 2026 08:25:46 +0100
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
Subject: Re: [PATCH net v1 1/1] r8169: disable EEE on RTL8168h/8111h
To: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Andrew Lunn <andrew@lunn.ch>, nic_swsd@realtek.com,
 Heiner Kallweit <hkallweit1@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Dennis Piecha <d.piecha@ymail.com>, stable@vger.kernel.org,
 kernel@pengutronix.de, linux-kernel@vger.kernel.org, netdev@vger.kernel.org
References: <20260925071040.2137178-1-o.rempel@pengutronix.de>
 <33b49886-7cfb-47af-9e71-3014ba1b39cc@bootlin.com>
 <axU4o2GTunolflVr@pengutronix.de>
 <74cf9936-010a-4522-9c7d-5383648b6650@bootlin.com>
 <ax5EMlxjUsloEE2Y@pengutronix.de>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <ax5EMlxjUsloEE2Y@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/13/26 08:07, Oleksij Rempel wrote:
> Hi,
> 
> On Sat, Dec 12, 2026 at 11:39:21AM +0100, Maxime Chevallier wrote:
>>>> It's not very urgent on my side, I have enough i350 ports to run the stmmac CI and
>>>> the eee tests when they land, but TBH the realtek cards are cheaper, and if I could
>>>> use these in my setup to test EEE that'd be awesome :)
>>>>
>>>> In the meantime, I'll keep running long tests with this patch reverted, see if I can
>>>> reproduce that...
>>>
>>> Probably you will need to monitor link drop counts and any kind of
>>> packet drops (corruptions too).
>>
>> I've been running extensive tests over one full week now, 24/7 with traffic going
>> on with different shapes:
>>
>> 100Mbms, 1G, With different LPI values at both ends, and I haven't reproduced
>> any hang here.
>>
>> Could it be that the peer on the original report wasn't sending the wake word correctly,
>> or something like that ?
> 
> Hm, potentially one of sides may have wake time out of spec:
> - receiver needs more time to wake up
> - sender is not waiting long enough

Yeah I think this is something like this that happens. I've tried with several
peers: Marvell switches, mvpp2, mvneta, stmmac, intel igb, but none managed to
hang the realtek card so far...

> Wake times are link speed specific and documented in the IEEE 802.1.
> Some HW have per link speed configuration register for wake time. Some -
> only one register, so proper value should be written by the driver.
> 
> Do affected system has external or internal PHY?

I don't know :( I reached out on the thread where this was first reported,
let's see how it goes :)

> 
>> On my end, I do see a few rx align issues here and there, one such event every 5~6 hours,
>> but that's it, no full RX stall...
>>
>> Can we consider reverting this ?
> 
> I have nothing against it.

In any case that won't be a true revert, the driver now uses phylink :)

Thanks :)

Maxime
