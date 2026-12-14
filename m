Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268989;
	b=ZfgXoVojFREkg52X+1rOtyXsQol2nfAqQEqfQu5jfuAJ1lae/G5Lbm6WDbJd0zgmDVYe
	 3ElGa3CCyRna6bI0rLgxTq+/Kg2buEbZ9bQ8S/BY+mReef0vcyqQ+827wqPQZD/XxtMl1
	 +EZhTTYRbonMhcTbBim8d35SuiGdPOmpxILcLaVZ/O7SMT+1aE6OPMYKODbspndQSq7pL
	 Bs225Hh+pPPp5XGYeACAgmHNF8q29FAgF619Obj/gFd0bun8ql5+ZxPedPGk5wOlcv+Pr
	 C7Ga+qYRwVqi2joWqSH9fpVX3iFNY0KVa1nMNUYSthrJwWdpLWv7H/gGGsP5H5PLcWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
	b=acwFjCEM0S6WvOAhpwTuur1oawRWHpHnRgq2mGNHruoteTZJ+YGUcrOxL3N8kDzkPxnW
	 fuJvETK6pZ5fNlAVXCnD1BDexLrVXS++kX5kfS5J64KUjhT6PYYS6yHoTRCDH3i/kOIP/
	 0h/0txk623HLgDd9XNruGA+zZA4JhxExW4p0Lao4jgMz6FUWkEpLAASaEcC/e8oqiQUGv
	 fEJdA1kjt82SiWUCaI7IA6GFQLIOB5oBbrAfHUW6jYvn/CPiC5Mf+xpQaR1ZjYyVjjhha
	 nRLWaJnTpo6p9LpvNjgJuRE5VPpzbmCiI21D5SBSHwrkWzAZTVltDsCWgRUoyFh8t1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=omnibond.com;
	spf=pass smtp.mailfrom=omnibond.com;
	dkim=pass header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=JctNbBDx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05656606A686
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05656606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omnibond.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omnibond.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=JctNbBDx
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so1098039a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:23:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268988; cv=none;
        d=google.com; s=arc-20260327;
        b=U82bDE96So8Bjs3SK6XgWnHOXTNf1JkEdEGNTuGcPwCzBrbZIBM3ZaCUYDS6WKeRBL
         B1+vdnUbUt2b786VSq38XayGnNcAzSAoHMyICa8zoJBdfr2tiajR6GSUHDFcD7Ln9y/D
         Uvl9DpYK8tmF1+mGdSW1jYzCAJLyEEUufzy2BgxMPmnvn7eeDCPltN9RFz+SNprp7xp1
         4lW4wm3Apuqg2knp3FvMzzDqb/d3q6oI3WMC5pHFsYzuwvYqGmILxDjFR6R1aWT3CT40
         kbwwbqhMInicvfB6x6uDEdXdyL0LOM+jboohDlZhuLoeHnZbOAotGFxXDs/eTYMoz2n7
         CXvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
        fh=d/gK/BVZB6dWu1Yr909wiBX9H6sp5aSrS8LH/ywA14s=;
        b=bOJcwhBZf6j5o/Uu0/B0DKQljp+Hum0msIP5V276wx1jEUFmRU03rdqByEHtGQYEiN
         AfhFMwP25Y6bVfKIfmKbR4SkXFHuRCX2nw2dr+LM/06lVGRJ6M8c62vmZi+MO2Qifr8R
         aOqqTa/6ElsNxTkm+6Yz+z//SI935WHzyjBpGQJMGmAncCPxY0sR3yTagGMuoAE+wdGQ
         Z8OzTVE9T5bPpf8d9H84XILzS2qCF9HqNAUM7MwYjs9zKIEUFCu2wT1eAJmfuK8cHkXN
         PvfnUBHrbzE9qwM05sMnWd6b3fT8QaeMl0sKya6OsIKuROmeBcwmC243pqyBGdArIUJz
         4cwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=omnibond.com; s=google; t=1797268988; x=1797873788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
        b=JctNbBDxnlAQNV4nva7nWjP6aMXSqiDbLztxsiBvAu9PMZZWcwJ2ilQNRvrZn8jgSz
         CLKn6LV2rPjjNkUYXF4FejgGVoBQJGOQChYtBOEO+AbwyxqVnLLdfdZE/R8jin1jU0i3
         AoLFLjif7+c1jkijQkmkiFF6qsI1THgJFR2CA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268988; x=1797873788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55Zh/N72OUZSz7UI1VsHCQN9Wq1VeXcWIexbyLfP544=;
        b=RpwjhoS/u1Xgy27qXiBQxGfP7BdLrNZQljiuN7CgO3qt+aEs4n8AbXyf5eSsDqEuC6
         hYJXq7p0SALYirNNBvMNMh5w6xXCqj8Ch54MpBzUJACGrxSfj3tku+ScBVJ2nZoVh8+v
         sGTudAEt+zcGu+J8Kjztf5JW1rEd5+R93xBN+7GtiKBEDCsMRJvKmRdmJOFjPVtg6wMH
         XsxD8y+uEBd2dd8g5FAb177bgXAsaYV2Va3yvfleOzmVYBaanNT+fI4CKw6Zo7cCcWL1
         YW916mW3u49s0FRXT1Niup5mNIwiGpbs8mPH7wrPDYdTKuS12UE/e2Xg3ascDpiNCcfT
         CLqQ==
X-Forwarded-Encrypted: i=1; AL+hErHx6f9yNVqSmFB/BT0Gx7VrozkAwWcWGiCMfH/mu4GqZQeEEwkpeUmiOxvKM6D6Bv9KJGYXKUuytpBeyqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9Z0DfJAIGbJdyTwIzln9RDF1SqU2FA15koJHvK854o5CWx+bS
	4XB8kcjOX0XNrSxo+dmzvwbXCo8ycVdSCDCkLMWgctUQNMbGfFZP6/0hOlYB7GlgSE7O2qizhF9
	A+QqTOeb+zI8Bs3Sj2OipKqAyEU6vzgKEguG7lLSm
X-Gm-Gg: AZFdTZdSejT1A/I+PxwglIQmCZz7WdUeZqw7PTol3BB91p8nO7EEAcII2s+NKOiigNg
	YtiJYwzwPVrxDNfzUWbsSBWfahFVnSHloIao5no7gcc6+JPjbl4enuh3hPIbK0Z4sNpDpQMJvEr
	aLwoeIXXSg45fJ49aXlnU3yP/BwV3VfjBEzqd7HT5bPP2OyELzkcUjYRY6aMrU0kPCkG/27Nxxk
	qpzBwu0S4Rvbed73AgTQiluPwbFLvnzQlHww3N7k/aKkIw2kN2tetT44jBlJnnxUZCOUFHVD4Kz
	sFEu6dGVwY7vVxJ9q7JmNIHj8N+ebpUENFp1bpB97seiiOttPxvQzAF0OfnqRypPfNq6voA32pq
	qtd7FZfIhmb5sbtZGpCJOFrFLvyMz8G2VOn08OoJ105l0Z36BpmyjqF/FwLZbKlLVe12wDW+kkX
	blx3oB6OrBJemhFW4=
X-Received: by 2002:a17:90b:2fc3:b0:3b5:4f49:b828 with SMTP id
 98e67ed59e1d1-3b8e0759aaemr6541095a91.67.1797268988296; Mon, 14 Dec 2026
 09:23:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214132834.228009-1-zihengw03@163.com>
In-Reply-To: <20261214132834.228009-1-zihengw03@163.com>
From: Mike Marshall <hubcap@omnibond.com>
Date: Mon, 14 Dec 2026 12:22:57 -0500
X-Gm-Features: Aa3M54qqD5Ca4rkeiMIo4V3hKftP0v07DWNTIfyrUnU7ORMExfI_SpDy0J-rwFQ
Message-ID: <CAOg9mSTKVCU2kbRD5wDAjYXooX3jmj2HSmbt2aF91W=roYFQQQ@mail.gmail.com>
Subject: Re: [PATCH] orangefs: free bufmap->folio_array in orangefs_bufmap_free()
To: Ziheng Wei <zihengw03@163.com>
Cc: devel@lists.orangefs.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Mike Marshall <hubcap@omnibond.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the patch. I have added it to my linux-next tree...

-Mike

On Mon, Dec 14, 2026 at 8:29=E2=80=AFAM Ziheng Wei <zihengw03@163.com> wrot=
e:
>
> orangefs_bufmap_alloc() allocates bufmap->folio_array via kzalloc_objs(),
> but orangefs_bufmap_free() frees every other array on bufmap without
> freeing bufmap->folio_array, leaking it whenever a bufmap is torn down.
>
> Free bufmap->folio_array in orangefs_bufmap_free().
>
> Compile-tested only on x86_64.
>
> Fixes: e61bc5e4d874 ("   bufmap: manage as folios, V2.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  fs/orangefs/orangefs-bufmap.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/fs/orangefs/orangefs-bufmap.c b/fs/orangefs/orangefs-bufmap.=
c
> index a557e1cf7436..968f868683e1 100644
> --- a/fs/orangefs/orangefs-bufmap.c
> +++ b/fs/orangefs/orangefs-bufmap.c
> @@ -193,6 +193,7 @@ orangefs_bufmap_free(struct orangefs_bufmap *bufmap)
>                 bufmap->desc_array[i].folio_array =3D NULL;
>                 bufmap->desc_array[i].folio_offsets =3D NULL;
>         }
> +       kfree(bufmap->folio_array);
>         kfree(bufmap->page_array);
>         kfree(bufmap->desc_array);
>         bitmap_free(bufmap->buffer_index_array);
> --
> 2.43.0
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
>
