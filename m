Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798732692;
	b=NyX2oLe65AYjpezeqtaEW8svnEHIu+bx0dIFuR/9r4kbjScdUfPJlqpqMJppJOPpwTpr
	 Qahg7FX7C9S405AcyXaz3my3Dp0+vsIV51ksrEUvo/YN7e++1VsxoHXnVHgLUTy8tzzKl
	 0f0z0C8f3UqfOgTZcVV9ixBPOyMhvsF0EDUkUpM2A6YLq73nzRD3pDo0GeVmWPQt3u2cC
	 YHq4YbVnDSmRR+y9nnj1nVrh3QS1lbhrgRik/PbPBcyfw/SSvnwaiJMeSJtNxE+YImtZJ
	 XE4S3GrtgEGW1W3iFip/KR5TMSXn8ELO0b9kIhjx/P/ZMQSLXCciL+ta9fkAHVV/Beg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=YWVkJvmHcmOX3JGPv9fgYqr/iuKEEdgFQxMCclhQuCE=;
	b=B1OymXnJ/98pYD0UYy/Gzx22Pr37pEmg5MTJrZGjhGt2+0PNbrEfpM7XO+ei+01WxszG
	 EPyPGN1Z8zs35sMInchn4HaJGJUXR8O15+eQM3vjKvo8NTgoS5a3cEbEA56TxUe6vXOP1
	 yW64CgG6oyMm6uVRBw42ONfoGdhK/gk0Fw5tv7BvMGFpC7nOIIAp7KNyNHPifSlxgD4fX
	 eUvFHcgpw4ctJEOfwD/DfRdaoCpnNi3ZyYWXIiIc8Jh8No/OBvqvtqjdOjWvP28O4QvuH
	 vRQk0Td/yH9d5Pw5t4apHBLD1gAQMHDjh+1F8T44fZhA/NKnXbzcKkMkJiLcyawRW8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B726606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B726606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=hVUjJbZp
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BVCiDYX2070324
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:58:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YWVkJvmHcmOX3JGPv9fgYqr/iuKEEdgFQxMCc
	lhQuCE=; b=hVUjJbZpIXTAxS77PpyarLPT8t+TPdhywKlAVmUsLGyP27sHVV9sZ
	IO3jTpEIUv3+i0pYBByURSp4j/9cXH/6fggiQkJABR6syETgBtaI3TGy/HiOpcUV
	FfQbnJ500zIjIedzdpBpoYXOStmzgR6PkzDeCMzAelQPii7GFYAfIAp38tTwITfa
	eEDtlPzAjm0XsxzuyLQQuFrppfJxLVyBiN+qe8xmVxEYCN6JVKSJv1WtdD1dbu4S
	BEaB6IlBuwFs2cRrL1YeQWMgYpYC//rdNLxo94TPREtIvpGzCkR8ITscX3YNU4yb
	62NhVKKPKKPHclhuk2G1fy+q7MzMhqtxQ==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jvpmmys8p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:58:10 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6df91c74283so1847388a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:58:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798732689; cv=none;
        d=google.com; s=arc-20260327;
        b=qm1TZjrdFyjjK6JKTUOqMDZszcKq9oXGvWT6CsOVW+mOOtZKu2ZDsiAmPZ4oI/pFNB
         QdgMmoSxbTJvfxFtdK5HAZ0/XVuIioEADtS682EdWWWGWKm4y5TNTsEpoiraD8Od4F1T
         WcU2OmIWrN8Rq2Sp3paJFBm/l+wVLX6mSqXLcHE0OV9VsYS8RpYpXLtNDteqVVekfZ1N
         SXKYAs3ERskyr3icWayGSFdSpadnMgoE9h+AoZ4zTFRUsT3Z1CZxM1PFdPkDUmkmg0ds
         8AsHkIc10TrnaqkmExwt9tI6XVQ/eGZFyxCzU13qM1mbhWuFyaVvWJoMQ9QlZ18ZwwZ0
         gEAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=Nq0c1wOMnH+JR+OyDDSn1DaLNNppDSOTA7Iuf1E+bL0=;
        fh=33wIzRmItiQdWzP7KGrZw/29D/tzOtV8rjz97JQktSE=;
        b=XunpUQOSQDfwRr8Ja38MreOSmUO7XcgAaW2xoTpRv21TFLruVi/j/B2a66AWJ0QCE0
         HYE+3iybFxads3ygfw8Tysoxsk+HF9rjxnkHCfcvajAwAn8ZUq8X4cIw/HAG7tWW9VZc
         +z/w+WW/euYD0nCh1aUaIz3PnQsnYPu0XH2MxyYQPrBPfyLiDUnnLaHJAFA9KB9p8235
         jhRNErhHeeI6vwyryw/J4loHzCP0S4VF4ellfXEcG4KJwYxPwqnWFpv6F4HY4mnb6/oU
         t9nZt4DZ/Bm+z7WS5n3Tge+Hj2NzMoSDkDXX1B0YLIP1XONfzPxSiHqGY7i4PNeAQG3e
         IhCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732689; x=1799337489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nq0c1wOMnH+JR+OyDDSn1DaLNNppDSOTA7Iuf1E+bL0=;
        b=zKlafQh00ZukDu8p8A0hNePEDbpN67kBQYWrXVwkzyPScJYtLoPIoiPrmsTE1RjFtk
         RlcT2wVmHVvH9Ub+LiO4UT3rr6sniXAqY8XyUIU9m4726t6nlzy6Io1fmWEqriA+VXAa
         VxgcpeFgE4H5LjQAqZrcYDkzJII3z52OvTUfbF9BKj3wHtdm0evLwkWjr7sCzT/AFXDc
         DUuZ9NmwFDJhn2A5KA8AGfWp1jwm9mL1JMOJs5ep1TiUFjNCNOFB13TDmDpQ2cYifB/Z
         NwDi5wQIn21+/jHveja+HwoD795e7gsmmWSj0i+rAuvm5RBs46Iwny7odl4oxvVHoLT8
         IuIw==
X-Forwarded-Encrypted: i=1; AL+hErG6F3bP2EdrdTQTNBtG2CrWQM4uMZZ30SQ0aWVWPQ1MVTVb6QOwUYzZ1Q9VLcFE50+gwXbdYQjUcXolWPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXqB/aGOcZ0bZyo+UB4dsY9ceDDBUfgrQyHv5wxujKcmP8a+YN
	j7HsIvrJn/LSRZoKHu+nCc2Z3Uhxh/uRglA2YWfnEQu8uK/mmfrsvXpUISRBJ2G2vUOYOqTered
	ue9WFabVeZ7XydcAUDwLzaOkgKW7gLpd42RJO8y3gzqiExclHJIsbEP532WZ3ug6dfeUnfP0kg7
	Ks8UsLMOErX42ikmf1nfts7jjPzRaP+Q+NXx31+BE=
X-Gm-Gg: AZFdTZdu8elB/iqxIFqO4rLBu6ZO7qtKSVQhl5apiFuYtxzc8PWQ4YqQw+FhapdDnMN
	dRV7cTw5Yypi/3UrFRJfQQgHaSyN15XWQJCDZTzBwlBJgjHMWSja4zFHAfRNm7WnU5L24mHt/c4
	/PlzZtb+U+hS2w/eA5klVZXJeot2Bi6E2wIO1X28Bxnwp+RUcIyslAX18k+H0mFby/743saHjf/
	iZ+eSvvmCrs8WCVPTdYk/fxove8
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id 4fb4d7f45d1cf-6d2fef25f75mr15398351a12.15.1798732689528;
        Thu, 31 Dec 2026 07:58:09 -0800 (PST)
X-Received: by 2002:a05:6402:510e:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6d2fef25f75mr15398336a12.15.1798732689140; Thu, 31 Dec 2026
 07:58:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
 <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com> <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPqxHz7mrt-WaPZBWc+wwk2ip+aG1oGh_j=5HnjZuot3g@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 31 Dec 2026 16:57:57 +0100
X-Gm-Features: Aa3M54qvvqbFyldPlZsoszNSuNFDCFeLqFafzZQqp5fjoSVRewNhmfUwJ5I5LAs
Message-ID: <CAEmasaUKAkV4R1VSfoC2qjzrqmwj-ZVhv+bSbaW=pVbvprgdCA@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Joanne Koong <joannelkoong@gmail.com>,
        =?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
        Hao Jia <jiahao.kernel@gmail.com>,
        "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
        Cai Xinchen <caixinchen1@huawei.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: atR02PHbTLIOgdA6WwYl1uHYUIXUkPBV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MyBTYWx0ZWRfX7X3E4Ns6txHf
 tU6QR+KCRU5+QId6f+ppWlcENRns15sPvQEzlJ1qI+vYCbu3+NZ5PtbUHI3vQpKtM2TMkw6vHq/
 FdJSdAR4RGT+n7mgNqaqS9L7NRcfivzvXSoCajovdknk9Dbdsug50R4yPh10T1XpRweIe+Iouhq
 HZvWEmtyfTjyIx52veIaxwdE5Zt1OqJwtMx5EFV9dDDtDXrwp/Y6/WUqDCklNDo+2DiPtgNQxU1
 PzzQY0Epetz9+Tpmhmi61gcFcrbnD+OrIteBPXWhsXSYJt/S9KRz/spzSAWY4yGBlz2cfaGdBOJ
 LugHc83OwtprDe0UDloBWlh+nnRAOJPQFKro8xbL9bzSaOwRbAiAvGQXyh0ur53cm/5p64WuzYt
 CdKJBUw8H+7PCwW5HncaFfRCySd/pZz0gexarUGXXxb4AtjOofG94qr87MlVU2wg9wic/Tom9K5
 nQ2Pfr8ixAIYXwl/Faw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MyBTYWx0ZWRfX188vXjNSg8U5
 sDl7ySiMfzP/Fr0xZ6s7AB2jKcjLfR85jBvCAIsookWTWk2Zugu5282O0EfXgpS215j1CGTq4RI
 AOssqhRrtTpXbbi5/5gE8llvAVRIyPM=
X-Authority-Analysis: v=2.4 cv=VvK2kO2n c=1 sm=1 tr=0 ts=6b367b92 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=FF_vu5OE-_R-ZEyj:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=qJXvwJvqix9kEBbCDKkA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: atR02PHbTLIOgdA6WwYl1uHYUIXUkPBV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01

Hi Yosry,

On Wed, Dec 30, 2026 at 4:50=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> >   I'm wondering if synchronous writeback in the store path is the
> > right thing to do:
> >
> >   - it adds latency in the reclaim path
> >   - it cannot guarantee the number of entries being written back which
> > leads to a lot of rejected stores (LRU inversion)
> >   - it only makes room for the current store, so usage stays at the
> > limit and every following store pays again
> >
> >   In addition, global limit handling is not synchronous: it starts a
> > worker when the pool is full which writes back until the pool
> >   reaches 90% usage.
> >
> >   I tried a solution that triggers an asynchronous worker in
> > zswap_store() either at global limit thresholds (global-like) or at
> > 90%
> >   usage down to 75% (early start), here are the results on some
> > synthetic workload:
> >
> >   0% THP                     v2     global-like   early start
> >     stores at limit         226k         695k           562
> >     rejected stores         100k         695k           562
> >     time at limit          26.3s           0s            0s
> >     alloc mean            10.0ms        5.6ms         5.9ms
> >     reads/s                 2956         3550          3474
> >     pages bypassing zswap   2.7%          16%            0%
> >     zswap peak              128M         128M          119M
> >
> >   30% THP                    v2     global-like   early start
> >     stores at limit         171k         482k             0
> >     rejected stores        82.4k         482k             0
> >     time at limit          20.6s           0s            0s
> >     alloc mean             7.9ms        4.2ms         4.4ms
> >     reads/s                 2935         3233          3202
> >     pages bypassing zswap   4.0%          17%            0%
> >     zswap peak              129M         129M          117M
> >
> >   100% THP                   v2     global-like   early start
> >     stores at limit        30.4k        19.5k           105
> >     rejected stores        27.2k        19.5k           105
> >     time at limit           1.1s           0s            0s
> >     alloc mean             1.5ms        1.6ms         2.1ms
> >     reads/s                 4124         4007          4056
> >     pages bypassing zswap    79%          53%            1%
> >     zswap peak              129M         129M          128M
> >
> >   Both worker versions have better allocation latency (except with
> > 100% THP) and better or similar throughput, but only the early start
> > has almost no LRU inversion.
> >
> >   What do you think?
>
> I thought about unifying writeback due to the limit a few times, but I
> wasn't quite sure this is what we want to do, mainly for two reasons:
>
> 1. The global limit requires a single global work for writeback, how
> do you handle that for the memcg limit? Do you spawn a worker for
> every store that hits the limit? or for every memcg? It seems like we
> can end up queuing a lot of async work and I am not sure what the
> ramifications are. Maybe it's fine, maybe we'll need a dedicated
> workqueue, I didn't look into it.
>
> One idea I had is to keep the single global work, and have it handle
> both global and memcg limits. It will need to either iterate all
> memcgs to find the ones that need writeback, or we'd add a list of
> memcgs that hit their limits?

In my implementation, each memcg has a single work item, queued on the
zswap-shrink workqueue like the global one. That could be improved if
needed I guess.

>
> 2. Synchronous writeback is the right thing to do for the store that
> hits the limit, right? If we fully rely on background writeback, then
> any store hitting the limit gets rejected, which also causes an LRU
> inversion.
>

In the results I shared, we can see that synchronous writeback rejects
most 4K pages, only the background purge prevents this.

> Aside from that, I don't mind the early start part, I actually also
> thought about using the same acceptance threshold mechanism for the
> memcg limit. But the overlap with what the shrinker does is getting
> larger, isn't the shrinker more-or-less doing proactive (or "early
> start" writeback)?  Maybe we should improve the shrinker and turn it
> on by default instead of relying on handling the limit in the store
> path?
>
> (I haven't played around with the shrinker myself, but some numbers I
> have seen on the list make me wonder if it always does the right
> thing)

Good point! I'm working on fixing some issues with the shrinker which
prevent its internal deployment [1][2]. We may also need to improve
the shrinker so that it handles the memory.zswap.max limit. However, I
don't know if some workloads might suffer from the shrinker
writebacks, we'll need some time to check that.

Thanks,

Alex

[1] https://lore.kernel.org/r/20260928081900.4187482-1-alex@ghiti.fr
[2] https://lore.kernel.org/r/20261209081416.1152860-1-alex@ghiti.fr
