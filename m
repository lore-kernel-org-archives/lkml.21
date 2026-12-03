Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321248;
	b=gY/LgzuXtQt+wMdpt3PJqkoZtLL9j5O1pfLbqWL4Q8FybkxWnPsk2wXdn3gGD0T7wBeh
	 Gkmq2ol3I8aTDgaVE5WbhzFi7/pzS1nfWr1f6WB3Txtrw25zSDkgrJUF8dctnY63BlhWC
	 guWvXTzD9iURFxPe1046IT+TqpVmM12nOTGy6ylotlsOM4q1w/RrenxpxHKudxAsrhQXF
	 Q3bgMWc1qlLkQBOQDhcJ1fwUNJP0Ss8CzHC3XbP2WEVTCuhLOiKqlOwZyE6S4On8NDk9E
	 32k2+4F7+jvsuMIAV47ZRZW23lHWs494nHNCXp42q2MZAWeDNJTAEfCXeO4wgEHDo0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
	b=28lXIcJQen3bYtQtiL+ZahiKt91U3FCtz228RLK7FHusVvzXeP/bTNvRVZ+gpViTlB0g
	 LJ0Mx2I8FJ7EL6r8m2RE5wiXg0UXR3tcw6RrBgUK/BvWRF9AFL4QSaSQc1/AycA4epQmU
	 hblTB0FIMf+oXu5sL2qg835bZus70136I1wG6dQus+JtXPNH+iacVaHpS9hOXpkbNF2M6
	 CkgvujGnRiImReNwsd+36QsHgyIEMs+9kuBTlfp5ZCkh42JAfsi1msPV1uaie0qh0/DLR
	 TI2/ABZnCXee+GqNL37wSOeXh0hrFsn2xpk5UzwlEU32vUrqSPFEOHitW/zyLcZu2Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofjUc+Mz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54E9606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ofjUc+Mz
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso606151fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:07:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321246; cv=none;
        d=google.com; s=arc-20260327;
        b=Pk3UnvnFCkTYmwWYZqYN5MSRXq7PWeyGVA2tc8KXsqh/fLgeCZ8m3SbYxseRvRevMc
         5x4fgyvx30VH205EMwOh78+I4GP3tX3SJm4j5q/U7gSW5hya0OP1L6RwAJxnhU6uYYta
         NgaQYfxaD3mKYYzbglaRF8AqZLP59rK0d5rVx9UDlnZ/pGi9Sg57daHbCqXd8eKJ/MKW
         Oki/CZTcY2D6aDkpY6yijlpp8s4A4Z2p/8yMtHQ70vhofAuf8vzmRf3CWqIAFH1B3XoA
         8HzjPwI2fIPnD3+ALIj4EN3/P8NQxSZR6LWU71W1TVyAhS5CuJh9BJNLYejz0us0h2kT
         dAaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
        fh=7Ei0bPAO+9bXR71jTKgn1F3dsqGeQc5LN8KpcrF7Y+c=;
        b=myH9VaHnziR7REBWLDq9pkobyXzI38SR86AGExfESwK6YLrGgIBO5NZlXFYnyVQF49
         cmPIGlgTKS5kFJC942uIXwS/qGDxsc5IFjOvVQNrSwtHY82d9q1UirPJS4ZgBpPCL3s/
         hI86D6uP8Jm4OSPgOtjsvgqHJN8qg975DUtn9A33n/1Syh8oKnWjrgTlbQEGRtkhTIvz
         u8vK57WpcpIk94xX+8acWq762ieRxmsm15BP3WlsaiK5ACyayof03ih6Ma9iNvSmwqyb
         PKaOh46jMrpkeCjcpFJHf9BK2+CRtG0jDl++wHO21nmwnmtIubEQM7tKA4BsHl112Bqo
         r9Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321246; x=1796926046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
        b=ofjUc+MzU5qtqPynnnO7csBslBaUq7FPYeX77wn2RdwJd6/IlHZL0UJNgBRhyxIA3c
         F7uQEuGPuiK71IJuBHQBbcKqV5GPXzh21TxLyQYeiWshbdZoHVxWeLr7qb3TjCqo9Nat
         4GHYF/8LiAS/3j5FS5AdhYFrjquw1qcLHVpCYcmQkXRDJQnUJlHqqHeDCjyn4GlKkfRF
         kXU6fCiqKKmgqmgh60F30tRojguWKtwhJiffSvZDhFzBb5Nn0GQyRVNERMueGA8tzPTu
         mUvPmow3q1KsQrWHxWxAVsypGp47BH2aUVXo4nkfSOWJGq7fR+E/kG+E4nQR2AV3aOED
         BmAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321246; x=1796926046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IKI63lRr+nAFOgqG3+jZKuBkp08xJvXq13Hk9efEl7M=;
        b=iERypZqIOJpgPe9XNBBBmov+5VsaZUg+HdzH+Yc4Lh19RD9rKTAdvpzsoILe+zutGC
         j/0zSUt8zh3ecKYGRIpUgDhecneFAFmOhpoXFdonHUJjvGbhEVG4ldwYj+sj98LPeia6
         tz0oyH3isbIdMeRjDTBO/84PlThNUaxDWX+hxIkZ1moxYKO3Hd6jnFdMHCehgBE8aUqb
         RU4X+7o1mAztPRC3hua0Wr2we3gaFySHn77m6yAv30OUbWsaQo0ogLt5QiFAHHYtsWvY
         F1WZemf7+UOEOsY4Cna3Uv/3cCgVDrZewRwqlA/y1FHEZ3JtSCg2uDT1ixfSSDZN5zxm
         4xhQ==
X-Forwarded-Encrypted: i=1; AL+hErEcX9gFQQxCCqj4QNMrf2Kc/Ejqpm92mGK++DkitsWjvjx14JOgVl0tjnuS82Jgnv1KzOoQ01cp/AlNMto=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bQuwcqylL7gXp9h5tHdQSBOWS4wrQnyyV1atyMs0uT6DkAeSH
	64AiQPSbtPoCCNuq82DRZL3dtSgh+KVFt8HoVcSHKmgXacDi2+St1G1t2hJYxJk4NnFaEiGTjwu
	/QCV1tGR0Sar5EzH+PuU+yVT9A9h5A8M5ra+4
X-Gm-Gg: AZFdTZeCHDVEylPvgyD7QlF+DQqceaa4d52gD4lv3+O0D3VOw/Mq4FNSRl288Pz+rlW
	Hn7F3fd3t1FKGMNl6fMaSL0fgsujlJBhsVSIcCV1n3NsqE5zTSSB9frT/CFhDtybUZPon7UrqRK
	fNpqePOr8JV4oI2YIRRSSMurQ8cM1T0Ods87GR8YqTQcjvfSHOsrayUNEaSzs1pLy7HjYgIwubn
	vcDfUpfRauAT62SYhG/Rqtn3iXmJIb3KyixsybgAtnBEOW12FWldXgclpNPGCVnXMvHalGutHsf
	FEOm8gThtDyqgfVNWK1b9Kuy3bFWF67Os+Nc7wXIotCgrrLdfh7DILdst/9A1/ysZqceKlBveE1
	JR+4B94rYkxfpx4e36kvH1LEGR798XFnR626RWBFTCC+HScokd4RhKUdP8ItwjoyqzWxtSuI6Ea
	35uY7o23GOflozbF6yhhYCAik=
X-Received: by 2002:a2e:b8c3:0:b0:3ac:dc93:c82f with SMTP id
 38308e7fff4ca-3ae7f9d997emr138488541fa.11.1796321245971; Thu, 03 Dec 2026
 10:07:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201110842.1825797-7-chao@kernel.org> <20261201110842.1825797-10-chao@kernel.org>
In-Reply-To: <20261201110842.1825797-10-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Thu, 3 Dec 2026 10:07:12 -0800
X-Gm-Features: Aa3M54rzVQC1854jKi7S9Y96mWW2oXyf9ClauU3oB2oDoNl55_yEz3YG-ev6-0g
Message-ID: <CACOAw_zPhEtLM7B2zdWK=5gEE--qZUjm_uT1bnx1zjQvjwB0ow@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH 4/6] f2fs: atomic: fix to keep committed data
 of atomic file in f2fs_write_failed()
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:10=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> With F2FS_IOC_START_ATOMIC_REPLACE, i_size of the original inode is set
> to zero, and the old i_size is saved in fi->original_i_size. If a later
> write past i_size fails in f2fs_write_begin(), f2fs_write_failed() will
> truncate blocks of the original inode beyond i_size, i.e. committed data:
>
> f2fs_ioc_start_atomic_write(truncate=3Dtrue)
>  original_i_size =3D 512KB, i_size =3D 0
> pwrite(0, 100000)
>  i_size =3D 100000, blocks are reserved in COW inode
> pwrite(300000, 4096)
>  f2fs_write_begin
>   f2fs_filemap_get_folio                -ENOMEM
>   f2fs_write_failed(inode, 304096)
>    f2fs_truncate_blocks(inode, 100000)  frees committed blocks 25..127
> f2fs_ioc_abort_atomic_write
>  i_size =3D original_i_size (512KB)
>
> Then, aborting the atomic write, or a crash before commit, leaves holes
> in the original file, or loses the whole file if the failing write comes
> first, while fsck.f2fs reports nothing.
>
> Reproducer (4KB blocks):
>   write 512KB to a file, fsync
>   ioctl(fd, F2FS_IOC_START_ATOMIC_REPLACE)
>   pwrite(fd, buf, 100000, 0)
>   pwrite(fd, buf, 4096, 300000)  -> -ENOMEM w/ FAULT_PAGE_GET injected
>   ioctl(fd, F2FS_IOC_ABORT_ATOMIC_WRITE)
>
> Before: 103 of 128 blocks are zeroed, and freed on disk
> After:  original data is intact
>
> Fix it by never truncating an atomic file below original_i_size in
> f2fs_write_failed(), so that only blocks preallocated w/
> FALLOC_FL_KEEP_SIZE beyond it are freed, as for a regular file.
>
> Also round it up to the block size, otherwise truncate_partial_data_block=
()
> zeroes and dirties the partial block via the original inode, while the
> folio may hold uncommitted data and have lost its atomic flag after it
> was written back to the COW inode, then the uncommitted data would be
> written to the original inode.
>
> For non-replace atomic write, i_size never goes below original_i_size,
> so only the round up applies. Regular files are not affected.
>
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Cc: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
>  fs/f2fs/data.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
> index aecedd3a4298..5f6ad38c0de1 100644
> --- a/fs/f2fs/data.c
> +++ b/fs/f2fs/data.c
> @@ -5168,6 +5168,17 @@ void f2fs_write_failed(struct inode *inode, loff_t=
 to)
>                 filemap_invalidate_lock(inode->i_mapping);
>
>                 truncate_pagecache(inode, i_size);
> +               /*
> +                * The original inode of an atomic file holds committed d=
ata
> +                * below original_i_size, don't truncate it, as i_size ca=
n be
> +                * smaller in atomic replace mode. Round it up as well, s=
o the
> +                * partial block, which may hold uncommitted data, won't =
be
> +                * dirtied via the original inode.
> +                */
> +               if (f2fs_is_atomic_file(inode))
> +                       i_size =3D round_up(max_t(loff_t, i_size,
> +                                       F2FS_I(inode)->original_i_size),
> +                                       F2FS_BLKSIZE(F2FS_I_SB(inode)));
>                 f2fs_truncate_blocks(inode, i_size, true);
>

Hi Chao,

The analysis looks right to me, and the change covers both cases.

One thought. ->write_begin() of an atomic write reserves blocks only in the
COW inode (prepare_atomic_write_begin() -> __reserve_data_block(cow_inode))=
,
and w/ 5/6 f2fs_preallocate_blocks() doesn't touch the original inode
either. So a failed atomic write leaves nothing for f2fs_truncate_blocks()
to free in the original inode. The only thing it can still do there is to
free the blocks preallocated w/ FALLOC_FL_KEEP_SIZE, and that is a change
to the original inode which abort can't roll back, like the ones 5/6 and
6/6 remove.

How about skipping f2fs_truncate_blocks() for an atomic file instead?

Then it needs neither original_i_size nor the round up, as
truncate_partial_data_block() is not called at all. It would be better
to put 5/6
before this one in that case.

Thanks,

>                 filemap_invalidate_unlock(inode->i_mapping);
> --
> 2.49.0
>
>
>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
