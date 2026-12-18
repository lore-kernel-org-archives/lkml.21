Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622255;
	b=qjZWDrWquSR3cyDoOCck28T/DRh8ot8gRnY8NCxZPGpKOzFWaLKf/1iq2JV6F6nejegG
	 qqRq0iXw8Veyc46Gkj/+yijYEA07u0Sfxeufoa2Z73AzNxY187rTCIFU7GbXy9Y6FCX4r
	 DJoMxFle+vB779npiQgV9YiT6J49r/nTalKnOAqf88UgdKSxtnwG+A0/Llnt6UjwJhLj9
	 lHlXkuJ278NehNQzPTpv3jqMkDqkCbAOciK1S4Vra6tPHj1yQ641lrNp7+Nv7rmmOxWWh
	 b1ENFgIfef2NDB8ljbLq/EIhjbvjhZcjSkorf8AeiO9vWtZOnDf1LzDyrOnaLrH7ABA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622255;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=NIm2fnJ1Xi1eYrnVt6VUt86Phj2GnHun7GZN1D0tzkl/GqfHpv3ZtUIe2XfAGefuJKVA
	 409HKOInIWi1Ah9PGUgA4QAqUiZ9PFjx3oQFHjEhf/M9uOJz9my+X1HWNYyNVUbnRFi7+
	 xRA0E/guqFCiRegXlRvd9uM/WcaxiNsaVKoPWvGHMkU/FDq00W1PjZfJylyDq4ZcsaKCS
	 1kf9uSVNPB/cOdqFdYa5MNGDurn93AvRuLE6ntN4t+Zdp5zrSuHtY+ofZMgjB2KNMw/zL
	 xmKPOhI3oKBsfJqN+QG39nVsvDBR0gQ4a3ltTw+Bw7tf/o8+PMGtyRdxTMpOaDRMpJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZlVpnoCm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0551606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0551606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZlVpnoCm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=ZlVpnoCmG0XHTCRdlqHohSjJnLUSTEuSMP0iIs3Yasm0XSSOssESJ9emYfIqSGLSAnm1S0
	mm3myfrECWjnCWeOUsSCjrB4VXzCEox6omUarJb32scsZ6j7Zv0l41xoUJ5pLAi6QEkdEs
	bXkxTE5FDHHdfkXSputN1vL49SNuouw=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-527-TN5xfqybN9mci-fhCF7e-w-1; Fri, 18 Dec 2026 19:30:51 +0000
X-MC-Unique: TN5xfqybN9mci-fhCF7e-w-1
X-Mimecast-MFC-AGG-ID: TN5xfqybN9mci-fhCF7e-w_1797622251
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-6790b1d3bc9so3420870d50.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622251; cv=none;
        d=google.com; s=arc-20260327;
        b=qkjH0yayFsUG5KtocOszUbmqVaopN75HPtElmBe8HeYkx8YN2ChbIYoPT0GwkWms5J
         B7Y7Jl8QJpV6iqazLSAsfkH8CMTw5FVTqr6bxSMm/NoPjM0e5vKGb3g6IizHNaqUVf72
         VSw9FSCCd1IUROWlsiIsYgCc1GCYEvlzcJmAJHF3I5LeqtElDijQ2t5fl3o8WzsDyTV3
         8Nt/8KDnWcBJNC7j2MYdF7/An2tKF9haWGgVpEgdXpNmFWzQw1XoDq8v5x5paZzi7PO9
         kLVUl4+8MXTySNdeIXd2UjMDnP7/FB6ILx6R1pLu07WIqHsgtxY919XKvbacW5V88ZlM
         2mtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        fh=R0JVY39DNSO/jo6BwWUb6qWdFrG1OxTMUCJqLg4pM1o=;
        b=kZlnZiovp/lgaA15UDEmpRFgt46TiflJG3TG9BkaZ0NVMnBZR249bc7qwJIe6lAiZI
         Nj2wxFGSGLqLb9r9L1lncKRPJ8oqsaTO4a8DBIpTD8WeO9kIbYyXk1Su5Q2YKO9mhXzh
         OLyEP03q8Nw2z499BqZf4b26mUqj2IxdmcRBCAQmzjtRrVYSMw0RpwuGNiZaXOWLc4Sp
         vi6UfvpMAao9dE4l5Xj0GJYurB14XoOMdKu2yrDFDJaAgn5f1sQ1sE7dnIqEpNJ05DNi
         gIVWesbnkFHvcvf9ZzwKmuDHscG5mOuraiIhHUM3RiFplOJm9l1xK/56BkjYS3Jm3WKc
         eaiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622251; x=1798227051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=ReHuBGq3nrK8PxdUEXHY3TXCPMaDSA4HkysVigiHOfp02LnveD/JRq5Z0wYydvLP3Z
         BXlmJUQi/sclCEMZlfLPfI/BqV2QojKFLCxIi8QW/hSI2EXbOPZj7cVf342NvvN5D18g
         c71NP4kkoGjRE6TaKKIPepvvigze5V6cXnA5pQ9BLF+bjZ2cudNep+drfe2Lx784W30x
         xf88oHRGfJwFFF7t5IpXBLuqIAWtBdffHANZjY/iHFXtmQtFLUNzrWAtWUMWkZDysQDj
         9ofD8HwzeJ5wU6LNE8zvbWEjJ5xZ4Yoe53dcLGc9yWauOjBT0rvMtCM6vNtEa1TTfISa
         68uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622251; x=1798227051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=UnziHfeSebaxEqgGkSg1SMBuFNKFrf0f/ermWAyACj9Uizow39GhWpI8zDaFY2r/7R
         D0usYzS0B+4YiwNCp7zpwt38QW0T6bnWick6uqaL537OHqcAqdxa2PtlSnwtlrdLM3Wg
         n0gIzNU8oSk7lKQ5+5Sa9vA6l/EVT53OJA8fGZ1srVcMukm9sgAzmVIMo/W9suwraXY3
         Khdii/zlGBcnazEeurEmn0Tsr7/T/ltuxi6C5Q6qAXtydZ6dmwzDpaeVVa4ZKRaO/e3k
         PwDMkqHzf2zmi/s7GvIvHvg+Wjs3h3Bw6QXAUczrSPN+XkRq41Juxicxvss9ytdNAxOc
         WTBg==
X-Forwarded-Encrypted: i=1; AL+hErH3pQ8PyGxDW+mGYKxT7EoACy3Vb/CwQB8hJEvhOA/VW3GgZgIFCLlPFjhF79SHBEArEshIsSPWz6zhFpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc7vrjx32+jEgUbuG7zQfn2YwHhJTCHRX5lR5xa69FTYaamvMC
	/qBoGarPOe6ybcOnEL88xarkGDIuk3tTH0F7eDzQJsqkQPA93e9+q31x/dnb+aMNOI/B37IdBPb
	C3swhhhnQudMh4yicjI2ZV6dQAI5DPD4CoSpbII+6yp8ZfnHFfvn5sTJWkkdJYYgsLS394SPdtV
	gorhpULpTRC3zAa1eo9jp4tRPPz76ziKD+xZkGopli
X-Gm-Gg: AZFdTZeEDOM7N4uWKvTKqHZ2Z0PYedGkf560tdy91HUzpgeOWHAmMZDbc7R8Nb6vIsy
	Q621Oa1Dl0C9WsQqlVj/NKudLr06iYy6Lyl27HCdPoIYgtkPcDp4o1AiNs6JanPphTEKgeVwji/
	2j1z3HYJnEDOl1CETDH00rYMvRVl13o6oCiUD5Aax5LrmpjvI001wtoowLq87GOuUWI4x/rnTMt
	zNcrauzgqP/+YMbED/GgpHmptcWSVX/Gxj6FnfVUy6k7mwzi6KASR/HsgnkmzcRTdCCkgT3jt6S
	6GYMzpr55pujnJ7c
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-680cfa114bfmr1598172d50.85.1797622251305;
        Fri, 18 Dec 2026 11:30:51 -0800 (PST)
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id
 956f58d0204a3-680cfa114bfmr1598150d50.85.1797622250835; Fri, 18 Dec 2026
 11:30:50 -0800 (PST)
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
In-Reply-To: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 18 Dec 2026 20:30:39 +0100
X-Gm-Features: Aa3M54rJYhleo8EWxRed_i2czOv8tH63anBCx6wiSivXpcEvH6vsGhu47Vo4jPk
Message-ID: <CAHc6FU6VwsWZdLQ5rUqD7Y3hs9wLMTkYu4wLywTDcAHDcT7zqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iomap, ext4: avoid unnecessary writeback on punch hole
To: Christian Brauner <brauner@kernel.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, yizhang089@gmail.com, 
	chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

Christian,

On Wed, 16 Dec 2026 at 11:50, Zhang Yi <yi.zhang@huaweicloud.com> wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
>
> Andreas Gruenbacher reported a concern that ext4's iomap writeback path
> can race with a partial folio punch hole and corrupt data.
>
> When the block size is smaller than the folio size, punching a hole
> that partially covers an already dirty folio first invalidates the
> partial folio and then removes the file system mapping and frees the
> blocks. However, the folio may not have an iomap_folio_state (ifs)
> attached, for example when it was dirtied by a buffered write that
> covered the whole folio. In that case iomap_invalidate_folio() cannot
> clear the dirty state of the sub-blocks in the partial folio, so
> writeback can submit I/O for the blocks that are about to be freed. If
> those blocks are freed and reallocated to another inode before the I/O
> completes, the writeback silently corrupts the data of the other file.
>
> This issue does not actually happen at the moment because of the
> workaround I posted in '3c612a5720942 ("ext4: drain writeback before
> removing extents on the iomap path")', which drains writeback before
> punch hole frees the blocks.
>
> However, after discussion, we think it is better to create the ifs on
> demand in iomap_invalidate_folio() so that the ifs is guaranteed
> to exist when a partial folio is invalidated. Then
> truncate_pagecache_range() clears the ifs dirty bits under the folio
> lock, which is mutually exclusive with writeback, so ext4 can then keep
> its previous behavior (before the iomap conversion) and stop doing
> unnecessary writeback of the data that is about to be punched during
> punch hole.
>
> One thing to note is that for a dirty folio without private data,
> folio_needs_release() is false, so truncate_inode_partial_folio() does
> not call ->invalidate_folio() at all. The ext4 mapping that uses the
> iomap buffered path therefore needs AS_RELEASE_ALWAYS so that
> iomap_invalidate_folio() is reached for such folios.
>
> - Patch 1 makes iomap_invalidate_folio() materialize the ifs for a dirty
>   folio before clearing the invalidated range.
> - Patch 2 sets AS_RELEASE_ALWAYS on ext4 mappings that use the iomap
>   buffered I/O path, and clears the flag again when the inode leaves
>   that path.
> - Patch 3 drops the punch hole writeback drain workaround from ext4.
>
> Thanks,
> Yi.
>
> Zhang Yi (3):
>   iomap: materialize ifs when partially invalidating a dirty folio
>   ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
>   ext4: drop the punch hole writeback drain on the iomap path
>
>  fs/ext4/inode.c        | 22 ++++++++++++++--------
>  fs/iomap/buffered-io.c |  7 +++++--
>  2 files changed, 19 insertions(+), 10 deletions(-)

can this patch set go on a branch of yours for 7.6?

Thanks,
Andreas
