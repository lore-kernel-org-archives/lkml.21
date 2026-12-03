Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324295;
	b=ZS4qHujwc4SSo4uTKWU7v8TheyX3Hve7eU8I/e4xlY8XVJ+yJwUZhb4lLTLBceCB/j+R
	 slYtREJaFNZznfgIjrexC2AliU7OrhxQ6liNIgMxTXspkxQP0GYzyrc6Rc6URRR0glWBp
	 UwH9QV+zlujFQSOm/u0RwuWFJWeAHFeUQxG5mnbaNXoE/kNmauLIdds0T6nfj+7BUE9mq
	 5KKLnqY7C2uWEE1cXvFqSB283x8QcxkAZt/l3/P6o84h1TswN3fNE6j4JWJNz0I8xoxkG
	 GrWyH4bF/MCeloYckU4Bm9YDNY5WUKYPUJ/stekVb2jPFnV1s3/iyH+oXGQ60eNNOsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
	b=0zdD5iL5rL/LVGudlS6DGCV0nQObdO1Cp2Q8zTJWQL8bqcME/sco2XmhoIJje37j8BR9
	 ETzLjJvfB8qR5p8/wse7tIc3UR9bCA4kHWlJbtLlIwrhv2KfAEu+LL5AiZKieXIsh+Bzn
	 EjL6AcX8J/DYpsDRqlnZZ+4bKTVaTywHGGp4JvJX6gSOZ+crPJFVKYLml0U1xS1R6OJU7
	 k/S1i9iGotd6eJeHlz7xcuE4xu0eQp/JicMMgW+PxD13UakZfYgK/ozbExIA41tS2b1Vo
	 kiANmHC2LVDrrsn+Sg+Nq9Mqf+UjzdmigHgaK3X32/CGPcaICv5MhfVNev9JBynO0rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Th+3YZ1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2FF606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Th+3YZ1W
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afebb70b8dso1044861fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:58:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324293; cv=none;
        d=google.com; s=arc-20260327;
        b=lW2MQ+asKPN0+zseX8fD+5NF7entRaWl3tfGKkA7PFcDjYU95dHFZyc7ZkQ2P14eb4
         Y0I+/5equg54tFrXgsNvGJONCdwzHcUo/RdHbkIsmJxoianaTWF9ygRLuG/mWb4kJJ1s
         BwsE4Lw6/E0oKh2gXLhazD8s1++xTbtu8eMU1VS0FoOBGL1cLDVhyufsSY1l421gd7kr
         u4ucecWM/kpKnUPdp87I8DArQK90X8hDXq5tZPjB1lXsglps5AMWhbKpPPOKycyXos78
         /DhJ7VFRzXNxUH7Ne1mZB0NE/SWafsqd4gbN3jbKtSS8YHuEqBlfUZZTJA2suh3ASJiN
         rbng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
        fh=HsB5lsqU6hX1Scp8b7g0aIWUPY/unwATF/Yhb8Ylqac=;
        b=k3H9du0b7I1xGARwkcYfe+6Y1y6t6obLvgwr20kEbwabB2xJbfIWigg7geIvG86+5T
         q+WXDatyTFhtQD0jAsxcN84MMedC5xc1YCZ546mRXUFfTJ5438lULdaoiLRRL1RH6afx
         5o5CLnbYM0FlebDPXgTIkO42tHbHH0IrdOVSQNwjCTXg9cHY9Vq5VKFWf64+hVC9cUNL
         aieFV6Er2FFCEzxNpNuhc+bGpa9v0bMl0VaDfQWBRTasJ4hO+JfdMJ+ENVDStIaMwYff
         RjEY62seHyIEdxUcNDWE1+o/NufP9NLHdbn36sXFJPOIotPymIVrfcYxBM0c4PUDJVUe
         WRCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324293; x=1796929093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
        b=Th+3YZ1We1SoFOZuMC/DYwfTGpDzoqmAtpbplQhIc8bQqBi0lVyse4NQMoExrUBHwM
         l2DRRvD9Fy6kYyBSUluRLdWMqXoRalW/Ue3WRWkd31koOgyqmo+dcHqh3dYZ40mzPX+e
         shhPvCTxHj47RKWhfCOPu48G88fMFJVFz7eRiw7owgExt1hY8DeOjZz6RdJWM8GcenUO
         FmsNTNsofSU7G3vMhqSsnTYT0vtXQIj0N9OrYCSp5/e/HNPIJguV4a+hFldAbxjC0DUF
         I45ecMN3/sH9AzUcE2+T7Bzq4loaNVV2fDt9mlPsng4JgXzegwBztt2jUhZ+iFhIjuLH
         FJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324293; x=1796929093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lBDD0niXdhVbgxpg8PLKN955J51jdiKs+mVQPBVXQBU=;
        b=U865YrUNxgj1c4pTbuxgtRpACt0hmY5OZCUxVdlwhdXElKP53/6cbUsqIpTQTi74sT
         EQ7XixTPJK1nYmUqhVUfEaYAK5aHhgqVubepCC327efO8s4NHUdryFCO4iUZWR+35MdF
         j4js+YRP6XfBsoSHtNGfi02ORnJZpNzM8zd5vOIzMNHrIJCo4R+wHpb9YZzycTf+4C9s
         6NL6xEOlV+KKd1KI1O24lpxZvmOtE2wIt+EuLe3b4A0JrovRKzog3MxLAk/U06oakKOE
         j6E+RxlXqBHe+k9oHxdOPozqCq0xiXs4+8TYm1WZDSzvsof1Gv4qpAMJT0vVY81ZgpZp
         qWYQ==
X-Forwarded-Encrypted: i=1; AL+hErG8G3nga7TI9+REUUxf70z9JHdDtbqdro4XBhuVb+RNBIi5a5YmNycU/UmkHMjALRPQbVLSmSb71MUBuDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b4my8dhSd3xSDoX2Ka2aJ3kEMIXFZJNz7v87WGJV6PAT2UB6u
	GqsgznmFGOAwAo7/JFdyaaKoPd3DKvOaFTvlZlddYX07Eath1JfCRbz3xHRMoizKFqo6dlL68zd
	NzpxXVIX/tGXtdBMOlIao6DdCV+OZUgY=
X-Gm-Gg: AZFdTZd+JxZZkUGMdnWv8wfJiGKAwUth13IHrDclJyAzGiEcc3tZM+dgYn6TuyK0WM6
	REZqyZUSMz8+/WCo4PuBIZpdOTy/NWPEloYI5pTpQQvRRjf1Aj8OnajMNiyCpvkVhoTcgrDlvWF
	gkfMaozu3Du9fMxhrjNFYqgIEx9RldHbF1sE9z3Q2/JSi5wBZmCrQkV/RATBsDmX9XfHgLzLZh8
	3Y7C9Il1ZF63mSe2pMA19vqW7gWbDvf5hrCV0SBnlRg8J0z3FK+PFg9FCiIE95yoWOC0TdjXssL
	OeUjEZLymfMPK8ZRMeVXdTZtYoSCtmFINKebwbQcwL7lrZ7wn/bMr30pegRNLU0pzkbR3yirVVs
	lDzNwYhxONqcX+T9knAgSDRwAUi9XMsKL0rWWm76jx7EK9VZGFqDueDiaKSTHCVxFoI6GDi9T1h
	nlHPgaE3Z+bQkOAEnW0JPXs5Q=
X-Received: by 2002:a05:6512:2304:b0:5c1:4793:bf2e with SMTP id
 2adb3069b0e04-5c1bc80ecefmr14003631e87.44.1796324292259; Thu, 03 Dec 2026
 10:58:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179621419306.2665116.9781888624264863839@skku.edu>
In-Reply-To: <179621419306.2665116.9781888624264863839@skku.edu>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:57:59 -0800
X-Gm-Features: Aa3M54qFZJ_m9wOzYU2gG9ppTCccXHMmXKwZ72VVnNX98x6uhJJeeBhQLpmEonI
Message-ID: <CACOAw_xH4G30o5_cq3BJP04o4sPBHk6jagUZRY_TzL3LJxkfHw@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH] f2fs: migrate all curseg types when reserving
 device alias
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>, linux-kernel@vger.kernel.org, 
	Daeho Jeong <daehojeong@google.com>, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:39=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wro=
te:
>
> The device-alias reserve ioctl moves persistent current segments out of
> the target range before reserving it, but leaves the in-memory ATGC
> current segment in place. A subsequent ATGC allocation can then consume a
> block that the ioctl has marked reserved and corrupt the SIT accounting.
>
> Iterate through every current segment type, as free_segment_range() does,
> so no active allocation cursor remains in the reserved range.
>
> Fixes: eae3faf210bd ("f2fs: support dynamic reserve/release for device al=
iasing")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>
> The reproducer mounts a two-device F2FS filesystem, places the ATGC
> current segment on the secondary device, reserves that device as an alias=
,
> and triggers another ATGC allocation. The mount and device-management
> ioctls require root in the initial namespace.
>

Hi Kyuwon,

Thanks for the fix, the change looks right to me.

The trace below is from the reserve ioctl itself, not from a subsequent
ATGC allocation, though. f2fs_gc_range() skips the section of a current
segment, so the valid blocks in the segment of the ATGC curseg are left in
the range, and f2fs_reserve_device_alias() adds the whole segment on top of
them. It looks like that is what hits the f2fs_bug_on() on new_vblocks in
update_sit_entry(). Could you describe it that way in the commit message?

This commit went into v7.3-rc1, so please add Cc: stable@vger.kernel.org.

This doesn't apply to dev-test. Please rebase it onto dev-test.

Thanks,

> The decoded trace is:
>
>   WARNING: fs/f2fs/segment.c:2669 at update_sit_entry
>   update_sit_entry (fs/f2fs/segment.c:2669)
>   f2fs_reserve_device_alias (fs/f2fs/segment.c:2759)
>   f2fs_ioc_reserve_dev_alias (fs/f2fs/file.c:3861)
>
> With this patch, the reproducer completes without the warning on
> fe6ff8d5d675. The patch also builds on the current F2FS tree at
> b61a029304bb.
>
>  fs/f2fs/file.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index c80dbbe76f8f..ebfe010fec43 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -4111,7 +4111,7 @@ static int f2fs_ioc_reserve_dev_alias(struct file *=
filp)
>         f2fs_reset_gc_victim_resource(sbi, start, end);
>
>         /* Move out cursegs from the target range */
> -       for (type =3D CURSEG_HOT_DATA; type < NR_CURSEG_PERSIST_TYPE; typ=
e++) {
> +       for (type =3D CURSEG_HOT_DATA; type < NR_CURSEG_TYPE; type++) {
>                 err =3D f2fs_allocate_segment_for_resize(sbi, type, start=
, end);
>                 if (err)
>                         goto out_gc_unlock;
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
