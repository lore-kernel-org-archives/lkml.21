Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762453;
	b=le+wC7YucmlIelBBGvTNCoGJoghdfkso+OdQxji5cozOFrMArHrNn5tZjNExtK8To8wr
	 fHK7K0AVX1TbJAL5yfVIn9FMzPqsX5cdNxR9hKABGRUagoUX182r1EyD6OJF8QYtJZSow
	 jBvCYM+zsxqN730iRTsA8WsdRHO22ImM8stEcOIPDfwnJwgTYFvKhmE7qipJWr/bVJcaC
	 JMpbYXvqcDV64ovOLUZ45lztmMEpOIT8QRFV3lY6soB6JA8qBhID2xgcZot7xS0gTxdlG
	 g80K0rO9plDVAB0gsQjS8ibrW8ZQRYR2OwA7UjlrYlW/MA4UN33DhH5xJAY2SMTKCSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
	b=RMgFYfBZHwQGUgaLJ4JL/AMivka89xu+JwoXZhAPOsf1YwE4+hSDwTwBrn9ZZUMBgrzB
	 1Nmh9evUmAXDSq2jxA0Zz9GQydOYYG43GhNDfNdEfmkl29ZwmiYJxxtji8BdXxCdWi7J8
	 7r7P1cHf2wUkyKupskyyg6aAxYCNiSE4Yy5zZvrrPxEUGSpTLxWxNEsxOCXBd77obOPDg
	 keJTvThBAr+OZqiFTdj4Ugca3+LweACVB6S8I9LVgPkk0tj2DdnBtNHjFnyUUtvzactt8
	 cjCKto9shx0rqfcVj52hB3544pEOVofbmt1OHqob+n0e5Fc9z3j0GtqJvJWvcqEcDkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=N1mL61IC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1E4606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=N1mL61IC
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-523d251aaa0so2757940fac.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:14:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762452; cv=none;
        d=google.com; s=arc-20260327;
        b=loRLW1ckOuNgWtE2PIe8aEsrwQIaATJHzo0EiDjkFxsBPx9IT1EvQ50EVDPBHU3eCb
         gUjmnZe9rrErie0pVrV84MOGZLfvVaaZaT93/2qWj/SOBR8ICxBRmceygzr0QmpozPiD
         W9BWLaYY9k+LBw/57ypxrCZ22z1CxSwumrbeF6J0X4untUw6HX8K/rsxvwgUakK3IoD1
         bSfq79JT4FFMciasn4gYYahp78xoS5rnpZj9VEn+4hUu9JUW4KrSW2GtSovE2PU/4b2c
         uyHK1RIifFI7gDKkFeCjNtGuqNxbaJDyUO5Tk/zFnbIqMCJZL5kC6AZP43XYwl0wNrXa
         nL4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        fh=CqwYCxjouJL7/IbKNW/L06NQrDFU7Vz2z0Oz9gftaaw=;
        b=FwXNNHqpS5P5Iq+BxM9K1Y1qFtK/y/VNOlT5BfpfU1S14o2soStym8u3pt+Q/4/J/I
         xH9G/IuiKAEgiDrYylQoI1bAz1SQEBcKUYbL/8/3HpCGdYiuzQO/0uqtp4S+pwAHCn+9
         hGyT92U3JgLfAZUcZGkuwdpCK4XnacybZpyyAw4NA0f5be8qQY8lqcgGeQRuHIIpbelL
         Y7JNN3jG3elIG26Yav9giJWHk/K8j5CkImv92vWhoQbWJNISJuLdRn4a9NwUoYQD+hg0
         HhNgLj76oEURnyOqvSldiCZf7nUOuQSo6ueA1iblyRBH5OIhizC9dyFXRjUvCVXrJnho
         icUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762452; x=1799367252; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        b=N1mL61ICsPKZD3Etq8cEeE2tUulkQadNnlQ05VC/uMHnSDjukkN/d/qvg2LTk4nSh6
         cid9f4pbcZKnwky9yrCPGoEb/S/ytphwkYrAL5/avGY03DcFHY9Uyg4XVfD8nT7xn28T
         R2hwMRUrKXdIAZnoGadYsiGz88r89R61dsu2szP146s9HcE0M1enBpAbWd+K4QAKJrRT
         5dvVMX+dw5Po6mFeim1AJi+ISOcYOCLSeCayYKbHWr7CEZV0ru6ZQe6F8A0HWm5hI+X2
         rSy6IQNXCUxzoCp8X6nVlcPtgBxq1rAJuDI3M+c1Azvxh0lhbVZAm6ps0VTe3y0ZGivH
         85SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762452; x=1799367252;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QtzUFYex++dGIMhmmJYKQduqyTSmbZK8p7G8zqQXarI=;
        b=ibDgKnZ3RMJjPcU51RqQS3h++vVe8xoDSL2ZprZSLn8uGyG3JMDBmkCD9iotZFuwOT
         wdmPD3WG6AURL0FRyMOO+Owbizz8LGOPdjk/hqH4uOh9b76wvcOuLQS0uOVmdO/9eLbz
         bTAZG7JOVj8JlEA2riNMBT5TdFQFBIbsXlLFMNcqRcW/TGxYv0X5Uje4Y9YAqQ4hL3W/
         P+1+vWnLRGKQH811QCKljq/gQPTVAbUhmSKvkG5xgSqBeHkZx+z8RBeIS9q/AyvLf7OT
         /upp2VVjTisD1TmLpjaUYrf96WK7Z95a7S7NDFKMDnIxTj2ZwYTb/6y1HKg6ENjnigmE
         8xdQ==
X-Forwarded-Encrypted: i=1; AL+hErHWHMLKUzQSQq+qeGJdR+5rwH9hbOWMlEEiiWrGt1Pel5ZkvgsvIzdb8LupUUeEb9NBBpT9i5nxXwExTqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFANg/s4bJIe9UxfSVelppElcZT6fQqyA8wAYMo158XgSEFNVs/
	U+eazmzs+Al82mdSIvQGHIwgfp9mRka8Og8QOWqZQ2aFl0R+r+uaOybJWMS+GE6S3bRPCUAy2xC
	emxKSJrK91Ahi9uL1eIHilyylilHG5T11Fp1JzQkNww==
X-Gm-Gg: AZFdTZe0x7Rdug0eDGx+KnJrPm2A240ouChRO9ke/NxyvizTU969Dm332o6npj9MFdo
	eKeht4S9qPJ8252LxXPfw9E4XLgy/1s5maSwb1vbhkJSjbDHc9N3srm4KTiCvQ5TFQe4WDuCZOB
	ABftcXVLUk7MatyjmIQ69CLani7Ga+HkgCIoA/96ID0jSTDTcI/qWORAD9EDw7Xq83nwrGHEIZD
	w+JN8zVZgk4TCdqotnbVXTRGlfyiOd0HKBvDv4a2BwXyHJZNsxx5aZD2VXKHCPu1i6BTAAZVhMN
	mpDnf97R2pfPRuQt484Le453DPYPVrFxmw326BLyfDb0lsf1fsegmKlSaOh1wet3HuKv7GUHFvS
	svRnVcdux3mMKk6HdmeO1nzXhAPKL+1DlZUASpaLLG0FSA0sQ0v9uD1WJTIf34Wq2jyHs4cPUns
	fy/+heYolbRSPemM674AA18nHLtIJNp1ngZOPpEMzHBEewhm2pXqvnIBu8Kf8r+f6PAYC3ldp/M
	PRhIiVQI9TUkCXDCsPOnXWaxkygA9eqKVvN2h217qEPklpf4GNYk8sPH3tJrLgrYsGWKurz0l7k
X-Received: by 2002:a05:6808:5395:b0:588:2177:92aa with SMTP id
 5614622812f47-5899d4b95b0mr21917310b6e.10.1798762452440; Thu, 31 Dec 2026
 16:14:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-2-d89f26854b88@flashbots.net> <ayzPZIXS3fYjISHE@intel.com>
In-Reply-To: <ayzPZIXS3fYjISHE@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:14:00 +0000
X-Gm-Features: Aa3M54pD6D-65NeUCEm3su0MCgoJC14X8FYzhVcU2_qxCWd3JPhfRTO15VJMYbA
Message-ID: <CAKV3HMMQmX-uU3ufp7YzktcvrNP9Es=Qh1Kkr0kMU64Yt8=ARQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_2=2F2=5D_virt=3A_tdx=2Dguest=3A_Po?=
	=?UTF-8?Q?ll_Quote_status_every_10_ms?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 23:53 -0800, Peter Fang wrote:
> "every Quote request takes at least one second" is inaccurate, since
> some requests could be processed before the buffer status is checked. I
> feel that this whole paragraph could be written in plainer language.

Agreed. v5 will say:

  The driver checks the status of a GetQuote request immediately and
  then once per second. If the Quote is not ready at the first check,
  the request takes at least one second, even if the host needs only a
  few milliseconds.

> I don't find this paragraph very useful. Not sure why it is describing
> the behavior of msleep_interruptible(). Plus, the "and adds one" seems
> wrong?

It is wrong. Commit 4381b895f544 ("timers: Remove historical extra
jiffie for timeout in msleep()") removed the extra jiffy from
msleep_interruptible(). The extra tick in my measurements comes from the
timer wheel, which rounds up. I will remove this explanation from the
changelog and from the code comment.

> Please mention why READ_ONCE() is used here when the existing code uses
> a raw read. This is a separate change.

The VMM can write the status while the guest reads it, and READ_ONCE()
marks that read. It does not change the behavior, because the loop
already reads the status again after each sleep. I will add this to the
changelog. I can also drop READ_ONCE() from this patch if you prefer.

The driver moved to drivers/attestation/intel/ in this merge window. I
will rebase and send v5 after 7.5-rc1.
