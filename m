Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796892613;
	b=qby2y0YERbNeuXPGyX5HeuyMhT2Dk/aBOf5O8dEIqUOD2hlnK5bIxYW7ysqTAP8QZDOW
	 upzzrPppdZcBS6YTLPq+8GfNDttA4HIrSqEMF1V6xWrF3uK4Jblzp746L+myeoqRET0BC
	 58TmWvvah1mCThWTDgVg8NZytaYxww5IMPDTr1Kx4K2lWmoVHBZbkj1w7a7UtIdB0NyJC
	 2DkR6rEPeDMX3ho/T+oNmHEqaMZNWcCOxvcb/QLcKlB124kvOMWhR5pFOnc0Okym4gYhx
	 y97BL29cMA0Q0PDL6OilHrYPJuadkksrBAsmwH6rS2yt+Gs5mdBxzlxhItVDr0kUIAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
	b=ZHdVSk7CZKgcm3iap/xZ62tauvG+vsZ8UnDhihjIgw2qmcy/m4tFjJJtDIGoSBbpelgP
	 9SPkYjjLjTCStmYIK8DGw3odf0fa2t9UF2WS2IKi4pmYMIlT+3YjR0uRQhWiFt23g4VBS
	 7kVE0c+Y5IydkU11x16KQYGyVnfXzDJn+clILRs+mpb8HK85i2hrYiPwJUzH/ps0H7nJH
	 ZYjto2coavOfT5Xp5iZ+CxhSC5vRC73sSh4PWQ3LIqzfyU6h/YQ2OugyPqz+FG6342wGJ
	 6v5mo7n27houQ/b9+i3Q3YIc55xMZgp5jkELmwCcDb4gXF7UNh1TqJPDQFRgyzJSY+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b="PyrF1A/C";
	arc=fail smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECCE606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=PyrF1A/C
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso3750732c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:50:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796892612; cv=none;
        d=google.com; s=arc-20260327;
        b=lyrVtqvlLe6E8UZPZ70y32slShC2XSNMJr07v2wNkE1OnFvTViSZr1rP2dOBI0n4+m
         igJkXwaOlnhxw5bT02NLIpCt91WML2Mq58nvEQLb9Jx9FjJE6EAbglbs7NE20imUdIPV
         8/AUW5qgC8c+7FKhFWwVbxfxJyIYIO+5T14z8iU0J1wYaJAyPrEvAL61biXjR+LK94cp
         FmQjOK2qkfS9XoLm7tHopJQQga+l/9fbyFvMb0QyA9bU1rv0ToPup0+ZwN7r4ZAAT3Fe
         94xnccdWTcXScPkAY2MHJhiaJ2oymh4lLSZBzetKMYDA2ZJGC16MuVs4JGqPuD8EDL0l
         IC0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
        fh=AtxBFScxrONPxHM128Fl17wSFWLdXgMMgv1yuDS+9ao=;
        b=SuwgPfAzBHvP6S9H8gmhKvlppdejKws7fqzNea0mh6vf7Q2Ld+M/6yjiquNjg4CZyk
         XW90xsh64orzjsdY4pdA0MR1c1Qp7bfDTCwJEby7xYXwAFLmViwItF5lDMA+LJJzljyh
         YTeKwGfAWRfE3tsgDY/0uQABFqDF0VPJ3tzdnsCf0tw89/PDwKuoPVi3drBFJ9apwDZ+
         N2kwjY0n1F6Aozx8r50yzXFRzCz1NlBAYYlQp3sSXILk5qrXkr2CtVoC/8G7qnRO4T4e
         VJ6TKOG83GJoV5/FKd/bwvUGoe91j02N9eH+3+oBHwTdZkXQ5FPHSjrP8VzwAzBNdbU3
         oCgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796892612; x=1797497412; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
        b=PyrF1A/C8i/UDkv4eFJsQey/faQ2XR0M1S6IyYw/KaISGA7QzAQ0DSyLJ5Sqt3g2pj
         LdcTWp4jqM/G1CKtwsC1veR5GmeIXkuqwXhnxSglXLhNQVtRSnffLScpDQmT58Mg/KE0
         dAKGKAzHn8yLCZIdNo8hNRI+UBA4JuBA4fSPg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892612; x=1797497412;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m0pVQDAQh0FcYPylOjYtbKJ8+pW+wMEa7OWLTL8I3gI=;
        b=AkevMKKr8VZ6qcCgnkEjfKuLiHCupZNWGU4kB98TbPh7Cfoasaf1LWQSKbvuPwwNMb
         rX2a1VMM+DTRv977jKIIxb/BnTgx12D0+pWlgJCMSBc6X/lKPmmVrSVHUyQVCavHaqMJ
         r7xb80K8H5C6Lj/rcb/EQ6rg0leSjnMQ3kUVZHn85/3u7EzdYfaQ0n5CIThzcc8QofQs
         jkHjOkWEuzcDZiGONduSkH3wsCDTk+edXW3gDvFMLgMS9YCDdxYkFvd/oSEemtgDXRBh
         VH94c9bH3kt7aG9A96GB+xyktz4QiNaLLQAOqb4Kfe6GUxGkYgtStIWizdhFClq/gciE
         C3ZA==
X-Forwarded-Encrypted: i=1; AL+hErHpEtKm1TfXSfpmef9/jOKQgfkslk829RB9mVk7d1fiz6cxrBzGnhetVtaeOXKViKKomoEydAR69fV+9HA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qx8XZQ7aGp0etn/THe181tkHAHlgvloRaNrx81+IflqeaHN4C
	YyFbRYOfhn6obBWNtXU2OukVtxVkhWNJRJfOMVtsgv/cVn8UB5noUIQFxmGyDjxQD6kJ1psbbJO
	Mcw/joWB4epnPqWFP5kcU1FCBoNz0ePNufdf+OIsEpw+HzCPf0mt0IpizKw==
X-Gm-Gg: AZFdTZfm9/0UY3oMEJAovl6CDevd7bosSGr/3xgsNy/TNfv2I6jn5mFjQIL4X3OiRhK
	R/lHOhnkqvItPOO1pYwahtUpAeUcLHCYjyQJcmGwAKhu74jhp1yJBUQjhwM5AtPjvSSdatlOFbN
	njbLSYEhW8PAa8kdBNdI6uGnzD+e9JzPRuQzBGBwifzFi4oREPYdZk8AKTRj35Tpcx6Jv3r5XQl
	pfuwDYS/BUt/tdcqpR04MQcijYi7j3gWny0D30p/Nqc56VyzVoCahQiXEyKGdhTec2oY/x/jOll
	D9YlVGo8kMIFHXDttajaS5GsFXjWRfYkx4zNIeU2Rh1dA836iLz8jJEpEazpPCQWjcgEZ0N4+px
	l/TAPWeoWduF6z0+FEGQ0udYjAReSpAdovTr4dQ==
X-Received: by 2002:a05:701a:ccd7:10b0:17a:e684:b497 with SMTP id
 a92af1059eb24-1b5fe7017f7mr4773281c88.5.1796892611828; Thu, 10 Dec 2026
 00:50:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209094848.3559699-1-daniel@0x0f.com> <cf5e922f-c1e8-4cfa-bb6b-749425ae9384@gmail.com>
In-Reply-To: <cf5e922f-c1e8-4cfa-bb6b-749425ae9384@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 10 Dec 2026 17:50:00 +0900
X-Gm-Features: Aa3M54rAeRATEaLmiN1szNyfJlznUmhQzL1ThR8jrMNemJdWYQ32-Kg1zoAmkJI
Message-ID: <CAFr9PXm37fT_rY-b-SZymdHVz2iu0gy5UmoaNVkt3M1=QywR2Q@mail.gmail.com>
Subject: Re: [RFC PATCH][SLOP] m68k: Fetch all six syscall arguments in syscall_get_arguments()
To: Michael Schmitz <schmitzmic@gmail.com>
Cc: visitorckw@gmail.com, geert@linux-m68k.org, 
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Michael,

On Thu, 10 Dec 2026 at 09:17, Michael Schmitz <schmitzmic@gmail.com> wrote:
> > I sort of understand what its saying but then I'm not sure
> > how it was working up until now?
> >
> > Kuan-Wei & Michael, does this make any sense to you?
>
> Makes sense - the documentation I was working from when implementing
> m68k seccomp support did not have a lot of detail, and looking at other
> arch code left me no wiser on whether to include orig_d0 in the
> parameter list or not.
>
> The testcase code I used in development would have made the same
> incorrect assumption so this might have canceled out?
>
> As Geert mentioned, this was spotted earlier this year but with no reply
> to my followup questions and no way for me to test this, I forgot about it.

Thanks for clearing it up. So it seems like it should be fixed.
I guess I'll make the fixes suggested by Kuan-Wei and send a v2.

The only other issue it found while testing the BPF JIT was with an
SMP 040 machine.
That can be fixed when mainline gets SMP support. ;)

Cheers,

Daniel
