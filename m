Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959810;
	b=C4/aCZCBmBtfXn1xGT0vbcKtbyM9L+iKq6jXNXXX+Dwmzdjj3ONtedsosvz0tqN7jBHJ
	 9QuOSlvYdVCfBkAdBsN2FDF838mfFQStDNcAeyOdGmdiVCTTQHiW8N7favUwMHIUSAVJc
	 OKbMtwyZPCCHv9Dt4nwji2rAUX7TGYuw2Eu5EBIfrGSDrHmE8wqlQEp+uftKiPFf+6ojK
	 fiMFElFJSsFE89undfnRLkaxOlnBrpjPQaGeNK/q9g5lW6ixXeRY+JoQ9jmfMv84wIXhn
	 ovyenckB4eqpjK29oOKYvk1KJ+eUbqjTT97dTYNwYhuswAlZZDQFzSLr8/dBvqAlB3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
	b=gKO4g8OYAIUbvnfAjOoJ8dwwPbzdxC6Bh9iW3Bjj8AHjd42yOjdlY0dRHXS1PhyGf8Mo
	 Nmjok64tBCmnVCFvpeR2HA3o/E29rnAklPlF8LOUDUZzlrGnBvkWo9UKBUCSHwIePYvXw
	 aOkOJIFoaUy1bgYMD7FqoDtQsBXUEeeMM0e9lnMJtvQ2AbswqHX9IMDuMZBm9+5WeGDZi
	 sY1JSvcMb/pZrAObYhW7mhAVmjQ+g0ob9fJVzQfQIlUNP9e0xXJPZRAqmoyUuSqrs39qT
	 /KKt08WubOon1qTAGVz07E3Pdd6CdPBNLSN6gXVIg/f6KDvbYo9xllLdrqLKwLocSLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9j8pSqI;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D03A606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D03A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9j8pSqI
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso8772735e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959808; x=1798564608; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
        b=M9j8pSqIPybVVeeILASjHn1cKDG1gLH28fY+jrcpcQo0qQBTOBTmWNxDbs15yadwNT
         wBSZN/7F/uuCRvtUu2EPYCNHMiv8jJZyV0QccjzwDxF9eStFhf5HloHTu3OEAeq12Lnd
         bG31BWdN49/3wVYk6uCmao1pmfqtuBuQpFO1ZSzodgXRH24Yt5HMX4g9peuQDCthb0sc
         o7Sk/LpKkljJ+WN55qySNSI0h4jSnfYbxbA2wHYyglWRV4mc0q6kPLLPi53Ks+W+g+IS
         kwoD8Z2y77OvKYnSyTuSfRcI86LfNkD2Lq1UTxEdw7D6OiYH4ZEdXt8frgvWFlCx2slB
         v2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959808; x=1798564608;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
        b=IyxFVH/HPK2HVpCaNFWbd5/ZYeM9Gqgz+eu2W3NuIfKPdrtSlKj2yJJOLxjviw/NQ5
         by1AlME8ICPXk3NEfwTUQGfdcR8x0D8XNb7iHTgmxp6szPb55LcQwgO818qGxYxm9BXZ
         3iUkJNgrIMUqZak3peWKClRk3Fp0BVgnScpkTpt+y5zJSIyEd4XR3d2QcdRm/O8m0PRu
         WsN2qGHQ8NSS7Y0IoU7ufeb8E/WT82h4UL93mC/ld2Sj8V1lU79QHu9YKCbKMf0eCwWr
         v7zQ/x4e5qEv12pfaUhndub6UjUCpy2oJ4FaBLnPN3FVPbat5ScJwBfoMmpx9ufEFoJb
         6Y/Q==
X-Forwarded-Encrypted: i=1; AL+hErEnWZBgdf3KQ2OPIFUDOqAwV3V0vS/c5Cn4q2aOxnClnhj0zKi52iiCqdLr54MyjzBpxmWIokUJI77aX+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFHt2ZtKP00ZpjmqNcs5udPAqtzF1APk7c2qPgKulYLgj6Jba9
	ymDYsEuZbCnWbKmr4iTfaJv5P+NOP7KjC7MMQELpYBrr03kFEeCflgvs
X-Gm-Gg: AZFdTZe0WfF2Maxs2q60kSYOB5QNVEpZkd23tmxNBe52Efa5Z3VMqmlomLA7D273mxZ
	/rm/x4VD5Ba1S0TIPtOEMqHBC858YGWCPYxmEBwpGY28OWoWb8mbZnQuD1XJEHx2tMGj+M42FZf
	ZEzFeEfgEO+jDTIOIFC2Ko2Rzm7CJtfss369VvTW17QIfaFWQP5JN0WqeEN50LY1+nWTe2IJUBb
	t312x3nhAr7mXJ2UjWVWjnc19yUND7qaSYC2v25+ElxP0vJi5tUh54cL3m7KXAPjhDkGj0KRbWg
	IG849tyXWHmeSoRbwmwQi1zEZT3oiONqBZFJHyuXkwtoyw3sNzCEro3LZnAnku+YlD4ZH96Cjlr
	WH8AJWlyC4u3rNdI56SdNMllNfEDB1EZjCJZEgeuHT9xK/Zx9JQlpscZe6FWs9kZ3Hv1W+gI2Ze
	OM7+xOrp2RLJ9lXAuxFQp/Wnr22qBOv20gLwo8GaZR/8DrWll654WfBtF+mjaRR+GKSsPW+OvXv
	W5QLVDIT46ay+7PE9bPQmqN0v9p7pLd8govZ7TuNyuNOK1re79cLRNUEYxGlRWd9Fw6M8s7SD2y
	+/1JjKHb+VHmkHZW6iiZA6KE7xajGMhx/f2RqnfrcVbvsPpALfJ6zo77tU9VfG7pDbMv6roQzW0
	=
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr56231725e9.23.1797959808360;
        Tue, 22 Dec 2026 09:16:48 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm300639805e9.14.2026.12.22.09.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:16:48 -0800 (PST)
Date: Tue, 22 Dec 2026 18:16:46 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 26/27] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Message-ID: <20261222.ab2965209a8b@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-26-c52f23f7ce33@gmail.com>
 <20261204.iJah2viiboov@digikod.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.iJah2viiboov@digikod.net>

On Fri, Dec 04, 2026 at 06:08:14PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:12PM +0100, Günther Noack wrote:
> > diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
> > index 2b53596c986e..aff973ba4735 100644
> > --- a/tools/testing/selftests/landlock/tsync_test.c
> > +++ b/tools/testing/selftests/landlock/tsync_test.c
> > @@ -152,10 +152,10 @@ TEST_F(multi_threaded, restrict)
> >  	EXPECT_EQ(variant->expected_no_new_privs,
> >  		  prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0));
> >  
> > -	ASSERT_EQ(0, pthread_cancel(t1));
> > -	ASSERT_EQ(0, pthread_cancel(t2));
> > -	ASSERT_EQ(0, pthread_join(t1, NULL));
> > -	ASSERT_EQ(0, pthread_join(t2, NULL));
> > +	EXPECT_EQ(0, pthread_cancel(t1));
> > +	EXPECT_EQ(0, pthread_cancel(t2));
> > +	EXPECT_EQ(0, pthread_join(t1, NULL));
> > +	EXPECT_EQ(0, pthread_join(t2, NULL));
> 
> Could you leave the ASSERTs here? If cancellation fails, the join can
> wait forever. If the join fails, we can't safely check the no_new_privs
> value written by the worker.

OK, undoing that for the cases in tsync_test.c (which all use
phtread_cancel()).

–Günther
