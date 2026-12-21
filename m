Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893454;
	b=3MROxEBMhUUHrb3UQbp8omTMCF60nZ3ECmjvVdvaLIFSGjnen45EYnXVaWjTbJMc9JTI
	 fwbFGDOubbyAVY8n/ux/deqhDA1qSyXwZV01KZwussl/UCEdmbcKL/yA8wE0UnKMQiQnc
	 Z3anyRjxKcc5LB8g63dngb0oBGX97TyUoDbfQyDzA4hmZ9jgsN1Z1JQIwlsFjpOTBcFW/
	 8NKGFsGLdd6jqjkWS7sDrNsBylhIylcs7LRRSGuzRG4Rt2XAe1e5KkrKQoIJVewk9tzXC
	 AJxFK2jAqtsRFA2qelWbmfDc2J1P1BOH6brCzeNeW6Ua6DBntLtirDJRlqnhXuxWoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
	b=UrWz5L566Wvu4XSo1IOPbJHMiZCUbitnki4Rmty5le8s9XJ+z904Q3zhVzTlc46CAVjq
	 rKgfTlUMamPO8DmxDiZX5AoizuIMUZGf48COSLUJBtF4++ub3ipxnP86clJwbriTzMgSk
	 ib3JleKl6/TfKFAY5dXezH4tXm7W9CIJy/z7M5Z0gLhTpkSY1RplYx9O1Az8O1Z6h69EO
	 vIrslZOR/raasmudmtwqYZh0OOaVha0YG5qaAHiNkvwUAwdZRj/c+iyAYcGriThv3Tuyi
	 Wj7sP7z3y8ZBJN+DM/jINZOYzZ1ex6HjOD08hFtw9BnXzPJlsp82mupQ9hvuwg02RWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=U01tjrHk;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C774F606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C774F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=U01tjrHk
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso60149a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797893453; x=1798498253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
        b=U01tjrHkfxKN355Q0un++INUuFn21eU0uN0in3QXuZnimDSZcQ0EpBgzviZG2ouW5g
         xUutfd7AfQd4MMIwnCx8TNEHUz2sPJJggPRB+LwL8Jf4wR+Wad7HBaBh38djrcjgx+Ga
         SKMS3DYkQdSJ4pJY/y7QALS0ltvifIZNnFqYj8RiASXx+fQNQ5f2Ia9ViaaUjiNfalcP
         IfkRFVk8OlR6B4h1M42GJRe5OYwXUVwtMP0jKVByORGM0RoO/ivxk3F4YJNWO5dm4yUY
         ZR2nyAInxBUi9JWG29ASNtNbUvAi5CwMblVnrAwusud84BDuRjw27TU65NEjccqH5XRo
         ZlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893453; x=1798498253;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSppUETjslzsUal3p3Dqk/+1HIYWAaht7H4dOwg1FVk=;
        b=OGfz3jzN2oHDUBawOapEZ15MgI2vGvdzXpV19HAy41ba2xhbpSLCee0Mjp36A5E48L
         mqqOKIXzuhmQxw4/667gXoeppV5iSG79dddtDTwkekJ7ht4qhwsv+M/c5JI4b8ra122I
         apt3NEQwzVtbVA0POOxItuAWDSEtUEqoFZ1Zu2SWUBm62DgMfWVfdVfJ9b2eANqRRzvp
         CjmY5k47+UbR1Q/47slhXyOSv3xIX7nHO1Wk47R3QHN2AncG0tlIQ73LPPrVJTJgw+gG
         ENO+qQCO0ljd89FrZvGnKfIp0rMx9X5RtA+3+Hj+3bXD+BJBTfBDs6jaD7sR23kxBq0U
         TizQ==
X-Forwarded-Encrypted: i=1; AL+hErHytWFUndhY2KglKo5UQPW8SyvhVVf8gGkyarVugiY01SlZqB9uI2D2hrKq2waXJQS+l+xJmvlJkw4zuRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpRVNJJtyzMoKpgZcHrAMrd4UWt1giDjyCmEUi6u/3giHW+JMC
	4tHJ+E+r4SeUTeVfwSy7XtZg6uq0CUWgmxH48T4pSc2Q8YVQoj6WLnWjVIpvXgbqFBs=
X-Gm-Gg: AZFdTZedNe/CbUuC5VonNDcnf3rU3luILylHbVrdUOfs3OtU5rK1YZ5OlOYDrH2z2GP
	prY7Xytysr8RmP8U5DP9x3aQ76ptMj1T8SRmuKR5IiuRQhlIbuVdQhwWDwFtUQQglxSjAugxfGA
	VxHPPwjSws83SDSaZY//wSL0SQpFJaSfg4ETE55g8FDYF8wvHtx7gvHvP1kuGYEpSm30J6Q1dlh
	JgGNcouYnUMGNUf6o84Aff0/uTBPIAdo7kr4oE6Nu2GmDyiUsLPrhzya6i0HksovWCOFQ7YRCpi
	JQEpsvs7tgjydPa83R8J+AZAbCrrUgRqM30KD0Y47PVRk+ppQO8SCICm8YI2E2hxLK7TlhUH4zO
	SUrC0r6EvLAHR8ZUfZ4fAlVcSwjRkQct5YI9E2RbXEVGhW+BEVsCBqlcsg9/AksGktm9DTscnTe
	7Y98MKTIrqHwsaVUkUdSzVR1CGblTRQDIBH91KqFwIAvX5umxCTdQ0xT7H5E798sXL2spxIt+hE
	Monam6z+5LxfgfBOwmf92sim3Wh+7f8SbkitWGroQQNPHOEbzRZJUA0C6bCXckOFmVB9mo3ttaA
	ECo8pCiqL1XGGfb369yreSjX9jI1FbM0E+ydGmIsM0fikpfrKGsYmvkpm/DbboI+eUOYIG4O5V2
	k/Y5GhGUZKEw/DBo0uGf4BPxvO59LlPklbpwYF6c1OS47om/SHQ7CuWoeG1D7a4YaPUDVJBCkyB
	Yi5cUZBMGJnTMGlymqVUBueYTGrQ==
X-Received: by 2002:a17:90a:da90:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3bbbb8e2bd4mr256300a91.55.1797893452977;
        Mon, 21 Dec 2026 14:50:52 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm9719084a91.17.2026.12.21.14.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:50:52 -0800 (PST)
Message-ID: <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Date: Mon, 21 Dec 2026 14:50:51 -0800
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
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
 <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 4:07 AM, Andrew Lunn wrote:
>> One step ahead of you :) I posted an RFC conversion to phylink (along
>> with locking, page_pool, and 64-bit stats) for net-next here:
>> https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/
> Cool. I will try to find time to look at this over the next couple of
> weeks. There are some interesting corner cases in the driver with the
> aspeed hardware. What variants have you been able to test it on?
Right now it is tested in the 2600 and 2750. I don't have easy access to 
2400 and 2500 unfortunately, though I might be able to find 2500 in a 
lab somewhere...
> 	Andrew
