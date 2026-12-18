Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797589734;
	b=tauRon1qZLONis9dclgISyygvnmmmy/A/or/DEPQkT14JDuEMQVCq9jb0eq0lFZUd7TU
	 +nJRc44oQqP+aB/QUsa/8sP8fAw5mZSxJe+PHHphvb3DsHM9y1MXBhHjwwYtP92F2GBpE
	 O66FxqPOvhm2c4OJA7T4zmOw7XTuOpKKldHZm6dv4fKrRvg0ttq5AYaXcm6oxqCoqWaN2
	 YGfWMMYpm+qdldi8erFLikZe3c0eZW3TgF70uDb948L9OYAuoifagGJP3mB3i8I38yV33
	 Em3lRFAsJ5Wu4EEMfGEzOblW1SSnaSIMMluy0CexOVM0acqBSIDQHKrpxV4JzJX4q4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589734;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=F4Z/knQQ2xOYxLPU4dVhZ3u0x1/O8emY4jldHBu44Fo=;
	b=sKaUIT/YLYmX6utXIAvlLUq48EO1XUeURyTWs50y5ekfHHXzkkIY6UbOStWc9N6pzZyv
	 80MQZEy7L2yQ3V4gOUMEW9I4z8cmzZe3Ip3Ci2EyxFYyFDpXkDSMbo34bdgFMv//yErFj
	 Ymm1xQ5+Rx8K9XtQDTtLhGeHTg2jgDjXG3atDqHJLHqCYnvA4xX7UmABcPNd7geaOmzA+
	 BNbhea+4iWaM4BpOwTijkOm0UMZadBQkfNrWx9onGAjL18yIyvF6Sqiow2PX8dk56/oeT
	 6otsELlGNqHfGHctd3sEqf1CJU4LF8jSTpDbilIA56i+Y57T1mZKUcunWEAHZkrOJjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LEF3eVDr;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E680F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E680F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LEF3eVDr
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7OvKm3056655
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:28:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=F4Z/knQQ2xOYxLPU4dVhZ3u0x1/O8emY4jldH
	Bu44Fo=; b=LEF3eVDr7DAOEZaQ7jCZZXjC5TUvgW8gdHig8Yxd0T1cvbfWWRHgP
	LvIyJA3unlbXRayF++rV7GQu5vxiE37y583qXCHOrdmaFgM/bRPkg6nP4dFmNwjA
	v35d7QsBxu/gQpQyhQGLEw8fMku49F0yLEAmSgDqPWKgCwqs/UzQAkenxA1lWA3f
	EfAlFY3za/FEkDdXwLrWkboIWtdMnOuz47TSSx19lEUZjcef1cLJ4SBTNu1+rbYJ
	MN/SD5fTN1UgCBeKYnhtGU2HYQvdbCSM14V99QhApZr/zH6M+xySfrxFAlKHslbd
	t1ZlaCXgzzfbSGJSZEP8MnwlO3/1OoFbA==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm34aty6k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:28:52 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b9095eeb5bso492629a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797589731; cv=none;
        d=google.com; s=arc-20260327;
        b=TRNRAenDdOBQrXzND0uGmBqxjnB9ZiZxBDRPOzswkPOCLvyyG3sIu18pSzZAeS4opC
         vV/xN002Yhq0RmSqeCJXH0PrX+81+T+kQ4daka8BmygwaofM3vxrIU8ZVCbvj/dcj8O2
         HR2221PO/j4FUetWZy8AwrgqBO3DGclsJgbEvwXQuEIjfC84IU9ijtMjOn7bfKV1vCua
         GoL2P2BGoZOtxD9fYykZYSWTgAnqeseEMdR3nUVzYqI2VC0vvvNE0bmR1msM4GX+CktH
         ztnKXmzbvU8K7QJz8QEV0JiOjhrAlJ3mRi0WHRFaWj7I5DZO+9Jr2JkgVpDVo0wfqVmn
         O2bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=C6r7tIu/mDWGstN2voLm9Z3uUwi02a9waNkkjC9vyVk=;
        fh=hToJ32TYG33BYmKzA+OmeFrsmdMnKBFzu5vgOMoe3uA=;
        b=rKnOshdxh7nXquQmhGRS+Zkfbu/B+FVUQ5i/UzakVZHMK9fEkz/b+8a7t3BZ88ktsx
         AE8qj/iDtofbQyiH9MtD9OZ6bXJbtV0Q1/Z9OVqVLPlLaFchi6B2OHkcKaFp+JhYspbP
         oKh1faZScKf0NcE9RHWxPnyQlgn7BieN8Zc8IrkI//N66VCio9cuKsn1lMuC39yg33W/
         S5N/VUl02qAm/HDUaoLguQxxxL+1dikc9FSNou1rT9AMffrT9gWPzHrBrKZJoCRi/3SB
         KZeRCxqLciHfTHfWqkUIJkIUfp7JQWuUut+WOIMOCEz3STl04m6xe+8/FIJ+UVyg1v48
         sPcg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589731; x=1798194531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6r7tIu/mDWGstN2voLm9Z3uUwi02a9waNkkjC9vyVk=;
        b=jeh1q4wQJhWdP7o6ZmfMnNmbFnGFkoFg5mQGLC/rEBkeLLB39EQ1brlPM+zEctcPnq
         eOX4bIvuMOfV6k+VRByTu2aymA57qQyktxMa8z+YsI1DEO6GVnwPhQbOo7GMqiRnsyb5
         mn5ES5EgGnPhhNrWtIq3u05e5ZHcAd1dT5qkbFiNoJGOkOAWTlrnlCPLrNnwAMwKui2P
         au66/Q2QpSPHUQ07HNVAqXLvcpqlWNdHl/CC9JICetgjMPmySKUazevFn48+cffwIS80
         NNxvxdgw5QfaowzK4/GQl87MFDACJLd00eHSO9ZdCUXF7dLJVNG7L30MpWDpBn0JRFMP
         SPyA==
X-Forwarded-Encrypted: i=1; AL+hErE/hejyxIVQC0BM1J7/uCZY45kCbYbcGDtzWY5FQiMmJ8egJ1aCGcAx5S8PPNK/xayfEBXNF7W3kHedK30=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5faBNqIxDM/6kMX83+qPcSfskUXsiQ8EAiywn+0yAXG5WX7HL
	cXLJQ71WeR0w+VawYOp8szThqBf7wnTdNNmat5UMU9i74GAvqM0hUGZJ1Co69KE7DtzIq+FaaJf
	NyTmA167/Tsy13Z9qWJm8303xcdxu7kMOhtvFn4h+gpQNwjbtH0o2Ybcb4DZrMMuifp0M09iKDN
	te6D5Mm9bdA+avY90LMukdWF2Wz4dJIShAHtnKERg=
X-Gm-Gg: AZFdTZdBQbhaeGAG8CmzbHprAE5B5MnOKFzJ+xeG/cPTMbMhaKGYCb1tAutCVQVUBrl
	VLt9qT5Ja+HhqQVBLhkL1gKq9arBPnFJJQ8ppg3VSdxr2qFiJkPicfM8bYzzSPmypSwtihcbfxQ
	mHh/xHp1cLk2yfdlIWRMtMRbnu2FUpmbxK+x2J91sNhs0OA0icppUli6CXwFT/5J5tf5T3B/rJr
	nqVkjXqHkhmjYwfnDNrKYkjlMZP
X-Received: by 2002:a05:6402:f11:b0:6bb:20b8:3c4d with SMTP id 4fb4d7f45d1cf-6ca936205aemr2947517a12.5.1797589731318;
        Fri, 18 Dec 2026 02:28:51 -0800 (PST)
X-Received: by 2002:a05:6402:f11:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6ca936205aemr2947484a12.5.1797589730341; Fri, 18 Dec 2026
 02:28:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev> <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
In-Reply-To: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 18 Dec 2026 11:28:39 +0100
X-Gm-Features: Aa3M54oBlLC9RAeOqeeCUpWF8WHxPY1gYIHCNNk8bxbR_jT-1YWaLD16yPzr_f0
Message-ID: <CAEmasaUoiW-s24+pJsXqLsN+P=tWkk8rFPKO7rkVPXuo2fntWw@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
        kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
        baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
        alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: B7J1pRg7OBIj0351Fu1uW2V_9SPXFBDP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX7XoqTyy+ayTE
 tmbw2yp+OW+n6I4k9xFvfMBJEqWJ27ScBEgoZrHyi051N0e4wb3tTGTISa4bOs8loWkfQWhYItV
 aaz51WImUt1INp3viIxBjjEvaT5xm0JQ64LB+1FmyTnjpo1MJakPLMNSneca7P4XwOVgRCbV+18
 9v8vGnNH165LEVpEE3SspDRqfcaToBeADIAG+iC9e8vEcXzjHLaQvF/n58xww9TSXK79g+lIiOZ
 zML3aZ+CjqVJUtnNsRIaRUubj9GR3197PZ2taS0DMuiREtOHEBuPd5AOXe7uN5W3zZzz3e7b++J
 C/w5QGKV1ryUrXEsIaW3LAcD4IWCZSjIt/t1om7jXasfSeHMvHugD2Ur64bpXC1USFg3uK3ZCGl
 UteA4Tf0sviWdkLegSbSDUtOPr5HxeqJfY1qa6eksM4D9TyAzCHWLott/nvNLX8FVJzyqI9otBZ
 c6pEUB5YLL7roHiBkng==
X-Proofpoint-GUID: B7J1pRg7OBIj0351Fu1uW2V_9SPXFBDP
X-Authority-Analysis: v=2.4 cv=Vou2kO2n c=1 sm=1 tr=0 ts=6b250ae5 cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=03ozwUkBphtHgyqjj1sw:22
 a=VwQbUJbxAAAA:8 a=lnHyWSekbd9dvJqrBoQA:9 a=QEXdDO2ut3YA:10
 a=VzYV69SsQLkmnS9OQLw-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX6yH3qT+a9BZ+
 ULKfspcvRh0Fxsbe2M+p7IxWKOxif0ELzo88hV6jnNOdHqdeeSUvdEAgMXrbF9+zWZs13npF87V
 2x/aHia9hXn2Gx8rnWRh/cdTpQ3xH/Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01

Hi Yosry,

On Thu, Dec 17, 2026 at 9:49=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> > >> +/**
> > >> + * folio_swap_to_device_likely - check if a folio likely goes to th=
e swap device
> > >> + * @folio: folio about to be swapped out
> > >> + *
> > >> + * This is a hint: zswap_store() can still store or reject the foli=
o for
> > >> + * other reasons.
> > >> + *
> > >> + * Context: @folio must be locked. Does not sleep.
> > >> + * Return: true if zswap is disabled, or if writeback is enabled fo=
r the
> > >> + * folio's cgroup and the zswap pool is full, the zswap shrinker is=
 enabled,
> > >> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> > >> + */
> > >> +bool folio_swap_to_device_likely(const struct folio *folio)
> > >> +{
> > >> +       struct mem_cgroup *memcg;
> > >> +       bool ret;
> > >> +
> > >> +       if (!zswap_enabled)
> > >> +               return true;
> > >> +
> > >> +       rcu_read_lock();
> > >> +       memcg =3D folio_memcg(folio);
> > >> +       ret =3D (READ_ONCE(zswap_pool_reached_full) ||
> > >> +              READ_ONCE(zswap_shrinker_enabled) ||
> > >
> > > Both of these can be checked before holding the RCU lock, and we can
> > > use guard(rcu)() to avoid the temp variable.
> >
> > Thanks! will do in next revision, the two flags will go in a local vari=
able
> > so they are read before the lock.
>
> I didn't realize you were combining this with writeback being enabled,
> I don't think we should move them before the RCU lock in this case.
>
> > > But why are we checking zswap_shrinker_enabled? The zswap shrinker
> > > won't writeback folios in a memcg with writeback enabled, so why not
> > > just mem_cgroup_zswap_writeback_enabled()?
> > >
> > > If the idea is that writeback being enabled on its own is not enough
> > > to make writeback likely, then we would want to check
> > > zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
> > > am not sure what's the intention here.
> >
> >
> > It's the second. memory.zswap.writeback defaults to 1, so checking it
> > alone would keep free-first almost everywhere, including on the host
> > in the commit message, whose workload has writeback enabled but runs
> > with the zswap shrinker disabled, and writes nothing to the device.
> >
> > The expression already is mem_cgroup_zswap_writeback_enabled() && (a
> > way for the folio to reach the device): the shrinker writes it back,
> > or zswap_store() rejects it because the pool is full or
> > memory.zswap.max is 0. The shrinker part comes from Alexandre's
> > numbers [1]: with the shrinker writing back most stored pages,
> > nonfull-first cost his mysql test 3% of throughput under iocost.
>
> Ack, sorry I misread it. On a separate note, I think the shrinker
> might be too aggressive.
>
> >
> > The way I wrote it hides that, so I'll check writeback first:
> >
> >         shrinker_or_full =3D READ_ONCE(zswap_shrinker_enabled) ||
> >                            READ_ONCE(zswap_pool_reached_full);
> >
> >         guard(rcu)();
> >         memcg =3D folio_memcg(folio);
> >         if (!mem_cgroup_zswap_writeback_enabled(memcg))
> >                 return false;
> >
> >         return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);
>
> As I mentioned above, it's probably not with the local variable.
>
> >
> > >
> > > zswap_pool_reached_full is transient, unlike the rest of the items we
> > > check here. It could be a sign that zswap is heavily used, and even if
> > > it goes below the limit it may hit it again soon, but it's all very
> > > hand wavy tbh.
> > >
> >
> > It's transient, but while it's set zswap_store() rejects every folio
> > until usage drops to the accept threshold, so those folios go to the
> > device at swapout, and shrink_worker writes back stored entries at the
> > same time. The flag can stay set after usage drops, but only until the
> > next store rechecks it. In a VM with the pool always full, a cgroup
> > writing 192M to swap needed 244 write requests with free-first and
> > 19,623 without this check. With a small pool that fills and drains,
> > the check removed a third to a half of the extra requests.
>
> But do we often hit the pool limit in practice? I wonder if we should
> just only check the shrinker.
>
> >
> > > I am generally not a big fan of this heuristic, but IIUC this is just
> > > temporary until vswap lands, so it's probably fine, as long as we come
> > > up with something reasonable and not too tailed for a specific
> > > situation.
> >
> > Yes, it's meant to hold until vswap. Once that lands, we won't need
> > this.
> >
> > Until then, hosts that only use zswap regress memory usage as soon as
> > they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> > increased memory usage of ~180M without this patch within 2 hours
> > of running one of Meta's big workloads.
>
> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
> sure how people would feel about that.

 Before 9a42aed48421, any swap device used the free-first allocation
scheme, so reverting both would not help Usama.

 And reverting 2ec6ad932675 alone would bring back nonfull-first on
every device which, combined with 3cedb745d354 (freeing the slot on
exclusive write faults), would restore the regression I observed on
NVMe devices.

Thanks,

Alex
