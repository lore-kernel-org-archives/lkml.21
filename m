Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668164;
	b=HneesWgmr58OqmLntYqrpD5YxgTmUp3N/dabTAQHxWY5761O1qA9d6MxvW3KmE+GZmDD
	 bdEcT4k2rSncr6YNNIcyHsmOmhmcf6h+WAJDoPU54umWRvVIYqohg+ApoI79XGNGTqOv1
	 PA9uWx/rPttlCz9dzhZdAAArBdsxiuMDg8rIy4uuNKVZE0wHTks5a5iZPAIHJfexrXxGV
	 iKrjD00mPbCJbthah/LMOxc4XljqWnic2YOu9oE6a+4hSLhAFhqxpljQKBpTD2aPBmBIQ
	 uhxZ/f3D+OtWz4M94DYLO99hb1s3fNMKgu3G/Rcdaaj2NCFo7mIbe4UbFy3cWTtIKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qdX762/JtLlPPZ+W380o4h4yajceqv7PgFZJMugb+Ac=;
	b=jjyHOFGCXEZKahww5vti7qmHJpvXsf115C51bVH50NBBp3rbjGSsZZl5GHU41oz8uRbt
	 +mToqGIRtxC8a8ZuBL48i/CHcc9k+fFPnpgssLX4mgFgAlXnLyP5QrKE5YBOhvDKT6adm
	 wFgWV8Xp/CMmaChkoJy8bvjSKFrW6jbP0wM1CyMZCzbTIsA+xaEfTG53OMR2tb4johSSZ
	 smYzV5AF+5JtvqjGBBjBKC/JVyjR3dpO/fmRhAkdciSyZwXnM8XRPObrAJlEe7ffEjbsM
	 xEGg1yFBcnd9I+fsd6AbCFhT7ncj6QSRbKZ7NpVVJD2CyrWEnodP+SzPAARsYotUKdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qMPrvHlt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2A1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA2A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qMPrvHlt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so60768715e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798668162; x=1799272962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdX762/JtLlPPZ+W380o4h4yajceqv7PgFZJMugb+Ac=;
        b=qMPrvHltP68ALt9CxOLvI2xI0wg2/V/BBJnExfxRqvGKqT6D/s2JtBW+yJubbC27eK
         wIJ/28ziJWtd9juNduUsaA6T/rVYkP8ZADA1quAAEsxU+EJBvK4XVosuZICf7xISj4QA
         8Y7X/UQIfHRJpQRjaRcNk69hbuESZi0z4B5OmVaMb8SKyL5OZEoR2MMJjoxKzKw4qhXp
         cCs6h6Tqh82FToSYpZGGYNU/wmY0W+QrAKPiBp00JDoZzYx8bMNklJDVtmBymle5KSX8
         mJb4KoP70lda5RtsuQCK8lsJqen/ilxZIdvODhLoraxsTMf2ogYcsnSLSOeEfN36VvxM
         K2OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668162; x=1799272962;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdX762/JtLlPPZ+W380o4h4yajceqv7PgFZJMugb+Ac=;
        b=M/+ZU4duUrmUf1Vjeg9OH4wdFepKJI6uiY4SXDgsONMWrBe1uILCgCUQvHRO+Ts486
         dg+ovvFoev583fx71oGphPpsXMt38BIJrasKfAi6lIBaxg0Q9ZU26F+jNgjYsdHU+861
         nIid/KUOaKqUf11Ft4dtaTtYKmqNyPaE36S7vwW1aM+8R6MGy5RbC4CbJ3CqSOFMcIBE
         Wqbu791SdaGfYgGxCl1DghQ/rdkMjOOGMCivgHkBuRRnAZVA8QfmTwSKIBB0c+CsWzjZ
         1oCGThHC2+7h0tO0g44EeokkWpvwDIPDN7uqMafq/QhKGcWKDZHKn/mKgrVu8v+IOR4l
         UaBg==
X-Gm-Message-State: AB4q+uEH9//FVf/6mfKKVcUyGu0pA3Ffvm/igzNBmwsHQ9ilKMM/dfjL
	qdh5MKyZSDO93us8uukGd8/v7iTbKVymM+DMhtBf/qqE+vcrPbPE94qcGreFPk8=
X-Gm-Gg: AZFdTZfQdZ3cz4Bf8xDddc4lT2BjIUyCSzVpgicQWiIsuSiE9mwrhCN0+ru0Ne1KjXD
	zYp3nQrkpiDRzoJTVmOCDhgLKUsnv4q3MWI5TDVgBgpnz5ST6wZS3bER07e/4DvpEcmdlp1hxHy
	tA/5XnOjI4Z4+o1g7FRte4AOvo5Xwx9DKLJpaAnmXFG9Dfqk+nfcztzI35a+0ZR6rhFn6MhRqyr
	yMbPw/oWKQDmPu3De2y2XQUQtJ+m+5cBPGRCC96940ieUfw14OG2RrqmEIdoN4a5thcne0GJL2J
	hdnWHlErMjWJDvXItFdB37xu101+IVrZWYvXV0eHrSvA7EDtJni2Ba6AcS/pl26uTSQH0HFNds6
	6GW0xh/s6L4dJaLK4pbQMwgF93ChbO3KKco8jwRiXtDZWs7QnazrHpbmcdRROfrhLBsTxtP4Iqt
	BI4I7JTxpwFXtLX4FZRfEzJprSKukWlG0/3JcRtJOhJhxBTmT4K8SagvsTpk3kqVXtlwomPMoyN
	9AH/PtcDoihwj0Ing6qrwcpwkmMMQ5hqSJm6MLgj+Gz5HePU5pbXktuJv3nSNhBeec1+M9qIDfr
	fWxLwDOgrS/+mlTsbrn2OeaS1Zps7peVwdOBIHgbse0a4BElHCkgYYe8HlelEemYYLcTFmKkKs4
	RO49iicTdCOnOlQKCDzync+9eqVU=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr426749935e9.23.1798668162122;
        Wed, 30 Dec 2026 14:02:42 -0800 (PST)
Received: from [192.168.1.3] (p5b2acdd2.dip0.t-ipconnect.de. [91.42.205.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm587849565e9.3.2026.12.30.14.02.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 14:02:41 -0800 (PST)
Message-ID: <0cee09cc-a589-4671-8fe6-9be2b26d56d3@googlemail.com>
Date: Wed, 30 Dec 2026 23:02:41 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: Linux 6.12.124
Content-Language: de-DE
To: Brett A C Sheffield <bacs@librecast.net>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>
Cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org,
 torvalds@linux-foundation.org, stable@vger.kernel.org, lwn@lwn.net,
 jslaby@suse.cz
References: <2026123028-amusement-survey-0212@gregkh>
 <2026123052-passably-asleep-5e84@gregkh>
 <azVFccdQ2HtE334I@auntie.librecast.net>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <azVFccdQ2HtE334I@auntie.librecast.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 30.12.2026 um 18:54 schrieb Brett A C Sheffield:
> On 2026-12-30 14:32, Greg Kroah-Hartman wrote:
>> On Wed, Dec 30, 2026 at 02:19:27PM +0100, Greg Kroah-Hartman wrote:
>>> I'm announcing the release of the 6.12.124 kernel.
>>>
>>> All users of the 6.12 kernel series must upgrade.
>>
>> Just a short note to explain why there was a "no -rc announcement"
>> release for 6.1.y, 6.6.y, and 6.12.y....
> 
> FWIW all 3 test OK here.  Thought I'd better test given the changes to MLD2 ;-)
> 
> Enjoy what remains of your holidays.
> 
> Cheers,
> 
> Brett


I have now tested all three of your today's 6.x releases, and so I'd like to join Brett in stating that they build, boot 
and work fine on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Because they are already out of the door, my Tested-by is obviously just for the record, not for the books (git) ;-)

Tested-by: Peter Schneider <pschneider1968@googlemail.com>

I also would like to join Brett in wishing you and all other ppl in the stable team (and everybody else who happens to 
read this) an enjoyable remainder of your holidays, and thank you all for all of your hard work for making Linux what it 
is! Much appreciated!

I think I've already said it some time ago, but I'll repeat: you all are doing an outstanding and extremely challenging 
and difficult job, and I'm so damn glad that I don't have your job, but I hope you are glad and happy that you have 
yours, and that despite of the sheer amount of work, the stress and the responsibilty, you all still can enjoy what you 
are doing for the Linux community every day.

Happy New Year and Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
