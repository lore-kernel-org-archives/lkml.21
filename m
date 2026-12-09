Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796807480;
	b=q7KyBkNQjRce0YLl2qAdUsh70E5CHJPFiaL2sC37MSZKO4xdeMIvwdE3MPdurGDHesIs
	 KrNzTy4f1gTh02rYRE+Koj2EBa1cB9XEfTsR05UAnM8XsydYMnSXy3+bFLcE664v0CFtX
	 5mMQFefVGkRhD8ag4uOlYcg8NDKD1214fESxBc4c3+jZc4WemNld3cl0Nvm5hq3uX9KhB
	 CRdpjOSiJ/fPzkwOAisxiYvepHZXUVOW8Vntea2lq4d0fEnsSeeH4eEKTOwETvmZPz/Vf
	 XD7he7nQXvD6eBF+8wNIiGrSVvtBan2hWDgAr38/K0R89VT5+qPmeCktYgCkGREconA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=z9lp6Tb1s0u4lz18rsnvWP8gPKDxv5avTxFaoKCjjls=;
	b=M5b2k/xKqkXF9egbU9iWZrhYfC6qFKPqkCP58huq19xj91jSrng6LaixyN2rsJZe6R2R
	 laBuzEGroCYNPGQe0aJ9GrR+0HcWPlVliU3kIIasi5HXchyFmqDc3gW4aqkXoJC1h1l1v
	 KcT0E79S8dQcxLYGN25RSaj3ZRt5ZRMBPSDf5SE9slLRLHQ5qPkfwMIfk+ca67iPpSreQ
	 J3ckYev30ZqL9iPD63BycPb4UfiFYYM85kM05FqwFCaw57MyYjpqVqH0nFn1ntlPmmbYp
	 oWTlWCDKUigOWhUIv7bE4Smjd3De9mdCnmSQ9s74irdThkXWoKX7TIzTxUg+WLjkI6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="FPxSdm/s";
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288EB606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FPxSdm/s
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B981Vte3366381
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 01:11:19 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=z9lp6Tb1s0u4lz18rsnvWP8gPKDxv5avTxFao
	KCjjls=; b=FPxSdm/s0nIlixstlHKSdEsVopyF6PvwExSOsoyWejhFYED9ybP7K
	2/f2RWx10MUiKd5/ReA6osFH509KqLHZtOQ9xD2CSEczLtKuQQ1Y7yutQtmgYNjc
	C7zUtFBKmE0Pd9B6YFZYv5RjuWX2h2cXcy7W/tjr8CDB1d05qgVojCaRC1fGcPIs
	aO9duEirYxMf+dJ7KEEvLjJlQH27y9lN0BcW8Ys8wIfFsz0AJcCQRqnBBYL1n7mX
	8dLKWgYZ7/Dex4n7eHYByH0rUyuuONVNchgnF9p0yVrKDReVxTqGDY505YjbKzPc
	0LZOyqAa2JsA01bXvkfUyNSeovQcmfEOg==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jekmff4q3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:11:18 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bd81827a12so494810a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:11:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807477; cv=none;
        d=google.com; s=arc-20260327;
        b=LPvva5nXtiKlTSg5rOg5cLUsgwIKs2F9IpGuykecjwR6wgBhrRsiO9w5qzuSw9hEhQ
         aV82WTXfcbSYfn8inImCmsfXpZiUkHmscTIP2iqn0LFf4+L4GPuUBC5KbSv5c6uyEgtd
         YjYU7ouvdGLf5MejFFkmyiXGcwDtxZXa60IND8yllLPqUF4XPRQ1SBTk1+7ycL642Esr
         cGvKfiv+oe1B1Cg9hbPyb0Qx2vgnLSCW2TPYTCMYdd4InuPBJ1PRWPEV0tUVpqjiBR8d
         3JIKEtuBwVsjsKOiJO/SElkk32TQ9f8PwDU2+583Z2lQ5v6XxY8FiYF54l6ze1RwwlUU
         3N4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=5RpdiUj1X7rcPUMCwl2SIn0DngjkKUL20SeEjxNwZxw=;
        fh=9SWZx/eTyLUFUO8e88em36RCLLpYQ33RT5eeuHUW9MY=;
        b=F0SWfDsmqd2TKnBqSvKFQWYnFEap3LPdWzRKsUXuJBlWkyevmJkHv605UFGg9Y/gbm
         hjJ2g6HuXkXFYp8fFL6nBzJ68GmKR118Sr4f2tckV6mZy8/2zShIYAQHKKq/aL4EAIS9
         TB4QYxR2RJQIMlAhulCmNbhAi6VOloVgDjM/8ILoHQmyjELBRsILYzwfO7MtdYXrLi+p
         Kj25VDHpXK+Z/Sz1bB5fiahDUcNUsmKS48djs3hlCZGjPDoHIud2H4qTgVeJrhHNQfzw
         NuVILI0VQFgdh4m7t3sLX4TGhAT0mDnWe9J2uj6xc4LPGp0DcBTcu1k/BqZi6+wieff3
         8Unw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807477; x=1797412277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5RpdiUj1X7rcPUMCwl2SIn0DngjkKUL20SeEjxNwZxw=;
        b=IYR/2xnOxEJzOrGeC0iYhS9Emmt0pjpy3AvYg2lOpKLaI8X/ffMiI5Ok4cK3fIMCYl
         /yGoRN0u/e6AR4an0DUbELVFpdzQYjy5kUGFzGNxMubzXw5IAduKGkKA9vCzA4vDNqnv
         3iJ4t9RZtAcri1gCtsXgjgQma7gCYZJaYoDuLgiw4EQldltDW81W6Eo25mF6RnqlPWIj
         E8hjXWDdjDqaS+XyWZFipZJMJITvJUw9YVPRIp8ZmOvtypcBtkCBAstIisaHHIXDR89y
         UpcPuY1MAj/78aXrWnTht18XR+eEgdIkZPsyXXtSpVuQoNTJ47JJPS6KGPgK/VxUo7I2
         udNA==
X-Forwarded-Encrypted: i=1; AL+hErEyqmGJ9/ROdM2Ki3EJHJMMHjTFP2OKNWhjx9YStV6ObfiCA1o33swRad0sSJO/m+LrOeLt4ibiZNyYwoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOGhumCEkSs93r1IsNMzppRE0eZyVXfSgD2Ge5A8A9B4ZZUAMy
	y92DJJtv9GzhTcTt23SHerrf8uaWZ64R0ngDDUb1yM5GY0aCgWAvasKM5KfxozIcFrnFYdfLKll
	hi8o+Ex4KMNs6qL/O1I7DcUizd/Bw9y3quMSX8T/oMJ/+9noN9PeDXO9iyI4N5VKTnkGgY0utkV
	H5xKdqnGLv53y68iZA4zyHCXHpFSDm68W/CQlH+ec=
X-Gm-Gg: AZFdTZeZYyEx1SqNgekwotha5rgxWboa80UbGttat+GosERWlNEACWyMC26OMTej1Rv
	jVQXgS8+KgVyyNjyFvtCh+zsXPc6vm8AE6ESYYqWhQmgq9XajYBTDpIbvaoP9mqfzwOwPBpylgg
	MIoEgWkJ76g63SKmhLA8gLdwQlF//KnGt7tssqGwodrMsThdSEdCmqfIXHjxs3KP7D+jRLeHFTs
	W8+9yzdzGvnRcqW2A==
X-Received: by 2002:a05:6402:e08:b0:6b3:c089:5806 with SMTP id 4fb4d7f45d1cf-6be5d6f546dmr1139216a12.4.1796807477602;
        Wed, 09 Dec 2026 01:11:17 -0800 (PST)
X-Received: by 2002:a05:6402:e08:b0:6b3:c089:5806 with SMTP id
 4fb4d7f45d1cf-6be5d6f546dmr1139196a12.4.1796807477219; Wed, 09 Dec 2026
 01:11:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev>
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 9 Dec 2026 10:11:05 +0100
X-Gm-Features: Aa3M54rFB9JaGvNiDaIsYzEfkpxOHizdt8MvdjEdRPQ2vA4VZ8yjEfmWqnfEz9k
Message-ID: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
        kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
        baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
        alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org,
        chengming.zhou@linux.dev, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX4NYkGZIhCXWh
 cdq+i3bn8FKh1qGYcXUar4lZfuye61Lk+G+CvNTBY+CBa571N5HgnEGq56ulol5KbvWl57wXvXo
 TcNLjKlvLvyTUuZJGji/ySzCTohMGMxKrttHC5iPIbYNlXzXzeRjUYUoGGf/IXbRQIXaQ4qVx0e
 2m6JEOY160Uf7KCAJeWvrgKLSAWHlolHDtrS6bUROkDqtWVFrghOdy1DCP0A9pIOAcioaVwkvA+
 6cJnF0yAHwWO8AFE+R5qbIgxn1H+Y0Nl907qSWmagMo58FmU9fyIxDlz7O4wGqFvSNYNXwck3eU
 /ZOW88C7vZEg+7JpKpUzoHAH94k9KFcE6dg0jXAnRQT8JLVsDleSnqsX2g3tdeC8XlMLKQ3FnyZ
 rVBweL5Lr7bzrVTEawL764VJyHFxFm03ft1mS/nRuXviT+00Gp7zSMkKsMqyAxaiQYP54vs21mq
 DJDvPt80kGe/7qP/yDQ==
X-Proofpoint-GUID: ZU_AZhYRwabG1EGsRPLAu9zfPLBaxGCJ
X-Authority-Analysis: v=2.4 cv=fPKsTpae c=1 sm=1 tr=0 ts=6b191b36 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6KCmMJh8PKfWAb6vJZwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX16aL2fwkCK/E
 3+kWV3UWa//o8xkecNHR+YvusJCoAtPCVYDKGrz33jSTTz7hlrszLhQIH6beLL9nEp+YiTKrlmH
 LWN7JopMgs6eXzKcGNpGE4hKfJdtQa0=
X-Proofpoint-ORIG-GUID: ZU_AZhYRwabG1EGsRPLAu9zfPLBaxGCJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01

Hi Usama,

On Mon, Dec 7, 2026 at 10:07=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> >
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
>
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
>
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
>
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.
>
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
>
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.
> ---
>  mm/swapfile.c | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..76cae521135cee 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct s=
wap_info_struct *si,
>
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, =
to
> - * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * spread out the writes, or if swapout writes directly to an asynchrono=
us
> + * backing device, to keep the slots of a swapout batch contiguous so th=
at its
> + * writes can be merged.  When zswap is enabled, swapout stores pages in=
 memory
> + * rather than submitting contiguous device writes, so reuse nonfull clu=
sters
> + * first to avoid fragmenting swap tables and zswap XArray nodes across =
the
> + * entire swapfile.
>   */
>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>  {
> -       return (si->flags & SWP_PAGE_DISCARD) ||
> -              !(si->flags & SWP_SYNCHRONOUS_IO);
> +       if (si->flags & SWP_PAGE_DISCARD)
> +               return true;
> +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> +               return false;
> +       return true;
>  }
>
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         struct swap_cluster_info *ci;
>         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
>         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_ENTRY_=
INVALID;
> +       bool prefer_free;
>
>         /*
>          * Swapfile is not block device so unable
> @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>         }
>
>  new_cluster:
> -       if (swap_prefer_free_cluster(si)) {
> +       prefer_free =3D swap_prefer_free_cluster(si);
> +       if (prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struc=
t swap_info_struct *si,
>                         goto done;
>         }
>
> -       if (!swap_prefer_free_cluster(si)) {
> +       if (!prefer_free) {
>                 found =3D alloc_swap_scan_list(si, &si->free_clusters, fo=
lio, false);
>                 if (found)
>                         goto done;
> --
> 2.53.1-Meta
>
>

  For the record, Nhat suggested the same thing on my patch [1], and I
  measured it at the time but never posted the results. That's why my
  patch kept free-first for zswap: when the shrinker is enabled, most
  stored pages end up on the device anyway, written to the slots
  allocated at swapout, and nonfull-first regresses the workload under
  iocost.

  The test runs mysql/sysbench in a 256M memcg, with zswap and its
  shrinker enabled (it wrote back ~90% of the stored pages) and iocost
  on an NVMe swap partition. Nonfull-first relative to free-first, 5
  runs each:

    throughput                              -3%
    p95 latency                             +10%
    iocost wait                             +9%
    device write requests per transaction   +8%
    device read requests per transaction    +13%
    pages per write request                 -8%
    pages per read request                  -12%

  [1] https://lore.kernel.org/linux-mm/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdX=
usG_EtkDNY8cbLbGtAw@mail.gmail.com/

  Thanks,

  Alex
