Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894066;
	b=bVBofIBr5xNHev4EPyVT+QcDqcKc5P9/wWyja+ang4PfPT5L2/VN1/K2Kg8mcPRAvnAl
	 dRURkXQbBdX2n4SdEPkDjhFZdoGlZpQeEmIlULOKLU9Ho3S9FjEH7HTO/ZN12rQk0gTso
	 r0yvSEgBHwXbg4sPr6mEQrjUe0JtnAWOOV8xSQdJsiLosxb0TJBgyf4aMw4xO+0VsSSsW
	 zPEWLx8toKynphT1/g2jlmwYhhvQt2DfdCY8d/Se9YVuxh3BaIK9NwZQoBSl1Tcv4DoiY
	 WNfufWGzzm3Eg3AQEMkIAIIAgQAwrmag1ARtr0bPLe0NxqIVKtWjJsu/xt+T3jvh0NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
	b=hK3Ia6pbmb5N13ZiiJJ83Li+OAQhTnLE9UwfIH7WwLEaDmoavC0eupVtohKO/7Dtq06k
	 PP9p2xyFicG1xnbxVFwm3VYatAKL7/OGfZtwz+1m1d8CWZxqI43lK/M9E9hNRNHO0hsoS
	 aCyCPNgoBi7Ft50awNj+rRZzRAsZWEiUyyjPDT4JRS7a0nyuyMC8IJd6g4Dy6SSJwUIgB
	 fZGt3k3b7YFRkj0P7OMvm4PjNdonXEtq9YCQHKA7by+MxhHWK3Kno4OrT3JaI9fpu4Xj2
	 WcUS6vKKRSuXHVdXFRjmcbGc+6QwmManY03lDv1dMEDgjgBVVrnem2rrLTu4wu+T2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dbhrPvy6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A146D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A146D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=dbhrPvy6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so2128155e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797894064; x=1798498864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
        b=dbhrPvy67LFeCy2Dhr/bEkR1go/coZA8A5O0L6qoVSwKJ8DPPPjFGzhag4it0F1ing
         wudncHpMWWzZM15SRTFBvfVtOBoqn/kknx1LlZ1H+PM7H+wxUT3eB3OGbcGQM7yW3xeW
         UFQPodNj0Kj9woYTEMUzQEOJTRSvSbOMCxEjWjyeLNhdvPvHMXz9IjdgXb/vGeFbkPIg
         I2XwtbKCl4gzjxjaT8qmvfRHOpuhk8WtUGpjLpyGV1mOLHBmUFDeVJF0NyJhnCdd96fl
         LKTYbRu3RyotXB+marbRvqK4GqvpCwXM5KeEXcUoQDUTt8Y8VK6ET5ysjHJYWI/ycMAl
         lLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894064; x=1798498864;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6355OZu9EYmhieTs5TX7s7Yurk9BDA+1R+16aTA+kz8=;
        b=Y71Ni8Sx40iaGoMoqT4cWBccQ1bVfBeX4+WcJ0lkfh2wLYuwbW9zDIUHzyI4WQ5mB5
         tZ2lX5zYAli5auvXkydtApVb1ZuPkGZPAV0361W7RwUUmiEtoErDVRYUXyI962ttTqVq
         kLRrR/f9LMWGMa4/4U3vaPJG6FcULZRox1mOYvM/Syv/3TButouJRStLBICFIW6EHlLJ
         dcKbmX9IDwgSsPepYUJsWgPO3SIXdjjfBI2ZYOPb1XN/zjjXlXfE0q1i/Od+w4y+hDKE
         L+xEaTA260GxT5gECEE+kZMXUWYHeF1sWMOtaX/FZMv7dDSZ2hFDtFupcGlSy98qBoVj
         qc1Q==
X-Forwarded-Encrypted: i=1; AL+hErF97u6OWy3eI5Rrg1ZrRdp1ATuoD0Yf8kMXhXPIosuk+HTeCnN+bQXQtK7SUQzZ4wz4ioJqfEY1YiyP+Ig=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIf9UW0UwIW6f+D7E+nmPvHCwWdjh/ob6z8caX9Naxa9XT4ldO
	eemS+VaQtqkSjDblECxGerN1+ip/VKrenMIbA9J5wPEiiHeci8HcXASuRwZjizlphv4=
X-Gm-Gg: AZFdTZdU4nM2L1mBnS8DyKwHuaSi35gVP2LSIttBC1qSWg45Jtd3N5TSUvP/z6ojQOV
	erb0aIdMCe5YGRCK/J8mlIFO8Gclu3s68v/gZCKAYD88zLjJI6FToILzoyiyi0ROlhvwinSX2Iy
	LVPVsFd8k6kvL4IqRLWNW46fgV7or4N+7UcvnZfFQPUQkpeQDp/xo05hj/wmPSv5y5rVSsOgJv8
	UpmZJvb0mFbnIEy04O3mXjvT6M+ivba0B+xBmFCRPvyqG1UOgmkAH+TUxmLnFb3faGHx8BNo1wD
	sV6bWccmXKoJdLnbPRy6rsIPOUekV7ztYYcDsuMqexxN3ACBfeFYo2bKZBEveBwXM6WWoSjf7yK
	G12RuReOan1I8ayPtaAOrZ5/XFb7Wx7EtDLozLle/aW/2czfefKLWsQdgLfJahBAVEqkR/E2lvq
	kF912sbc2blFJSVZclAfcbRPNEsvvBIwyKedYvuIjLfdz2O+yQpqBnvytvyw9PLIwQ0sZaohO94
	vN2mlUl2VsituVf5MH6e+mzVwwPVFvu1snrGlriZscNVbX7AsRb3ZSQXKE67EX8yfC+6Tl44WbX
	DL1J3uCPg6T072ytqGSSVFDKewRpVg9hia49jVX9L+tqpEpE1R/UmyaXonK7uOPR12+tNf/H6A1
	9dBD3J+yva+gjkg1NiwgKXBtPCNX6
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bdcf8976abmr3056175e9.13.1797894063562;
        Mon, 21 Dec 2026 15:01:03 -0800 (PST)
Received: from ?IPV6:2a01:599:840:8f3d:afac:ae99:bc64:4585? ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm291981835e9.2.2026.12.21.15.01.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:01:03 -0800 (PST)
Message-ID: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Date: Tue, 22 Dec 2026 00:01:01 +0100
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
To: William A Kennington III <william@wkennington.com>,
 Andrew Lunn <andrew@lunn.ch>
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
 <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Content-Language: en-US
From: Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 11:50 PM, William A Kennington III wrote:
> 
> On 12/21/26 4:07 AM, Andrew Lunn wrote:
>>> One step ahead of you :) I posted an RFC conversion to phylink (along
>>> with locking, page_pool, and 64-bit stats) for net-next here:
>>> https://lore.kernel.org/netdev/20261220083900.1-1- 
>>> william@wkennington.com/
>> Cool. I will try to find time to look at this over the next couple of
>> weeks. There are some interesting corner cases in the driver with the
>> aspeed hardware. What variants have you been able to test it on?
> Right now it is tested in the 2600 and 2750. I don't have easy access to 
> 2400 and 2500 unfortunately, though I might be able to find 2500 in a 
> lab somewhere...

I should have an 2400 board somewhere laying around in my lab (A 2500 
system is right on my desk).

If you need hardware test assistance let me know!

Tan
