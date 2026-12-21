Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797844465;
	b=5j4YytQGyezteqrEIOoSqNBdi1NB5NIC6qi4xTq2fEsW2B4dssZ67Ne5bm9wEvBUh2gf
	 gCU/mZUQwdHhCrCXCmkxNQdegdlWJWja+1a7BNeBJDKmbOl3w9dZpP2jYuNNAjflSbDQM
	 zXXCv+Y4g5UAC+rEIzjkQ/OGugymj2TgCQZ5seaDrrUJ3JRYZZjib/7jj0d7LehyH4bwt
	 Lm4LZryZerwS5TSNaHYrNd0HKx9fDZms4IjDfgAW78VMwknjLkop9aezOU+u5xhjwP29i
	 DDblNYmLxDOc2BOqF4OmtZSB62AdjnNsQfWWe4QMT7uOOzPXkon3jwjjidX7tOA70gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
	b=sQRvOC6k7J4P9+qbXAd6sg/Yl90dzUPvN62o0Zsh3a7dx0HYesv/KnZqyBJmbciQpM84
	 H3I0boFFe4S34CBq7LxBKCaRZrLMhPZzoGYkmWMJlPHtNb3LjnobgmLJbEoILyTJHXB2t
	 L33RAQ4HvRqpyLZzeUlYqk6FD6Yew0ZR8iUcX/vWGsTkI4LQBbrqUj4sYGlbI+6TJTIvb
	 MCpN5BZDA3MECNcCtQ7D99UlYooQK+4pVii8GJLe6Um73tbJyHaanJ4e/RdoO8pL7EYff
	 qLtleeLONBwM5mqeoaGAvKPQyLWPeyN4qr2EMAN9PkyvGPxD18LDoAoFxwBN9rap8mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WHeQ/bjq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693C6606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 693C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WHeQ/bjq
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71e022635e7so2114353eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797844464; cv=none;
        d=google.com; s=arc-20260327;
        b=Hw1TbP57ubp39yzE2fOX9PhrJPJizVQDVOR2E8PYkFCVYeGIjf96Xx1PjdSaZ9Kfm/
         iUh9VH+Jdklp54JmdJF4HL/cEiCoWjWFzWlQuOcG78S4VZL3/be0ucjwSUnVOHvzcalk
         s2Vw+w4X1q/TEf2QrC0igbGVKLzZXNAZ5gW3DBDlYWWAlvnt7T03bBTey4bFQhjiT4Ds
         x7+fWB2EQLTO6Ud2Lj04nZqZVidEbhSymFDCj5KTwc7IkZ6GxdPlsMOXvcEXPB9tyyti
         LyR4dv61GTxvWXK6YjwYgPwbxX0r5O+LA5DjHeNUHiEweyYt9F/Ba4wHx8asOzh0fsnE
         Y61w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
        fh=q9OdRMfdMPqgpiD4RhBKwLkUDBtPvjdBwSA9dSZXm3E=;
        b=K1oGPEFEuto7rb/MyKom1LjUWxABytMQxKf3pWSoTyZSAdqLyMAzWzOmZgpE2SlHuU
         lWf4iKretdDFEvtGMFlHG5TZITHiF2iDBbodCG66/9iJbQotxw0RDhIVGM7/qMFAQzB/
         1S89kAApOhM4USjIoqUXbi6hUPeA6Cd5cY1URBfzWOocmzrdKbDz6s9cgA4wUlN+hZ3u
         Tu1hMfNhIyMsiK6Tq8/3yX4RBo4fTGnSyzp4yMCD06AF5AWWlS9l9TDtOeKcDHKRLWz9
         07Fgr2jN5LKGVRXXyVLRpY5wDyaC/cvVvlD28eIYOWvO8J8OA3iYd/5YUrc/KLDBzvcm
         C4hA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844464; x=1798449264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
        b=WHeQ/bjqkl2yrJbikykEp1Mzd++SAjEMS9djAGhXW9g/ugRPglF1hIhIiqElCmylhT
         fG5kIIijDGcHHgQToRjDIxn4fJ8ovFWXG0NRFI31LSTPUFlx8udhIEi/9QHzYON1JJul
         iHjLIFURk8BjYwIjZIpatVSU3MYFt7QRsp/avtTeh63lA0qsPqPiYxa/XKrmkLlbzUcu
         GFREV2JWewz2RlemkQaoUhgtP6TA2OFSZpBxRnlydnipRiNis0fJexrekVGIeShZog7M
         jEWCOkhJj5sKAk0m0RNKFAi/UPeESE1WBMYO0xJzmUcD+lfPjFCDMdV3fIKitr7PnZyF
         +3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844464; x=1798449264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
        b=gJ7EPEf+jhDRA/TDxHTQvVzN2URI6/z2NksAuP98CVM7R9HU2F6KWEvuNQkMyycSuS
         ZXPQu8uSAenpSUkz1PEd5KThtpISx2VjQC3vQ2P0yN+ea8yuYm3x/2XIxvIKz+fDZmpG
         Fvikzi8e3m8X4eXhlU/dhRYGV9le9VyUg/nyraSjnlzic0sj9DilL6HJkcC8CsUjDbV4
         S5Y1bMBfBxagIzfh1CmDFDXKAeQo8YfrFyhlOggTOtq5eEKi7qiY4loCsQt3RSKqsYuk
         Pwad92kHjSoOFnOWQLOC7Te7PM4CTiVVoSoc2OQm4Vv5Ej+CNUN8stY/pB0ghjP7GpJH
         176w==
X-Forwarded-Encrypted: i=1; AL+hErH9nGoQwfAlR1zRwLWUWn29Oqgx9AsRBgtUEEmijkJMZHiBCGg4shL2h0lAbS9jX4DKOCp5tLJUQS9CAYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRGm619BXf5uSVBRlzNOTD5Jyw0tPDa31aH5o05e/4isvfFqiX
	87i66N0gbehJUy6ULU89HSiFBtDVvG4u2GtWqZZg3B6f46LM55qkHFJ/0VmfwPD+ebJ6jq0dI50
	c8Q5prSF5CG9tyXwKS5XWjaHItRVKf9s=
X-Gm-Gg: AZFdTZdgFGUKMwbyFC7HkozdRfctfH6+UGV2ZvNy4R6Hvyb8y5D/z4kO784a02C8hR1
	xP4WqxqrCEOTxGeCR/FeAX0pX1GlMrYUFc6tDWQc4SlJZV/IglY+fUoBBlrXrND5tCy9QUxDLLm
	DU8caTTVAaPWIfiuCVYc9jEnhxF4k9Xwe7bcS3gBeYEqlhEdmQ+7gdmDrKrK+5YPHDfXj6nnKsh
	artH7AmUFlLVJnpG8igCWbYxazzBg/7yznV0QwlVh6dsCsPq8mOpnavQa2OPLRM3kvL9GoUTTvw
	SssRm/FxmEhjyqIgvsSBVym8JZRHSCUAU6VKLCQ4qmnPJPaAuBD/hBJB9Dh/TVjqw/80uLYoKAF
	Dxexbv404SkSQpLwIuG5PzBdj7iRoVAnI82tCX6NKWy18YcMk7VGQM3ixbv6p72hYhpCAnOg2yI
	6P7BCnF1jZg+ApwJsR45LceJuN4U1SuBdUyrs=
X-Received: by 2002:a05:6820:2019:b0:72b:2fc8:134e with SMTP id
 006d021491bc7-72eca935201mr4598460eaf.37.1797844464011; Mon, 21 Dec 2026
 01:14:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220105010.1509884-1-wirsbf@gmail.com>
In-Reply-To: <20261220105010.1509884-1-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 17:14:12 +0800
X-Gm-Features: Aa3M54oqG-FWcrAdFDo0AOAmd4FeLPkX7nG_RMtp89sYeNKa7WZH6ckZBlO0WpA
Message-ID: <CAKGbVbstg7tuMYO=84Ep6b8skpua0_nEpcz6yDGAembqiEhUvA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/lima: serialize heap buffer expansion with bo->lock
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 6:50=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_heap_alloc() replaces bo->base.sgt and updates bo->heap_size
> without holding bo->lock, while lima_vm_bo_add() and lima_vm_bo_del()
> on another VM sharing the heap BO (e.g. via PRIME import) use them
> under bo->lock. This can result in a scatterlist use-after-free, a NULL
> pointer dereference, or stale GPU MMU mappings.
>
heap buffer is not supposed to be shared across different process and VM.
It's only used by a single task stream.

> Hold bo->lock across the sgt replacement, the GPU VM mapping and the
> heap_size update, and make lima_vm_map_bo() expect it to be held. Also
> make lima_vm_bo_add() fail if a previous expansion left bo->base.sgt
> NULL.
>
> Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v2:
> - Resend after v1 was not received by the maintainer.
> - Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked=
(),
>   since it has a single caller and asserts bo->lock via lockdep.
>
> Note: separately, if a shared heap BO grows across a block-table
> boundary in one VM, lima_vm_bo_del() on another VM can dereference a
> NULL vm->bts[pbe].cpu. I'll send a follow-up once you indicate a
> preferred approach (guard bts[pbe].cpu, track per-VM mapped size, or
> disallow sharing heap BOs).
>
>  drivers/gpu/drm/lima/lima_gem.c |  3 +++
>  drivers/gpu/drm/lima/lima_vm.c  | 17 ++++++++---------
>  2 files changed, 11 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_=
gem.c
> index 97e1dc541..7c075a773 100644
> --- a/drivers/gpu/drm/lima/lima_gem.c
> +++ b/drivers/gpu/drm/lima/lima_gem.c
> @@ -69,6 +69,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm =
*vm)
>         if (ret)
>                 return ret;
>
> +       mutex_lock(&bo->lock);
>         if (bo->base.sgt) {
>                 dma_unmap_sgtable(dev, bo->base.sgt, DMA_BIDIRECTIONAL, 0=
);
>                 sg_free_table(bo->base.sgt);
> @@ -93,6 +94,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm =
*vm)
>         }
>
>         bo->heap_size =3D new_size;
> +       mutex_unlock(&bo->lock);
>         return 0;
>
>  err_out2:
> @@ -101,6 +103,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_v=
m *vm)
>         kfree(bo->base.sgt);
>         bo->base.sgt =3D NULL;
>  err_out0:
> +       mutex_unlock(&bo->lock);
>         sg_free_table(&sgt);
>         return ret;
>  }
> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c..fe904f9fd 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_b=
o *bo, bool create)
>                 return -ENOENT;
>         }
>
> +       if (!bo->base.sgt) {
> +               err =3D -ENOMEM;
> +               goto err_out0;
> +       }
> +
>         bo_va =3D kzalloc_obj(*bo_va);
>         if (!bo_va) {
>                 err =3D -ENOMEM;
> @@ -287,13 +292,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_=
bo *bo, int pageoff)
>         int offset =3D 0, err;
>         u32 base;
>
> -       mutex_lock(&bo->lock);
> +       lockdep_assert_held(&bo->lock);
>
>         bo_va =3D lima_vm_bo_find(vm, bo);
> -       if (!bo_va) {
> -               err =3D -ENOENT;
> -               goto err_out0;
> -       }
> +       if (!bo_va)
> +               return -ENOENT;
>
>         mutex_lock(&vm->lock);
>
> @@ -308,15 +311,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_=
bo *bo, int pageoff)
>         }
>
>         mutex_unlock(&vm->lock);
> -
> -       mutex_unlock(&bo->lock);
>         return 0;
>
>  err_out1:
>         if (offset)
>                 lima_vm_unmap_range(vm, base, base + offset - 1);
>         mutex_unlock(&vm->lock);
> -err_out0:
> -       mutex_unlock(&bo->lock);
>         return err;
>  }
> --
> 2.56.1
