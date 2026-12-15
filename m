Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363398;
	b=ggNGaWUL5nZuo/foi0kVHY4f8FP58ZhnEY3qByUZjwPqa9MwR18ljhH+/mBI8gV/LjqQ
	 gFLWLKLj4vkbLSzAx3udVa1f2YrBiH+Ix9O/Xmr0Xr6CeJ37TQRB3PreVwHX5EmMwjoX8
	 o8gGgVhq6n1eRmvqaXK8ecsnFtp4EbC9bIa2GsAwqHH/AD0q3ZaD8e/SMX0QdivM9l3I/
	 RdPm4ogwZ0lsqJOBACMbq5wKe/UyRDOpmEtV5p1I/rgxivnz6ZGkMNJm9UOTo5tctMizF
	 vLdely/Jx+bXA7eMWa9H5GQPEE1wNSINmDyLDIphSi9Ynd82CXwsBjWtz7cXV9SM/Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
	b=xqhgVCO2RlbiMJz6u7/kyqdxihtvBaWCCF7pDVxUMZwm89O9LsJiDX9h/cghDgGLh0I9
	 AFY95lemm2y40tXN2oF5/ZRBRdR9ybvxPTklqqpnOVDWbFsp1Wou5tOKvZnHAG+QVx389
	 4i9tOi5REEbUC7a4dhymNim/2bSmU6Toq3ZcmEB36/romjfebw81wWCTEwVyJmuTfOtoL
	 S3t9Az79PKYdEO8S7lP1btu6ozu70CMW+Z81vOUpUQVkE23y4OZTuiqIPrFilSyC34RR2
	 TT99GmEp9l6wlcBMwQTD45PBJk8WQBKApr77OEAGmnNDXKtM3M5AQ6VHrwKGpFtXEnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxFViSuv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21697606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21697606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vxFViSuv
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so972581f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:36:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363396; cv=none;
        d=google.com; s=arc-20260327;
        b=eRBthcIYQ45bpBK8NFuoGC4ZwIVmWJYD7PVtsWFFH9wMgdw0ZAyvsKkWVK/nhYCO2X
         E3qaMVFNHnx7Jy3Imi46IbkjOJ59ZV6ExIGLCWtRKK/2qzqHpahY+qUWPnbT9n1kQu0n
         unSz1vGxOPmyDuTW/bBP0E+ws3y0JcaigwgSBx/Iz2ouEai2y4n2cpV5o1WDJ7m9Sepl
         pgMsHdptlS4G1NKVAeZqosTg7uM0DCZMEYQY15aZoyTFdObeYW3EvPjzWNQtSaUy7yYs
         qeUuoKsZeX05+pdMe1gSei5/Zv/fF19XUf/QUtOO2HCEA36o0k/tFTtUVLqBLvGdE/Wx
         q2OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        fh=hTSxbHoNfTfZjZkkvZPFFTLOJLLa+Hu5DDN60Kn13HI=;
        b=Pl8fTTQxEtmx6yirSgQdKtUycei+r1QUhSr0csTdne/NDRFm1M/ZgMvkQPCtXU6QOi
         OD0LMNAb9WO9gwZQatW+WUpMZStMxxWrKrBwcPRIrTQxiIuCvdl/xN0mket6ZkcdvMwy
         Pxa0DL9iRGBRt1Fepp4jGpikCUstomzQfWO50ffgNmLZNL8D260nJmjCRnahRL9WimhF
         M9LQWkAPUxr4iFs/tb6/5wrjIjWTV9ZnZ+KuZOdUiRc8mtLH//58Sca0aN2u6L1TZYgw
         5c2VjJwLUvq5Vkl3RqGql/v2W/ez3VXYio1X0moVjD9IAxrvD/oFvxWnbfj+uObtS7i2
         G+Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363396; x=1797968196; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        b=vxFViSuvRgj/oGDh6WscmQg5GUXhYBaQ0CtpmAqYwESvqmsiO7hAa3goA5/lluUtjQ
         76eFlxNdziJ0g9FQBi2d9lePteiOag7RlXlyLfserqod+M62T2IV1cQJWoW8w7YJ4q7z
         Tg83z1wfS0gf2WQ2dgiXDBVb6uOw7RWJWMVtfZR/CMtlrcluIE/35AlvlwMpnwT6z14h
         75Mr58BgwfaCNdDmLad/395OemOrpg1UJMqOkCY2zdFgOuP+XY3QNp9vL6aQ0FzCYHMh
         sC2PWvyaYcIdu34QSO/anCSLQtxfV9YoR70Xrgf8WjVEmxo3jx1r2/6es+UY0kcx75wj
         xHJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363396; x=1797968196;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1CInlw7FFCOEqTxDw6NBTOnlH1x/U+8x0CjAEjpyUqU=;
        b=LJvpXsxC8rM3TC3TElrIc6IgowFcsrK/DSL9mX1rTOg+ACEPtPsgnre7sWdcLgGCiK
         hQHVxaF41shrleT7eHCdCNYsH9EAlb7/nXSfgJRuBSVBKfQZlekVCLMs0fc0YZbsMNWj
         EEQ5CBGv/+8/sWxnp4aXu68H8b+L9PD7gCop+UTtPk1CQrGEh43vq1NrhQW+YTEl/EyR
         ocrGU0HNYm7vKZES1CbjEOOit3lQqPQ8j1gGZLBEGsdoGmj5bbmsH6902uhiiI1cXhMu
         O/nJsCcBqPHDF1Sj0/31mRRgJNbMw9qKwSTdMC5DGGhMYYgvgaNRIVIEsjmEZBDtEoc1
         Pj6Q==
X-Forwarded-Encrypted: i=1; AL+hErGCIDAW61J3pG618NhHmQuJEDcZJv1twqW3k+sSpLeO4YgnukWn74imlt20EbJ5Y2pfA0kGnOX0OVfsbz4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfc7vKEsCg42K3jSA69EXNLbDtIWoHAkcIPUDlrUMVePz0Zhtd
	wwXDYgVKUDhCvX/HEryWUYRFrvNO5mgUChRrVweLohE++rRigollH4Az8VW6iNA3yDUetw60+sb
	OF8szadzJYs8F24WUdHn59zX3RdQb2/pz90y1kwk=
X-Gm-Gg: AZFdTZd7mTVF3lMz9roZr8BpImjaqE1jkHie1Dt03N9f31K518WDcJ6gOgYN0Y8EXLn
	YGm0tvbMuAJFQmv5ifMKga8DoJ3jaFR73z/Q4Y5NQVHnSRqmXGSlgKfj/idAKi+AVs8xkbckP6x
	SvafrUehovXYuLQyV/L262A1Mgr+Hzd79idTnwr81tPqZ5LOwIL+QGijHLGTmKxjILaIOWbX4Tu
	5bgNFkUm9HHYoUsxCWl1O4o8DUsIchnK6xnbB7AOSSR76KroDzvIZElQbygbNTE4W+sTrc9qA5X
	kw4D808+MYb7wfNfHuPew92F11DazuZj907ZVbs+SJyu9BVjNQYKciUlrEu3y+vMvK2OJGNvSjW
	KKqxMg2Q7XaWY5UPln3EUCGGq46e1EFiHZX8tysiIgvxjnItM7DCbCd6tCtweZYHoZZySiG8CbJ
	RAAS+yvo/1P1p231u71nQZdeoGh8wEHkV2itSVDYPz
X-Received: by 2002:a05:6000:2482:b0:4e9:23ed:9400 with SMTP id
 ffacd0b85a97d-4ea59f8a012mr573574f8f.6.1797363396324; Tue, 15 Dec 2026
 11:36:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201100323.2958149-1-kurath0307@icloud.com> <20261201101031.2981145-1-kurath0307@icloud.com>
In-Reply-To: <20261201101031.2981145-1-kurath0307@icloud.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 11:36:24 -0800
X-Gm-Features: Aa3M54pSrQ_Ki1tl9-sKNkSRCgxekkP1Oho5_xZLa28kTXBI769q4tgfYKVBkic
Message-ID: <CAJnrk1YRibb0Rkyej=-2v4Cop+pp+C+mrKJZd+WTvUdzztKEAQ@mail.gmail.com>
Subject: Re: [PATCH] fuse: keep a write-back error of the data for fsync and
 close in setattr
To: "Yuxiang (Kurath) Ji" <kurath0307@icloud.com>
Cc: miklos@szeredi.hu, fuse-devel@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, jlayton@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:10=E2=80=AFAM Yuxiang (Kurath) Ji
<kurath0307@icloud.com> wrote:
>
> Before a SETATTR that does not truncate, fuse_do_setattr() writes the
> inode out.  Since commit 0c58a97f919c ("fuse: remove tmp folio for
> writebacks and internal rb tree") the write-back of a page ends only
> when the server has answered, so that write-out returns a failure of
> the data and clears the mapping's error flag, which fuse_flush()
> checks: the call that sets times or mode reports the failure, and the
> close() after it returns 0.  A program that treats a failure to set
> times as cosmetic, such as mv across file systems, then takes its data
> for stored and removes the source.
>
> When the write-out fails and the mapping recorded a write-back error,
> leave the error on the mapping and go on with the change, so that
> fsync() and close() report it, as they did before that commit.  NFS

fsync() should already report this without the patch, since it uses
errseq (see file_check_and_advance_wb_err() in fuse_fsync()). Could
you confirm with your test?

> made the same choice for getattr in commit d19e0183a883 ("NFS: Do not
> report writeback errors in nfs_getattr()").
>
> Found with a test FUSE file system that fails write-back requests, and
> reproduced with fuse-overlayfs over a full upper directory: since 6.16
> mv across file systems warns about the times, exits 0 and removes the
> source.  Building the commit above and its parent showed the change.
> Assisted by Claude Code.
>
> Tested on v7.4-rc5 in an x86_64 KVM guest with fuse-overlayfs 1.16:
> futimens() and fchmod() return 0 and the close() after them returns
> ENOSPC; mv reports the failed close, exits 1 and keeps its source; and
> the writer's fsync() still returns ENOSPC after a duplicate's close, a
> child's close or a child's exit that follows the attribute call.
>
> Fixes: 0c58a97f919c ("fuse: remove tmp folio for writebacks and internal =
rb tree")

I think this was already possible before commit 0c58a97f919c (eg mv
writes out a large file, background writeback sends it to the server
and the server fails some of the writes, then the write-out in
futimens() consumes the err, close() returns 0 and mv removes the
source). THe commit didn't introduce the data loss but it made it much
easier to hit.

> Signed-off-by: Yuxiang (Kurath) Ji <kurath0307@icloud.com>
> ---
>  fs/fuse/dir.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
> index a04d93d5f..895cd0e0a 100644
> --- a/fs/fuse/dir.c
> +++ b/fs/fuse/dir.c
> @@ -2212,7 +2212,19 @@ int fuse_do_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>             attr->ia_valid &
>                         (ATTR_MODE | ATTR_UID | ATTR_GID | ATTR_MTIME_SET=
 |
>                          ATTR_TIMES_SET)) {
> +               errseq_t since =3D filemap_sample_wb_err(inode->i_mapping=
);
> +
>                 err =3D write_inode_now(inode, true);
> +               if (err && filemap_check_wb_err(inode->i_mapping, since))=
 {
> +                       /*
> +                        * The data failed to reach the server. That fail=
ure
> +                        * belongs to the file's data, not to this change=
 of its
> +                        * attributes: leave it on the mapping for fsync(=
) and
> +                        * close() to report, and go on with the change.
> +                        */
> +                       mapping_set_error(inode->i_mapping, err);
> +                       err =3D 0;
> +               }
>                 if (err)
>                         goto unlock;
>

Could you check the file's errseq in fuse_flush() instead, eg

           err =3D filemap_check_errors(file->f_mapping);
           if (file->f_mode & FMODE_WRITE)
                   err =3D filemap_check_wb_err(file->f_mapping,
                                              READ_ONCE(file->f_wb_err)) ?:=
 err;

that way close() reports the error no matter who consumed the AS_*
flags, which also covers the background writeback case mentioned
above.

Thanks,
Joanne
