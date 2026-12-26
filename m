Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288782;
	b=mdz7YTzAzCCIiQmOilEtsZHXhIqTAk683kntMgzwGJrHCGx5PjuvAU6J1M3iTGiTnR7A
	 hGgCXBFjHzQ1dLh0s4QwBVUB2f9iyKZ1x8DHQP9P/W/NtOTLG1ztev5NHILoqI3GCxg+3
	 z2zdDuaKGOXFD8WkkvGGEMksrxbamlAkR3xEi9kp2NTOopenKeRuZoFZOgHT3qO1QWIkV
	 QYz0FtVqqkgzxlvrGs13WmVPzybA9QRCu3psDnJyZyR7yd+W6r/aWB61rlg4n1P+065E7
	 Pe1ZrR0f7MfDJ5x/Jxd4GtytVpXhjmJ9q7AVvh9bkzPmOl5lNogflQcNkegjOLd6AVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M4H6Ti74v35upL5TH12F/7yV08nKGiUDdgzZcfha8XI=;
	b=2PMcS+4/mtUVUvjAe5EbyUbO/aDTwgKEEHfzbOtXXquE9c+2cLJzG0fIg6xr5fPx5XTU
	 wNCvNC5vMdObg8HmXrrUue2U/2HL2RZnUzd3RrjAe1A23vhDI7UPQmMxOuKN7XnHhIiRW
	 S0NVx1/KoK5VOSRDdyDAGElx06y5PfpxfmWVRfd4S+VE/KNDrC248GtExiRqz281tw015
	 Po30s6YnBzIwMccIWGixyYaGXJPvvAii9SxoKBpXEz5DjXTAfYszSA3sXdC/xGmVPS6lm
	 OFC4kF+6NXHDAM0WPCvDSrIXwl0rvW8z5rltdjMxAtnTli+pEJ8IzQmf+YD/iYQNxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6hPxyaY;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C68606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9C68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6hPxyaY
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso2506595a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288781; x=1798893581; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4H6Ti74v35upL5TH12F/7yV08nKGiUDdgzZcfha8XI=;
        b=X6hPxyaYUciqrjNc7zHuEtDe12jYe/XY0xN5AP83mrxPWngzgq/aiHJEtUkRENqA8C
         l6gWYZRjhCpK9DyD0QR5SM4Cfgd04rDu4ttsA48MBm+maoPNRxLj/6pQp+KoU9n8GxDZ
         Bh60pdQCUShLjF7GeX00etdwM0D9Htd9aX8qvYazSedttK0L4FEll7OobK9M07Xjj8Sz
         CT4UZH61h0yrO1+Jt1wqzjQFaHXmCLHNXAVRqupn41w//7/q5NdjW2YqNB7W5oycHHVI
         Thf3UuRtA6RBXVARi74g97MaUIjnYv/wIjNVC8fbhi46muKQJDuuGfOMwWfKNuHuXMkG
         hqmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288781; x=1798893581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4H6Ti74v35upL5TH12F/7yV08nKGiUDdgzZcfha8XI=;
        b=j8MD8YPgq07gyBCLHHqbyl2zw/IuZM+i5zK6CZVtIYWyzr/L7OGyE1+f19m4HLXAig
         AC924Y4RKylCwUAvf2zmzFKcYAv9wewE1psLNvJgIZN6wxMoW2BVjHEM5bI8k4pvzReI
         cBtr9kCc3+Rspvo5k2LAcNPPjkMmq2IA3YrZzx6EvPxM6zqpvgU9tu9bqHChfR6wtKq1
         t8SLBamakpZ9xSAgzVNTh/D/nQFVV3fBfbWnmNt5fqW9hZfbEF8PxJxHs8cM3c0p0dAO
         6bAePeLeG9Avid8GsjKngRIrIUmnNsrGOVlAUEbc3cA/4D0fAgLcDLQMGD0nY1caIqEO
         N8dA==
X-Forwarded-Encrypted: i=1; AL+hErFpQwlU4KOY3iWyz/rstJbwfFUgjY4Mq19SCpxdUttJWuev/Je4qvIwZA0et4dalSLiJO2SGMbAhjOGPjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs40iLSnkMHWq3CKN59jCIXSFxOBrEPR1miE+1EPCpYOK78vHt
	WAZUChlY0Ygp4pJtNGM3t9Z3R+NRKKzGdPagZ+g0pERL/GwUUtrpUS+Q
X-Gm-Gg: AZFdTZeCCoguPAmNxaIfjcjJhw+5XQmdflpoDcZOhGRXSsssobTmpEm5HDP+Of+ByL0
	XoWChYaStK+m3VjNOHdA07w8XXejy0xE99OvgQaC8eNEf4nxCY9nuIM8VXatOE/+csehS+wO/z8
	GdPAmnNi79Gw35JaYRA730T78+LESD5qxwzpw5caDo9Serdvulf63vIUu30yzUca1FAhty8yMj+
	OlCSUE4EFvpkquh/bMSiXGVXN7g4jfDfxun7Avi4QOGV531D+kH5fWd96WCuCin9Jz/jbiBv1w2
	+cckw2GocSF42Uegl5S3MkGLjhmMPo0ns7n850vMT4sDfQEdrP763S+Sj3zo9/pv2feNnC7DHSS
	VtLV0NUAoefNvcR5VmYw5xNVj0/uXCYbE0TxFrWQjzr3ZLPUqfPxL+e3X8Zva+5EGeZhrpyRC60
	HkGzfAR9YOWDvBztHDXgmCcaDEiB4aa2290p+9p0Yx9o+n6wDtIaEAjHDepItOHYdS0PmcQ+Uj0
	u8geuLpSMDccnjNXe1GDp08OcRvYjJxuBAfiFO3sasUjaZD/UEIkXNNe6m44oaBZmZZtathNN0U
	pQeuE5B+y3Zd8jOyw7smupWYaj5QBd13ZAolQH/CxvBWR3lyiyq7WUsFWhTzSwsuO69uyD3k02u
	UWjpm5a8tQg==
X-Received: by 2002:a05:6a20:c915:b0:42e:2ca5:8bbb with SMTP id adf61e73a8af0-430ddb14986mr12578695637.51.1798288780958;
        Sat, 26 Dec 2026 04:39:40 -0800 (PST)
Received: from google.com (61-230-41-105.dynamic-ip.hinet.net. [61.230.41.105])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm16935042a12.23.2026.12.26.04.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:39:40 -0800 (PST)
Date: Sat, 26 Dec 2026 20:39:36 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Bishnu Neupane <bishnuneup4ne@gmail.com>, akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] lib/math: handle x < 2 in slow_is_prime_number()
Message-ID: <ay-1iDYbM44SpT19@google.com>
References: <20261225135352.78621-1-bishnuneup4ne@gmail.com>
 <20261225205848.4282d3ba@pumpkin>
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
In-Reply-To: <20261225205848.4282d3ba@pumpkin>

Hi David,

On Fri, Dec 25, 2026 at 08:58:48PM +0000, David Laight wrote:
> On Fri, 25 Dec 2026 19:38:52 +0545
> Bishnu Neupane <bishnuneup4ne@gmail.com> wrote:
> 
> > slow_is_prime_number(1) currently returns true: int_sqrt(1) is 1, the
> > trial-division loop does not run, and the final check sees y == 1.
> > 
> > Return false for inputs smaller than 2 before computing the square root,
> > matching the definition of a prime number as an integer greater than 1.
> > 
> > The public is_prime_number() and next_prime_number() API serves small
> > values from the cached bitmap and only enters the slow paths for
> > x >= p->sz or x >= p->last, so this is not reachable through those
> > interfaces.  It is a correctness cleanup of the helper; extend the KUnit
> > test loop to cover inputs below 2.
> 
> How about (untested):
> static bool nothing_like_as_slow_prime_number(unsigned long x)
> {
> 	unsigned long y;
> 
> 	if (x <= 3)
> 		return x >= 2;
> 	if (!(x % 2) || !(x % 3))
> 		return false;
> 	for (y = 5; x / y >= y; y += 4) {
> 		if (!(x % y))
> 			return x != y;
> 		y += 2;
> 		if (!(x % y))
> 			return x != y;
> 	}
> 	return false;
> }
> 
> You can ignore multiples of 5 the same way, I think the sequence is
> 2 4 2 4 2 4 6 2 6 4 2 4 2 4 6 2 6 ...
> but the gain diminishes a lot with each prime you ignore.
> Starting with the low numbers has to be better, you only need to check
> the primes and they are much denser near the bottom.
> 
If the prime number API were used in any real use cases or hot paths,
I think this would definitely be worth considering. However, AFAICS it
is currently only used by drm selftests and its own kunit test, so I
wonder if we really need to optimize its performance.

Regards,
Kuan-Wei
