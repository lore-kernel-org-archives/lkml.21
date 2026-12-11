Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011454;
	b=dTg9KYUdwCPcWDM5onoSNKdAAV2SOk6NGREmwLOppGMNccAxf60Uwf51nnhObXVbvob9
	 9W4savvnZrBxD3oSMjoI/lnxgmCAr4vHaH23624DaV8AMpYULogBHwEiYM0Gx3bFUB4tU
	 N/sZy0hDUVsZxfuQlOqjL0D53vIiLz2aZU1IA0fIRAg0vKKqaE7vx7ZIy9MOsM5zvs+C3
	 y6jF+iIIX35+VtH2iAQtkxAZdejcUleym7c8eGf3n10+Be3bRumHaMqjbZJYulJq0XUdt
	 +T3rAGm2m1dvoKCegL8GBfOYBxBNx8YT9/+udKOLj1bLwb8xE4D1UsKI2eCNz+Tr9cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
	b=u85iHVUIA5a+bIr/Y9BwkM7paqlYReAFayCSGPtdD/t9fzqdCfn0XNqXQPhyMyvA3Rcp
	 KGI0OMyiC17vnQ1STtMqEyfA/KLGBR41uiv4W5LAjf2dQ73ZIAEm3/R0qXRkreYPiGpK4
	 eYCS/Z6ce7nCsFuS3CwEae2+h9Jhx1R76vk9FcGMcAb0lZCtZLXs3a2qKnVnJGPX/w5v/
	 wceTNJGEpmOCUOL4q72m0BdcUxA3/hBJlG3RbIcpDpWNbJY2+/xPEhtcLzW8Wt4QmY8Ki
	 fzeJUZnFOVD8DThQPujP7/HpUHkb2qO4AX8hXtqIqxA3aDrv+V7F9BrM+p09WB7uCcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIL3G29o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D12606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D12606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIL3G29o
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e62bd929acso536938b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:50:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011454; cv=none;
        d=google.com; s=arc-20260327;
        b=Flc4warAY+oRPYTPY9j8xjIR6azL4olzBBr6X56/TGvw7aE4JaZkc8/JGXz5Anvkh5
         kQWK4aHWObtD+zgZZRoEzOZMdalx0z9AUPFYtyXurYMgsS0BQCTLvJkO8fcxIVDPLAoe
         iKKKyZ/Uc1Afk522p5OheIhZsxfUkGs6jcYutxEyfcNj6GxQ666Lzeb61p5w4F75wk43
         JH74wskndNOGSNGe59hxkQpN2KIGZOUHl3sRpQ8LiyxDu+avgH9t7efOikWcVwQiX8lT
         CRhc4Ol2NLXA111PVnQN0IhkQ/T4nJ3oH2vPxwD2pRd+X5soVCBICy7qUPBD5Nx4Pp7M
         4g6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        fh=h/B/54DsW7ikDTlB51um2AphzO13i7JDl7+dJz//aos=;
        b=QdyTIIpEb6AGCaQ0ZE2yaFDOEUuoV5NGqcHgsC81AdSDZ0ufpe9BEJOqIW9W1PG0ow
         LnUc4+2+1VJocDuOaaKHzubr2vxRHCIeuElxHUn2HVdXk6oAmDn0I9rfpVj2KM+FsKm6
         udrfK4N4lDctY/M17a0jNaTj8P+iGBUbRlbmhvCFzX4jVG566l7+b44gOQOqCoKuaE9k
         hlPofWYNeokvv5D0E4LkeRHpicwHq1F7nMny40undgBxTb281RB0lIG7amKxvMFsIeCM
         iJBoO6mVamULXmD5VxZ3+nSAVr82+kQpKpsdGlljMK2pWV8OrEt4GbCS/JRXwr76eOk4
         Bi3Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011454; x=1797616254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        b=zIL3G29oZJeSeWZWJ5he9lkKbUW8Ym1Dchi1qniCr6QQT3FQud1miTq+M2/qXetNjY
         /Z1u1rXUPWjFIAvNfV0CENm7jFv2z7HOujliCHKpBXrjE1SzOHQbb4nEOeLpsbiUKuuh
         8RXfX8vlTgMOZiMMsVWL686ReNrsjXLH8O5ZRFfFv0Se6Icr0YNVHiS6+0FqsfblB2+M
         T8MVQ4k9Yf47gTVwet76bFvsHQ9RaunB+IFTOP5EezmvVa0PNuwUe9AiRiqQQbCdOjJM
         LvCiGqL3yAlPu1IitTGzIWasvjBBT6mpATxdtkX1F+yjGuLBCVQTJAV0t+eIAhy2Kunh
         2R2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011454; x=1797616254;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kzc6rTeu+RE2VfWSCF39VS7DaDxrSbiXFJTwiEDaHDc=;
        b=cty5zDDjKofuhPU30pLYeyNe+t7ImkA1vGGKHpCYa586qGm7qjA9+Nu67RsXn3gmwZ
         UXTgliRDB4v4yVXJC+JKVyCUbEgWAXLYW55ncnE2SaCSLDkE22MEFB7udD8KllhkUO9U
         SGoZ24WkzR0+r/Xks1jt/vwHZ8Fxc0Lqix0R888uKrosN8SQAn3OF1gy5JNemH3e8PKi
         pT2WesOKxnKiZa80HvIQ8mpu1TsRZxKdZTKT5UFhXBwmUz71P84rtVgt5dtzJNdtEw4y
         2ilxcWNwSiDJ1thH+ImluDSd6MdNUKAa4L+5/2D6Z7ByY8dVSZW1CfpccQ0Kc1q9g/Ow
         N0kg==
X-Forwarded-Encrypted: i=1; AL+hErGnQiIKwBWgQdr0BK++RkDymo64+qYuvS0nkH+zNq19RaHTYiWqzcusf99C5mZCCpGJftWlu+54f0klIPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuNkpt8OBfVxQRSb7q+Jil+7ljAWL1wKZ9UQRTNwMfrFLxjcrx
	eQ5rE+Ypi1woJGvm3LVCpUDcyrafTpIxLwsdDUf6JWar+ckrX4COCudsDWxTbXgTCj6q1u30U7S
	tPUDQvKd6NN54cspMwO+mtWCsv8AzE98=
X-Gm-Gg: AZFdTZfiu2MuSveC3Mg6hdUeS5HSNQ9D15mt5PCgjHihYbVenznAr6VaRKe42ZGZHEQ
	n1JJZhWv4Bgjk+kRwkQuURiM59JnWNLKq6hJeI2Tht2gm8s74Q2h8curyPKz4GmXEgPqB7d3wrA
	859dqa7T9GtJ/wspBUvMbsneNKyYBFZDR5+9M3T0Z7YaEDBDwCD9zEHslxyWIo4+7Nla4AezJgS
	lkS8nwxKzdozChNPnAXLJFpxl8JbC+uxeeU5xo15OTl9Gis9ux1W0iu8cXjNeIvfpxhVhMaePo2
	5/SFpSdGDHPwZIPHdR5a2MbpWoAdnesZ171GP9Rs0352/kCVFUwHAEaD7+MWsDSaZ40etbKNEOb
	ao59U9liwNqw9VakWMF0f9vBmA7vDxf0aeU52TBxpRDvFdwq7cdEXsDgk/s0kvU9wIkDEqyw6AB
	rpF3uqd+L7gcuxZmugvQ1a7MO9a2+fE/t0vqMN7GOukyCL0vE=
X-Received: by 2002:a17:90b:1e47:b0:3b4:1a5f:8664 with SMTP id
 98e67ed59e1d1-3b8ba8a6ee2mr2793012a91.65.1797011453541; Fri, 11 Dec 2026
 09:50:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Sat, 12 Dec 2026 02:50:40 +0900
X-Gm-Features: Aa3M54qdXU9wQwsQNphAtyv_08FmT5A65RXKeR1aowuQ_83iPHm8r4wDlrlg08s
Message-ID: <CABFDxMEFnPLzk+soZMcXReaMmTqRJ128hF9-UvxFMFDQYUbdvg@mail.gmail.com>
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, stable@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>, 
	Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

2026=EB=85=84 12=EC=9B=94 12=EC=9D=BC (=ED=86=A0) =EC=98=A4=EC=A0=84 2:03, =
Harry Yoo (Meta) <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:

>
> From: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
>
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
>
> So copy only the requested size instead, like krealloc() already does.
>
> Cc: stable@vger.kernel.org
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
> [ harry: use page_size() instead of ksize() for large kmalloc. ]
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
> Changes in v2:
> - use page_size() instead of ksize() for large kmalloc.
> - Link to v1: https://patch.msgid.link/20261201165256.1286791-4-ekffu2000=
98@gmail.com
>
> To: Vlastimil Babka <vbabka@kernel.org>
> To: Harry Yoo <harry@kernel.org>
> To: Sang-Heon Jeon <ekffu200098@gmail.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: Hao Li <hao.li@linux.dev>
> To: Christoph Lameter <cl@gentwo.org>
> To: David Rientjes <rientjes@google.com>
> To: Roman Gushchin <roman.gushchin@linux.dev>
> To: Michal Hocko <mhocko@suse.com>
> To: Danilo Krummrich <dakr@kernel.org>
> Cc: kernel-team@meta.com
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  mm/slub.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/mm/slub.c b/mm/slub.c
> index d4a5985e8356..e27a3f00a295 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -7249,10 +7249,19 @@ void *kvrealloc_node_align_noprof(const void *p, =
DECL_TOKEN_PARAMS(size, token),
>                 if (!n)
>                         return NULL;
>
> -               if (p) {
> +               if (!ZERO_OR_NULL_PTR(p)) {
> +                       struct page *page =3D virt_to_page(p);
> +                       struct slab *slab =3D virt_to_slab(p);
> +                       size_t old_size;
> +
> +                       if (!slab)
> +                               old_size =3D page_size(page);
> +                       else
> +                               old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);

Thanks for the quick patch, Harry.

In v6.12, get_orig_size() does not handle kfence objects. So do we
also need to send 9ef8568bd7cd ("mm/slub: Consider kfence case for
get_orig_size()") as a separate patch for 6.12.y?

>                         /* We already know that `p` is not a vmalloc addr=
ess. */
>                         kasan_disable_current();
> -                       memcpy(n, kasan_reset_tag(p), min(size, ksize(p))=
);
> +                       memcpy(n, kasan_reset_tag(p), min(size, old_size)=
);
>                         kasan_enable_current();
>
>                         kfree(p);
>
> ---
> base-commit: 4eee01b1742414277e0b4ff1049f2402bdddfd54
> change-id: 20261211-krealloc-fix-f41f4f290c0f
>
> Best regards,
> --
> Cheers,
> Harry / Hyeonggon
>

Best regards,
Sang-Heon Jeon
