Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796315110;
	b=2UERVEuGDduOOsBKz6ef4kVFN29X0nSstJk6OAxyZqFmzqEi1l6BuoVRYZplHj08VDJL
	 BcVv6nU6+ieKk6xtxlYzy+uhSsmHLR45/P2lGHNPNL1wtOuWjbFFcZMDARgF7jq4zsiNY
	 mdFnu2dfFXt+OLHAvnodSXj90yZs463po7p8CCSzVEOt+YhyYblV/e0YnFNX23Mk55yym
	 n+10+O/Wrr4tQEyzFVhAlQ0KxIOPscbTKVhw8PDh0qO+48capf1uqPCC6YLaePcJxZ9zx
	 drrd10/5OKZjQN53WCzR2pOL8ItIxkXgtsq1AW40lX0hDfMAnGj5x/a/Cy0TjKSxxUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315110;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=z2WKWWVyz5hLcv8u4hisJXRGHfRHx2oEvM4bX1WjhZk=;
	b=qbjCSXMYhrQeSW+rnQV/k35kTSpbbLzP83GrUi5fggLe0qHdtKc8jiD2ZEbs60n8of6w
	 VfcdwoKX+raZsrMkTNvIWnWaSbAeelGTRTf9sL3KS92l3UWcFvXS0BIikdfo29d/FjKFr
	 zesGpLVl9J/MxA1zI76rB1XPRYx4Lo2b5coqS/p2zqHVxfUe/e70wcb86OVP4XrS5BNpd
	 3iqx8EIVnnNAx2ndMZ3MwXKPeT12s1DH0nkSS/ZVrF0NPoQDrVRiGHdyx+wwflF2TC2yF
	 OOUc5wrSphCvo2L0sWSTVEogLy/0IulxrdP9Xa6/I1RznSsRNbJA9wHHZqzYLhmRmCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=he72NLb5;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1376606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1376606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=he72NLb5
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FobX11504045
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 08:25:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=z2WKWWVyz5hLcv8u4hisJXRGHfRHx2oEvM4bX
	1WjhZk=; b=he72NLb5oGXsuqHdlqNKRrGc3JcKmxG3EJGMXvj3am6m7SuS8l8Vl
	la1ENOHnfIlJucPo1cjIDJg563o+IaBHaiDNQor7lgB3S9wYbGS3/oogDQxJARF1
	kq3u+DtkMPhlKORAMNgHzK+EiFDD4wGcwIs9/mvsONeRP8VUjlUAV/vtGeZI0BF2
	2y9B+0v3aSqNEQOJSR3oNA6BTwsm5DZTfNCzvXvAyzjM4oToOZvyT2Qmnmb5kN7w
	YykBJaSZRWE7kQSVzUtYakZMZQANt/iXaFgB7N6Ocu3AffJZ/9L9wfX2RxAoDdhd
	Vgo7BFZrITQpLhZiwNvAUxJf44MkrO7tw==
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbae4rqmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:08 -0800 (PST)
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5095dd1514so5471366b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315107; cv=none;
        d=google.com; s=arc-20260327;
        b=DRXpZZqmZQU9ttR71RUKMHM+6EjzMgvhX/6T32iOhf7/jztdtWBwI/u2rG1G3R/+XM
         hB5P+yfOzxhKrpA4cxC0wRsehVloeqapuC8/QIIgxlViLHaRCia/kQ1XcF/9KsdhzrXX
         H3Z3G8l/mHSqCIKoUj3XZyxlFKxjrNJXROWRz3/3Lbdcdj1qZTZEiG3b/imAf4uc8h29
         Fkxvc5I0yYx6DxLgC/tl/+TTbA0kd1+W+vaLZrV+J0WWZ/PfID6RgVDxuBx15mFTW2O3
         lqm/pYu8n/3CCIMV4X/4oX1rsU2RbaQS3JgGDiYsQo4fPtenuV1P9uYw4qkV2LXxCt5U
         cyNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=5V7FdKmCbvO+Kkx3UdG9C0JbtVLMwzElQJRAJUqpnBQ=;
        fh=95rG8vJWP1ThSydjWd7xtLK8HDc2D+2CPvD/ZxKIl5M=;
        b=Mgf7lIDWt1X0Z0Vn7I81AqdLMUVYuTER62iAR8fhwj0q6wTBJ96qU4R924q+uUPeiG
         +R7BcxxYT8AFAP4TZ6to1YA1tovqm48S3fQKnJDtp3uEBjapqP3wNmhoRol5zVM8IKBh
         Ctuo/Bd9W0Wi1509CvYEEizmu/kkwc2g7eFMLsgrKHIO/+gzV8OhOXPx4MSltKugR9Wo
         2gLfOLA+yqQZCksQjYXKaAGSnUCIow+fSGAG3pbGLDIpeeC6QwKChjGxSVBq0DoqSu8I
         AVUJ/iF8GuMSFntiFRN7TiH4dx3BM/azINwt/ObrEiCJINjIS1fXOSIJF6fbyIhnmODG
         LheQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315107; x=1796919907;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5V7FdKmCbvO+Kkx3UdG9C0JbtVLMwzElQJRAJUqpnBQ=;
        b=0I3UV95opMgJoCe0F0G2XkKeCZjYVsWJUXwfYlt8oc3xsmZ3DpbZEbi1HUa9A6WCQD
         lDbpyUdtrmPmQaaouD2FdTkOdWuP/YilRH2Uwy5owWZO8/HhXF5Hikgl8BIOyqLrmyUa
         wItP1RKo6TGgT7rV/gUPXGl9iIoqON05HD/ZrIlhBfOQpcgNbdQXDqEQwRASK0NkuquS
         61wVLfjc1unfECZGSEZQHv8Wos5jUbJahnOVM2DkwN3Ed65hsjOPhCG6ep3tDJRb4kWi
         KyGDmKVJDG3a+U3kix73CDJS4k0tJmLNdN7hixNTva1420JHolehI3WS2m8rtckO8wxe
         JyKA==
X-Forwarded-Encrypted: i=1; AL+hErGFuj5ieabfXsPkIh9UIcAM7sa9uQIeMgRaV9cqOjTfB+q+g3G3XvsPizP5mVEc1VFLAg0p8RotTJcMM20=@vger.kernel.org
X-Gm-Message-State: APuU4Z85ZBbm8q3e4Q+eERzyaPHb/9jcdmAqpZ3Q0CGAMS4oNg14QDWP
	i7+qHDC7pxuIayY3OwBZRqwP8fSI6PCYJYHMgbMezve0Iotg0lJEAmm+WLONYqmZOUwN4N8x3Tq
	uhfEqMU+LvrGBsx+QsRQqbSiUfbRfUUW2wk1NQl+YgAn6vpcRDzw3cYoovGAYF7ZQZOkUCN6Q6K
	RUDNQWAURzOl5OPtoPY6YvZeaxJdb7BbbH1Auzwac=
X-Gm-Gg: AZFdTZfw1UlwKwYofHYIJwPDgF01fY/BBRvwOnSh+9psYUaBAv5vH533HUWP01Xe2h4
	UWsbVgNu3ir8DrNCZlQE85Uzg9ZymWVZAdd7PFGLTIOtEa6i62sCUlbdGiO3WXAiuXBOlN8hqEM
	1grUcbTV/twUjavnSbYxKxrZJEVw6pwZTy2mjCm52OboUVZI+TtFuvadP/qOjwovj4UgdTGP28T
	0qOMA8Ugrr3Zj+JdA==
X-Received: by 2002:a17:907:fd15:b0:c40:9e84:942a with SMTP id a640c23a62f3a-c513aade153mr3684563766b.48.1796315106975;
        Thu, 03 Dec 2026 08:25:06 -0800 (PST)
X-Received: by 2002:a17:907:fd15:b0:c40:9e84:942a with SMTP id
 a640c23a62f3a-c513aade153mr3684561766b.48.1796315106469; Thu, 03 Dec 2026
 08:25:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
 <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
 <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
 <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com> <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
In-Reply-To: <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 17:24:55 +0100
X-Gm-Features: Aa3M54oUD1a9pbJU7nSO0xbGOWGpjezMR_UEBa2ImhBa39E0B7NfIR33Ix6Jor4
Message-ID: <CAEmasaVDN6bMR7cJw2+77joQUcA1gU+AjE33CuBbax1rOrVTfA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>, Alexandre Ghiti <alex@ghiti.fr>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EoJHPicA c=1 sm=1 tr=0 ts=6b1197e4 cx=c_pps
 a=jJvPsHQLKLf2UdvVr97r4g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=gLj_fpz3VWSGezboCLsA:9 a=QEXdDO2ut3YA:10
 a=q7aydO1c4wibL4nb3gNS:22
X-Proofpoint-ORIG-GUID: vEVi8TrBdkdBL3AiEgPKf8KKFpiuV7Ba
X-Proofpoint-GUID: vEVi8TrBdkdBL3AiEgPKf8KKFpiuV7Ba
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXwrmLMn9fDz+k
 5tCJKc4fH7hGf0OZMkFKwRYBycc3f0txmJBZxo5siM58SvflvGULsQVhS7TqxxVanuv1EboC1Z1
 gH20lj313XUjBjb0g1maXy8kwezhQQ93c4lqWb/pdCaDtTWvY9/beLoZytn+WoFAQvcxIDwkQyi
 8opSdW1DqF/V671igAva3FjWQga73OmEL9xvbt+ABeqUbtuM7z0hh8EeJsGw7NabWOOmxiKgJxU
 QIyXZvjuOmaAv8zF7uwC4nzjpjQxYztXIoR/Zrmos4/ox0g9ULFxCLua6EQHDXZj1FQyjgEsNPw
 RGrmSEMwz4OH2WqFQT0fwulb8Zbv9GIJnsx7O193udkW9gY0+vi+EAVs3M56+USaSU+cihZkNTu
 Dr+3l5YqX8cagrHM7AuqS+LD7AdL8tVRTaOmO5I7Q8J+8y18tffSgIUB/KrIxB/LGpqFUbXu5F5
 4+fBqFnXttDb00uAOxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX46BBbLC4P3AR
 IyFtzL3lkp6pOjyOv/8T60BqgG+d9lnuPDFkKgrSH3O3bGwhU+JLscDMwzFapn1oxHOtMWAgUeJ
 u1FWtbIa8SLEFiOZi+5sB8uFhL+s27I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

On Thu, Dec 3, 2026 at 5:18=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> > > > > > > > >
> > > > > > > > > I wonder if both problems can be tackled at once if we ha=
ndle this
> > > > > > > > > within the swap cache, and if the implementation would be=
 simpler.
> > > > > > > >
> > > > > > > > Porting this solution to vswap kind of gives you the generi=
c solution
> > > > > > > > that you're interested in.
> > > > > > > >
> > > > > > > > In vswap world, we add a per-swap-cluster array for the bac=
kend. So
> > > > > > > > instead of moving the shadow to the zswap tree during write=
back, we
> > > > > > > > will move the shadow to that array instead (and everything =
else in
> > > > > > > > this patch series stay the same). That is plenty generic - =
it will
> > > > > > > > work for all form of backend transfer mechanisms that rely =
on swap
> > > > > > > > cache as the synchronization point.
> > > > > > > >
> > > > > > > > (I'm not sure if we'll have enough tags in 32 bit systems t=
hough -
> > > > > > > > might have to add a type field for that setup).
> > > > > > > >
> > > > > > > > So basically, this is another reason that you kind of need =
vswap for
> > > > > > > > efficient and sound backend transfer :)
> > > > > > >
> > > > > > > I agree that vswap provides a better place for this, but I ho=
nestly
> > > > > > > don't like shoving the shadow into the zswap entry in the mea=
ntime.
> > > > > > > Would this be cleaner / more generic if it's done within the
> > > > > > > swapcache? We can always move it to vswap later as needed.
> > > > > >
> > > > > > What do you mean by "within the swap cache"? The swap table slo=
t that
> > > > > > used to hold the shadow now carries the swap cache folio, so we=
 can't
> > > > > > really store it there. I guess we can tinker with the folio's f=
ields?
> > > > > > Not sure if that's cleaner though...
> > > > >
> > > > > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > > > > specifically) until vswap lands. More motivation for landing vswa=
p :P
> > > > >
> > > >
> > > > Yes the virtual_table of vswap would be "prettier" (even though my =
llm
> > > > and I did not find an easy way to use it during writeback @Nhat).
> > > >
> > > > But as Nhat said (and unless someone has a better idea), this is the
> > > > only thing that would change with vswap, so it won't make it easier=
 to
> > > > review.
> > > >
> > > > In addition, this fix then becomes totally un-backportable to stable
> > > > releases (this bug has been present since 5.9).
> > >
> > > I am not sure if this is stable-worthy to be honest. It's a
> > > performance thing and it has been a while, so I don't think that's an
> > > issue. Perhaps it doesn't look much better on top of vswap, but I
> > > think maintaining the shadow when moving a page between swap backends
> > > at least fits better there conceptually.
> >
> > Ok, I still need to go through Chris's answers, but the plan so far is
> > to send patch 1 (I'll try to teach swapcache about writeback as you
> > mentioned earlier)
>
> Not sure if that would be strictly better, it was just an idea, and
> the hope was mainly to get rid of patch 3 -- which I now realize is
> unrelated.

It seems better at first sight, so I'm looking into it.

>
> > on its own and rebase patches 2 and 3 on top of
> > vswap for later.
>
> Thank you, and sorry if my response was disappointing.

Not at all, we are finally making progress!

Thanks again,

Alex
