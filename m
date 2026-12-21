Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894639;
	b=kDdjMmlfBBk0681O6wasYQhHPdm3r1h1cjPx2C1lhgFLltg+Gou6WFrV7bLW0hIPI8UP
	 8uBIxXVpuTZjei8yzdpldi6gVeoXciEqddZ5KPo0NrZr+Ay6J9AQyKRLy4xV4YMVzGVpx
	 Ac32zqll4Wkdvc0/ngAf5pkE2bUD8OtMcN/g2S1fTvBRiRL/zKZ5DHAEgVr+jbdTWqGJB
	 rB2k2rZzMG4NJuRpaTRexHDYozAy94+kEHyirQDxOfSjrmG0F3p47Mjz2LeoPlO2zLlki
	 QbQs7rHqNRq780VvHrrAnpXAyTz9cXy/r+WnmwR+wxhjU+2iyQo7C01x0hVa/8Or9aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
	b=CkZmTXn9Yo6BYiIBXx7LEEWQCmx64wi+RhanUyPpffyCxJQh1RSK/IpKRxGpE7OciCRn
	 clm1NQHXDX0KZtrVIc5wIvF1UcVInW1ecIP1xx4XPBcDNDaiGwuumC58ZB+rcRpuTjuVh
	 xErZLaKB5I84TtJ2rkjZDqyLum9ENUyvkMkym7gSfzY3ORPG16FbFUgPJXwBlJZW3fplx
	 tVHDi+BENa9YSAwNNG3C68AFJZJMVJLHih+CDD4Lshy276U/PcTXwzq8ZGdywpfA8jra8
	 knofiLozshu8lSx6XEv7EX7c3txS8fv08xpBoXwBmFS4Gm58ZckdAMDV9TRanuJCmYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I0Y5ZnsC;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795F2606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 795F2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=I0Y5ZnsC
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adbe81e8dso151759eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797894638; x=1798499438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
        b=I0Y5ZnsCc7c4YguKQ/k+/gL2i9zB5LwdlbmNTfYLki3yhM1wnMXhW3kEtkzOQnhYfn
         HaQQeLEMze+TgQVfMkRrhZWDJ+5ldEFeKGyy82en2vXueoQ27WjQBMRbVKqWo6vByXWv
         7b8p1BfeXtQUyZq2ryFqqRwSuwhQWmaH7N4VGXQFbx4ORKPQPAMibX8TzCJ/bON0p+Ci
         dGmh02gRxrwJiGz42PzK20KUDxIVYVApsa6qgxbeu/BRx5t1/ehRu3PYLqOzHui6tqf7
         1rGaLAnCy6VG1PsataTgkyghuYtyBlYjKSNaKmGLYBPmxrPoZCeUfAl9RLMGb7ArFFDL
         VUsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894638; x=1798499438;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0n5OOAMnZQWdQTp4gzkaxcLUgz1FCdIS0BQ8PXDIH2c=;
        b=dqLHoxbffhDtrgYWBK7wyjXkF+RJbEXGpE2X9HlE2UryaRRM8xCc5wImG8icW8haam
         egu1bBZUtsmBQPIft0KgbAgE1GuKQqMt5hJbYD1WG4VU+avYFLkcLD+CJ0KvM86+OvcB
         QQDyiDLEtp/abxnfrDgBBkVY8rkWHote3AE5FI+2XL1sFhO5imw93ofBZdRKR3IebxLF
         cuGCrenA/n838QUJOypSfFXJ/D+NdrELXx/DlvMM1ori3BGg5sM2O+zkCCXsll9RpDAm
         sCNY5UUGWdoNqQbtgoKc7XtcE+skGbest4zulgMSLE8cnWH1X5RuI1edFq/b74qIF0HQ
         Liow==
X-Forwarded-Encrypted: i=1; AL+hErHZwTlV88uQevyZdVqpjNOYfPV2hMBQ1UEBUv89aOz8AznWeSTRTEi+dGi2BMPZLrg6jkUp2Hhefs8hRfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uESP11nfoOgD0Smi0bT2HKQApA8ojr/Yv3XnYkmaEtYCOWyZuXg
	n8z5gWTeK2oNLSCRkM3YHzLhdonwe/nJsYMXHdRm6whIey8S6luzBwBvcJKoXTvcm6o=
X-Gm-Gg: AZFdTZes+Ytms3ADc3brDHrSZaQVpIkpWrf6f0GKtBrrP3LSWfG7DC5qzFkEoAQwvZ2
	hhExkmPSLkI+fDNNBhGbEg8WjT9eP0CJDv7ZdwDztDQD1gcs3c9k0N2uDAlPYLELN3bM4IpNwqy
	qjM7HchqNejEpKbhhvi6GaXHmxUgV68YpHGkeVBcqViFlsCkA71g6occg+ioa0BBUrmPnvsUxp+
	1NnnPmAbNpPNRqWTP4sHmlIWTbAmVJtxp+vIGAxO+ZSdj9QF22HK4NBJZAeK7p3tttRAoynnFyS
	wz8uufq7ffoRZe/A1qkvn0n5giU24JLR5Q+hiFeZlwGMbp4/rXkdRZMt+jJuqmxlg54si+273cv
	Ke+mILtdCsDrwTH500Jd1noQPBygd+CYvM5/dbi2fA4HWYJsAvFeJOMQkwk8s83zdeXc4Gplrnt
	ajsCaXObIY7zR8DRmShGITmKaaAGoYQLigSeILBMTjuYdswJcaTOaJ+uq3WtOZmQaPsUAw2vfe2
	/XzL9k6Q2HFlz5fZuQSiAHpyZf3DZXy9gUYw0LVIaum8Q1yzR9UVfUfixqXhvsS+VH0JEI2f+wD
	DpfnZJy4c8rJTTRlK0aQDB+pytbYPw4Sxo8wZbDdWPVzTTM/+/S0Pk4uvxwEo9PZfWi3qkikS01
	4R3P0Fz/yNqyjUBYFn6s0VmDlL1E9E9AeHDWyNs5yUKMpCB/Q0Dyiig6GU0hV1Bu5NbdVdnESdY
	YGYXyGUKuecX8RJWtq6/oEO7gO4A==
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38b18345f18mr116681eec.11.1797894638237;
        Mon, 21 Dec 2026 15:10:38 -0800 (PST)
Received: from ?IPV6:2a00:79e1:2e00:d201:edc7:af68:274e:349f? ([2a00:79e1:2e00:d201:edc7:af68:274e:349f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm26854572eec.0.2026.12.21.15.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 15:10:37 -0800 (PST)
Message-ID: <4d70450a-03ad-4818-8844-2f9b89330891@wkennington.com>
Date: Mon, 21 Dec 2026 15:10:36 -0800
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
To: Tan Siewert <tan.siewert@9elements.com>, Andrew Lunn <andrew@lunn.ch>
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
 <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Content-Language: en-US
From: William A Kennington III <william@wkennington.com>
In-Reply-To: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/21/26 3:01 PM, Tan Siewert wrote:
> On 12/21/26 11:50 PM, William A Kennington III wrote:
>>
>> On 12/21/26 4:07 AM, Andrew Lunn wrote:
>>>> One step ahead of you :) I posted an RFC conversion to phylink (along
>>>> with locking, page_pool, and 64-bit stats) for net-next here:
>>>> https://lore.kernel.org/netdev/20261220083900.1-1- 
>>>> william@wkennington.com/
>>> Cool. I will try to find time to look at this over the next couple of
>>> weeks. There are some interesting corner cases in the driver with the
>>> aspeed hardware. What variants have you been able to test it on?
>> Right now it is tested in the 2600 and 2750. I don't have easy access 
>> to 2400 and 2500 unfortunately, though I might be able to find 2500 
>> in a lab somewhere...
>
> I should have an 2400 board somewhere laying around in my lab (A 2500 
> system is right on my desk).
>
> If you need hardware test assistance let me know!

If you can build and test this fix series and the modernization series 
linked (I'm about to update it again) that would be awesome. Ideally you 
would be able to compile HEAD with these changes for your board.

I think you also need some ncsi fixes I listed that other contributors 
have been working on. They become more exposed / problematic after the 
rewrites.

>
> Tan
