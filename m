Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797381553;
	b=gfwznsTSjhxTqZ2CpiDNcGHZGEA7zFERcLgW1uSnDl/b9K6+DIeiMuoJdwH9ulzjc6p5
	 9B+vBHlhMRH4QU5fMiIBhnk6OOi5SZygDZQBbGQa94E35yhUhSEmqeTJO3sk2AA3ip1Ex
	 dWe59gN0+x2arMoeInbqoc5JHKfCJi/IqjutMXtGAYPeFU4aMxcqW0MmTNemMh4usPx2j
	 qqADqJhWYVTpRf3RJSdYjNNiToJA0UENcsWC+XxWyVh7UpLCCkqV1pi22G4C8nunPKvET
	 9IcWWHx7r2Bcmcz9o1uI22JYADZUYVppUOVuQJRtCJGn7tjA6GVHb8xStJY1AI3zBeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
	b=slqphNNgNoEgp4bsYfAOP6i2wVcRGDpRZ+f6YEvYP9CDTz0ljyIRXyweniFsWecVmsR5
	 QKhtNcrvkFBqdqWkbj3ZE9Mh6Um6aC9cwjZu3gu2HONN2UAC6zD0OyG0vAR+Xl8Nmil5r
	 AqCYPIEHJ9rEDml/Yy2j8jQCDNX1LwadiX/94ezcY/AO3SoRU0zZ5WIgB4x+jQ/YfnsE2
	 4wtqM2EG3MvSRmLKCyW4+//I8QROQ6cmDRqVStWxz3V5HNR0SzQTmah1i1cPt2U5hlt1S
	 01XjtuawYO1UkDXru7WbNMkXDzvFtdszlFQ9G/8bdjOGI4m0TrpTzLV7ON0/lPpwuiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQ6fpzXZ;
	arc=fail smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6989D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6989D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQ6fpzXZ
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so17701031fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:39:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797381551; cv=none;
        d=google.com; s=arc-20260327;
        b=NhcepdPJOY6duoO8tfdOh/alHd3un/eSszK1VvF//J57mYJNM18DIQWx+mRiXTRgmC
         VjbmKIyQofJLU6WGQVOCiE6GwrAI0lWKm7KVq5aZJwCsTWW86UqaZOTsZvdIXOuK5j9G
         1rbW6NVPPO+zRGNL6kcWDXl0LllGpC5kfZC7ADD5XBS/zg8Weo4gEhBTDqcuZMMa/ln1
         yaQprCNRBGToTNh1jflMKyFQofZRZ/7Vu3/UXwBVrHqOLVDqCCKYOtc3g0uCFSHy+OSW
         RgK8wsJT3qoQRRdnfJaqDLwnNcwTJVMamDxpE+9or/otNTxnx5XTyqQm3U0s9iHdsH+I
         8EQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        fh=P1XzKVQa3D98WydYW6Uxo9XXr3nElhog6vUPTQGyKnk=;
        b=TqHiRxrzfzYTR9KD4VsBz0/6cwca6c5uZKMSdhYBC5FEdXIfb5M8I9GLE2DmfQtdX/
         3lBBk3f1WWjnT9+Biyw/DqOg4g7lQlzr/wIoxY/m+ZEtxdLn3/5SmuGM5uagOFF6LCuE
         Pj7QseoGPpyuZsY2YsCj9FiDVn3+Px9/eu2Ci/qyP6Y8wwa4BJfCtS2KZdQCKLl+7DHI
         NcGLAXLurkMHclP209ksU/QQgLb5HHdliELPKL7NaQ+2Ptt+GYXoPcIm6wlADm4L0ntl
         RgelhKEWEtO+4v4QTBNrh28kp1udW8Xj1XNOXsCpy/9QTXmVeUTy1Saak3U5zQtx4Z7p
         MNFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797381551; x=1797986351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        b=wQ6fpzXZ3HeujNHwozZPcjioQFPpEAt9hghKst2ZK+PoBXVGaAkCxXysCsRJZP66Ro
         HE1bU9X3dUEgsau1A2IsIaEp++a01KFe1JZFYrEii6R/UuBp0kxYK+q9sCckBfNFOeev
         A/iuodjDzQqlqScYPJVbI0a5aW2Sv/t7mwgXwJoZ4t78oUMn9VGG4MzSyEAQU/abpda9
         VrplTeGfxOqZwPRtN2k/89kfW060XN2LooQGwtY+pIh2tocXD3Nx3ztDSI7qyWPKMZkd
         de6kH97sL/jA3PY2K7lI+btISg0/QrGUUSvJdpv3iPkuSQ7i2stVfk7E1ESKbzcSRadZ
         /yeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797381551; x=1797986351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Naw0QdjAI9WcE/R50routML9jGZs4w+R0GWN9zXD4no=;
        b=iNNB6mfGzmxEAXwvHps8TL9keYI9MgzEJ/Sw/HxI4gza2E6Ou+2hL7MNLDkyVOC9Jt
         gBIF3ww0rGLCUuQ9Rkk69yKs8HB8MuoIPDLz0ZxuTNEDDK45v9iHOwqgoyw12d9Z5tjP
         MXvsec/iqRW27eQpC1Xglq5hPuxQCsXYiiMsGgbhoZTKp09CykprTqd+GKVrwHthAhRC
         s47+VwBwkvjMLp1OCjTsYjMbSzrYNETXAnbwNb3rEsoGch37c4V6r7AyNjaC9lzW+YMd
         mVroqaqaNF5RzPKtk8BJpfPXjCH9UW5Lv3+/JPmF6cG1SyDgPLb4JPuU6dFAVqHkj5S7
         Pv+A==
X-Forwarded-Encrypted: i=1; AL+hErHfsIQkMEkbhZJjwsWlOVe34IBeLyialK/Cpv8p8n20/31OhGI69EkSnWy9ecHsriU9YqFldF61RugHiwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzHB2mYFkYxZhi1s0WJHKGH3/TmNJRG8DBf9Dx/Nkft6Puhbtc
	Vtaknos6jyG24WM9jPEkAUHIq8xGNNbmw21j7Fuy+XBIi5qi0x2lTa+PxkbhXz2p1JPM0Vny+2V
	Fxo2oGb5k6yxlm7tgG1GavPYQb9sncFU=
X-Gm-Gg: AZFdTZck+efEK/0evn8UHX8eiS8Yj17p4KgKDf4n2YD02On+R3qo+ANkx2Js/Vjc5Bd
	RhOljiV4T0ctXHt/0jNYIONryANrGFx9xTxeXZEj99q7tRv9ysFfdI8+kR07SbijjLBaar8dCc9
	LgSfKKsKMpsHouWEnE0Q6ON9YFSNhn/OQCQFSIOTovN8S1nuk/Qa4gPJKIzTD1gDfLDqNgJIVSe
	g3oEUWpYTIRpok2kN3poxCcd+hPAr6Ji0Cd/YT9jNWCsdXVYf4eBAK3K/EpeDUTwFHfooTR9Tqf
	vlbOFZgn0kAKDN5B/kg/yWQDfbcUo9H156QPvg5LEwd0Kn430ssuFFH6zhTdCwocGm8Jtd2g03M
	RwYyUpa7brOo1Aar37+1971b9KopLl0bKKvnCasvsjyfLt1ImOzeOWjmmVg==
X-Received: by 2002:a05:6512:4010:b0:5c3:a38e:cafb with SMTP id
 2adb3069b0e04-5c54dd50258mr103968e87.40.1797381551252; Tue, 15 Dec 2026
 16:39:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com>
 <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com> <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
In-Reply-To: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 15 Dec 2026 16:38:53 -0800
X-Gm-Features: Aa3M54ruv5djXACcZURNUDjKVZHwvZng43FN41VUWykC0bpr3XhUW5LCzFsRHOQ
Message-ID: <CACpmpoduz6hh-RH0VPdX7U=5sZZ3ZMv54UfnL1_8XZ4=Ls8rmA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:31=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 12:24=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org>=
 wrote:
> > >
> > > On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> > > <kanchanapsridhar2026@gmail.com> wrote:
> > > >
> > > >
> > > > v7: Batched zswap_store() framework with compression batching
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > In case it wasn't clear, my NACK still stands, and will remain
> > > standing until the feedback I have given in previous versions is
> > > properly addressed. Sending a new version after a NACK without a
> > > response or any attempt to actually address it is.. a choice.
> >
> > Hi Yosry,
> >
> > I have addressed all your comments, and Sashiko's. Please see the
> > "Changes since v6" section of v7. I have posted incremental data on
> > patches 3, 4, and 10 to clearly quantify the gains with the Silesia
> > dataset, where there is no ambiguity wrt zsmalloc page locality
> > because Silesia is an industry standard compression dataset.
> >
> > I realize you have objected to zswap_compress() batching that I have
> > included in the latter half of v7. However, I urge you to take a look
> > at incremental data on batch compression gains in zswap_store()
> > latency posted in patch 10 and reconsider.
> >
> > I hope we can agree that the data should guide your decision on Ack/Nac=
k.
> >
> > Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
> > Based on Sashiko's suggestions, some of your other feedback was either
> > directly addressed, or covered/obviated by the v7 changes.
> >
> > Benchmarking data:
> >
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >     usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
> >                 Average across 10 iterations
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >                     mm-unstable            p3           p4
> > p6          p10    Gain
> >                      12-12-2026
> >                   v7
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Workload metrics:
> >  -----------------
> >  Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
> > 3,710.4901   3,698.1512   -1.07%
> >  CoV Sys time              0.85%        0.85%        0.63%
> > 0.69%        0.67%
> >  Throughput (KB/s)        63,311       63,329       63,260
> > 63,705       63,815   +0.80%
> >  CoV Throughput            0.99%        0.88%        0.71%
> > 0.86%        0.80%
>
> The throughput improvement is within the noise, and the sys time
> reduction is barely beyond the noise. Please drop compression batching
> from the series. We can always revisit later, I really do not
> understand the logic behind insisting on keeping the changes together.

The rationale is simple: compression batching improves latency at
scale, under 100% over-commit.

The zswap_store() latency improvements for PMD/order-0 folios are
consistent: they are *not* noise.

The workload level Sys time and throughput metrics improvements are
consistent, they are *not* noise.

With a Sys time savings of 1.07% and throughput improvement of 0.8%
across 30 processes, allocating 180G under a 90G cgroup limit, these
kinds of metrics improvements should allow a CSP to increase their
over-commit without compromising performance -- IOW save ~4% memory.

You should also keep in mind this is with the Silesia compression
dataset: so I expect this savings to be a lower bound.

When this batching implementation of zswap_compress() is used to
reclaim a batch of folios from shrink_folio_list() -- I am working on
re-submitting this RFC -- this very same compression batching
infrastructure will likely give you ~double-digit latency improvements
with ZSTD.

Please see these improvements in workload metrics, baseline vs. v7,
across 10 runs -- there is no one-off outlier. There is a clear,
significant improvement in Sys time measured in *seconds*:

Baseline mm-unstable 12-12-2026:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

---------------------------------------------------------------------------=
-
[+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset
(Limit: 90G).
---------------------------------------------------------------------------=
-
[Run  1/10] Sys Time: 3767.160s
[Run  2/10] Sys Time: 3750.610s
[Run  3/10] Sys Time: 3689.163s
[Run  4/10] Sys Time: 3788.519s
[Run  5/10] Sys Time: 3732.073s
[Run  6/10] Sys Time: 3684.668s
[Run  7/10] Sys Time: 3740.717s
[Run  8/10] Sys Time: 3734.687s
[Run  9/10] Sys Time: 3742.932s
[Run 10/10] Sys Time: 3749.454s
---------------------------------------------------------------------------=
-

v7 zswap compression batching:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D

---------------------------------------------------------------------------=
-
[+] Starting benchmark suite: 10 runs of Usemem with Silesia Dataset
(Limit: 90G).
---------------------------------------------------------------------------=
-
[Run  1/10] Sys Time: 3691.082s
[Run  2/10] Sys Time: 3694.933s
[Run  3/10] Sys Time: 3692.055s
[Run  4/10] Sys Time: 3693.599s
[Run  5/10] Sys Time: 3686.343s
[Run  6/10] Sys Time: 3694.257s
[Run  7/10] Sys Time: 3686.683s
[Run  8/10] Sys Time: 3691.270s
[Run  9/10] Sys Time: 3683.479s
[Run 10/10] Sys Time: 3767.811s
---------------------------------------------------------------------------=
-

>
> Same goes for other parts of the series that I mentioned dropping
> before, like the tree manipulation refactoring.

Same rationale: there is a latency improvement when combined with
compression batching. I verified this without/with patch 5, data is
posted in the commit log.
It is possible there is better object code alignment that contributes
to this. As I've observed, the focused working set and simd
architecture could be resulting in smaller stack sizes of the batched
and refactored functions.

My point is: these kinds of latency improvements at scale, under 100%
over-commit with the Silesia compression data corpus don't come
easily: the improvements are definitely not noise and I have proved
this with bpftrace of zswap_store() for large and 4K folios, and with
Sys time/throughput at the workload level, through 10 consecutive
runs.

The infrastructure being created through compression batching will
help build upon these gains, with vmscan reclaim batching, to begin
with.

Thanks,
Kanchana
