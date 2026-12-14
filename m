Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264200;
	b=jwW30Ckp0Fj+jjP9aCpssdGpOzEF7o9uyYr7LDNOlhatXmzdxBHe1wquV1l6P1q4tYeT
	 ANNK+5rtL9kgUOfF7iAMFi6QT20RBt6l+RRdcK/2+CcvFgbJ1uwd/7yNQb4oo7TUSrxoL
	 Bi0Xqk4BX3WbSi9Ie0xg/DCuzEn8fEGiJeJFGvXoBQGn0xIxS6pugK9PqJwdLqaTCD0y+
	 qZUAvQJ3F376CWAXOk5EA5LfbRKDdmUEqQoZ/D8W9RP9kTDcFULnXvwww2WXjkxYfUmG4
	 HkdG1hN5H/XJUfjS9YX37Ea+NHc7FQuCDjA+LFMu8fvcedjPal5ToV8I0A0c4+Ugtlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264200;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=aqUSSu2P1FhgjtrdBDfYb4WNviJMCfd4Ju2ruAlAAGs=;
	b=wflZnrXpy/3cUjYzEas+dWiSXoE5tAjWlfGD+iI+RL59JvAbZyifc8gV3DUihNETwsVS
	 a3R9zmDbrSx9uU5Q+mC8XwbWyYicoNTFczqmcMACfeVXw2PHJqQaiqb2zgTOVd0LmNthn
	 sm2bBageG7vkoscJkQJHkiYwn1UzZ/3SSp/vPp4+1c7LJZjMyClWY96Aj2ZZfrnE+TupE
	 gOMp2q8bRNOcAsZN+yNFo21Lyh4Fd1TKXqYzxJ7TXa52TyLD735yyevFv44GPWYltKb0G
	 sRhIMKPaXXYmt/ogKAzYNQbP6eTukf9gd+C476uiVRHVArsMoQIDHcUHA05oVySYMuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=3LnwAdHl;
	arc=none smtp.remote-ip=35.89.44.37
Received: from omta38.uswest2.a.cloudfilter.net (omta38.uswest2.a.cloudfilter.net [35.89.44.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A8D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=3LnwAdHl
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ctU6xiUdDVK9Ud8WFxmIBY; Mon, 14 Dec 2026 16:03:19 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id d8WExBrWPkya2d8WEx4xAP; Mon, 14 Dec 2026 16:03:19 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b201347
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=EVXyEZjCrORhRC29-0cA:9 a=QEXdDO2ut3YA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=aqUSSu2P1FhgjtrdBDfYb4WNviJMCfd4Ju2ruAlAAGs=; b=3LnwAdHlAl2/
	NXo0NR4ih3U69SytJVIugr+mL8mkf9SsNMSyljW/51E4FjGhpEetUfFZpnumWFe81NN0cxNPlnlxX
	F/zz3YHepn25Xb2emgQ9C9YK+h8r01ag2/M/GqCCdFNiWtVQroX6ob8y6cFK9OAFBFtvUV/axK/PG
	GdPwR6djV2oR5Spe4qNLgrUieV0lpSAvglZ6/sr9xGS50UGcV+3xLFIonHTg0CYL8eBvv/onacnvg
	gE1e2B079JRCY2kMcehUhyXClOCankvdmPKkye7MP8eWFzOb5wSlIcSTzgB7EXvg0wWY93UvEYxf/
	wz8VyEATEfb+NPB1XSchTA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33708)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xd8WD-0000000284Y-3Ubs;
	Mon, 14 Dec 2026 21:33:17 +0530
Message-ID: <c22f5e1e-aa40-4145-a787-ebbf6c024b16@roeck-us.net>
Date: Mon, 14 Dec 2026 08:03:16 -0800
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
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>, Aveline Noir <jm5905938@gmail.com>,
 Jean Delvare <jdelvare@suse.com>, Dave Hansen <dave.hansen@linux.intel.com>,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
 <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
 <fdc0d4a1-27f0-4141-867c-b924a8aa2936@intel.com>
 <6e9a4414-49e6-401f-aa13-e2dda0dee936@roeck-us.net>
 <ayAE0GURvcfXbmrC@black.igk.intel.com>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <ayAE0GURvcfXbmrC@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xd8WD-0000000284Y-3Ubs
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:33708
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfChrVQexaC3N8pgpHwPc4BxZgfVqm0jdL8Pu1wo16200G+5AaFp4A7GHnucFcAwM3Di1lCHIGrqA1lBkWC3tnolqAko3JLXLT4np6tf57eGDKEhOI0r4
 ZyBWZBCTjSlSbuJnYrpDhDwlsp7PwTGhQvhFmUpjE11poq4cT8v0uZMFZQ95q/k4WZJ54WREf/y+7a+BjLWxqf2MJNRzRd3z1PJMN5hwY4DmgkD6G9xfkBbP

On 12/14/26 07:01, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 07:35:14AM -0800, Guenter Roeck wrote:
>> On 12/11/26 07:18, Dave Hansen wrote:
>>> On 12/11/26 06:08, Guenter Roeck wrote:
>>>> On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
>>>>> The coretemp driver is orphaned. I'd like to volunteer to maintain it
>>>>> and share the workload with the hwmon maintainers.
>>>>>
>>>>> Signed-off-by: Aveline Noir <jm5905938@gmail.com>
>>>> Sure, why not. Applied.
>>>>
>>>> Asaf, if you would like to add yourself as maintainer as well,
>>>> please feel free to do so.
>>>
>>> Not my subsystem, but I was cc'd on this, so I'll offer my opinion.
>>>
>>> Aveline, it's great you're contributing and volunteering. We as
>>> maintainers need *lots* of help from other humans these days. But the
>>> way I'd ideally like this to happen is to see a record of contributions
>>> over months or years _followed_ by recognition in the MAINTAINERS file.
>>>
>>> A quick git log shows a single contribution from you to the area:
>>>
>>> 	 coretemp.c |    9 +++++----
>>> 	 1 file changed, 5 insertions(+), 4 deletions(-)
>>>
>>> 	commit 19ed1ea2376ae7b3b36b96c0965ec1c918060360
>>> 	Author: Aveline Noir <jm5905938@gmail.com>
>>> 	Date:   Sat Dec 5 17:12:43 2026 +1100
>>>
>>> 	    hwmon: (coretemp) Fix missing sensors with uneven core...
>>>
>>> This is a good start, but timed a bit early for a "M:" entry. Maybe
>>> starting as a reviewer would be more appropriate.
>>
>> In general I would agree, but I am starved. At this point I am willing
>> to accept the risk of adding sub-maintainers early and monitoring them
>> closely over having to deal with the entire subsystem myself. In a perfect
>> world, someone from Intel would maintain this driver.
> 
> Indeed, but not everybody is familiar with it.
> 
>> They don't, so I'll take what I can get.
> 
> What I wanted to say is that having a person in MAINTAINERS database goes
> beyond just a help or co-maintainership. For example, it gives some permissions
> over Sashiko dashboard. Another example, it gives some right to get some
> HW for free (I dunno who is sponsoring that, perhaps LF). I deliberately don't
> share much details to avoid any possible abuse of that information, not that
> it's hidden too well. So, TL;DR: my point is that having somebody without a
> record in MAINTAINERS is a bold step.
> 

FWIW, I never got any HW for free, except for the few evaluation board I got
through my employer. I had to pay for dozens of boards and hundreds of chips
myself. If you officially reject to having someone with, in your opinion,
sufficient experience to maintain this driver, please send an official NACK
as an Intel employee. If you do that, I'll honor it by moving both volunteers
to R:.

On a side note, almost all of the patches I get for both hwmon and watchdog
subsystems are from non-maintainers, and many of them were quite obviously
discovered by some AI. At this point I am not sure if restricting access to
bugs discovered by Sashiko serves any useful purpose; AI is able to discover
bugs on its own, and I find it highly unlikely that bad actors need to rely
on Sashiko to find exploitable vulnerabilities.

Thanks,
Guenter

