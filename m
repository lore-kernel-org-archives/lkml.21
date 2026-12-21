Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797821169;
	b=HXDshMbKg1B2T55PKcVLwB+Kt2fCzAZI1cdJouihqyK3198DbMhizWHo9pXy3EgrmMg5
	 wVPuffvBT5FJOvY2m1/GYglaNYma9jixlb6rKDaGKc3+XzWebrEPNKQz7gZ/xVoyxFqEQ
	 dvjiiPY1+z8hkOWBjolM0poNq+jghAZ7iqlTco0Y2gRe+qf9wQlvwQHvKQuyjGYCtD0Ga
	 tHMZWa4agt03XJGIpYqw+l8+9BzvxH335aMWckmr4UzbMHswG7e3DDJUMe8RufkCXFBOb
	 f2Bc1wuR91bnuydkL+vYw0jGqsPmAHb2wwJWMXyBm5Lez0O4SiDkBkyv3/swWYRPJag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
	b=p2eOFCTFG9yL7Bbvy65NT98WA/8R40KPGyxrfhLZXcjwXx3a6KW0Yude3wQpOqtfeVri
	 Cae3BMluGEiuVXn1Pe91CHM4ysRrxsThFfG6jPy6SX9JiDPr0A5PUJQDt8CGLMboij+6a
	 rFjXtASog0tqR/mGX2OSOHuPRALP8eposRDsga31FOd3MD9HksxzrLs/IV5tSgWwRZQGi
	 G0n5SViH1LzNc7ooyR/hF5G4DJNeQEiZeVQmdGyihvSu7qZzGCSfxN5+ZJ/QNlNrwhvoj
	 NmisSLHkrYahnzCxIDDY6uNFJR68tv9Y3UAeLAR4+sOgRLAsUhLNz79xBHKybDuO46g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyZlSmtO;
	arc=fail smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BD5606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90BD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyZlSmtO
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so22308711fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797821167; cv=none;
        d=google.com; s=arc-20260327;
        b=lHMnZYHyFPICIvPmnV4U2qrdp8FFcOlYleWwZs98+p5YTmhd/bMb79S/i6rW478Upi
         HfXlEe43xX9AbI8vQ1pRWbPpQTg+V2SK9w8xW4VAJ4bwdtoOabuIWgWLNzIMc0XZuKAQ
         7AnENUDTo3uI6XZDoSEEp/yJQhdvFe15GRPVMkZNJt9zT5PMBVFBQlPdI88DGEHILjlj
         W5sm/qcZ6Zhhibd3hPHyAGs6Ndg56E0rR6DGkZfpg48q1PqvuJFnFQWaE73ptInViOz3
         rfE7vCnjEuk80gTLWGX5xebNEYMJKhWRccodZkl8s9hz1qHuxq/qoqDFt7nYpMkfLHmE
         P3bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        fh=MGDXvISMlEWoVHLSkTNMNgiQmR7qiSxyufmNxUbjV54=;
        b=VSklR7SQL8FSdocCwPvgXNzGGetZNGx/62pgdy2OD9xKTwL++Fotk+QL6MG9mXGpzu
         IKEpaN98tXQJ+V2fDHHp1XSEy3RGY9Cej76G1eSWEG2C+KdOo5xb5/ROi9ROTaOJqVZC
         zSGk4HUyrBCE1lHHZOi8nako8tCCkqeoC9c9426YLdxfK5K6SO4HzO8S+Af65ahGXcwH
         Pa2wM4Ke7AIJbfp6LEv7HuWkqVTcu4/cefM4A1lFQHB/eT59KFjx9N5maylCRiEYrAxY
         WfLBYWSiETjDGztKJO0YccaX6HMpy2raWkmkfUiYfGroWzhGxOOSAk1ts0lUcgnX+M1l
         w6QA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821167; x=1798425967; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        b=CyZlSmtOR+SB0i9XjCFWBqyRHY5z2Q38WHyELrIUBJZIzak3k6E/jCs+pMkVM9RPOz
         dE77PJukJG4XF0JeimBmog49P9Dmbx1sjMWQazBeUrsjxw0JfPyRYIat2tM92ERyJHeb
         I/wFg+Uvd6AWLTzG8NfSTPQ5og9D6zUcogD7HOoXC9Jdex5jEMDeia3i57U7xhJko+uN
         c+ySq6XN+QIcXGexVsjjAna8lQuJvItiEJWcsMDp3YffOw7jRKt+ZwfRrL+04e7ETgR0
         ryCGs6RMnXMl1MPo2g6bi3bvI96pdYAm0dIPT1yTZ2FEyRhzW60bjvEMxT8KbLd8PqkV
         F3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821167; x=1798425967;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        b=AUUtau2JRGCrmQpO300/1y+xKcP10LSAYx8LmC1MbDprX3oTnVPWANAHFgAOVDkUy4
         d/rJoc7fvR733MM3CDgkE6SSL4zDRsklpZQCA6d47WFequfJMyKTq/ss6194f4/eugr2
         7T1rCrEfDqRNITJ1aHZp7U3jZzlCv+HAL5TLf+tuthi4SHqrM14oTFRLksQurxhoPElT
         6uzlr53GnAZaoZz1uPqDRVzbsCnnYTef2nPv/V0s9JQka7qxwYaEsZPsPvcly/3ESfjG
         r7nDOgiNZtu6Y5vc7w1UGQwtXKk8GiEEGxcl/T5a2id/waUDN4s5AQap5nrEd+3qBBcU
         jmzw==
X-Forwarded-Encrypted: i=1; AL+hErGwguLK/4SnxSU45kWZGWl03etzDP1NrNMl8wg+Gm8Q4PaqfoEzRGkUvBREVWpf97tf+1vzAO1y2En8izU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHJGEgmrtftXgQ/7/RePoeewvG3HKaITuri0cjkOo5+LFFS3RZ
	/JUL/rIEFbOrw1ajSrtpTr6tT3Kw7axWyGOsq91nphyGtHuPvn8H0RjkfG+dUtrPDyKZ73XQApH
	SQyPOrx/ojNkgbpkF1mEAYk++qnHudlw=
X-Gm-Gg: AZFdTZfAhslyUvEh8nQpqSE+2ycDFi4f1Y9W4aBjgdEBVT1k6bhJ4ZgP+mdztqIr3AX
	SsdJUrGOxy3HgoeYMiGC1DHaX45jI8a8j+C/v1m0Kp5ov9R4hEEKNqziwulNAJKbX5Gq7g7fi3r
	jCNHzBaM/DlKc/XLihMyF5B0Gn8DC8TDIrgvZuun6x7YONnufGrbLY1U5UA7chZaTgnvuhCj4BV
	wj7rV5e5MannJ9yTuJgLLcJ265eNuJ+1mIlfu4ytWOQjcmgqyT+Mk7Ktta5xBhjzXeZzpKKye30
	8DWimcUN9vcLKqADoiOI/cxQqRWllOewPg1KTxgvfrf2Rb5VOd2xub5SXkmsH8BRhY54vTsgm+N
	zpxvBTxTEXdwEXjeAzOwMBDtz6j4VD6Q6gbtq3YLZ47bmdCAvwo0dOujwiA==
X-Received: by 2002:a05:651c:b27:b0:3ba:b042:f66c with SMTP id
 38308e7fff4ca-3be730edbddmr9830611fa.15.1797821166437; Sun, 20 Dec 2026
 18:46:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 18:46:05 -0800
In-Reply-To: <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
References: <20261218023826.81764-1-fanjingbo1@gmail.com> <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Sun, 20 Dec 2026 18:46:05 -0800
X-Gm-Features: Aa3M54oBzcTHZKAr1Yo6ukz03QcC-QZLRtIJra0YnOQxhbNbNHoJ-z1umfJ2Gwc
Message-ID: <CAEfkMD8+LbP1G7zepv2CD-dbmRYNkyEBFXJb1q8CAC3J9W61Fw@mail.gmail.com>
Subject: Re: [PATCH] rhashtable: Serialize table publication with walker registration
To: Herbert Xu <herbert@gondor.apana.org.au>, Jingbo Fan <fanjingbo1@gmail.com>, 
	Thomas Graf <tgraf@suug.ch>, Andrew Morton <akpm@linux-foundation.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, linux-crypto@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 21, 2026 at 09:54:42AM +0800, Herbert Xu wrote:
> Please explain exactly why this is a problem instead of blindly
> repeating what KCSAN says.

If we pick the old table, the rehasher has to take ht->lock to
invalidate walkers and queue the RCU callback.

But rhashtable_rehash_table() can publish new_tbl while the walker
holds ht->lock, so there's no lock handoff from the publisher.

On SMP Alpha, even if we load ht->tbl just once and get new_tbl,
list_add() can read a value of new_tbl->walkers.next that predates
INIT_LIST_HEAD().  It uses that pointer to update next->prev.
The mb() in spin_lock() precedes both loads.
rcu_dereference_protected() omits READ_ONCE(), which would put
an mb() between them.

On x86-64 I saw the KCSAN report but no list corruption.

For v2 I'd keep the locking as is and use
rcu_dereference_check(ht->tbl, lockdep_is_held(&ht->lock)) in
rhashtable_walk_enter().  This also covers both updates to ht->tbl
in net-next's rhashtable_flush_and_free().

Thanks,
Jingbo
