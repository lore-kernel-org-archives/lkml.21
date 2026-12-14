Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797216907;
	b=5V62RZVyxO2g7umidSqQXgeSde19Q3TQw1xxuBLMsZXoKTbODwXjXfYQ1OwqKY1Yqh0p
	 Mca3Jd/SG6uM76ockZ7iRmZxGC7XLFC3KgZmYUSFw9v44Jh+tPDPANQZ2rK6LaXct/G/7
	 8DNsx55Z4vd4z+4mlAwz4LycIdzFqEd1axFwYiv7cScmm/t7KuBNaoSIt7dHNXYAAooNG
	 W9gVGJeDSTXe7bxIbKdLMuGd9A+dyZDgkWyydCvlVAIxM2Td60TQMDIgIRRjlAKdfN0hL
	 mV6IAhX6eK71RFsbq/6mYxmUps/0nGAd76hU380AiyTU6DZ8TUO4juqGyPTagnK0w3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
	b=mL5UcFNfdGDCjk8JPncMm+ZTGIYdFT1BKJif4nbWRB+sbdMeJjsAH1rUwxKEe86EB0DR
	 8kMWtS40wKJsqk8SDqWafCE+wAW/fCAHgvu0hfNO/FwKENnKjfpPwRe/+rO6ktxPa2aVk
	 1DjTOJxgT0gxtMPlKHgy77n8zWhygPPo7n3GON41BcZTXBIxbKzxb3w29t9xNaqj6unvo
	 IaDbvCKryDG0oTSmoDQniN8etBDWdZnwtRoEcuiUCl2fIhUI4ztzP79xZG92GGM9YOs+c
	 VYyVvnvU39f0cegb9FEIt9RxPsrhj4FOhEFv0QnTy+nh02t40xTVlCVau+UbTJOt7KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L61kCyIC;
	arc=fail smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DE4606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44DE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L61kCyIC
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-563a0462094so1595783b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797216906; cv=none;
        d=google.com; s=arc-20260327;
        b=Umpp9lhKdBvO7OHcuhzXac8E4PTaQkiN+c/f6tgK+l/nNPfRPqQN7rZRZFSwpzsbDK
         f/3zZJTHwAHN7q5/ZWilKhZIPvuTH4wqunkrNR8Kud7ZL8J++TS6jT8Gbn8EDVmYBHIG
         oXnHnLHc5Bo/ZJcLX9vd7nYRelpgs7XNUqs2YomupDd2PzsyCuU/UrrpTfFPGVDElWs8
         MUCIHkruUKUFUoRlnK57Oej++6oYL88SO+JatiBL4DDDnDDNMjmtdh7krNpO3jQhKSOf
         cjb5lvgAz03RLDlwZ4qXr4KO9ZrMFTMTmI2kQSURBJpBPMAwm2JBE4EWJDVl8jAZSHwC
         nshg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        fh=jVuok/hqBM2a4kwFwc2JglfxalrzI1ii6IXdwyXU9VI=;
        b=EKLnkiheaAYddQwv+V10RQ2wvQ1bdWN7SfqSl6zmjNwADb/585PC+n9DX4DNnOZwSR
         4qhvkzPpK2kf/rg4WJO+9dLiSnMjFjCiYg7DnecpVgPYiv9dJ1aOlEPYWtx7wKsCAYxO
         5uojHNdfTUeu0vuQKLzOcZfjTumB5XpaPrWue5do/gD8EYqKve5h1B4iMJIgEwAq3s9V
         uGqR6bHOVAR6PhSU5VZId+y0JHmp0xEPaPoGTEzxgn0PqPV0MQwANsj/yUb2p3/ajrgx
         FbVkhUa3CnAU6LhR0Fd2nDKkVcr1IJimW2/1kFC+6GCtRcCyf+8qnSZlIXr0c9NJMWOm
         wukg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797216906; x=1797821706; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        b=L61kCyIC+QGqreBIbnvTsdimfd7DL98vVAY96l9bQPdQtuxuKAxdc9tS832kiu9yiH
         R7gFqwe6UoxQv23KzzNR+q9D7UooFiy8Saw7RiLOu4CwUxqKFINPJPuUWuAeI+jPrbAP
         tHPy057sgA377b3qAuC15+UoLRB4UIgd/LgG9g4hms4EwLMYIPVryZQB7OpWZ01VbLIV
         zCMNc5ZLAhfTyUAHS1FtLyDyfAC+f2THSgLd9e0fFYYds6Kc3TwLygglkSziR75fZH2X
         uEjXnXZoiccHS36Gb2Lj0iBfN9WOYZxdvUKkZOHxp7Vbt4aB+R9Glh6HCOZPsAmn6VN/
         6oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216906; x=1797821706;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UwWo9/5ucD0ny2kWE+cxvYe5shERW7bybOTqqGqs3fY=;
        b=a1upH6lAge/X6gONhUTKr2WVaUJTjCs0G99PZb0A2qT1t9g0rIXpAFprCS5q4JYzz1
         9xR07GrJxqvDRcMOLvyb0Zdl7XZObsVgiajguBHHlAiNM1xGbWe76vwOWwvGFLbwlM/r
         WerHap/XuOTdZB/X688+CR7DVVyI3H+nwTdFZiJdDKUbuVmUuHUTqJN9p8K+BIv980Zw
         gR9XcbG27K2xWaZfG3xkvDQ8MbZKk9RfcocyVK+e4TVKyAaR6rBlYcOKQ4riL3wSrATW
         HFzQ0/ZOYj3pJMNrNpkHzi32ys0xBhVxCnKE5QThElOxGW/WZzWb7AjMvHJkL8ccXAqX
         Gkng==
X-Forwarded-Encrypted: i=1; AL+hErEs+4YWbT5WXhOJtWmH4VzxmHrqJNA5krmgGx99cajkkBOz1ao6V2LqFV1APZgP6jYMrtc2mTyhIzpfEqQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kCaEsFlQB/7P7MNyepbmxtOX7Enf/Z9eSDCGRuYvqWK5g3Gpk
	yNAwujf6yPFuqEwq1Ng2kWfxpXR45DuD47FyafOjYk33DtgLGUSWQso3Ll6r9IZIES0UcqBp47R
	elLdz4jTwtw/FFwPLKd0ashf2/0/vV6/NLa+SnnGl
X-Gm-Gg: AZFdTZd2ohDSaN0ew9mfNVkIYUk48qCN89WL20xrcWA//01NIMdgHscwzzhIn4eVb5E
	WXAzd04+/d0KfAdDuoWIdasc78e0zgi7eIHCmtK65NsUya14UMcQ5wAL2wD4LSItjanw7IfROuP
	xBy9PEklCPrNRVRua8TA5iDUq21BMKRhOA8kAmu95NW1UU2duYVY6USRsWMcQXAxqL7O96k5n5Y
	i9VYdyWSgI293EsJc+zfTJAV/70d0CghbMGsdsKM47GfT5Rxll8/BkW/SnIVkQ7EXzunOD6r1Go
	EIM9amFs/GKmGRCUejN8vCqAy2cTKff95M26xIOkYrP8JPz5Mqo80OnQZ9Tk1t7cBL6Oo5PT55G
	xvzlG95ShiKGJgx7fBYkwfCoXTH7ITQw/a2FI9DBkmTqcHbLNrpTCqvHmsMTJEmCvrv820cUFYo
	eX1XG694KMHQ==
X-Received: by 2002:a05:6808:6612:b0:571:c073:748a with SMTP id
 5614622812f47-57fe97ce4c6mr6958209b6e.4.1797216905692; Sun, 13 Dec 2026
 18:55:05 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 21:55:05 -0500
In-Reply-To: <20261211170344.192f0297@pumpkin>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com> <20261211170344.192f0297@pumpkin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hans Lin <tsehanlin@google.com>
Date: Sun, 13 Dec 2026 21:55:05 -0500
X-Gm-Features: Aa3M54qiNqyBEt-30C-xU8mFcfrcoL2DJk7A0N1kOhSdJvK55DU-MHBmFJ8fY3w
Message-ID: <CACwAPhOpE=xRA_jQqyECDgRmvh1gPLJJRA18+szq8DA4MsKL_A@mail.gmail.com>
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: David Laight <david.laight.linux@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 17:03:44 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> >  	if (watermark)
> > -		rb->watermark = min(max_size, watermark);
> > +		rb->watermark = min3(max_size, watermark,
> > +				     (unsigned long)LONG_MAX);
>
> I don't think you need the cast.

Good catch, thanks. Indeed, min3() already handles the non-negative
signed constant, so the cast is unnecessary.

In v2 I will also tighten the upper bound to LONG_MAX / 2 (so strict
signed '>' checks never break even on a 32-bit 2 GiB ring buffer):

  if (watermark)
          rb->watermark = min3(max_size, watermark, LONG_MAX / 2);

I'll wait a day or two for any further feedback before sending v2.

Thanks,
Hans
