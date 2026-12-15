Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368663;
	b=KckGsoS93JB7AzM6vdjYqUhFO+4GY1bJ+nMff176F/dpkr2kRuDjh33Id3ixJWIsLMml
	 BB2gSPA13Rc/b55ZI2Pd0c+OGBP3/kTt+54JJeH73+XSD0r4UV8pSbENFjN+NT5QBXNKL
	 S5UldWpgFPUh8h+Oop5ftD64pHpGQEBz/TcpPrCRuXnUypNkiGj33xba3jsY7at/NHpx/
	 CZLePltCJ3y0ICSH0SZQSfkSa3SFymhuhsEpiPcJunsC7wFiJ+xK4i3PohqAwY2tC9gnb
	 qGzRJfg6kL4MzsENhXCPZymsCIXs9vMhbEXl4t/eFd+YLgB3ptDfevQbZCX54pkzg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zdA36mdFlmU4aVjbbvlWPsH8lU9TKivmvH4n2YefqJw=;
	b=vdRMNDiTN0NOZiXTnuffcO94lLrKp8tM6uPWyhXKuN6ndG8Cyyae2QP8kNFcMyVkAJbn
	 6a0C/KE4AtHpD5bK4Eb+BR5TTrHsn/TTaAicNFnjJvTjIoF7Kgi1ietY9WLEGQiWQS4bR
	 +QLA1nmDM2e89h/6JhqEdXCFKhLrOmfxzyZtv6vB+LZTYa7SRInsjkrC995GJngNZ3Wik
	 zcNAvLIgiHQV0jN5d7mJsZ2m1+vzdSg+GH663iU8uEHlzDMFBsCflCcfbUg2NbBMviOd2
	 0jEx9nPhj7iaXWs9dYquSdR5rCSw9YuvA/UepZ9EDhYQxdE0SF5NB0wYxh1prgXbQ4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KS1Wanjm;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12847606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12847606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=KS1Wanjm
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so226732366b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797368660; x=1797973460; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdA36mdFlmU4aVjbbvlWPsH8lU9TKivmvH4n2YefqJw=;
        b=KS1WanjmcFvP//1Qul/hWVzFZ1gze16Zb9P8HBQ+OG1sq8y6ioxDIwJLZvxS5sHmo2
         mNv/RrizwKuIvMbqvIngNiy9Df6zebcrhwtcaEoZA5cWSRlJQaj1hmQs0T95u8S8zaw9
         xwnnkEZHh7Pww33RkjBXQ194G2o26lD/EkzUo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368660; x=1797973460;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zdA36mdFlmU4aVjbbvlWPsH8lU9TKivmvH4n2YefqJw=;
        b=azkVN0FRFy6FzZ4L2KZGc+Ro3YSOv2izCAM1SV3IneF8qhH70PLkbo2rTkvROaWwZt
         3xmBJATMsZ1JPAOX2/DYWK3jQJBvqyLLg5eEv2kWbyFa4dlN+pnDYdfy+CxhTfoz1+8A
         sqHOo8HB530Cgz3J5FvSbkmpNRDrDc5qP5dHd6j4ExhMxWX0ncwTnit6NqovbzB40VlD
         TzEec3jF3lBk/MhybR56XF3iEdN15+/buyQX3i0fa2/vXAfUmkTJ9VmLBD3Pb/sNuYyF
         LhcXH+u9o0uyUfh0QbeQYDQh2A3JDJiWdZpCg2p8dD1vQ9FZw684rltiZrInjBaUOKc5
         XVTg==
X-Forwarded-Encrypted: i=1; AL+hErF0uK2GNdxnuZpWP1TPXCfB6jqRG5Oo4eJ3stx/tDV6qb880B1bsBJ/NBdRxvsic1UWZ+PZ6hI5SfJRPqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+BiPcfaylrp2AAMM3M9DzPRSkUf9MRsHb7c7csgzEGKykWlF+
	nGAfew10EdCdR/469pXeLZM2ISeiD8xiU2J61uuXrB7FRRwEWCus8IEGprJ69JLMYnn7RKThxvL
	2WbjrSvu2Vg==
X-Gm-Gg: AZFdTZciVz8IDexQiWIjdtkAkvUj1F3fPA11Wu2zUPz6rrOqQYuKfZiYi4Bw+BNNszy
	tZ+xdd2Vv05cF9RSMAffuUJ1qMuCKid3LMeRfiEfa++n2c1aIS5sODrt5RqilG9HeUqbETa9VQR
	Gj7Y2t7n5nNr0QxRPfLVyu53SOlJlD1qoWRxeDw4+QLKnenTaVpDj6DN+qvwMFa7fzI4oOjbtZi
	q0fGtmi3P77iY7FmRkbLumQyKOKXOxR3649KD5dfxhhtD7Zw/MXQVcvUHmnmGTONXmmYoB+uL6p
	VeYPzFz4TKUiv9/9CSrVEsgx9uImZJmwNQvHFT/mKBwy1qNLOiiamKV4bqMLeTJ5TyNBDGeVotm
	iMeWAoZRwvLHmJDyPu+/60LgjRpjEP9xYq8cR1wh3xS/8K6Na/U0PbMhDKSm5W/RhBC8e/UHtRd
	GM2rqxDyma6wVvFJ3Df+cdyzQo/RJXmnZ/eFT2U8/u9v4ywTiveG3GxLXoiVsjy+8CvFxvYbMZx
	O7xosk23piGP9I2weZ9WHl+MJvzBzZNS+mYXehm1Iw8Q/QpNT5t5qTZQ3Ze77iskGB8AC/nNNRq
	PHzZ9xx9QecE4q8/sG5GlTWmqcQQQ7gpee7CfCF4qItPhL1NP04bsPom1k7CSLytDAiUn+NMjZv
	WCbA=
X-Received: by 2002:a17:907:c78c:b0:c55:a4e6:a6 with SMTP id a640c23a62f3a-c566e521915mr68270066b.48.1797368660439;
        Tue, 15 Dec 2026 13:04:20 -0800 (PST)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com. [209.85.218.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f14867sm13559966b.85.2026.12.15.13.04.19
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:04:19 -0800 (PST)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so204900866b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHtflNUX/rrePWROjeaf2UjeZUqWXvCpIcGASpZKWH5QFwQ4Uf3cfKk/hn1c84qpvlWkb6o+d2EyqQBJ+c=@vger.kernel.org
X-Received: by 2002:a17:907:7908:b0:c51:df9b:8836 with SMTP id
 a640c23a62f3a-c566e3f2238mr72602566b.8.1797368659121; Tue, 15 Dec 2026
 13:04:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141331.35341-1-mason@kernel.org> <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com> <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
In-Reply-To: <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 15 Dec 2026 13:04:02 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
X-Gm-Features: Aa3M54rmvDcecUJxwPqi_lT_j5aeVQpCvtCqXI5oMofiEUZyKk-tdNJoxBQ5bVI
Message-ID: <CAHk-=wh-x8mdmPvVapzN5ksDy8kNryv2pa_4FvBZ60LpwNBPow@mail.gmail.com>
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>, Yeoreum Yun <yeoreum.yun@arm.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:34, David Hildenbrand (Arm) <david@kernel.org> wrote:
>
> I tend to prefer my simpler fix (don't split something that is getting freed
> already, doesn't make any sense to split in that case):
>
> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org

Well, that certainly looks smaller and simpler.

> As an alternative, the reworked original fix by Zi:
>
> https://lore.kernel.org/r/DNLJMN2IQUJY.YZ0WJGJ504VY@nvidia.com

Well, I like your simpler one, but have no huge preferences. Please do
send it over...

             Linus
