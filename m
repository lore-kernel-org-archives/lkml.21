Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797974329;
	b=AhqMEEfxM3HZhJpe4Taa2JVggxoXjztjrIUgMgtlZ0SpE8rPON/RwEpHgQzYZxSxC7Kg
	 sEjXNZ9Tj7toSkD8h6yU3cHf4yXQWiraZe6Es9goUXG6e76bB4IfA96xLx13Zk3sVRJ3L
	 C9Li31OvrLJXEXCS6QZpp269mRzztFhoIRdQs93gBwXnx3YsmmYOkXtJ8G+Jv+w0yL81+
	 2L8owfqhniJkPIzEFaG8LIo1LVMI7WatRpiSQW42lqzgW84QJoTKEV51VDZC0c3866Vyv
	 PoW1nRHondcn//ESGZvkD9R9owanE8GNzlruAsqQuhkdBnPYT8yDsXaoRaam0ol3BTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
	b=qdl6rbBVhnURHf29GOY1imw8xwH+DN5tl1GhW26U17k1LDLcl7rMLZXzIw2IBamn/6LT
	 H2/+07+BpafwgcR5/p6SRIMslfv0vNXrAUJt3BXryha76UxZiPU0HhQirv2Os4JRQdK8x
	 R9IyMDfcZ4qPe2zzt7aEklC7fbo+Z/XhQn7nLC0orIUQqUhASvVcp+y0M5IKFwJPZgiiT
	 94ka2GhVQZZioBPH5llE8/fMJJmCwpy6Q4lja7grm9UimKzKpdwcCrb/368O81W2qLabk
	 spJWy35QbBVlpOlhcqk0oz7GVPtT7AhXjySUdlx+p4RiiFeDmnLd+hDvbO+js0YPjkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfVmjrl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E487606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E487606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfVmjrl
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso569781fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:18:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797974327; cv=none;
        d=google.com; s=arc-20260327;
        b=ivvq7IiVf61+lkgbOJ8+IL3+8vnTHlFXvfkUF4LNy4zI73xiORaCMOAaUXwdmLRhvF
         kSiWZkXO+uB6bfWlNOMoxsjnZ0V6We0NMZ7vKeKLyFb2IQJK8f8GW7SJHYGBi9mSTgaH
         /9M0oLi1MUoMeC/8yni80uXYdslOYCNsMVQ5WetABoR/UWTmRV46hExW59HmWe9OXRld
         2s+twWyUYXLNNDUFImoXgyYYrpDqH+RgMDMt9S1gOwjqfz+/SN47V75hNxi93Q8gIIAo
         YZa7I0Kuntgh2ph1Ihai1lyxc0gMyBdUzMMjRfVXu85ia92s4XdDYBCDcuYx7SinEZOW
         oLBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
        fh=4YIYSjzUyX6UUGeq3TlwyrNAQBsq9bfw/tXnkFYz0nA=;
        b=fsVgbr/t9UZIuDSYgqbY7aOquk5T6ceEYm446XgGDLMjMfN67HYKF6/b+rPwt7yN1O
         oTDHtdVWxIaDvZ/5a0m71TKDs4NDYmm7Cf4qJoSi8c0zLgCoEa8UXQ7jff8seuCX8yrV
         rMClpX+Cu/BLALsa9mSGROTLXLn90K/KlYuHEQeRPqy3KtzS5U3Mi81wfo71bwdmiFei
         KFOUWtBXHUkrdpaKfz1/U+rSxZ7hqQX9A6EXIvvOLZgXqKQwFc5MPON8GLnIinSRCdSX
         Jwrled8PkM1W4Jg7Vg2gOVXP8pxnTQmlvgtqI3AUEJHcOAO5TcDYiV6+68VSZooJIdIV
         YqLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974327; x=1798579127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
        b=POfVmjrl/EKaLoFlnuXz4b+THrtnnFpHvJEenhfBR66+dbbUV7+VL3p4xV5eDPVxq6
         cIN9kyfUzcyA/y8jB48gidiIGJhezU9lPkzKh/0BpJZxAB3Uh88eUKi9gXvuSKPM2WHX
         d4/gPkVt02YgFE4LWuxprODcHn/Lj//1lSkguKvOuVXT9UM1XJW74+sA9FH6pGQEgufu
         DSpzao1u5I5glEs/onf6BDZsM8lfIOJ9kvQjuPt+fhBX1ywUhfykSQMYDA/lzErGLKcz
         kneL3fcH2dJbb5S5DWUnLADUgkMsmbfbEtnHlWlxqL48Ay9IqEm9BDfZBkwmrTvpnspu
         o3tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974327; x=1798579127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3QFVEuX1inJ7fOOJz3mRoIhKFZL54reNklw4fgl5nE=;
        b=Smz1WLH23MPHm12Rf6MnGPflbKLXWDNpGCt1JGgCMhGo1KMM48ea5Ix4Xa8hvFKxga
         ZEDdaGc7af8fC//7Ns5GvmF6LTmN/u9didJIbV9gpgQ8N3d71c90xIMtqwq3MsryRAVb
         vxDGgimtwrbm980ukUUWtOENbiCiCmiutz0YDpHnxWgVwiJWL3iJE2YIKI8fz9wXVWob
         cDhg/cnMkd03Aiay6rnqLnhcQypFJPq9NXh/n5B2f9agnQ4DcDMnBUS2XZaMRVNQBeWj
         /FssqUfLptX9lOUjfeJMT4Z6pe+mVor6otIOnQo+FPyWoGaDRfFMj2HFWWtrsktXS0Qk
         rz2g==
X-Forwarded-Encrypted: i=1; AL+hErEezuUNym4jEYUqT1gYbfL6Giq5OugeN4O6NN5gm+ITUi9sSpB1FHcbA2IhucqV+UX6ICc9uGOnkvVIgyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4kyjkML4Rnzh7moQMYgNsl2vlRF9KwqsSjPxyjAdANGad/VVl
	IJpb77TEqQWZpnRFMNnn3kJfMu/t1sxCFVpbuT/bRJUXQ6sMiiC8GWy7PXesYGZrbrnC5qh8L1r
	TqEH6saA4OGBEDunmL5+LPZkuf8dAn+k=
X-Gm-Gg: AZFdTZd4Q68wERPPHASBQIXpqVwVvzMbVwaYtrHuWeZgCBYr5qHmFnm0Kwr1k8lGM6j
	LzGPw11PGrqrtSXOKqfE8CkB86rstoa8+7O2aunzqg2hVAFMHgMQqohcJuNaggrf2hOSuVa/feR
	2clG3fRzOWdI/WToCOM3C8YTVl+oUDchRBYFKa+ZY1nAWOsVn2CqnTqfigV6t65pI2yqP4Sb/yv
	h4qH40mhvKZLrAzPF482kJvID7rTzhOkBUxCx1lSMEKDb/oyjPzthKLj63Fy7VeTCKU3HARhVOJ
	1fe8sGrtrx7JOBzkldVFQUxpvD/PZdctxP34fQEo3/sMjU+K/HoikJt1Mu5wCMFT+RG/bib8sB+
	HKEaMkKFeTYl4hekrFOm+PPU0qPDdr5zJMHtEgZeTgKM0fKQ64mKWxbeyXQ==
X-Received: by 2002:a05:6512:2522:b0:5c5:7623:b74b with SMTP id
 2adb3069b0e04-5c5a3d09d37mr938099e87.24.1797974326600; Tue, 22 Dec 2026
 13:18:46 -0800 (PST)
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
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com> <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
In-Reply-To: <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 13:18:33 -0800
X-Gm-Features: Aa3M54q2uNoaONxeYp4LI3-mnqIN_vrarlRDqnt8wtpE0q0hSKwv0F8NX5SvG0g
Message-ID: <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 12:38=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Tue, Dec 22, 2026 at 12:15=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
> > <kanchanapsridhar2026@gmail.com> wrote:
> > >
> > > On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org=
> wrote:
> > > >
> > > > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote=
:
> > > > >
> > > > > v8: Batched zswap_store() framework with compression batching
> > > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > [..]
> > > >
> > > > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.h=
igh=3D 7G, tmpfs:
> > > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> > > > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >  Kernel build            mm-unstable    v8 zswap compress        =
Gain
> > > > >  allmodconfig, -j 94      12-17-2026         batching            =
 v8
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >  real_s                       792.40             786.93         -=
0.69%
> > > > >  user_s                    45,218.93          45,223.00         +=
0.01%
> > > > >  sys_s                     19,609.18          19,056.00         -=
2.82%
> > > > >  zswpout                 308,609,490        302,862,583         -=
1.86%
> > > > >  zswpin                  149,674,096        146,199,176         -=
2.32%
> > > > >  pgmajfault              147,704,752        144,205,190         -=
2.37%
> > > > >  zswpwb                            0                  0
> > > > >  m32_zswpout                 770,122            779,214         +=
1.18%
> > > > >  m64_zswpout                 527,230            532,531         +=
1.01%
> > > > >  m128_zswpout                567,832            577,849         +=
1.76%
> > > > >  m2048_zswpout               238,916            233,277         -=
2.36%
> > > > >  mthp_swpout_fb                    0                  0
> > > > >  mthp_zswp_pct                50.26%             50.41%
> > > > >  high_events               1,509,536          1,476,912         -=
2.16%
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > > >
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > > > >  Kernel build, 94 processes: vmstats & zswap stats:
> > > > >
> > > > >                                mm-unstable      v8 zswap compress
> > > > >                                 12-17-2026               batching
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > > > >  pswpin                                  0                      0
> > > > >  pswpout                                 0                      0
> > > > >  zswpin                        149,674,096            146,199,176
> > > > >  zswpout                       308,609,490            302,862,583
> > > > >  zswpwb                                  0                      0
> > > > >  pgmajfault                    147,836,759            144,337,101
> > > > >  32kB-alloc                      3,132,638              3,131,813
> > > > >  32kB-zswpout                      770,122                779,214
> > > > >  32kB-swpout                             0                      0
> > > > >  32kB-swpout-fallback                    0                      0
> > > > >  64kB-alloc                      2,908,235              2,909,640
> > > > >  64kB-zswpout                      527,230                532,531
> > > > >  64kB-swpout                             0                      0
> > > > >  64kB-swpout-fallback                    0                      0
> > > > >  128kB-alloc                     2,581,200              2,581,140
> > > > >  128kB-zswpout                     567,832                577,849
> > > > >  128kB-swpout                            0                      0
> > > > >  128kB-swpout-fallback                   0                      0
> > > > >  2048kB-alloc                    1,564,567              1,564,578
> > > > >  2048kB-zswpout                    238,916                233,277
> > > > >  2048kB-swpout                           0                      0
> > > > >  2048kB-swpout-fallback                  0                      0
> > > > >  zswap_pool_total_size                   0                      0
> > > > >  zswap_pool_limit_hit                    0                      0
> > > > >  zswap_written_back_pages                0                      0
> > > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> > > >
> > > > I had my LLM try to reproduce these results and do a deep dive on t=
he
> > > > source of improvements, please see the report below, which makes se=
nse
> > > > to me and is inline with what I have been saying.
> > > >
> > > > TL;DR: Most kernel build improvement (which is minor, but still an
> > > > improvement) comes from patch 2, and there are minor improvements f=
rom
> > > > patch 4 that are observable via perf, but do not really move the ne=
edle
> > > > on kernel builds.
> > > >
> > > > Please send patches 1-4 (and address prior feedback on them) and dr=
op
> > > > the rest, otherwise my NAK stands. I don't plan to spend more time
> > > > discussing, reviewing or testing this series until that happens. I =
asked
> > > > for this too many times at this point.
> > > >
> > > > LLM report:
> > > >
> > > > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > > > (pinned to 96 CPUs on one NUMA node), matching the setup in the cov=
er
> > > > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.hig=
h=3D7G,
> > > > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> > > >
> > > > 1) Base vs full series (means across 8 runs each, with CoV%):
> > > >
> > > > metric        base (CoV)        full (CoV)       delta
> > > > --------------------------------------------------------
> > > > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > > > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > > > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > > > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > > > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > > > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > > > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> > > >
> > >
> > > Hi Yosry,
> > >
> > > Thanks for sharing this. A quick observation: there is a significant
> > > slowdown in base metrics, as compared to what I see. Are you fixing
> > > the CPU frequency, if so, can you share the frequency at which the
> > > cores are running?
>
> CPU frequency was not fixed. I am not sure I have access to change CPU
> frequency on the host, it appears to be firmware-managed. I am not
> sure if fixing CPU frequency would be representative of real setups.

That explains it. For performance benchmarking, the gold standard** is
to do all the following to generate reliable apples-to-apples data
comparisons
I automate this in the performance validation scripts used to generate
the data I have posted in v8 and all earlier versions:

1) Build the kernel with this added to the GRUB_CMDLINE_LINUX_DEFAULT
in /etc/default/grub:

GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.max_cstat=
e=3D1"

intel_idle.max_cstate=3D1 caps intel_idle at C1 (keeping deep C-states
like C1E/C6 disabled to eliminate wake-up latency jitter, without
falling back to idle=3Dpoll, which would waste power and risk thermal
throttling on 32-cores / 94-cores runs).

processor.max_cstate=3D1 acts as the fallback cap for acpi_idle in case
intel_idle does not bind.

2) Build 'cpupower' from source (you may have to install libpci-dev):

cd ~/gh/mm-unstable/tools/power/cpupower
make
sudo make install
cpupower frequency-info

3) I have a script "cpusetup.sh" that does this:

# Turn off Turbo boost:
echo "1" | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo > /dev/nu=
ll
echo -e "\n/sys/devices/system/cpu/intel_pstate/no_turbo =3D $(cat
/sys/devices/system/cpu/intel_pstate/no_turbo)"
# Use the "performance" scaling governor:
sudo cpupower frequency-set -g performance > /dev/null
echo -e "\n/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor =3D
$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor)"
# Fix the min/max frequency for all cores at 2.4GHz:
sudo cpupower frequency-set -d 2400000 &> /dev/null
sudo cpupower frequency-set -u 2400000 &> /dev/null

source cpusetup.sh:
/sys/devices/system/cpu/intel_pstate/no_turbo =3D 1
/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor =3D performance

I fix the CPU frequency for my runs at 2.4 GHz. The command I run for
benchmarking is:

source cpusetup.sh; sleep 60; 'cpupower frequency-info'; echo; cd
~/gh/mm-unstable; JOBS=3D94 MEMORY_HIGH=3D7G kbuild.sh

'cpupower frequency-info' should report:

analyzing CPU 70:
  driver: intel_pstate
  CPUs which run at the same hardware frequency: 70
  CPUs which need to have their frequency coordinated by software: 70
  energy performance preference: performance
  hardware limits: 800 MHz - 2.40 GHz
  available cpufreq governors: performance powersave
  current policy: frequency should be within 2.40 GHz and 2.40 GHz.
                  The governor "performance" may decide which speed to use
                  within this range.
  current CPU frequency: Unable to call hardware
  current CPU frequency: 2.40 GHz (asserted by call to kernel)
  boost state support:
    Supported: yes
    Active: no

**The LLM's recommendations:
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
Disabling Turbo Boost and locking all cores to the nominal base
frequency (2.4 GHz) eliminates clock-speed drift so that changes in
Sys Time, throughput, and bpftrace nanosecond latency reflect real
kernel differences rather than hardware power-management noise.

Why Disable Turbo Boost (no_turbo=3D1)
Eliminates thermal and power-budget (PL1/PL2) drift: Turbo frequencies
depend on package temperature and moving-window power budgets. Early
iterations run on a cooler chip and boost higher; later iterations
throttle down, inflating your CoV above 1% and skewing A/B comparisons
depending on which kernel ran first.

Prevents A/B frequency feedback loops: Turbo bins shift dynamically
with active core count and instantaneous power draw. If your patched
kernel improves concurrency or reduces lock stalls (keeping more cores
active simultaneously), the CPU can actually downclock relative to the
baseline=E2=80=94hiding real gains or making a slower kernel look artificia=
lly
faster.

Avoids SIMD/AVX frequency downclocking: Vectorized paths (e.g.,
AVX2/AVX-512 in zstd/lz4 or memory copies) trigger lower turbo
frequency licenses than scalar code, adding unpredictable per-core
clock swings during compression bursts.

Keeps time-based metrics proportional to work: Both bash Sys Time and
bpftrace @store_ns measure wall/kernel nanoseconds, not CPU cycles. If
clocks wander between 2.4 GHz and 3.5+ GHz, identical instruction
counts produce wildly different latency histograms.

Why Fix the Clock Specifically at Base Frequency (2.4 GHz)
Highest sustainable all-core clock: The rated base frequency (2.4 GHz)
is the maximum frequency the processor is guaranteed to hold
indefinitely across all cores within TDP=E2=80=94meaning even a 94-vCPU
saturation run won't hit power or thermal throttling.

Removes DVFS ramp-up lag: Even with Turbo off, letting the governor
scale between scaling_min_freq (e.g., 800 MHz) and 2.4 GHz introduces
ramp-up delays after idle gaps (between usemem phases, drop_caches
sleeps, or kbuild link bottlenecks). Setting performance (or min =3D=3D
max =3D=3D 2.4 GHz) keeps every cycle a constant 0.417 ns.

Matches intel_idle.max_cstate=3D1: Capping C-states prevents deep-sleep
wake latency, while locking the P-state prevents frequency-transition
latency.

One Caveat Worth Noting for LKML Cover Letters
CPU-to-uncore/memory ratio: Running at base clock instead of Turbo
makes cores slightly slower relative to fixed-clock subsystems (DRAM,
uncore/mesh, NVMe swap, or offloaded crypto accelerators). For pure
CPU-bound compression (zstd/lz4), relative percentage improvements
translate cleanly; for memory- or I/O-bound paths, relative CPU
speedups are slightly conservative (or slightly amplified if CPU was
the bottleneck). Stating "Turbo disabled, cores locked at 2.4 GHz base
frequency, C-states capped at C1" in your methodology section is
standard LKML best practice and gives reviewers immediate confidence
in the numbers.
