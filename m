Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840022;
	b=d8LXLj/5aojus0KkeOTLj6AyNmmq19Va2vs/g2qvP+r3g5UJCH8mju0EM0BHR4m4N/nd
	 vSpAnLdsNxMYSMkmpsv92kbIjuo4YffPsWVpGudfircaNRjMqxFuKZLySX1yz0av5pqwI
	 v3jjoC7KHYG11cAxmHzNd8gNvgKWAB8lztju9RgkO0wxRcBgKWQgA3erZGYWMS9ltDwlL
	 rFoJf+vfPguv115BJtOYGpy7p3pYD7X6mItbRpwET2y4djjH1S6gRHfBfcCjYLLpl1mfF
	 XhCqMlRHwQWF76NGHZEZbvkZV1vrfw4Yje2lCf5426KOpXHzH8tUzl/zvIzreiP2a+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840022;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=IiGq8peJ7Q5c80lrFlucesDKOTQQUbC8lfoVLiiEVY0UvU4JlBStn+vxdfygWEGF+jh/
	 x61YCVAIXIulS4UvB9NRFDw7/Ys7rC364p+diSQprSkcyqz0RD1Db3KC3QbLSn5dlBhcn
	 9/tr5CS34w4/uviVUwjl6/COtgeLHReLIhcldalLV3Vz6UJ/eCuAYNBfYVfoCQUOZ8QdA
	 ZkR54VEIhFrEw1NcAkPFwx/YXZf0yhNe78hQImdPO3U03ZD+sMvWi2CuXslh1CEehP9Eq
	 DdDiWrRcRDMwqH+EV5Zz8i+w5aXQxwcWsl9g9+8Q4qo6q13FClAiZpmGT8kNwE7TfDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32927606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32927606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkMAfS56;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=R27YqZ2e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797840021;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
	b=CkMAfS56QBx31jaKkT1Rkv7lkap8DRVzt6lMaWoEuGcKE4Pct7cnlZAwlYEhaQSaY2JFw1
	UiodIDBWldssD+mkQn2t/SKRxYSe3DTyjRcPU2OgKgNQG/Ow6pNm1upu1I8qb/VHx5k8Na
	LS58xd+WFbHSd3D4uI4kIHwUSggzmp0=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-625-2xZJ3yX3OsKPIDeNlgrdIg-1; Mon, 21 Dec 2026 08:00:18 +0000
X-MC-Unique: 2xZJ3yX3OsKPIDeNlgrdIg-1
X-Mimecast-MFC-AGG-ID: 2xZJ3yX3OsKPIDeNlgrdIg_1797840018
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-681e2b79a91so1967744d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797840018; cv=none;
        d=google.com; s=arc-20260327;
        b=dPQuPhdVvRTP5gkI4AxqWjSTx4EkzbT/5tyjrHeWdUv0FcfnxCEJuc6DTqkxVhgwI4
         90vAll4GX12QbjRY/cX63GqY5NCGwUiS2s3MoMFb603jnMA+BWFZBfD3vAVVzTq2ULPb
         PPlALFt2mcjlvqJn+Y9BvdLYKTa3rTcmBehAEzs0doH5r2LV/t0Q432kvWesNljfG9VE
         XoH1Ex7kDD3qwKpowOCHqqKKK9iX0mOdeyNDl6NLKDdcgNbtjfrwu8aEg4vSI9E1nWvh
         PT+XomfwmkWlkgvo4fcLv7id1s/X8VjOUvT6g9ZMKJZRz1rB5pSkM+JT5cLt351NhDk8
         SKSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        fh=ext9dwm8Zm/rb9BOdiUpxbzTkwr5eZrnmsH7Vyp4qS0=;
        b=DtWwh8fxrC1a0uZUN3UT5RWZezon+7zhBZ104wRtSaKR9SLBbYwHW3usR/IObQStgI
         8RjJvPrv6/3/aGiCXyYwa+y6zHe/2kEtzCL9ddlkd5DPhfecIHLBonQljNI2GLsguixH
         LaRcbUi6uxaaKOEWxRxDs2WVqSwzyDBELLuwsLZwej2f0Ad23CE0X0eL+noNSc2RzQ2X
         1FyOXaX0FZowmFPjaPN2fCPDv1qQHc2aDGTm8X4gztZKkTvX6TaKzaudvQnHZDCH4wE/
         K3X/acWe2Rt4EHZCkR8LT4gwxTATeaZHXby7kVQKeLrrLrTQZCresaIueyQxWRjaxeWu
         dDBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797840018; x=1798444818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=R27YqZ2eVFm06KWF78aKG7NpSwHjeKQsRdep1coqIw2YzO9JVDpuT/ICaG5Ii7FHV3
         43SX8A4lgULJpAy2bP61hgMttxftfKMAsea09vwclrpQ24uTZcksCBeQdurHDMJsSdM5
         cPVifSi8sl1U5woHZREztLIwqk2sMatcukZCalCFeoZapdYj2LG3Z0Bfr/PCBhMhOi+r
         tEp9fXYZetvq3K9WgBuxbOPbK2S4dmCK6JRnRemUwHp81RwywSzJhXaowy6Fv++kZjR1
         SFb4b4Kpi5gGWmqtR+zG+fY7QoHCXPXbLSGNQdd6ERJr27JDuAHcWYuoGAPSxuqqz9wj
         uyUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797840018; x=1798444818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+qmTVHFsWfndIrNwpj54GaxpDvS5zbQiq5A5/VqVeac=;
        b=y+vXvw5mMXFZyWDmQITmVIcFYDvKkrI3/N75Nj86nmipK7xSy8nrAmdpCNGr0HGv2h
         cBPBHD1k4Cj8FoStjUvYgTWneVwmxnck/WEGk8ZcizTkyy6DvxPRozIKoVbwimWfkfXO
         HQzj6v1DSa5nK6nFKRnavBHwaEGL37Jdswnjp16T1b3r+15lJitEmOgCS8MfjBpNw4PI
         6z4XFlwD0a26TyZNJ+0WipKZjikQc8MtM4nhdjnDp0rlPFS6vAOjejn4dHhBBHBKyDsQ
         tkGmmNEXt/szRe+kCwpXIVW6r4fts0DLLLkEJuVmggkqGZQx7ud9H3fHWg9H4yQXpFIL
         jUVQ==
X-Forwarded-Encrypted: i=1; AL+hErEzGcZYfCJbiyVYzzJQhI3mYWbp3CDR99YR7lxUUX2WNvJ/+70i7jia3Y23TP+bD5S2CTGbAkv/Kl1UH4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Oc1Nxx9j4dfD2cNdVWoVvbdHICf2o0ewaYgu+uewx4ncFzgk
	e2Z9iN0yi/XtxRCtD5HhFVPw8+e6nXVidu7dgR76WLT0O29MfMSyxR57pxRWc/rtkPg2sc23OB1
	DPtVwkZ83mQ0BKSYu30aO66yVw71DiYDU78mSERAG2KVKiavCyT71jbZ/eBftZMVFZtSE+zFBB9
	N/C6/d9MSz8R3vceVZa1OHbki2Tg/QRZVYbv5uzduC
X-Gm-Gg: AZFdTZftRnbsBT3qdW6SFVVJ0WzZCLqgGM+nQ8Yoc6hpfLmdznUOLVeAzkOPTHmnLbY
	8yggfyiWjc+z20tODaZOgR8K1Vt+F/mLMRMhotqqV8AmI36HXnvpFgeJykGa/ChPRKiaMdLJOdL
	E0VIs/ARE6XOGMp9oA1VW9KgkpYWRbenRT1lC2wyvdO5EukYMzYQ8KFoNb7L7V9OvZXquEc75mF
	p69D2fsCJ6a5ZdRlo78hKYOm0+2U0uBnAhUn3ZEHBnA0gvTW5jeATgVesEmD0ni3YgHHbyeH4Pk
	5Sdb8NKxMkkdAoi4
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id 956f58d0204a3-681d97263bamr1429843d50.10.1797840017991;
        Mon, 21 Dec 2026 00:00:17 -0800 (PST)
X-Received: by 2002:a05:690e:4882:20b0:67e:599:a710 with SMTP id
 956f58d0204a3-681d97263bamr1429834d50.10.1797840017412; Mon, 21 Dec 2026
 00:00:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com> <ayjMBh8kQxruweoW@infradead.org>
In-Reply-To: <ayjMBh8kQxruweoW@infradead.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 21 Dec 2026 09:00:06 +0100
X-Gm-Features: Aa3M54p7u-KFEogWSewpdTrV66lFHJKW366YQiikAbOn1U7-hLUh9pyQwO1NtCE
Message-ID: <CAHc6FU5tRze4srinrTqqqQM1426ae7Dk5n91g7G6LB-mdt=5UA@mail.gmail.com>
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
To: Christoph Hellwig <hch@infradead.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, brauner@kernel.org, yi.zhang@huawei.com, 
	yizhang089@gmail.com, chengzhihao1@huawei.com, yangerkun@huawei.com, 
	yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 07:49, Christoph Hellwig <hch@infradead.org> wrote:
> On Wed, Dec 16, 2026 at 06:39:10PM +0800, Zhang Yi wrote:
> > From: Zhang Yi <yi.zhang@huawei.com>
> >
> > iomap can now materialize the ifs when partially invalidating a dirty
> > folio, but a folio without private data is skipped by
> > truncate_inode_partial_folio() before ->invalidate_folio() is called.
> >
> > Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
> > so that iomap_invalidate_folio() is invoked and can clear the invalidated
> > range. Clear the flag in ext4_disable_buffered_iomap() when the inode
> > leaves the iomap path.

gfs2 will need pretty much the same change.

> Should we do this for all iomap users and have a clearly documented
> helper for that?

I guess xfs doesn't really need this, so it may not want to pay the
extra overhead.

A helper would be nice; it would allow us to document this corner case
in one place.

> (or even better do it implicitly, but I can't think of a good place for that)

I don't see how, and without implicit clearing, we would be left with
some awkward code.

> > dirty and calls ifs_free() otherwise. One side effect is that a dirty
> > folio without an ifs can therefore no longer be split, though this is
> > also consistent with the traditional buffer_head path, so it should not
> > be much of a problem.
>
> This is a bit annoying.  Where in the MM is this encoded?  Can we come
> up with a way to not prevent this?

Thanks,
Andreas
