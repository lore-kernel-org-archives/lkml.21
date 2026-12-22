Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970520;
	b=f4BEFALMl6ihN9/6oTdTufGmLO8WOL6QI/oEPK5tXSmJ+m7ljX1IvkJ3lvA5FXMZxh+X
	 MUj6z5ii3msRWcCJwQUMA/LE59Pod2nB+zmkmBYmC/jIYng0j8myDvnaShIkZrTYiqVFt
	 AwR76KDLtYkUzOqflYdsc0wdDJbUiTFPmZvsbLpO7Q75sV2UfpN1r70SI17yA29rdUQ/n
	 ctIqhRRw3zMKwQ6Soy9LY4ofJdcydmTSQoHdUhviSJRfXR1VawaN+ubQxqlozTGbU2nzP
	 idQZmYp/n90YQ1JZLpZo2X/iIrSAcl9C/w8Q9Ad3RFDWDFS076qRkVdTdbrN31b0thA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
	b=ekId0TgFEBC5lG2kBT7zlHHxsbTpVgHb4fbpZqY4/3jxEWcM4rdGkhWGbwdyCZMy1QgM
	 m9w8kf9kCrF29JNEbQ9+KzCZTMr/BFZf9Kcplt8L/YumI+9JjwYRXO4LCREv97BpWz8fP
	 FtOsTuj0OvFEbA7WMEufRu06qXgDw7El8R0pzoZZVblmMn5X8JqgWZCREiRSuUxK2oGyP
	 u2znpPRNI3/WUsAfn7RJdVXZX1tusblu6ppdhEsQC1xG0OD5izL+EScNB9yPDi5Q8/mOv
	 cIRRrLUZNAWTuNcStrgP8XjuKjQ4Q+HytVhUytQOUffmI7iR1AF7u+Cp3Ct7RWPv8vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKdQp0tU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47EB606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47EB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKdQp0tU
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so623607e87.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970518; cv=none;
        d=google.com; s=arc-20260327;
        b=TFAkkZOTfxTGeQhz8t8CbHzd9PwZBcpg+IKW90+VBwTxGTUL8SPkpsBITNPik2NTUm
         92Re8W6QdR8zj2iBI3PMz63rg88mYlZ4eUM+So/52R8awI1VhSFrufLMlE4JNFHethSM
         13+t6KyCY48TOkeUwgjICEvexfasY47jjqVgQApkT7G3h6Sp6otT2b4qP7qa7CGmLJAo
         nvKBtVPBYF0K9qKFEbe4WH4wQLOz8QIi1Mi3ppqBW9zwls87w/wbLjHzSgENmvbKzDhT
         +Lp/z+furWlRhF0Iyzva5stXcOaj6zXUrmfHACm1l+n/Ez6smi1MCNtQ8zSIguoJIeUQ
         st5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        fh=pwRJXDppO/1JLhyhVZXVHNPovXmNlszMLO10Fs3KiCc=;
        b=YtLjDpB8KZW1Zk98h4OkC3fPMCkycQjiTe2PBhKbJuWc4EivyBRvvuGAuDMnN8rN8V
         QkSOj1GlE3T687ODqH3px3wfSqWScvaFwSCsDbaIRYyIEahvHxzF0bDz4IjoDqHevfzx
         7tZ2GLf5W3V4jTwPukVFsb0SAkyBc8hnbTc7ntys73jusGkjEzO0o8tsQFuRjJ9xXanH
         8Yuh1TNtOE+ekMuueOPOyf8HdhC9I/vLfaGd7KFmH9Bra+YediykC5aG3unNL6edbl56
         LsOrCB5ZucI7uOzFIe/DN05iHNhSmnJHjSmV7Ey8PHv1QzSKDtr49RQScKrD9nRDMC+7
         eCkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970518; x=1798575318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        b=hKdQp0tUfzhw9QIcuu37XbOjcHRWzX6mwPzBf1muO/MfDa9/hPfKY/3HttVr0NkKQe
         hv0KHcbM/B8920xti4osYatO+SPkGNsChaGxhIAOk0eACNZjN8hSunU7E47jXJLDhbH3
         RlVw1GuvhoVagmNTAhmE+e8CMqDNhyM/WBB7gd+tgANWU4n/G1Ry9lZyt7ybIbSTAf41
         pXZRX2W56Cso7YamTtNS7eec/HoMNQrSXOePpUN+DMlaqrorE0SzYAtCvmWrL8HggJ5l
         JQYW3Ns1R8FFJ05d23SOC2uacxj8n9TBTi9aOIQjeySWHfRT2s2aa5ReBrzRqB/leN38
         9zXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970518; x=1798575318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        b=0fQ1C/Lkoe4GpzFiAWtJ0dpSRBVb4hNIFTXpsGoISCOEnC6B6ESx7syRrMuFDgwfiW
         2U50Wt80s4ScLGtwaxv1Q7KuB1/wn0jI+1ALatKpsB3FQw0qs5QZnC5O1DV/PiCtBHNo
         iFvj//7YVbqRRFzNHRUwn1UzkvZVwGO+sGgLrIjiTN4eKUaQcnY3fjtvTfP2NXov1BD5
         rBD7Mgd0vwRuDzvuJ/sJwAEyImPqq/JWbgkWUx2tFU86nycN1JrddFwf2mLK2P75LJys
         FrnWBsQTnx8Om8C5bqfcfLYpsO/cBCZmWzWSTSjrGbD6DgbUkKtevdDb/daYmK+WX0hT
         dPHw==
X-Forwarded-Encrypted: i=1; AL+hErG9ppwwDbQZYlKbZCu7KDu0xH0eCFJkHPT2ekoENt/mo9wKjeH6A7Mf98Oaw/ubsYBbD0mf4TtfuJkYCdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6aggO2KqhDPuoUwm8EB/dqQCipLt8MXBZSs4R2eqPZDxvcOyt
	abkw8+zFq2Nsp3Kei3LRRTmxuhAMzwOk/v4YH7sRRV+cw78AsXG4JsCzgvIQ4/YmzmprCp1pIMh
	0aPKfnIT175S/aJZ8jGEev+as9wUe6jw=
X-Gm-Gg: AZFdTZe0+AduxmuxoPZD8yBPQ/Jogvugfc6Zngio+gG9GlFhVqbwEr5b8hhyYAXUT4Y
	8gWs0kcy5V4DpRv4bErYT6Amg32d3p7p1t9h4Yit7m+YIDi7Wo+0RaWzqw+qebZRpZ34Sh4JPnc
	fXSiLeY8lbdvBve3eXY+VcV1tIFAmkE3OFW8hM/vX+cxnSPeZY1RKpy9I9bos7CLRH1ehu9L/Xk
	6xw9EOjCC+bEbj9+HYacyhtA8kF+FUxN+lsu1UojjUHqYuTdKWgUuPRmx07UreUvb3xPIruZeEY
	zsNE9cQomextdACVJn/9SF6wIbmp+VcvSCUMsUeWjnMTqbRTZVtgl2azO+RLUMiNtCNYcbYmuBo
	6UZr2S3OMfI8Q0GRGWHtbUDrBHBLAXJexPm13bYjg1TELjv0RMzFCrN9VTQ==
X-Received: by 2002:a05:6512:3042:b0:5c3:a80f:ba1a with SMTP id
 2adb3069b0e04-5c5a3d00d2cmr813947e87.23.1797970517463; Tue, 22 Dec 2026
 12:15:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
In-Reply-To: <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 12:15:04 -0800
X-Gm-Features: Aa3M54pAd4leXmIOD5sT4FHAyTQgs7mu1BosiTpBcHxw0nJVF6nDsAbwvh9xavA
Message-ID: <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> > >
> > > v8: Batched zswap_store() framework with compression batching
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > [..]
> >
> > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high=
=3D 7G, tmpfs:
> > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >  Kernel build            mm-unstable    v8 zswap compress        Gain
> > >  allmodconfig, -j 94      12-17-2026         batching             v8
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >  real_s                       792.40             786.93         -0.69=
%
> > >  user_s                    45,218.93          45,223.00         +0.01=
%
> > >  sys_s                     19,609.18          19,056.00         -2.82=
%
> > >  zswpout                 308,609,490        302,862,583         -1.86=
%
> > >  zswpin                  149,674,096        146,199,176         -2.32=
%
> > >  pgmajfault              147,704,752        144,205,190         -2.37=
%
> > >  zswpwb                            0                  0
> > >  m32_zswpout                 770,122            779,214         +1.18=
%
> > >  m64_zswpout                 527,230            532,531         +1.01=
%
> > >  m128_zswpout                567,832            577,849         +1.76=
%
> > >  m2048_zswpout               238,916            233,277         -2.36=
%
> > >  mthp_swpout_fb                    0                  0
> > >  mthp_zswp_pct                50.26%             50.41%
> > >  high_events               1,509,536          1,476,912         -2.16=
%
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >  Kernel build, 94 processes: vmstats & zswap stats:
> > >
> > >                                mm-unstable      v8 zswap compress
> > >                                 12-17-2026               batching
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >  pswpin                                  0                      0
> > >  pswpout                                 0                      0
> > >  zswpin                        149,674,096            146,199,176
> > >  zswpout                       308,609,490            302,862,583
> > >  zswpwb                                  0                      0
> > >  pgmajfault                    147,836,759            144,337,101
> > >  32kB-alloc                      3,132,638              3,131,813
> > >  32kB-zswpout                      770,122                779,214
> > >  32kB-swpout                             0                      0
> > >  32kB-swpout-fallback                    0                      0
> > >  64kB-alloc                      2,908,235              2,909,640
> > >  64kB-zswpout                      527,230                532,531
> > >  64kB-swpout                             0                      0
> > >  64kB-swpout-fallback                    0                      0
> > >  128kB-alloc                     2,581,200              2,581,140
> > >  128kB-zswpout                     567,832                577,849
> > >  128kB-swpout                            0                      0
> > >  128kB-swpout-fallback                   0                      0
> > >  2048kB-alloc                    1,564,567              1,564,578
> > >  2048kB-zswpout                    238,916                233,277
> > >  2048kB-swpout                           0                      0
> > >  2048kB-swpout-fallback                  0                      0
> > >  zswap_pool_total_size                   0                      0
> > >  zswap_pool_limit_hit                    0                      0
> > >  zswap_written_back_pages                0                      0
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> >
> > I had my LLM try to reproduce these results and do a deep dive on the
> > source of improvements, please see the report below, which makes sense
> > to me and is inline with what I have been saying.
> >
> > TL;DR: Most kernel build improvement (which is minor, but still an
> > improvement) comes from patch 2, and there are minor improvements from
> > patch 4 that are observable via perf, but do not really move the needle
> > on kernel builds.
> >
> > Please send patches 1-4 (and address prior feedback on them) and drop
> > the rest, otherwise my NAK stands. I don't plan to spend more time
> > discussing, reviewing or testing this series until that happens. I aske=
d
> > for this too many times at this point.
> >
> > LLM report:
> >
> > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=3D=
7G,
> > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> >
> > 1) Base vs full series (means across 8 runs each, with CoV%):
> >
> > metric        base (CoV)        full (CoV)       delta
> > --------------------------------------------------------
> > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> >
>
> Hi Yosry,
>
> Thanks for sharing this. A quick observation: there is a significant
> slowdown in base metrics, as compared to what I see. Are you fixing
> the CPU frequency, if so, can you share the frequency at which the
> cores are running?
>
> My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,60=
9.18s
> Your kernel build results (base): real 1372.3s (-73.18%) / user
> 51440.6s (-13.76%) / sys 29278.8s (-49.31%)

Correction per change % convention:

My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,609.=
18s
Your kernel build results (base): real 1372.3s (+73.18%) / user
51440.6s (+13.76%) / sys 29278.8s (+49.31%)

>
> Thanks,
> Kanchana
>
> > I couldn't reproduce the wall-time, swap-volume, or page-fault
> > improvements from the cover letter, likely due to run-to-run
> > variance: even consecutive runs of the same baseline kernel varied
> > by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
> > raw sys time tracks swap volume closely (~1,600s swing across runs),
> > a ~2% drop in swap/fault counters also accounts for most of the
> > cover letter's -2.82% raw sys time delta.
> >
> > However, adjusting sys time for total zswap pages (zswpout + zswpin,
> > accounting for the fixed non-zswap sys time of the build) does show
> > a ~1.6% (~470s) sys time reduction on full vs base.
> >
> > 2) Patch-by-patch bisection:
> >
> > Bisecting across the series shows that the entire ~1.6% reduction
> > already appears at patch 2 (storing nid in zswap_entry and switching
> > to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
> > further measurable improvement on ZSTD (all values are means):
> >
> > kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
> > ---------------------------------------------------------------------
> > base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
> > patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
> > patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
> > patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
> > patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
> > full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%
> >
> > *  sys seconds per million zswap pages (zswpout + zswpin).
> > ** sys time delta vs base at equal (zswpout + zswpin) volume.
> >
> > In particular, full vs patch 2 is +0.05% (+15s, well within noise).
> > So on ZSTD, the batching framework and compression batching patches
> > (patches 3-10) do not show a measurable kernel build win over
> > patch 2 alone.
> >
> > Profiling zswap_store() with perf explains why: zstd_compress()
> > accounts for ~94% of zswap_store(), leaving only ~6% for everything
> > else. Patch 4 does cut list_lru_add() and zswap_stored_pages
> > overhead inside that remaining ~6% (shrinking total non-ZSTD work
> > in zswap_store() by ~20%), which could matter more with faster
> > compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
> > is too small to move end-to-end kernel build time.
