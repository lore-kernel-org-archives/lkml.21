Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343608;
	b=bZ5KCrZRmrjTx70UIRL+KZoNJA5QZ9FMaSnAqgwqvJa4vU9igrfHHyEuqh6FpI3/5uw9
	 IGq6EbxDIU+AqFS5QDbPShYhTNOW+OqAUxPRgCa61O838FxqhGB/OjSFg4hEjmE1okfWw
	 UUxI+DlXY0v5D4I/WWrwOqAOLfeYUTE0cfhb7QPw03x+Rd11gJ1NVfeE1zv6fZi4m+99r
	 X0q/m0tTjRcA3p06y/TIOoq+olVAzCL0sLbTu8cPAGYqw+EOb8FLWZ1Sh0Nj7nqtpigT0
	 pWPBBZN3p5hN+zuVWqtc6pj6cQVGO1h5h65Of/14t3Xare+rqu0zsHKAEgy1d46vE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343608;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=W/1OgrGUOxJbZFaLQ4M6a20ACOA/jBgYjthzVh0NtcU=;
	b=jm+b3ijZr3XjfOGp0TZ9uF96K3aEvmgOqFkV26CTS2Gh7i1hsndvpAuT/aGpvruL8xlH
	 b64oLIPid9zGTnbJ5AN6GSNtVcdN9A9KGyz7XtIHyqgByzVptQZN2kTrDWrkBSu77zFy4
	 KG9hiGllBlo43TIycU9p7yAAAGOEP1xu7hH/+qij6EEKQZkYR7D47X/xMO+em+DfXl/52
	 npKSy5+DrFF9z4qor0V7dAUbOY39Re3wFWjMWkTUVDZm+zs3KNRirBpwuskzD/ov4RDkM
	 ihl66s3xm4BwOTjfmLJ0YlOO81Rst6xJxI4GJIhUuvAWjLi8AeyBVjTfWMLgqmouPtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IYvRA34x;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489A2606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IYvRA34x
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F2481C08CBD;
	Tue, 15 Dec 2026 14:07:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0E2F960080;
	Tue, 15 Dec 2026 14:06:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 606D3103C1C77;
	Tue, 15 Dec 2026 15:06:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797343600; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=W/1OgrGUOxJbZFaLQ4M6a20ACOA/jBgYjthzVh0NtcU=;
	b=IYvRA34xeYCYA3JcwqgHIauoGEslZ5h3+F2K2iONbtY+sUbouSxI7YSHai9D5KSVOaf+MO
	sYrvSA1yYmOvesK9wsd5j4kueHwiildHzINDQz3QzFBK2wZvrdCsh7eDBtOk5eZisZ3Nd2
	lwTon/YNzOmzPOJlzHllIRhnC7ywi8L6Wcbd5cEmzF4pikz5fWryLe36+UWS25eL28YAf2
	e1CZRplRf53BEUqv5mKAyHs0UC6n5n/mSjsO3+tfe0wQfOHIH4uOS3Za6rEa4LQYkK7s2U
	7+kPjZ8vYj+Be1Rnh9HlRAWr4t6dV+rZBfOquDQumvtzY1Y7LCiElpknnG0dHA==
Message-ID: <87f739bc-cb19-43cb-94aa-4e1077eaa491@bootlin.com>
Date: Tue, 15 Dec 2026 15:06:32 +0100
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
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
To: Andrew Lunn <andrew@lunn.ch>, Nicolai Buchwitz <nb@tipi-net.de>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Russell King <linux@armlinux.org.uk>, Heiner Kallweit
 <hkallweit1@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Vladimir Oltean <vladimir.oltean@nxp.com>,
 Florian Fainelli <f.fainelli@gmail.com>, thomas.petazzoni@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <42f689bd014de61d349801679a9509b8@tipi-net.de>
 <9a634fe9-5233-48b2-b57a-ee12ef176602@lunn.ch>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <9a634fe9-5233-48b2-b57a-ee12ef176602@lunn.ch>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/15/26 14:55, Andrew Lunn wrote:
>>> This may be a misunderstanding of 802.3 C78 from my side, but to me with
>>> aneg off, we shouldn't be able to do EEE.
>>
>> Which speed? AFAIU forced 1000 still negotiates inside the PHY.
>> Maybe only test 10/100?
> 
> Yes, Russell King took a hard look at 802.3 and came to the same
> conclusion, 1G always requires negotiation. In order to not introduce
> regressions, as you say, user space can request force configuration,
> but the PHY continues to do autoneg. So EEE could work at 1G in forced
> mode.

OK so the test needs to account for that then. Reading 802.3 it wasn't
clear. For 10/100, there's no ambiguity and we have to use autoneg.

For 2.5/5/10GBaseT, this isn't a problem as these mode require
autoneg.

> 
>     Andrew

