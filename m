Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796895739;
	b=CuZ47x46qyawahC9y4o3DDwqSSD1oAwCGXcmv+ycQcKOpzeaflBt2jWD7wZMxwUo9H/d
	 pSnJ6e5pficIBq7F1sOXeSYim03uJrQeGGe3844Xg51ZlTKLI7FXBJYRin/cIyHuajKjM
	 qm/gQiQicNrshvxOCi5fpFAsN1beewbkST+IszCYo4ez7NOf+bdP9DMLzdbUh+LJt/fFu
	 rnz3ubStjMiw/S10rrhWeIoOpJBxx51XIJqSSbn+F+jMed73zLNbWym19RnWv4MRrTbIi
	 vqgCh/fXR04nilXhUCKCQH8cB6c0f3cWocF4EdodiGDx4HGDWSCym3tj7jKOFc+kZYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=EscCxEJM4PDud6UydtVXiKCn+vI71GoL5fcmltdPzFE=;
	b=KWnljoRYOxiPWfrQcGv+ij94hTJh8cCwmKPKVYjX3jpPCZX9JK6AN1DDcUO+xaKIKnDh
	 mS3OcgkZ6THKeU4TyKkK7VRZ4nMu4kwy4adbo99556FWE9OwoWshElwLI9NtqPkbmqVuD
	 MdVceEGNYH0rmvuubcZGPEcqwQrBCUz+U1cSPFCqlrxupIHiCAOX2lzwnGyTwH72rt2R1
	 +RBP8CxODAvY6RqwaPcJC8cBmoHghsS6KoZWGwd+AaD4KdqJ2bAsNojMtViSxCwTVD0vb
	 JmIhxDZY/Vnxq4wq9NegFjDo8k8p3VHdc3MrefRC/uNP5oZGCPokotOTp4mcDioeIJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA5A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=IN6VFGMp
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA47CFi3599260
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:42:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=EscCxEJM4PDud6UydtVXiKCn+vI71GoL5fcml
	tdPzFE=; b=IN6VFGMpoVvqHv0ZmjzpdTfsUaJ0SsNnRBQqUgm4E+0Box6RiDO1j
	BXohFiZqbFHmrXX3b6Mj8Aa1X8Z8Qlq9aaOtzP/LyaZkUvHTUyPuJ5APQOamtZPw
	A8OAgjlnzxV0L7z65bsDVthuvu5Idp5QSE+VVk3E1lL5YXhyh111JXz8lrp8JD+p
	Kw5umht67tSgZLTF/yU9nMUoPVjOllIlqr8KowIt522d9GCiBl7lV5Nf9IhdjPau
	J7dpo6cd1b6GAb+Alu33LHGc0pVx77JOp5IvP4atW10nuKR4F9KFlOUYwd4gmKrD
	RSSQV9tIBMS4uEnZhaiY27NdcnoPc2/IA==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jenmf6myd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:42:17 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bb067d094fso899841a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:42:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796895736; cv=none;
        d=google.com; s=arc-20260327;
        b=kGdcuzZIU0hpWhWqq8mZqfLz3ymPE0iryJkKt4YIYS/UpLagPZbWWrork/alozf6S7
         341782MPH3ULRwxwFmYSNDJnU+NEqt7K298ITr0Cae0wrGel3bFTcKt55w+oVa9ujTi5
         d7gtAeWcJ3ZpBcaf6Gc+net6fZDXGxSvOxbOunhIihqOOJneHgI5JXZEkBMR4+a0ownj
         V53ta+ud5clnFWwxVq4yEXY6ytMe68xbfXj4HmdxxbNEKahsuOl8g184T88EZtM0xajF
         bUDntJPn9MOYuMJ8n/6ljaAsmk3j4w3ZwJEqOBrMae6O6lkParWjN8kTMX/6+bj3qaZ8
         y+MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=YgWmoMZcKsIuNMA4XQ4wdSx27iArxCoi9xorYWIqrz4=;
        fh=KYk3xMFdq+Yr/4J98S6RFY+OOGRuPc/zUBM7O4lX5CQ=;
        b=LMBLVv+b1/vVgX2pMXGd57N3R3rRQ+KRdZCJzYLJrohcg3Ittkh8XTqqHLDDnyuSIq
         SxTGe+knicU8txVNQSZMkZyGLacQTHPXjg8rjcJ55bqX2hIelQqNIu3tE8Zx7z0RTqBr
         uZq6uVyMavmNt9A4HyOK4Wexaj8J1HsyJgg8DwsE/TTQEILfmeHNMWoPucEBbAcB+cU0
         YnmTK1ussY7fWzeudPkkcXsTn6DL7TJriP0ACY/yD+X4lQyYYxc1YZkScWq77oztmYEF
         2SrplrPPqUFak8yAEsFAFHNnko+J5zyCCgP5fjs43vQQ5EteYrg+3cgqLxFbQGzjDYWu
         TH6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895736; x=1797500536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgWmoMZcKsIuNMA4XQ4wdSx27iArxCoi9xorYWIqrz4=;
        b=CovLvgeDNcUspujzitof7c8fmpMeX7HsP6+KHGEcm9/Q9IgWcGvTD8e2FOBlBZbnl6
         +eLtcin5yo2+I+lpU/2VMqoXe+nJnKFTLxxbIfunEwW4nESBvFUX2pJHHk2LdXy9Q49O
         xjEwCLL+nFI2AoKzTLtowuO3h8oi7jdGVatMccDtIKeEivhb76YvWd55EXlQBBvkmcb2
         3TWEGtxQXyCJmdwsm6+5MMg1TskB0hcNt8VFyIHEQAOjW6pevBRmSfMc2Ni/eCsp58L+
         flecM7cA+HTiMxJkm15+4I2kGOwgsYgxDVjr2o8gDZbuDITJa4o5HRFLb21CxP7VbAdD
         fG8w==
X-Forwarded-Encrypted: i=1; AL+hErHmWq0vHWq0PJVAZuh875eB4jc0CXad1pV8lxXNKEFys4RZt6ZRBk8e9LpzjE2DSqu8MDwe5mVuAfW9d0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5XhLNrqiysBT3QHUPpVQWzBXQhb/7AO+P7qDKeHHLHJkVtmSx
	OSobmH+787p20RZ9ZU4BfdSNIFR1mi1ZCLaOzO9ymO6HMHk2oGPINFeSqGRQJzPxfQTGx59y37t
	13ZTIsIVIgyxbdFYskIcSksTI889NP4aD8EIjdV8dZZ/t9PizVGYj1h2gINcWIQb1+oPzvSjWyK
	3sz/tePIkNjX5V4WddG0xvy4dxAqMn5FSRKAv8jw/vxvOlbYa9sQ==
X-Gm-Gg: AZFdTZeSB1Gg9hNiBgPHA0b9RliRXgtnkLMthc/qIvqauDNzu6qOFEze+iLBh4wvZer
	4HlpCUUGH2dqGwMt1tzWORf0PN06YQR+nwbR+Rg3rX0eq7D6NGSPgU8SqVmBwU0R/t+nOGYBoFW
	5rEz0jtu2crtT85ioY7DGOjoC/oTQKfiiG0xE1oNwvW99sZAe1qjRARaKA8pKUdnGyZzekwiqbB
	Zudsq6wD7TJCuorjQ==
X-Received: by 2002:aa7:d8d6:0:b0:6ba:a799:d9bb with SMTP id 4fb4d7f45d1cf-6bfd90bc9fdmr831245a12.9.1796895736172;
        Thu, 10 Dec 2026 01:42:16 -0800 (PST)
X-Received: by 2002:aa7:d8d6:0:b0:6ba:a799:d9bb with SMTP id
 4fb4d7f45d1cf-6bfd90bc9fdmr831236a12.9.1796895735772; Thu, 10 Dec 2026
 01:42:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org>
In-Reply-To: <20261209194716.661271-1-yosry@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 10 Dec 2026 10:42:04 +0100
X-Gm-Features: Aa3M54oEBrXr4l5Tk-CoY_C-vveGuqlbw7r28FKNPbKyYsvUivODhxer-cWqvKQ
Message-ID: <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX9LgLApuyYhU0
 /SycX3YoczC2gwjYF4Z7F39q6aovYWm5+mSzAgcq+lxqmbFNTT08Gc+HNze4LLeto6gW20JTP1y
 zyAMprkKKL08WsRwtD4eF8snH/DAL6trXtSVkrxpRQc2SmvE+QbfIl4PReWq9KMn88lZzAg2P1V
 TbXVztGhmXT9rqGuNrNYiGVm6CFWt7mX8rx4c7sNTOWmoXnxda7v+Wnu1psN91G+fpU2ztXvrcc
 FpuBczuLi15/i8WSBQ/+mm8qDSzswQP3Bt206FtRMRfouBf1cQhSboTb/5LUr4KE0ILxMTco8Fd
 VuuXjb2sv65cqAUVXVkl3vxD3hvIFw72/mo6HR9CSb+GVXJbJKpBNUBs8R6GIricYQWHklKl5K5
 9CywSs5IWHOTZ8ajFl0ymmSd67sebHP5IJCfgYlD3Q0a02sGEXUg/SJdVYAQ6S/uo07OAPl/HRB
 SAcO2rstH1BCavv3pOA==
X-Authority-Analysis: v=2.4 cv=V+PoQuni c=1 sm=1 tr=0 ts=6b1a73f9 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=xdHMd2p6yPdt_hyJj54A:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-ORIG-GUID: GUYyGGyKadhj7BGiKZW9iryfPQb8Inm5
X-Proofpoint-GUID: GUYyGGyKadhj7BGiKZW9iryfPQb8Inm5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXwJ2u4zeKZMl4
 kKBO02bN7iTpD+XRVf/2IbzpOM578fuYjb2Yklj9UpPMlstsF3fIXE6kfbZdICwtMR+vfM/5+hL
 6ZFsD0Qm+NoHHmI+Cy4VvOk+A1qrdkQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

Hi Yosry,

(thanks Nhat for ccing me!)

On Wed, Dec 9, 2026 at 8:47=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> Zswap writeback allocates a folio in the swap cache, decompresses the
> previously stored page into it, and then writes it out to the backing
> swap device. The allocated folio is charged to the memory cgroup that
> the page was originally swapped out from.
>
> As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> OOM killer if reclaim fails. This could lead to an idle cgroup getting
> an OOM kill somewhat randomly due to a task in a different cgroup
> invoking zswap writeback. This is possible in the limit-based writeback
> worker as well as non-reclaim shrinker paths like drop_caches, which
> unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> force the cgroup charge.
>
> Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk on
> -ENOMEM.
>
> zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> entry was already invalidated, which would unnecessarily halt the LRU
> walk. Return -ENOENT instead.
>
> Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiatio=
n")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Suggested-by: Nhat Pham <nphamcs@gmail.com>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>
> ---
>  mm/zswap.c | 23 +++++++++++++++++------
>  1 file changed, 17 insertions(+), 6 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index 811e240d71c8e..75635319314a9 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ct=
x *ctx,
>                 return -ENOENT;
>
>         mpol =3D get_task_policy(current);
> -       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), =
NULL, mpol,
> -                                        NO_INTERLEAVE_INDEX);
> +
> +       /*
> +        * Avoid OOM kills, reclaim will fall back to other memcgs or usi=
ng disk
> +        * swap if possible. Otherwise, an idle cgroup at its limit can be
> +        * randomly OOM killed from writeback.
> +        */

This comment could be a bit clearer by explicitly stating that only
non-reclaim paths can cause an OOM, but since that's already in the
changelog, it's fine.

> +       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_N=
ORETRY | __GFP_NOWARN,
> +                                        BIT(0), NULL, mpol, NO_INTERLEAV=
E_INDEX);
>         put_swap_device(si);
>
>         /*
> @@ -1121,7 +1127,7 @@ static int zswap_writeback_entry(struct swap_io_ctx=
 *ctx,
>          */
>         tree =3D swap_zswap_tree(swpentry);
>         if (entry !=3D xa_load(tree, offset)) {
> -               ret =3D -ENOMEM;
> +               ret =3D -ENOENT;
>                 goto err;
>         }
>
> @@ -1233,9 +1239,9 @@ static enum lru_status shrink_memcg_cb(struct list_=
head *item, struct list_lru_o
>          *
>          *    Temporary failures, where the same entry should be tried
>          *    again immediately, almost never happen for this shrinker.
> -        *    We don't do any trylocking; -ENOMEM comes closest,
> -        *    but that's extremely rare and doesn't happen spuriously
> -        *    either. Don't bother distinguishing this case.
> +        *    We don't do any trylocking; -ENOMEM comes closest (e.g. whe=
n a
> +        *    memcg is at its limit), in which case retrying immediately =
is
> +        *    unlikely to help and the walk is stopped.
>          */
>         list_move_tail(item, &l->list);
>
> @@ -1262,10 +1268,15 @@ static enum lru_status shrink_memcg_cb(struct lis=
t_head *item, struct list_lru_o
>                  * Encountering a page already in swap cache is a sign th=
at we are shrinking
>                  * into the warmer region. We should terminate shrinking =
(if we're in the dynamic
>                  * shrinker context).
> +                *
> +                * Also stop hammering if the allocation is failing (e.g.=
 hit
> +                * memcg limit).
>                  */
>                 if (writeback_result =3D=3D -EEXIST && ctl->encountered_p=
age_in_swapcache) {
>                         ret =3D LRU_STOP;
>                         *ctl->encountered_page_in_swapcache =3D true;
> +               } else if (writeback_result =3D=3D -ENOMEM) {
> +                       ret =3D LRU_STOP;
>                 }
>         } else {
>                 zswap_written_back_pages++;
> --
> 2.56.1.987.g2ec0ab4260-goog
>
>

I agree with this change, so you can add:

Reviewed-by: Alexandre Ghiti <alex@ghiti.fr>

Thanks,

Alex
