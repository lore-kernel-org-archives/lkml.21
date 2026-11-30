Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080575;
	b=4j1WZ7/dGFhfourDXiVnxcKuiqT1Gcs8X6ZfcjCGQPJB99kcJKh/DeltzUvt3QrGeI4m
	 mUhtLHfJiX3RtmBH7bXDm+meQRQirV7KRb8CPzos88HH96yQleN+Nuzytr62NGBFRMJyw
	 Ajyc72NmwKgVK2G2Zl1SXzWjJyihyrkzekSF2gHqN1cL33EmwzY8fPhfIz/fOJBzGYw9H
	 wxUuJsUjXUBgqqkqvDjvhSqSvazm/xodiAug0xRdmfCvSZnrvz4Xv9H98ZREkjY1P77dm
	 mutcEOU3NxFX8luf7qdI1VnzXfKHL025ULNug22Fv51+jJjIKEfdVS3AOe4NQZ6B4EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080575;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Debian-User;
	bh=Xf1wMnPb2QgPThWiDuLll0m7h5eAd4t9VENeoSNd0co=;
	b=z7WMrPk0KitmXO5B0tKf3MJPObJlMGAHXaH3zzD5s7vGgOg7SBCT6G+jDUtuZk8cFV1P
	 NjKZIHaIfYJbUrN0/VLqr839hVlAPrvIUgK6y12JPqF34LxqXlSu76dYrm8ZxzY19x2Ta
	 oQWSLqMxglJor5M2AgntQ5JDZC6fKJhy0qT/D3tKgoi1lYr2ii3W0MzIzPnTWCSmZDFHv
	 e/I3ZHixwFmpRNjqNFZadBFaN/KiAwuOhq7f1TuInNbn+P15OeanzLvYXsw0Y+g6EzXQ/
	 pfM948aPZw5rmaWBRcJYhcdbhkbtMNJclJoBsGzbF9UpH8IQfybSeeAGXidrhdhvCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Q04mIZz5;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A22B606A31A;
	Mon, 30 Nov 2026 23:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A22B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Q04mIZz5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Reply-To:Content-ID:Content-Description;
	bh=Xf1wMnPb2QgPThWiDuLll0m7h5eAd4t9VENeoSNd0co=; b=Q04mIZz5iQJ1ySD4d7cEYLU/EX
	avCnkZCNG5cSDTw5opLy9Gmgdvvfgzn2kmPvmaVZLp0tnt1sza4uDwfzGEEEWzXdqlHePUZ/jZC4R
	JSOII0mek35ueUT+tNbIkes7EwmZ5KZwaiqFxbOdHfqpy/IpWcHUdW5Wyo0Fu8Rw7Wha7ET736b1H
	CiQM8jn4rE8+wdF8hcBtJbNCRxI6+gg/2hXC0MLcdLISlAYaoBFbFxffqZx+90m1ZKqghrBJlDYqX
	Nx5jDSQFwoD3lm8EY6RA/c43nAxcZ48ewhUWdl2PcSICb6TsAgPaEYODLCHubw0+tebN9LnM7q2lX
	hZcTvOjQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128)
	(Exim 4.96)
	(envelope-from <bage@debian.org>)
	id 1xYAbC-000Jvp-2H;
	Mon, 30 Nov 2026 23:15:54 +0000
Message-ID: <ca0d561e-7de8-4b6d-8713-6f68d4ed7343@debian.org>
Date: Tue, 1 Dec 2026 00:15:53 +0100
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
Subject: Re: [PATCH net-next v3] net: mdio: handle broken-turn-around for
 non-PHY MDIO devices
To: Paolo Abeni <pabeni@redhat.com>, netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, linux@armlinux.org.uk,
 olteanv@gmail.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261121193655.225520-1-bage@debian.org>
 <179561837388.3135.1742234801401474384@kernel.org>
 <31b55f18-483f-4bc1-a4cf-a4294bc646d0@redhat.com>
Content-Language: en-US
From: Bastian Germann <bage@debian.org>
In-Reply-To: <31b55f18-483f-4bc1-a4cf-a4294bc646d0@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Debian-User: bage

On 11/30/26 17:42, Paolo Abeni wrote:
> On 11/25/26 15:52, netdev-bot+sashiko@kernel.org wrote:
>> - [Medium] Regression on the auto-scan path for PHY nodes that have no
>>    `reg` property.
>
> AFACIS this does not impact any in tree devices.
>
>> - [Medium] Regression for PHYs registered through the exported helper
>>    of_mdiobus_phy_device_register() /…
>
> This looks like a real regression that we should avoid, or at least
> explicitly mention in the commit message. 

Actually, this is less of a regression than the auto-scan path. The only 
PHY affected by this is nxp-tja11xx -- and only for port 1 which is a 
child port of port 0. Port 1 is not directly connected to the bus, so 
the broken-turn-around is not of interest for this usage, which is 
confirmed by the only in-tree imx6qp-prtwd3.dts referencing that PHY.

