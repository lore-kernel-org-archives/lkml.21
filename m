Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983305;
	b=5Q8yGlqlsgc8TT3m5DI7qzz8d3ewSOQyLtMvp2Nc8hVkzTOzhl5OJ5hrycuSuWvW9A0S
	 P1oHaK14bRxUq4syinvn+U/qt1xcZSaECX4sSSsItlVjvU5cGCrO8/MibTgNRz3qLOHpN
	 RtJlRUW9MvjB4crGjcSbrVsLeEvbHoikfPCXoL1xURU0/mH8od+0Wfzj9iTdn2wnTx/XP
	 X88sSnxTW7HbmC8Xs1DEy9jtLQDW0u7iX7IXTdZQjBt91eXLh0WYfV66o3zAq1tbX7KIH
	 ygz2pKQeEVQsrTFwzG1a8HjpruUn37pE1oufGLEA3713ryPsUFuNK9CEjvtg1c2S75w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uZmb8Z8Tg7WlgJbEVfezvZKaZNAin7/N7ihJ2ydC718=;
	b=IOdS8irUsZjckJf5BaoukLter9a4Y7tfTRBbSvCPvS7Uc0KHRpvTpGsWwqt6y2V9nCBb
	 hyW6nKsKGFJJUPuCdgrNZJzwWygxdrcUowocub6hK0tv+5gWc6DXYyn/REjhcbNTzl5Ue
	 fTscPAjOrxLXBquecEsrVDmuXcsEtjZ9S2gVS3mPpsW4D0HHrifS8IBy+XbWWcBailx2G
	 uPU77b2b2T0bLa1C6dPtlfNFPKRKC8LocFm7Y+gLya2eZxus7ziTN15DU1Z1kY7VaspDT
	 UOseW+uD7Ppk6OpDktjDEz6QyV5hEDSBD22+zWFaORzVHh64dlFtXRjMhw4IdMbFyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=ab1xgMz1;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2550606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2550606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=ab1xgMz1
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so486149eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1797983303; x=1798588103; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uZmb8Z8Tg7WlgJbEVfezvZKaZNAin7/N7ihJ2ydC718=;
        b=ab1xgMz1FmMLyIfzrpADjbqy0/b4pLlVSdEZQnk/hHV9IMvdq09XvENQmW66QaL2li
         WMAOwjyHOkYB1Qpz/enRLvLXfAJhxyPWbKFgpY8KWVkQzYmSdVQc0d4QQgx8cvJ3ujam
         FJkeCNdHUUSH9g2oRtUFbm7XeL+4oJCjkg6snIOw0UMKylEq0vZekjMSX2t86pq5q/Am
         FEgwIbwRc561ia34Jsx4vROl/d7qvM73BLD7qa4QnnIlg9aCY8hw4W9XihQw7wSSYOVG
         KMZCDEC6jlr8VEc3cq5y3PlhOiXb/JzTd35P2fnscyUtMMsmulorjOx6qVHk0gM9Bt4c
         wX7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983303; x=1798588103;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZmb8Z8Tg7WlgJbEVfezvZKaZNAin7/N7ihJ2ydC718=;
        b=oC/Of9o1oELxJzW9YVAL7QaJrJHdjDDrQ1qz3/Osj7/rLZY7r0RGQBs5kpmM34btL7
         78eOlfjevwO+I55+p+ol7DNHiFri+HLrINkjL4x2cpm7zw5xYV0PL6/Fe19L1DwjcoDc
         oN5veoHnPdrXFAO+LhbPh4xaMUxSmxdLGNO9oPzFBCY0L613FcB69ZyiGKe9b/yg+e+B
         HYI4uahn2yVYy+LPCDPjZEIO3qFvW6OponIBYMfNLGIpPAwLb8zD/ySQTEIVerTDSG4F
         OqHpDxD/ftrxTKC+SQxNMTJA1Jqkh1Iugqy45Pt7ACT+QrhJcKXV+2UFAkJBktVUFTsR
         49Ew==
X-Forwarded-Encrypted: i=1; AL+hErEfBKskLqc7ACobMg3O2IBocF4MVmzIzBtoYVWFgjeTSQT4EhFN4yyWai7N6xKjEN2xSlX6pPO2uMK96ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrYa93uMI6WfnugSAWq1CCe5nr0yb8iDxHZxtYN/Qhs/HfaJyG
	kr9ScpGfD11sC7YK3ZwF4ltvC3R+sMwrG/tXLDt8LVSaErdV3lOg1BicaldlkTbtxX0G11X9Koz
	A7GalXRQ=
X-Gm-Gg: AZFdTZf7JLy0MMFSwBvUYJz9h9DqHQ8+kGGW4Re7s+Vd3mzb1GA/A9wxKRUyvSQiOYo
	QFX+mhGpjp/ObWI3F3kz2CJ9bvBfkymwt2kIRiQZobWIolwgTbB9r1AGKJ1LB/uOEFVt/wOh41C
	l4HzHaIj12YdNrwoI+P5+Q1r9kgiRov4kD62ilhq9noHmpV1vRSbG2SJHd659AuJBEc7Gju3NTy
	eyFstuiCXJW2jlFIT9iZWQRzcEu1gRhg+2yYv8pVqENbeil7DsitJfv+Qj4tTmEzzpBwDgOZBpw
	9Erv5W1Pb06inITskZArigKeplbDohgUdod8lL6q7kh0wP4AUTFTmBHvu8Gm5NlwbAs5MCTcQYe
	ByQdm32EPk4Ldf6bCk03kJ0q3V+Q7jX5BvUJHYLquAj5SO17LvonFrI6yQKPSFs7+s2UHBYJJ/e
	2QY7yzsvoyhSE0NiHvKFER+c5WR5evZ0HLoNtg6agMfCStdtxJ6n04ykSM5ZuRNivRe1mGPebTt
	zFzSqAbfPebULaGed2pvCO8YWKx1U6QPxFKXmgibBoivhNWhfTjJLPSp0Yq70mrmk7xQRhNG/xJ
	tAiT9+yWfGW3zqoX6B/zBsobHgi0lJlmU01DU3Zmfj1SqEwBZG8raC++DCcuH4gGEOmMBMzqPIT
	E+HWZMu7UAfmbWjKoZ3P0NHL1uP4y0szJK+V82OYjgQUSoe58FStMTLfTmSikPsHR8TMuMwStGH
	otf1F7MNw3ITpmW4oOMN7cy8QfH4Zy5kA=
X-Received: by 2002:a05:6820:2012:b0:71a:de33:9236 with SMTP id 006d021491bc7-73ac8df2ac9mr2744714eaf.87.1797983303659;
        Tue, 22 Dec 2026 15:48:23 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b8210d1sm10780165fac.17.2026.12.22.15.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:48:21 -0800 (PST)
Date: Tue, 22 Dec 2026 17:48:17 -0600
From: Corey Minyard <corey@minyard.net>
To: Ashutosh Yadav <yadavxashutosh@gmail.com>
Cc: openipmi-developer@lists.sourceforge.net, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ipmi: bt_sm: Replace deprecated strcpy with strscpy
Message-ID: <aysMQZyarMBRQHta@mail.minyard.net>
Reply-To: corey@minyard.net
References: <20261222192243.67598-1-yadavxashutosh@gmail.com>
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
In-Reply-To: <20261222192243.67598-1-yadavxashutosh@gmail.com>

On Wed, Dec 23, 2026 at 12:52:42AM +0530, Ashutosh Yadav wrote:
> strcpy has been deprecated from the kernel because it does not check
> destination size.
> 
> Replace it with two-argument form of strscpy with internally determines the
> size of destination.
> 
> Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>

Ok, it's in my next tree.

-corey

> ---
>  drivers/char/ipmi/ipmi_bt_sm.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/char/ipmi/ipmi_bt_sm.c b/drivers/char/ipmi/ipmi_bt_sm.c
> index f41f78972b9c..36aa93a214b3 100644
> --- a/drivers/char/ipmi/ipmi_bt_sm.c
> +++ b/drivers/char/ipmi/ipmi_bt_sm.c
> @@ -150,7 +150,7 @@ static char *status2txt(unsigned char status)
>  	 */
>  	static char buf[40];
>  
> -	strcpy(buf, "[ ");
> +	strscpy(buf, "[ ");
>  	if (status & BT_B_BUSY)
>  		strcat(buf, "B_BUSY ");
>  	if (status & BT_H_BUSY)
> -- 
> 2.43.0
> 
