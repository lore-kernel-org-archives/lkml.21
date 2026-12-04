Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427960;
	b=zhNfUy33Z+LErbUI/1W1+3hWbZETC9AZmLNc+nUQuPIlwZVEsATfZRnesoVnmolJdNAB
	 wshnYk9/WT0E2j7XJNTeXFa92B0GIFVIKtjenudOK1PBRg5tWQPkVkJ40yMgfkxapzIxM
	 K+p6uefM94pHQcq0oXWqZgZIRVuSuoeBaBTuoCQj6I32QBd6T6C6Mqd+BXAaRSlK13hsj
	 eXx1ghqlb5oXZSqk3KpQ0loRqGX19qFn0IuLT8GfoQip+GNk7mTbsNeN6fFGABwl3FizM
	 6sXkJ10DzEvWRTGcCILoVEVIzGsZWtpDxL0b35B6GzSW/1jIQ5SqxJ99KnwL3K3JYlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
	b=zayMtim6I2LB1hk9XwLaDHgO1FlSjUoKELnSvEXGlzmX4yLnjkEnhMKxXJfuYfw9b1SY
	 wxmE4t9pHc98H/HKUHZKFLwbIiwz+WHwxSmopaqJ0tHjxp2XrCDpZ/wegwiECC8V8Y4GG
	 6FCx5moAOntosd3pusV6Et/WVbUutDFOcfwtcOa2gZzzFHpTwaZkNPdUNoZCxU96xUWM0
	 zszzBULyEYASBsp4tIiflPK/nB9m6FnNvson/QPrzcNXL5vsT+QHOTEiOudqbDJ1iNizm
	 5biEJaiu7Zm/tQ5MDCcB8J9JGX6YRhVC2Wok2oxon8ODxPH8GoBlSGgeNmHJe0xiJHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43937606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43937606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=HAKYsxLm
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4NB6VV350311
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 15:45:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=AUXe1Kkief6
	3E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=; b=HAKYsxLmOJM79jNzRy4Wwb1Wwyf
	XVCVFh+ntKq9dqbNKtrZEEZqv3YWo2uA1dhPt5UchFWXxYnmmxnAvRHnlE8ugitC
	9FQY1llVjSLqN1n9Yd7ezWQhkTc+f+z8bgVfeSKxa68NlaTHBqQ/qi5eF/6d9zvw
	Swd+IkuktCSQBoNlKA5rDYDChFvj/PYjTW4g4G0JSGviDrBYd4FeG4bXtjmScAjQ
	NDC9mRb99DmAuzJoAe88whiCNHTUfFUEVlNJTFur2nPAwaeKWQyIglXafRWC9UQd
	Z7lVo59Drl/8S8F2uYz5jYUkg9m6EmUzScICCMb0PI2VQJuHgvvnRpkNTaw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tpsrf1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:45:59 -0800 (PST)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b647bbf87aso998254b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 15:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796427958; cv=none;
        d=google.com; s=arc-20260327;
        b=X/REPpoWCMqudNvjHFIzq5mh0hSEJO/LxG9SRrxKz8icdH8z5f5hJN1Q/ZaeANUhKI
         OH9ykpuBo+1vTRk27/gcTeXQl+M62BiKqkKHzWVxL4V815z76/o/t5kv9w7Nf9SKSZri
         JcVfAl/FEvwjK0TAFEzIdX2zRe+J7csLHB70OSfMBv6a6EQRmI2lZLXHpTb2/HxpWCxn
         wzjPo06iYjGzsEGInD038rXfvztwfF/olGYDBbqHsu/xHcfZLUU0xmdbOyUFa2SbP2c8
         Scb+yO+DvWhyMm2QVj34y2DZxl+LLok3BXrak6oNOOVfi07QDAuOmUGRcWeX+8iXjyrP
         53QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        fh=xCFlAuz3KmK7jJPixpEgPTAS7UIxqReY3LpVOuTgPhI=;
        b=cniWAO0kRKXmDDmyL9b1vbFm1XZJWojIBWfm+0dA8NV/y+nYxcO90luzXaOXflE6xK
         WNVXrG6YZsyMiInfdoOlMoK3Nzj87/SA9aQPTa922ISdu6LmcOgfRrrOso0azL2d6Cl7
         GrqiXQ6m6XbqFWDuei1Z/z7HvNQ355yqyfMBZFK0hR5Yw3b3fz2m7ebQlVmk+N97SoJE
         zsNko6UDCVZAjqlajhjycJm74Tq+N/py+QyNKOkhqLd9HTvoPc3u4eqv8KdrgBtAvhc+
         stlIyNqjAA2QNTpOXiLwsC8xFz7N/hTibn+uxoadOPvT3BsTIIiOhVj40FQK8bus86wF
         lQSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427958; x=1797032758;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AUXe1Kkief63E/7rbRRgZwjRRRy6HX841xDkEmL5XZE=;
        b=EWKPAwW/N0rAyFeRSI4wfat1VBkYInKuM5MPAyQS9ngkt9lJN+eurxv7FxBbL5tOoN
         pWk0ERUirm1GRQOM3PSna3YwHV0S64CpN3wrk87R7KetlRMMC3zmR06zLA7jw9TAx9Q9
         Bt6DeuWR8DKDzvoY2g7zbbpNBTmRTD7RMIK4IzxsVHa7yDpxcT8+/aZYRjZnMi+rvfc7
         AAe9HsiBGPe9CnTOWpjIpWijnUmRsRDerOxuvAZwlDgJrv7lb1h/6Me75AWFOxyjMvB+
         +l3r75Q4yv8Bv0la0kQ93e0OyhN6TwIbQg9f9dcyp5ztjnlc6165U5LA6feOyRyfSpYJ
         LH9A==
X-Forwarded-Encrypted: i=1; AL+hErE9R35vPIi1W9IyP8HHLnEb0XyQ6RlPJj3V0vuERSveTWOzn8I4AlBXRKElz+iUzRxyCyui/E8V3eU1sAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiqN1d27Nry7EXqMsV4Ym8g9jCxrDatfCKYmawicuR/xH+aIQE
	U05LtuEICgJPVxtgm2EKk49Y9VQzrxWMcjoPQ7xlvCCaoPAXAmIIIF3m/vhnpYlB35NGQBrfGKz
	fJQg042mCXieZ9UINji6vMAWpCXyKiLtBSTZWV20p+yUu7Ms7YTD1a36ct5OaOvsV0s41IJpntQ
	RL8I+y77A+q2yqGoOjS4N+FUhb0+stV3GgweEf/rU=
X-Gm-Gg: AZFdTZdIpM6qqDzvjYln4QuKnvzLdSomJA+ucmVZYR4hgTOkOXVC7/84NDivp6i0hEr
	pHZ/YGurxL6lkuIxQ9YSgZBkWzR8frPx9Ec8aUYU6tDToOEbh/lDBFNgUfM8c98RF+KgKhfzQVA
	XY3CC/S1mdTAZW8/sreVMJnnMdz8RJHpdmHJwv6xmQMUMpT5pGba8X7LG4ELCwzpcy37ZMy9rMf
	H8lg2iaeDogzcngp9LdCLn4u9PDPfh0o5ygCLSaan9mU2V8Oto=
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr2692734a91.14.1796427957739;
        Fri, 04 Dec 2026 15:45:57 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id
 98e67ed59e1d1-3b5e061c180mr2692689a91.14.1796427957224; Fri, 04 Dec 2026
 15:45:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <20261124221758.3230929-7-toddfreed@meta.com>
 <871p87iojw.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p87iojw.fsf@all.your.base.are.belong.to.us>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Fri, 4 Dec 2026 15:45:46 -0800
X-Gm-Features: Aa3M54oRyg23rPAwpKjCMwP9dE8sc_ZTdz2-0zZzfTWYJ05s5tkdWn6pqkqc9zE
Message-ID: <CADh2yMzq1KdtsTUx5HczsnigZnu2ag9mLPRFp2fW80EaH5wKyw@mail.gmail.com>
Subject: Re: [PATCH net-next v3 06/12] net/sched: add act_psp for psp
 transport mode
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Matthieu Baerts <matttbe@kernel.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: tNy5b6bX1oukzUIcVWzbu3VR7t7bu9E8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfX3DdbPK8jRANJ
 vNhZFb6h1MZEt+QQjvv4hNlPbymeMTdjVbtwwFfipgXfK8ObN0JIR88ivXHQG30k8IPqFAmiC42
 ZueUDGbAoNI0yVq4y0xW0U01SVDmJbA=
X-Authority-Analysis: v=2.4 cv=MtzHeGae c=1 sm=1 tr=0 ts=6b1350b7 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=o9-aMwXUQpbz1PAJKCMA:9 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: tNy5b6bX1oukzUIcVWzbu3VR7t7bu9E8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA5NCBTYWx0ZWRfXy2BTy11EUhkb
 7o5Fc/rECSaHpnwB0bT0KIr9M2dFlsf+hHLtclza/FMkwHa+LP9VGqiQmYaM/tTJIQBj4HAIaE8
 yThJ/jIBdKh0K+pWjDHGcLk1J1mWr6RvANkW3cRidurPDN8pUtgAX+9y1SCXnv5r+aHszwZeWii
 +nKVPJJSurggtwDVSj2mf+ws+mcNZc71MYod81CnqdYZSKHwr5jx3AMuhqfRnJA28rB9qbEBBns
 2vWetAO76Jbx5HH4EZKCr0E238vUJKJhPp2o0+uQVTfJs5XKG0IuKKxN2LCsQ6urMSEGhi2c+Ll
 s1yXQ5kyBIVLYZrbcQ/9PLhS1vXLxv+3fpK5/GFgwIJEFfg+w+UGdN7SXE/f9ttXtNVqy0ev0di
 RU7bsmNFNeRN/QsmyurmTHSif5EFN7sHewj/2ovqpNZfVl7nIUNjpp1ikD67GhqDHxp+FJ/u3p8
 HcEmQ907WO9bKovx4+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

> > +             if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             if (unlikely(!tcf_psp_set_transport_header(skb)))
> > +                     return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> > +             skb_dst_drop(skb);
> > +             skb_dst_set(skb, dst_clone(&params->md->dst));
>
> I'll continue my perf questions! dst_clone() -- potential contention
> point/cacheline ping-pong for multiple cores sharing the assoc?

Yeah, definitely.

I implemented a percpu METADATA_PSP dst, and it shows a substantial perf boost.
Measured this on x86_64 with CX7, with 32 threads sending 64 byte UDP, each
thread matched by its own flower filter:

                                       v3 (shared dst)   percpu dst
  all filters use one encap action        10.6 Mpps       14.0 Mpps
  each filter has its own encap action    14.0 Mpps

perf shows the time in the dst refcount: dst_release() at Tx completion,
and around the action call in tcf_classify().

In v4 I'll have the action keep one METADATA_PSP dst per possible CPU.

Each dst is 256 bytes, and with a lot of cores and a lot of rules, that
can eat up quite a bit of memory.

I'll note that, as is noted in the docs, PSP is primarily intended for
use with hardware offload. With hardware offload (coming in the next
series), and skip_sw, these dsts won't be allocated at all.

But for the sw use case the percpu dst's are the right trade-off.

-Todd
