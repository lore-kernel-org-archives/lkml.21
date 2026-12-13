Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147898;
	b=wMd1xlsu7Zzxv1tEYwKNq9lpyTMxa9OLQhqsD5uAtCuWPdL6yGp0aiSblkQh/mzvrisB
	 eYq+DgG0gTC9i30b8dPri8bcixgF4ne7BtUCcoCg56PHohGTMN+OHdrrJ8it4tSe0Mdrx
	 PWsmV9Wi0fmRfxAQ2lHIrjQAUeLDRxMVOliZSRbMXninCD9fVYelNmp7AO5JiE3quykGm
	 4pXz21vPVflAnamxoToZmT16KK8lOiA+/0sg4TqxvJlGHruDxLtDKBJCQaW3ZwaTXywUL
	 qht9AAXFdEIUcC3w/YIJnQzY7gOkGaY/gbMhCoi2UdkLPb9OSnelIjdo6EwsHhN2F+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
	b=PbGgVHXPLEnHgw6899wESjPojul8QnN859thWknFquNnq1QUxpiaRUwTL3q4jTaSGnGr
	 LqZQu96zBDVbwVbWbrBZ3nN9s8XH4KedGAnpPZrv1le32UBSI1VGWu2eFrPy3Y0QryK6j
	 3dPgCCYAls7nK6dRo62DYhHHes+OOtzbCrFhU32ZZFUpLOhrkl1l8gRsBSvAHooRrAFxy
	 B7jaT+ccJfwDZBddQhNX1kmT74pn/Av9liHjgDp/rsSteDZg8sIeWy0+77+ShJCF+mJp+
	 vxj9J1bNOSP/q+GIdgTOaukHcrFQ7BC2WhHYUDJM1upV8K6h/92StU1053QSiZYb8/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fEj2rbii;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495CD606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fEj2rbii
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3398302eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797147897; x=1797752697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
        b=fEj2rbiiC1eGgK1m/3TA0SwJKqwt3g3nDVnsob0dBp/vLbNMGOQ6ZfzgIbYSOp7S0E
         itNjnNnMZ+Rc/u4qgoBmxD7ktkIJlHQqHNCR1V5xBXJPlvh/mMudLZxk8xxFYXKRnxrs
         Vn5jV/BnnPqFuj2o5SVZWbynd3MakghF6XlLD8JHdfnLGwudGp6dJsPgmbGd5KFhNJru
         TNKnHPdPpnSjnvmhyQPlmjLZVJUyLRjLw6pGUoGQin3FcdVAeO9nd9Bwq8qsPOnGX7Yy
         IwFZfgZkm0Rv4PSmOa3mrutTmyQ67D6ZUBGO3azm240BO3gRaOW5SzAMUMvIF928oGCy
         n9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147897; x=1797752697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKnZ28KF/3Wla6cNeekDvcG4Q819/X8gw8drzNQHJDw=;
        b=BMvaGeBLUBXrfxGER+pZ9ijtKEYA0JLn2JFxZ+aCa8+oa+xn9vbCPsKVA+XczzhTZD
         MMa2TsubhKROdM/Fhkb8ie1ytNxxW1PkhVaabZVd4cDsyKcWAEwaB1VyfAgwEQRMa7to
         l0SCaXBvIi2Y+76oT/4aYhvSY2x4WEckYt14lrsCbZVSweb3vYI1d4sIiG+3L6RfOtr7
         PH/VTsAxTSXNpPPGrzL1jwAbjVZ5C9YrmusDK+3K+lE2+mcIzDYouJRO3q8sylxEr2ye
         bXbADDUZxtCnjlRnFaBoO6i1J4UmXIvGt4dY6wt+n/eQWx3H4RXqiQk6fUQKDbkMI5Ml
         Kk7A==
X-Forwarded-Encrypted: i=1; AL+hErHsxU7OCN5MJn3T0pO40kfi/RbFsj0YO5HnX1VFPx1dJZW7UKfScRvzzfYIjNj3n2oun1qZIwGo03rkGXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEiLXVvsaAKC70BLDmtGMd6uGgc0OsRLFa7VkN28D0++H0Yqbq
	obcuZHZbluq902ceqwbb+mLEmBki8kUEI6GDZ/i/tcb2b0i/GZ8mKuSUgfDTFv7+pqQ=
X-Gm-Gg: AZFdTZfZaMBxizP6tHchkyYjpx8BGSCXhxJAg1DYJU5VnTMHenxxjzmsH4DhJJ8iQ6Z
	mcaBvfEPFduhR4nZo2jbhXvg8XdF8whlbz3sD4IrXzO6es9m5Rw/TamVqmu2Quli8pFw622Loof
	nFQkwEMXTnmOGX1rEkRHTRItdWFKVYPMlcgzVJzRyHzSCNkWZzfYPYfAlhONIA5lJVxTn9x00Rm
	cUv0+VR9mwgI4Q+UOQYRNPwQ73HUjDePH7jFKAxDPYnXozJKO8GJhYEfaw1BXD9bcnTRpUsM1Rl
	qcWkMQc5gYVcRnqtoLDTRS4MDPdWbuBntGrIRpLdTr3y9z/XXLKTkRETlNzTNkWoIfLsQiN1BWk
	09hanmQuZzyvz54O7dlcHdmXH/o37Z201dPr4iky40m+j97hbQXkviSIKq9rifOaFpMm8FeTjDg
	8gzza1ZFLzfsOsYl78v4fFJKfDYtCfOuvac+7sjD44sueoKTbX6I+e4U44TkJzeUctNF0fXc5Vi
	/af8GLhczNGkpyAp/8fwXaEJavWiWKrPdJci285gAETcVJQNVoG10aomhhRmOZCqc0GRfbeFfqT
	C+jK+nPsX/Yxe6niuIv9wrcvII3vwXvYPzvRqEzf9pEEdt4DM7rhSl6fOBMl5IYgrUXQoBJ4mPY
	OOU6QNUI=
X-Received: by 2002:a05:7301:1f15:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-389fc97a737mr3413435eec.34.1797147897252;
        Sat, 12 Dec 2026 23:44:57 -0800 (PST)
Received: from ?IPV6:2600:1700:5ae0:228d:e58:7bff:fe94:34ed? ([2600:1700:5ae0:228d:e58:7bff:fe94:34ed])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm23268682eec.15.2026.12.12.23.44.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 23:44:56 -0800 (PST)
Message-ID: <007498b3-9da2-4b2f-86b1-ba164f15651b@wkennington.com>
Date: Sat, 12 Dec 2026 23:44:55 -0800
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
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
To: Jerome Brunet <jbrunet@baylibre.com>, Tomer Maimon <tmaimon77@gmail.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>,
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org,
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4>
 <20261130214633.4152707-1-william@wkennington.com>
 <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
 <179631255656.3767986.10531041529023754732.b4-reply@b4>
Content-Language: en-US
From: "William A. Kennington III" <william@wkennington.com>
In-Reply-To: <179631255656.3767986.10531041529023754732.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 07:42, Jerome Brunet wrote:

> On 2026-12-03 11:54:37+02:00, Tomer Maimon wrote:
>> Hi Jerome and William.
>>
>>
>> On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
>> <william@wkennington.com> wrote:
>>
>>> On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
>>>
>>> My bad, we have been carrying this a while and when I first glanced at it
>>> I thought it would be a good idea to just send as-is. You are right, I
>>> don't see a good reason to keep it.
>>>
>>> Unless Tomer knows of a hardware constraint I missed, let's drop this
>>> patch. Thanks for the review.
>>>
>>> William
>> This is a platform design decision, not a hardware limitation.
>> On NPCM7xx, BootBlock is intended to own clock configuration,
>> including the SPI clocks that feed the FIU.
>> BootBlock selects rates that meet the board and flash requirements,
>> and Linux reads and uses those rates without reprogramming the
>> dividers.
> Are you sure it applies to *ALL* the clocks in this series ?
>
> I mean AHB I understand but SD, EMMC, SPI or even GFX are all stuff
> that tend to change rate at runtime. That is not ever needed on your platform ?
Agree, it's actually annoying on our current systems that the upstream 
drivers do not respect the clock divisors and silently discard the 
frequency settings that we set in the device tree. Technically we are 
able to set them in u-boot or the bootblock, but it's surprising for new 
developers that linux does not set them.
