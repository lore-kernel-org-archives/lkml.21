Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134920;
	b=oNOgt/ssjSkKq2B9NEJWjwY9vN4RZCqpym9Uuz59yasG4MP2y5oUXNJhSMJ6N9CqbZFp
	 1IBba/DJyOIX2f7CzM88ZYqVR5KPHZLK2EP18nqY2cSy/AeVo59IYZ5PI/vuJTFVsLlhF
	 EXzqFOsKcxj3tJpRN+yvEZ2Ciwvgdizmlro7ssiuGKHqZLeXm3zO4bcarg6EMO1Rr2vWr
	 jMXOIQOIbCWvJg0uMtP3rnzClt2/jFsblA3YsEfuEopRgZHMyHKmq9ZM9MSXoR2rXgTF3
	 Vnjf9RTjJEjDXDFinTVblL6DhG275+ND2k4OERk4Ca+ai5WsniXHDZFu4GCoLTfiU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u1ulydvb5BewPepE0xwVqLOKL/IWZx+QRj+Cm/ds66s=;
	b=Jz0MjiMSkHsx0auIVeLOVCq7B2HjyN4jYa7WxqkV59PjlSynuVQQltErNCkoHoH9FdeZ
	 gI0H5O91vnS1K1xdBSPJE/IstWohrYEdZrqsYuy0r71+OiHfA8eLFpH1AUdmX0pkVkCRN
	 L2+qOBd0rvlZURT4q4DwFlHE3VOY6UAqXxPNBxxjsgfvx13v97oHxI+8kqEgF4OjY4OYd
	 uxk0aprIy443jR4qpBts60QwDs89QtXHFIyxBZIhv/gN6Gfyu7VizCXdemw+MhDRoMHhg
	 7JOulvttxbKg6tRqmbMvSQAtSpZI0ZwMtCeY1n2DkrCy9r8mkyrGl0NgCyNwZMobKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeCDSraM;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F32B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F32B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeCDSraM
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2082581b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798134919; x=1798739719; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u1ulydvb5BewPepE0xwVqLOKL/IWZx+QRj+Cm/ds66s=;
        b=CeCDSraMz0+FaasSrX8DftLpu/Q8xVhyxJvHeufKPfU9A2Fs5HOk7WP2FFWxi+sdSY
         ndlvmWFBN9o5ngNO0xr6QY66hJJVyi2/0VYQwxTeUR3z1PExUNd0jZSfwzjWzpARnkQO
         A2SgblR7I4XBIasIc6mXEfQ3BtT0JdwXCpwphBzYUxHEbOUn83T/HLhvq/R+05vsm/Vm
         C8wWulN17ylEYEtsm5FhnLbsUWXPvQ+wv/usNiCV7c+qe25SFwz53TInDsMo9icrnIBL
         CO9uWA2JZlwE/ea2J4WGGC6pfVrypdESmip+AUz5T22YfmT/FGmT6LCZUKkfkw/OPcoW
         dPCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798134919; x=1798739719;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1ulydvb5BewPepE0xwVqLOKL/IWZx+QRj+Cm/ds66s=;
        b=BJtbGNkq1hC4VKstjG4gSUp7UZbWi3Ycyxw4ym6DsLMWfLR+g9o0Wq47taz5gm4qsM
         EheiDEglmXcF+Xw9xTUq4oTKJxtSnDnYgUL6CWT/wZSSYSx7XsHacb7kcB+dTIiWYLUk
         u/sdveuotyB352kCS6nop2CJL5r7B7AI+ApiCpKlMslX8R25Z4c/fuIFLlif1Rjcippl
         H7Rhzi8Ea87vRaxV4N8iWyn252qBvs6U8pkGXGpIk3PCrwyCU0CanEJFGomTbHHFVxfo
         Z340EAf6KzGyGJ9Mhmcad7+bMC1INAqf9jru9VISijUGIc+qpwQSBCEy9hc6sTDZf4lz
         qLzw==
X-Forwarded-Encrypted: i=1; AL+hErE0Gv5F2KN+WFR7O8oNLXDeSPQxMwrA4m1BHcaIFRe6b6+POA4eP/eaVuL+690vM1MOThMSd3ssI0m8yps=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuEDg9r9qYNbEoRslfdsU4nGd5TtQg42neV6U6YQQiKN6AUqEo
	4kC/lgWtC4+9iYp6xTJu/EJds1lTjEUcnWI6iASRIDkwlxJ5Bl7S9NvKMbBKFQ==
X-Gm-Gg: AZFdTZczs1g2NbC8l81kdkLR7ADV/220Tag7VESS/4dxPtsn2NQLvx/c4LMSQ/zCbns
	u3stAXICCTE9uZlqNQR08fXuz0csmQdS8zN+APWE9AOw3qA8zycDBiEkdCiuEofLXk9tfxlvbAd
	FaJRpOz+kDSXku6vg+o/87zNHNYcrYAKSpc1l5vwc2KLpwVyqN4dCrPZoCw/jJnd59yAgXwXjmy
	SX3GHlnRa/kztZOuP6FOKb/EmSs5ExzCUazcJ+0v23+2/naoJFHMZEhl1iM3chQpNtEXw9Gk2kU
	IM0AHvCXWin4ZTvLs23RRWdAoDB58vDixkdxdAeli223keC0BNuZGjwIOXjtA5rczItvEBbk6DA
	VbP8iI+LBke66kZPDSh7ILzf9ku3Ic0CZCh/3Encw0q7+FZjqw1Yo1EPvy+ias5ifJUceYkFA+G
	J4LXowZLqICDDuEpnz0cNsO159bN70gw62hpZQN5gs8U2Q2JBJcCY7uVKV9NEyo8V8/wlgbW/xt
	dGRkF5hzCGreh0aY+Gv09NLDFSwFJRBn6GFDO1e7U8Z5TK4FGCXBbp8z9sN6BzNXDCSGMM2LPGo
	yC6S2oICSWK4wx25900rdhCl1DxMjdTkwhIwqlG4ZeXaeqYocvsvFKTPpnIlc3aC5vGi9A/7en9
	AJC4vAXbzXg==
X-Received: by 2002:a05:6a00:800a:b0:8e9:7071:9cba with SMTP id d2e1a72fcca58-8f274dfff80mr8157535b3a.33.1798134919446;
        Thu, 24 Dec 2026 09:55:19 -0800 (PST)
Received: from google.com (61-230-32-152.dynamic-ip.hinet.net. [61.230.32.152])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm13634098b3a.39.2026.12.24.09.55.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:55:19 -0800 (PST)
Date: Fri, 25 Dec 2026 01:55:16 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: Bishnu Neupane <bishnuneup4ne@gmail.com>
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] lib/math: fix slow_is_prime_number() for input 1
Message-ID: <ay1chGoFF1fGqbCt@google.com>
References: <CAPMkEqaSsOsr4i7ArmHp79fPo7dv1-YJm5gLjSsLP-zeAB+pQA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPMkEqaSsOsr4i7ArmHp79fPo7dv1-YJm5gLjSsLP-zeAB+pQA@mail.gmail.com>

Hi Bishnu,

On Sat, Dec 19, 2026 at 11:26:13PM +0545, Bishnu Neupane wrote:
> Hi Andrew,
> 
> slow_is_prime_number(1) currently returns true. This patch fixes the
> issue and also makes slow_next_prime_number(0) return 2 instead of 1.
> 
> I used an AI coding assistant to help write this patch. I reviewed the
> change and tested the logic in userspace with a small C program. I did
> not run a full kernel build.

I think the preferred way is that if you have something you want the
maintainer to know that isn't suitable for the permanent commit log,
you can put it below the "---" line.

Also, I think maintainers expect patches they receive to be tested, or
at least build tested.

> 
> Thanks, Bishnu Neupane

> From 9af3f4edc71927b0e499c1932a2777653023c86a Mon Sep 17 00:00:00 2001
> From: bishnuneup4ne <bishnuneup4ne@gmail.com>
> Date: Wed, 16 Dec 2026 10:45:49 +0545
> Subject: [PATCH] lib/math: fix slow_is_prime_number() for input 1
> 
> slow_is_prime_number(1) returns true: int_sqrt(1) is 1, the
> trial-division loop does not run, and the final check sees y == 1.
> A prime number is an integer greater than 1.
> 
> Return false for inputs smaller than 2 before computing the square
> root.  This also makes slow_next_prime_number(0) return 2 instead of 1.
> 
> Fixes: cf4a7207b1cb ("lib: Add a simple prime number generator")
> Signed-off-by: Bishnu Neupane <bishnuneup4ne@gmail.com>
> ---
>  lib/math/prime_numbers.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

I don't think this fixes a real bug. is_prime_number() and
next_prime_number() always serve small values up to at least 31 from
the cached bitmap and only fall back to the slow paths when x >= p->sz
or x >= p->last, so neither slow_is_prime_number() nor
slow_next_prime_number() can be called with x < 2 through them.

In addition, it looks like you didn't run checkpatch.pl on your patch.
Otherwise you would have noticed that the name in your From: line
doesn't match your Signed-off-by: tag.

Regards,
Kuan-Wei

> 
> diff --git a/lib/math/prime_numbers.c b/lib/math/prime_numbers.c
> index 95a6f79..204edce 100644
> --- a/lib/math/prime_numbers.c
> +++ b/lib/math/prime_numbers.c
> @@ -77,8 +77,12 @@ static
>  #endif
>  bool slow_is_prime_number(unsigned long x)
>  {
> -	unsigned long y = int_sqrt(x);
> +	unsigned long y;
>  
> +	if (x < 2)
> +		return false;
> +
> +	y = int_sqrt(x);
>  	while (y > 1) {
>  		if ((x % y) == 0)
>  			break;
> -- 
> 2.53.0
> 

