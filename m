Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797970306;
	b=r+R+ioPKKUWeJFMZ6hyFRdyqPu0lZjz24wPP9EOdVfyvCvgkMJHam22Y4b/lx+QVqM7P
	 WWhv3t67XVDx9lViV2YiABDwETxZDnBiiniwFajjOBI9v6GfYFTeIFnPh1xQXNSu/bSUC
	 yher6HfWKeq9XFEse7SRESjyUCytp9c168gr/twja9Jm8usR5wrl8hrcqddUs02M8AEnG
	 qBAIrg6wYA0sMEXYqFf8cSeTaUSUFT2ikqNr6yS8fEoD8wi/qZucn7Xomqkaeq5JYLRbG
	 jXA8DtVt4FGRNhEYcVkW3kBmw265wk1WBlddV7S4pwKcJRgQFEGJa0wOluzDmRVv3vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
	b=uLMOnhv/GsLA/qjZpeZxSMNADoFpKOW3zv2gkldnlX1wLbx5nNgy1EK5Wr7j2QnPhSfQ
	 6YfqA0I7DmWYyJ/4xB/nz5rufAtPLdN8JldzGDjxXICFhsVynkjB9ua5J7SWrKGhOg+FU
	 tYq9fbg3sXiogUslBl8aTtHnjPHRR+srBYxIukF5bQ/lFn1EBB6bx7i2XhJaQtzR8Pj4K
	 yojfoqvPB0HkNI60w1iPQM25h8eiaGcUNHKHjXh51dfL3cm62HZVcELcipunrl0e/EZhc
	 X/qoomzse42bBP9u47vpNe6imjqk8FR+z8qPEO63CDYR0dpoJhOKKda9JSgYUBCNjng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqiH2EY8;
	arc=fail smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2DF606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2DF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqiH2EY8
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3c344338b16so5053011fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970304; cv=none;
        d=google.com; s=arc-20260327;
        b=VgQACrDrdbOkWoj+f40xkrn1rH7QnSZRDcyeSeK3ulQZYw4SYBfNSmL/bG/zPaOUfF
         w3V8g5RPqEf0PW+QFSiZyQ28AU8f26GZXxr6FizBqG+E9bBNtjk4qVja1eNd/xOem6PR
         Hj6AOTHdpjWzA7LqdUV5z5o/c4lwivnrW90f+7+fYWV26DQ7RGJedaL9KPRNJtq00nHm
         8uWD6cPk/40rd/IJAySE6iNv0SVC/EzWdvqS95r3DJB9fjtl4O3T980zOelZFd0g96+R
         r9HtLNThuBOujSSEtELqmTTUqAnfVuDxeiNWV8tG5aZxGNyqaFTQfXW0OHgC4UEI8uGl
         8CaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        fh=I5BKhubLFwQK0AoeNTa/C+Rf6JCMc/vCiHj4cvoweZ8=;
        b=StdRigOzStNk5Z6wVMVacgyB5MUTdPXk6IDa12m73ZqvlgDZ2ngzNsHwhUWLIpdVOp
         L/T7sMItcgfimgBJGgYEN7mXv/IX/FuGYl3OoGBL3ybiYQZxilfY3qw0mE6IOXV9A79P
         lOvHmLOGdoFSF8dSNIgaytu3Fz1MECQzqI9FglVRvnFITTXOeSAqtY7JK0DkCWx1ZNyZ
         +bAAKlSTV7ZrEul99WDMtmZ5v7nSQeZArx4l0g7I+rbVxgI7iNp27ifinCL3ZJZGSBoi
         9YZOt8EFN96fnWv+dNdqErv2erKNmD3YbB9FwuoBpkGnRdn99lYgbjJEFtee4drKPhex
         JB/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970304; x=1798575104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        b=wqiH2EY8Hc1FPFfD3SgabF5gneb36t9Xb0D2WYzx5lTlxvJgM4EmdRzHbGIE78gdBZ
         mIcCqbPURMxmlCvg478EiuweJuJxLHnzzpTwRRf6mtpjGiFnxrREl1NfzYkUKZxgkSrd
         vUEgpJNDblH7yUGUVHbaUQVQruS8VfSoD2XQdhH3q98/v1+v42VLDsXLTft3nmX0D/7p
         hvbEKRcqIUSpD14fy7DjsClS3NFv6mNEyyjI+gCOM84eA4YuGb78vouY9P9jMpo0IWle
         YndwU9oDqx9tb0DlNThlKVIJj22jDckXhFzwh8oempPzL+u4e6yb4Chldjb0ozf6oIBU
         6pBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970304; x=1798575104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        b=OgjSfFlfvspAdd5+HHambldFCHuXAG6+XdnoD1Ea3XzxNsBdQJHSkAfelcFxRqiAB7
         H7ozRoFmSmaenQTLdU85upEL0v/84dqE8ueAxQy16vx4d37pXv5eTW3fQXACeV+Iak4u
         TE65FR9qhL3jVEsvbVVq4sswNKhxZyIoDk3+9WFlakIcp7TFHRoHqGLqSh9QQEYu3oJ0
         2kvq8nY3Bmfk0l3ZIKowM4wai3TPhpJQDicuXAslITjrDJbZVewGi5elS+PSGdwRdz15
         9qfxNGZvo9RX5959HU3+Gh03qMM2NURJWxLl7560QRwF3OiJ8f2W681TBcVSmBSgXbBU
         n8Kg==
X-Forwarded-Encrypted: i=1; AL+hErHjt3aRQCt7jy23tGbeCj7NrZs4mbsskyfyzMmlTSNVNKkroINs0W/RpjuHT+rlL379IBR+MZi1keVQhds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLIASkzxZqc69+/YkmQZJa1DZGHnvovpgofdQyhZL5arqbBRBj
	BhPYlQFxGIX4bdcoatHfXm9m7sftgdk0435lC68QPrsjqf5I/BrfQZ9kX1xogNrDuXoxd77hysQ
	e1OiKZmNJ8SIZdR0HZ7BNeo0Z9GYx3xU=
X-Gm-Gg: AZFdTZeI5rCssggLmrf/uH+tcW0hyyiAzsAPR5fpCl/YiqZJifhHs6fc8L6+4bng83T
	wkJRSM9xu0yHaKFpOBWdyJgLd1+UUbfS+JY3kqd+cx6lwIGxSTXlotnntnBPIYhMkbWnM17SdG6
	23ruF1QY4c6noDHNHHAN7kN7j5e7Hj77iDwdr9FgNfSOW2PRA6OKk3he3JBCBpbGTxWS3edHcUs
	01EeBuWb0I5Lj5k+QXZujiKnfkLbQZ473n28U+AM2GE1wOILE28dKcHnTTOo/y40AI7ZCP7YJz5
	y9yWOANFXGmSpra/epRS3D8rZla3o2OV6htRclmx2qLVGbuBlJJdIIhpRuHu0r1PtSKCprRYtFf
	2dlZZ27+ABmk4U57r649ACxJJWJnwK2MsNPCYCw8u2tQGszxoP9+VftMg0A==
X-Received: by 2002:a05:651c:211c:b0:3c3:a938:164d with SMTP id
 38308e7fff4ca-3c3a938172bmr17971fa.1.1797970303993; Tue, 22 Dec 2026 12:11:43
 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com> <ayq3lrKLGJKSF6eq@google.com>
In-Reply-To: <ayq3lrKLGJKSF6eq@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 12:11:29 -0800
X-Gm-Features: Aa3M54qiVZ4IbWCZt1MZjLVOHcdkFR1eobqzPO7ESPuUbFBy4R1-wd_qPxYWvzs
Message-ID: <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> >
> > v8: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [..]
>
> > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high=3D=
 7G, tmpfs:
> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Kernel build            mm-unstable    v8 zswap compress        Gain
> >  allmodconfig, -j 94      12-17-2026         batching             v8
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  real_s                       792.40             786.93         -0.69%
> >  user_s                    45,218.93          45,223.00         +0.01%
> >  sys_s                     19,609.18          19,056.00         -2.82%
> >  zswpout                 308,609,490        302,862,583         -1.86%
> >  zswpin                  149,674,096        146,199,176         -2.32%
> >  pgmajfault              147,704,752        144,205,190         -2.37%
> >  zswpwb                            0                  0
> >  m32_zswpout                 770,122            779,214         +1.18%
> >  m64_zswpout                 527,230            532,531         +1.01%
> >  m128_zswpout                567,832            577,849         +1.76%
> >  m2048_zswpout               238,916            233,277         -2.36%
> >  mthp_swpout_fb                    0                  0
> >  mthp_zswp_pct                50.26%             50.41%
> >  high_events               1,509,536          1,476,912         -2.16%
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >  Kernel build, 94 processes: vmstats & zswap stats:
> >
> >                                mm-unstable      v8 zswap compress
> >                                 12-17-2026               batching
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >  pswpin                                  0                      0
> >  pswpout                                 0                      0
> >  zswpin                        149,674,096            146,199,176
> >  zswpout                       308,609,490            302,862,583
> >  zswpwb                                  0                      0
> >  pgmajfault                    147,836,759            144,337,101
> >  32kB-alloc                      3,132,638              3,131,813
> >  32kB-zswpout                      770,122                779,214
> >  32kB-swpout                             0                      0
> >  32kB-swpout-fallback                    0                      0
> >  64kB-alloc                      2,908,235              2,909,640
> >  64kB-zswpout                      527,230                532,531
> >  64kB-swpout                             0                      0
> >  64kB-swpout-fallback                    0                      0
> >  128kB-alloc                     2,581,200              2,581,140
> >  128kB-zswpout                     567,832                577,849
> >  128kB-swpout                            0                      0
> >  128kB-swpout-fallback                   0                      0
> >  2048kB-alloc                    1,564,567              1,564,578
> >  2048kB-zswpout                    238,916                233,277
> >  2048kB-swpout                           0                      0
> >  2048kB-swpout-fallback                  0                      0
> >  zswap_pool_total_size                   0                      0
> >  zswap_pool_limit_hit                    0                      0
> >  zswap_written_back_pages                0                      0
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
> I had my LLM try to reproduce these results and do a deep dive on the
> source of improvements, please see the report below, which makes sense
> to me and is inline with what I have been saying.
>
> TL;DR: Most kernel build improvement (which is minor, but still an
> improvement) comes from patch 2, and there are minor improvements from
> patch 4 that are observable via perf, but do not really move the needle
> on kernel builds.
>
> Please send patches 1-4 (and address prior feedback on them) and drop
> the rest, otherwise my NAK stands. I don't plan to spend more time
> discussing, reviewing or testing this series until that happens. I asked
> for this too many times at this point.
>
> LLM report:
>
> I tried to reproduce the v8 kernel build results on Sapphire Rapids
> (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=3D7G=
,
> ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
>
> 1) Base vs full series (means across 8 runs each, with CoV%):
>
> metric        base (CoV)        full (CoV)       delta
> --------------------------------------------------------
> real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
>

Hi Yosry,

Thanks for sharing this. A quick observation: there is a significant
slowdown in base metrics, as compared to what I see. Are you fixing
the CPU frequency, if so, can you share the frequency at which the
cores are running?

My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,609.=
18s
Your kernel build results (base): real 1372.3s (-73.18%) / user
51440.6s (-13.76%) / sys 29278.8s (-49.31%)

Thanks,
Kanchana

> I couldn't reproduce the wall-time, swap-volume, or page-fault
> improvements from the cover letter, likely due to run-to-run
> variance: even consecutive runs of the same baseline kernel varied
> by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
> raw sys time tracks swap volume closely (~1,600s swing across runs),
> a ~2% drop in swap/fault counters also accounts for most of the
> cover letter's -2.82% raw sys time delta.
>
> However, adjusting sys time for total zswap pages (zswpout + zswpin,
> accounting for the fixed non-zswap sys time of the build) does show
> a ~1.6% (~470s) sys time reduction on full vs base.
>
> 2) Patch-by-patch bisection:
>
> Bisecting across the series shows that the entire ~1.6% reduction
> already appears at patch 2 (storing nid in zswap_entry and switching
> to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
> further measurable improvement on ZSTD (all values are means):
>
> kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
> ---------------------------------------------------------------------
> base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
> patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
> patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
> patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
> patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
> full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%
>
> *  sys seconds per million zswap pages (zswpout + zswpin).
> ** sys time delta vs base at equal (zswpout + zswpin) volume.
>
> In particular, full vs patch 2 is +0.05% (+15s, well within noise).
> So on ZSTD, the batching framework and compression batching patches
> (patches 3-10) do not show a measurable kernel build win over
> patch 2 alone.
>
> Profiling zswap_store() with perf explains why: zstd_compress()
> accounts for ~94% of zswap_store(), leaving only ~6% for everything
> else. Patch 4 does cut list_lru_add() and zswap_stored_pages
> overhead inside that remaining ~6% (shrinking total non-ZSTD work
> in zswap_store() by ~20%), which could matter more with faster
> compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
> is too small to move end-to-end kernel build time.
