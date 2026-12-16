Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417220;
	b=Y+axyB0KnUxgXbTYjotHj8H+BeJoxm85J+K5ENTCV813nneGJHg7m2UzBFKA38BKDlhQ
	 ahngQ8s5r/kswAv4Y07/osRnajXjP8/60aeeRA2tNC/pPzn1NPPCtv/O4eUhIoJZIlwb5
	 dlEdisS1AmwPbmWi119wmUiPCopN4wBokmbXbAvCW8c8SexuPkFGdSBXUlYu5WiYINDVi
	 w1uirL/PJ3qx3kSAn1coi3j5pD0dE+BKFnOOwbfQJ+aF9LUB1nMREDL+PRgduHwrbMZsF
	 CQ0RjG2d0Dv0a6SCj5U5CRvBkIgZnFJ7fj/stC/7Rffr81kL4GjDZHdfyqtedFpXKNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xK6+h76d+fTiPOd40MGftR/Fl2hc+lOz4q61OLPia/I=;
	b=rJ3RID7uQXGTlSz3r1dqDvTgJ2xIglAAqw19Q4fupccXsw1Kb1uQUPFauLsM3fcGYsDV
	 4mMDg9RoHc9Be4O+zFXVCMHlt4/SK9sd1owTk8mKC2Ice+uSQn8V5TyFQcERy+ZizsNBK
	 tBQGQhbIXMwSm5hcb1g9O9XWsNpoZgnh3XcCBKNgNQLDWjWmPu2nUfWJ0dKq2Hpr+FktI
	 ADe33LIgCWt9d7xn64kA9Plp7ZUESs8gZaQxHmEYyylIRJ29+DZBP2Ye071WKZqVF8SeX
	 pcQjG40/fUKBbOK29K0b0R1XWsdnH/7lZGuUTog4CjhdrghmPFn+nUyAVoEBYmNHYoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qIrUHVCh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3FD606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E3FD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qIrUHVCh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so635894f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797417218; x=1798022018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xK6+h76d+fTiPOd40MGftR/Fl2hc+lOz4q61OLPia/I=;
        b=qIrUHVChR1igztgOzhZJcW4pEE3O+Ka5i50tf6yFRh8UYQ7jxnU3uz9q+0lX9B3nWS
         mhpYGy93hQL+91gqt7Rr/x/2WqCFv/SQ8+PwSs0lnlHQxnLJoSFB6QhiyM6gPYfsguRU
         cWYIfUXOUZ/DMe6vyD2Lfko89x/bI7mcNbeV/PDmnY04hA8UXMKVWEqPqxMRgZ2O1Gbr
         JPg4okyhhew1BAW1ynHQiDWlQ87yBcDHc314E2SWi5YdYfOGONQwjueM4yBH6NLNRjCA
         NnOOp8IQ4kyWAr4AcOOVekCdhDyPT3o6se8XrFqprRdrrCYIvyhZ4rVtLAi1tPAOjDU7
         huAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417218; x=1798022018;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xK6+h76d+fTiPOd40MGftR/Fl2hc+lOz4q61OLPia/I=;
        b=iuDvrTN3S6TUg66CPoL6WqtHTW1i9rsrLqY7jora5y3kVlgJkL9lcAPCqUA4ifaE8t
         gA7OfLFJZFIN9zoFElo+g40fymvjf0/7vbb3mUfPnB0CZ/KPMx1NHBrEcselSIzrwqBg
         AnCpcbjqWQjCoXo6iFehgE6FWVHlMIgM5Is3d98pNYA7pzDch78DlraEkbQlFujoAEhC
         HJ8zsPOrI+qreH8+a8gu5eyiIQz2bb0rc8PU+9lqJNyWK2yR0weNatS87PtjW6YK4etY
         ChgshDmsdalZi3F9DdIam8MIny0ORkj5+oj3o5En6Vz3vx/l3AOOuwKzVQD5R1sruIB0
         ggxA==
X-Forwarded-Encrypted: i=1; AL+hErHroBcYFa7uBZn40npbJh6JKfmnnxUkc1qUUZjbmNUEyce1y2nrz7bjT3q/nB4TInbOPRaviMWLKYJnYtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNs4aDyeoe8Mh7hjZO8UcdqZjxLZUbDqjPxaXgaAn6vHFL6ovd
	Mmer44oZRRT2gMPjg0TBGXOKsI+7oM2A+hJwR1mnbh6vN2GImT4sWwCdC5w7jX1eFN0=
X-Gm-Gg: AZFdTZd5jqONbToaj21q15kTt+VJANIgwTYXPcwJAyTqqhB+LGoWqdPTF5H8m2iI4XO
	HMLPS136t3Xd7Z3dA6pcwR1kZMg9lfpFvlwZlP+C6F4ivgl3RXXRNNuBQOZ96BkKvYtyL4pXqdC
	sAbxTkbwGD6Zv0q2GSTSYzGd+ccQf7uf/eYtA8DMwlp4Wi9bXkuybHCIUKSqkwbZ5gqkcVOrnjF
	dK3DzucsOD6AS+hm7vv/rTn+un+Z+XC/U2pEDXglYkJsY4ENydnc3B3YMeaDZxSl1FVBU21AEiL
	JTpf0Ibq3UBHR/MBGyyZnLinsZV4khat+cs1MIa2Pl9f37c2W2hjuW+hNw0zrVr6mlyVatmiGyU
	jeW7Y6lXBgSHwTaAw0mjsdR/zlCZoZL1v2IVrPWQRhxwN2A7ARUVCuXkDNr3uHjN4Qr3HFbOQ29
	tme/nJvUdTp4oHxTy5EvTtNGDoz5u4QGm7yoQ/QMiR17A1JCIrDYqr5d2r9A5yTtUiVRgjdn298
	2TcnI4aWdgXAnT4oPzbNo3V5OoKbRLaJs0WE+XrZrNkVVQSSaFYAH0xNcsvbUIZyYAJHXs/6zCC
	XruxlgGxTay/HShooS5NaCMnjPpRMU+fOUYyZDrQ+V3LMhttnjmxmrg=
X-Received: by 2002:a05:6000:2f85:b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4ea7f0a8421mr4061560f8f.26.1797417218100;
        Wed, 16 Dec 2026 02:33:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm4563307f8f.41.2026.12.16.02.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:33:37 -0800 (PST)
Message-ID: <10ed8317-98b2-49d9-990c-df7d0a67769f@linaro.org>
Date: Wed, 16 Dec 2026 10:33:36 +0000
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
Subject: Re: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
From: James Clark <james.clark@linaro.org>
To: Namhyung Kim <namhyung@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Amir Ayupov <aaupov@fb.com>, Suyash Mahar <smahar@meta.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
 <ayHHX0tHyEpvAlb7@google.com>
 <77da8cfa-a121-4486-8675-78aa95be013c@linaro.org>
Content-Language: en-US
In-Reply-To: <77da8cfa-a121-4486-8675-78aa95be013c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 16/12/2026 10:18, James Clark wrote:
> 
> 
> On 15/12/2026 23:03, Namhyung Kim wrote:
>> On Mon, Dec 14, 2026 at 03:01:33PM +0000, James Clark wrote:
>>> The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
>>> re-orders timestamps to come before context packets. This is needed in
>>> Perf because the context must be processed after the Perf events for
>>> that process.
>>>
>>> There is also the new API to clear the program image cache which we will
>>> use in a later commit.
>>
>> It seems opencsd 1.9.0 was released this month.  Isn't it a too tight
>> requirement?  Many users may lose the support with this change.  Are you
>> really ok with that?
>>
>> Thanks,
>> Namhyung
>>
> 
> I think no distro is compiling with OpenCSD, people are only making 
> their own builds of Perf, so they should be able to pull and build the 
> new version pretty easily. If it was in distros, I agree we'd have to 
> wait for the OpenCSD package to be updated there first. Unless there is 
> one distro or Perf release that I'm not aware of doing it?
> 
> We did discuss a fallback for old versions, but after the refactor it 
> would basically be broken. The only way to fix it would be to have both 
> refactored and old versions of the decoder in Perf at the same time.
> 
> It might be an annoyance but this is a one off big change, and it's 
> worth the temporary pain IMO.
> 

Sorry Debian does link with it. We might have to add a fallback.

>>>
>>> Signed-off-by: James Clark <james.clark@linaro.org>
>>> ---
>>>   tools/build/feature/test-libopencsd.c | 4 ++--
>>>   tools/perf/Makefile.config            | 2 +-
>>>   2 files changed, 3 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/ 
>>> feature/test-libopencsd.c
>>> index 4cfcef9da3e4..cf4f086960f3 100644
>>> --- a/tools/build/feature/test-libopencsd.c
>>> +++ b/tools/build/feature/test-libopencsd.c
>>> @@ -4,9 +4,9 @@
>>>   /*
>>>    * Check OpenCSD library version is sufficient to provide required 
>>> features
>>>    */
>>> -#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
>>> +#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
>>>   #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
>>> -#error "OpenCSD >= 1.2.1 is required"
>>> +#error "OpenCSD >= 1.9.0 is required"
>>>   #endif
>>>   int main(void)
>>> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
>>> index 576afb8ebfb6..45f6d54197b5 100644
>>> --- a/tools/perf/Makefile.config
>>> +++ b/tools/perf/Makefile.config
>>> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>>>         endif
>>>       endif
>>>     else
>>> -    $(error Error: No libopencsd library found or the version is not 
>>> up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
>>> +    $(error Error: No libopencsd library found or the version is not 
>>> up-to-date. Please install libopencsd >= 1.9.0 to build with 
>>> CORESIGHT=1)
>>>     endif
>>>   endif
>>>
>>> -- 
>>> 2.43.0
>>>
> 

