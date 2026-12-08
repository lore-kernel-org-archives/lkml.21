Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724803;
	b=oc/cNv4tvmQxUWhSttT5/GGQHncR/Zif1946b31MCzQ98jjSRYvlwm4QgPaWz5hUhNkd
	 kGSXv+cGKT2FcuTLcHVhRTAOf9Gq5HRcHJcMxWjn2X4580k1MgW14lTKjFdbcCJsKydfu
	 qh2Yn2Lp2deyoYsVZN1tfEhL7EIxmwGzXpm2LYgudgVzVeHr8mqwjYbyCL0vGqhsXLZad
	 8j1ti1R+cTTs8oOhUZ3TXBZFGRR8Q6P8pwzDqxA+VQe4bhTmME+dlCnkYKhBXny0X+fEN
	 RR76D030PnqyO5kkGEmRoVeazo71At0o4avSufKKTv8OzA9ZXcR0wXR4+So9wK3H0kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
	b=H0lYGqxv3RljJwhmrgUSxM2Ufl9w9n3D/W0kESOeH0wxIXrUJPAzHslo7j0BmjvIXL0D
	 dja6rbaqibcrfxMMS1Yrv0yOZB5M31h9fsPTqfTnrd8WwbF7xRfEw201RJN5P+iXLbNY4
	 0olxSXiBzWJRSOKL+ivm3wCbCKrUfUZPHTPTOOWRTR4Aogra7/tFhwchptIxhDFj9U6Y2
	 V9tuAJbz+7Hs9IkXb/9RoSN3GE7YVYpCAg+kCUnbLam+12NsGtj1H/vsm+EHAEyliIWfq
	 l8kWLTQbO+VXVS5wHzpKiMFyWMou22mrY2yEIPwvHD083Psh6aWgyrB5o/S6RMRZI6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAs10J5D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322F2606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322F2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAs10J5D
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so15747531fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:13:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724801; cv=none;
        d=google.com; s=arc-20260327;
        b=QIzGAFP9dBCyMbZ7pMIj/vbP5lILNOzxgDlM9YPbvvgxquHyz39EWvPmZwttPN40T7
         WFgixAaUGn7AOv2jVr8Z+JUAD5enQ/B9Zweb8asiIpkrpnr1qffM1RRhVrP5TE0BQlM8
         XfFZ2atNuu+fZstH8Y1E9Glrekhm/k4VuGMobr+ry2vXR2rLZrrxcQ5/Awmo3rAvc5eW
         FhXpqKjnK1aIXcGVnmf9G6s1Pg9OUYbn2l1+pAfRwjPfIfzLMQH58ZZ65qUEo9MA9YrN
         BRo9PPIMTr50SYASprwterDjRv9Kd6n7P87YWFKR0JYd6uTm5MWG2mK9l5w9k2O4oRCE
         DasA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
        fh=JZIxLa8cTfQhMZsdgyoNyjjk7vNkAQ61MB87kMND/bc=;
        b=TVFTKfR/r8FonUYn1QOtqi89KqxkluckQEsVprvRB+ukReXLlaCu0a4swMO5hpfPzV
         Bl02r5F1vWEh3FpxBLs5IK7K/6Rr8vAH5+zri6A7cW4H7Y0aSQtNv5xUP3aQr5RiS1wj
         Sooc8eeiFdej62UUyXngLIJZZ5lV8cG87Ie9ueVcjl0WpXuni8+wpFvmlWYgVxcEA432
         HYt8drYvtmlimENxDYoeWGu7Fd28+DOJZEh2HSs+7GybKrr7FgYMOFw/FWpfgFAu8pSD
         iJIC6zHCULI+eyf4mUzE1u0zbQFgxXHn+1CJdYz4AHxDGYVtyUzZvcTjVIPTjSIVTWjt
         9Qog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724801; x=1797329601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
        b=CAs10J5DpqLzmgeEKnXdIqOVVgwIf6o87OJGpM80H7bbnLkboc0arMINwKfBntU1cd
         FB6FVyeM0tsdiWEoNJJ5orSLEOErxYcaJE5Q07rk2cM71ABeKeyEFFp4Ktz5jEyd7ZP4
         Id+/rYDCXkXb+5ZXycdn6Ky+SohzLIkt4cb/9NH7QUvOZgUwjy1OnGanAiCN2EIJCYWf
         NGYJcvL203WQn+uC3kGj6vzalwecVjboksfHOkpwWtpqN7qLZ5vmxbYzLJYNOH7wJOpH
         dmJZq7fyD1Ih5jBd19UVIFk5aGVulJVkl0TGCeZQM0c5Y46ZKeAqdMF/n48epgeRiVah
         6oeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724801; x=1797329601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KH51TAvc5Qa8RCgvImj0zX5BJdT2j0AyuCJ8AQQzZNs=;
        b=mzrAdOJuM2CsYcHF+lwYmXUegVYdGX0rnIPKu9XIJIowICoa+teJ7J6g/jOh5WU1X+
         K6vmQEo6B5OpVLm4q87hjQ0FlZ8/bbpY2MFPjUHa05S0Bh8iZeyqsLiW+TGeVRkB4I8h
         sGU1HNeJsLOISByVTU5F09MbtgU/X7sw/im0rdVgbL+rRssGprD4KIR0YzW3suwQq9gG
         GJMDOJW/fBfbHDBoB+Hq8OI1IiovzKL2O2dY30/DALCZZr5zW9XX8N2ZHy+NhF3/FRwq
         VvuARPtZEmbIpzoco0NIOnLE2RNwlNm0EwyuJbUmCMUyED02wK+rkeiKLlrMTf4v7Q+f
         aJsg==
X-Forwarded-Encrypted: i=1; AL+hErENdBqcuHc1PNK9pGvVlzPyAf0w3YZkeKxXXi0brUReLH3pKYrOm+y9YQV4IvbmLhBgfSb+q675LrjQTmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKw1790G+/bLJYfO+8nQl0//QSuCA6942UiLgl76FG6aZNwUZn
	wVP6+960tvgxa+xxdYpyI/1YcqAFLEsBZCuKiCjvnF3RMGsXOchcxhFxNsmn/ecRe2N4RRBWa82
	M5OV5SMMafRo+tbofW8v9hcwHa6wrhUY=
X-Gm-Gg: AZFdTZc5jfbqwqDi7X7PMNyxZgyQBiKbXCar3mM4OeVG+gp7mTwPZ0FDaWBNEO3yjun
	76a8fM4baX59Uk+KogvrDkkC3xluDpwHqcP3fzfR0hDianKJ9ohLD1bD4XStzKWsq5re+a97Q2+
	wFHv8ue5NBYFJARzCSlK5ODyTPPITnPYGiuGfW98WrLtH0T5UkTtTQevzQNum3Xby+Fi1rJAvbV
	TPLViiJrhednaO/v08Z3O1iGc2rxxVqxmbgnJIK0OFx98NrtvWLROWKenprMpUwqTD4eRMSUU02
	439d5Gc/a7sLoxlhwa6bG6z/mmnzfDtYX/oSFTjjgXinCeg3Er6AzUe9qKtGLn1wrpqWhsAshd2
	QcXt0uZHC2OyvPb8vK6+w1aydtmrGZjfDuQ0AhOFysVKtpFujmdE2wKJT5voz44fmU20TxmhPyk
	HkTXdDxxSwrIV2GFwJ/w1LrsPJRdGejwYkAE+C77ag4SMD6iqCxKjqXw==
X-Received: by 2002:a2e:be29:0:b0:3ae:25c8:dc78 with SMTP id
 38308e7fff4ca-3b00445e098mr29239771fa.22.1796724801268; Tue, 08 Dec 2026
 02:13:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev> <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
In-Reply-To: <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:13:08 +0700
X-Gm-Features: Aa3M54pvWRLatqWfE7ZuorJjN0q2eJAOL1ZGw305H-uQlq4d_Bc4l794nRwuBOc
Message-ID: <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:04=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Tue, Dec 8, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.dev> =
wrote:
> >
> > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > synchronous devices") made the allocator take free clusters before
> > nonfull ones on non-synchronous devices, so that the slots of a reclaim
> > batch are contiguous and their writes can be merged.
> >
> > With zswap, swapout normally doesn't write to the device, so there is
> > nothing to merge. But slots still pin metadata: a cluster keeps its
> > swap and memcg tables until all 512 of its slots are free, and the
> > zswap xarray needs a node for every 64-slot range with an entry.
> > Preferring free clusters spreads long-lived entries across the device,
> > so the metadata grows with the device size rather than with the amount
> > of swapped memory.
> >
> > On a Meta production host with a 256G swapfile behind zswap, replaying
> > two hours of swap slot allocations and frees with free-first populates
> > more than twice as many clusters as nonfull-first, ~180M of extra
> > metadata, and it is still taking fresh clusters at the end. Left
> > running, it would populate the whole swapfile, for 640M of swap tables
> > alone.
> >
> > Let's treat zswap like a synchronous device and fill nonfull clusters
> > first when it is enabled. Discard devices keep spreading their writes.
> > The cost is that pages zswap still sends to the device, on a rejected
> > store or on writeback, may merge less well.
>
> Guess who predicted we would need this? ;)
>
> https://lore.kernel.org/all/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdXusG_EtkDN=
Y8cbLbGtAw@mail.gmail.com/
>
> >
> > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > entries, free-first ends up with all 384 clusters populated; with this
> > patch, 129 are, against the 122 needed.
> >
> > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > per allocation attempt. Otherwise, a toggle between the two checks in
> > cluster_alloc_swap_entry() could skip the free list entirely.
> > ---
> >  mm/swapfile.c | 21 +++++++++++++++------
> >  1 file changed, 15 insertions(+), 6 deletions(-)
>
> Reviewed-by: Nhat Pham <nphamcs@gmail.com>

Aaaactuallly, on second thought.

Say we have a system where some tenants use disk swap and some tenants
use zswap, relying on cgroup control to select the backend (so
zswap_is_enabled() =3D=3D true).

Would we disable Alex's optimization for the disk swap tenants? Do we want =
that?

I wonder if it's worth it to do a per-cgroup check here? We already
passed the folio to cluster_alloc_swap_entry(), so we might be able to
do some best-effort check here?

(This is indeed getting really annoying to fix without vswap lol).
