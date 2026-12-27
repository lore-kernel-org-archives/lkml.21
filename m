Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.192
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798392169;
	b=gUXFGuX2w4Ks4aQaIUOrQCB6zXY/dYZxIrIBYxhL05f60jXuHhoPDnPqesno2dOLvJ+8
	 cM6zoaWFMm4ClE+t0KJb/uYrToXO6FCN4FjiG6ktlZTJbK3PlbkA4ov2PbHq5c3qAkBAP
	 LoK4VtkeYoaY2g0RFry5I/QVeU4rO3pBq6ix2k+6ARI0y2w+Um8/x7DnNdkB3edAtzdsP
	 ZajNZKncM4H8vciCimTSd9RFuMwugTvpwWr9WunOzL2r8uNnO3mYA8rzXatQYjRHafWWO
	 QnFMlOi1oGBl2it6WzyOXwJfocGXt7xe6gLRyQMsbY0ViQJZnLVMgK7sKBVjSO6ZdxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
	b=yKBGQYh+wJzteOAbd7hrwAQFAsu/lH5NQDaWrDFNddjYV3M5McNWneu0VYEH8hPurpR7
	 qskEPvuF4V4xLmB9Mj5VpZxjLjDwqZbub77UDJXAHgX8ecsO0+inyT9bB4uvUb5scnzaI
	 h1WrUDrQ9CVP2TjZyI1nFWoYJPCqf8euvzIBxTcpDJu/0/FYKEhGYcp1ZNugNC9oQ9vIg
	 2XYxyYlrM/ZRGG4VUYzOxB1Fsr8Md3FHkJALItaOLWN7HS6ZwW3gvwVZ7dpp3cPkNoH9/
	 ip6lOvO+sqkmtoyhkyc/B7ZKXO/wEBs94cACCfGvzRo1SCh8744D4kLwcMasBoTuOPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcBCByX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.192
Received: from mail-qk2-f0.google.com (mail-qk2-f0.google.com [74.125.230.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A1A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcBCByX
Received: by mail-qk2-f0.google.com with SMTP id d75a77b69052e-5609b341c30so29668281cf.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:22:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798392168; cv=none;
        d=google.com; s=arc-20260327;
        b=GiWwCvMdtDtq0mew7m3/swEMknhe4vLkYdaiodb1Ikoo5C+kVIKJm+v2yPb+eM0VcU
         vpSyT5pFXgT0ku9URJh2TWVAx/WpYanGmG9b3nGFUYhCAQMIZ/040OslRHwwC3qzSrfp
         KpdLKb7jz22+muH+hwdqPWSg6nlI9ufoqKTycM6zyrAUg/+ZaX1Dz4ZAAiU7R24jqoP6
         OC5wNtQyyYKynbnlkEkT8zy0mPoBZ12X3grsU+psUnjj00Hf7bTwog408o3InKSGxxcx
         cuNXao66sg2do+WabIl5vLucZEga1JHVjlzGKBfTXuvJVzhBL2E8KQKVD8GtHCw2b3Vn
         qXrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
        fh=55uoDxyTI5WlTg5aIkUOPVRGjuwKpQcgd85WFCTWX5M=;
        b=h9d6JY1agX6F+KJQRqO/LjT67F+1WYE37OWsc+xoBPrSXT3uyYn8pYDhy6sP0uA2ir
         DadJachVAg0wJBtkjKeZEGgGOLBC5Rl3wO26JVCTXYwuDPmpx+JKAkRxgMl2rlBfbIYi
         XaudffEV2bqG7y1qqgT24gc08Ki26y66vQROwqK3ZLteMiDgf68nvdWjFU+a6VVZ5UxR
         2KNkFvwrWKJePuOpsHEVTjhgwlR38csfgW2x0onmlvMQxB9EJlIveOan5g9ldzi9c2ws
         5RUWvB8DT8qqeq6zDaEtVqkE8vVoeoeuhGk9eJFV8rMo6QuofLbSXszZ5mBMn6PaGQRX
         LbZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798392168; x=1798996968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
        b=JJcBCByXySnDtW8fdGc6d7xqr90WuZZf1DLX9ZUKYAvxlt3n3u6vyrfvg1rmGZPhxe
         elUp8umsGvHk0utFTC4H+tvYIT4lLJcnTdBFbxbsqtbDmTw9+umXEQMpXoK40ahla0Tg
         HqTL61TtYP893A0DYOndnqn/AmjrDB+FTfupVIhG2gX6JiWrT8kBOPQbj28hLTYU/i7e
         dEU/73NYIZ9kqKcXgBv3XYxO5z1nd1xTMO7bxWIdZNxSa/ib/IKD7RdqJ4+2JZOXkWLL
         8HV2eWQJDJ8K4cmcJeJv+St7SzlqcvHsvoQJ7eR8Wkk+G/zqq6wHcdPc5rfh3TJFdHz7
         cOPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798392168; x=1798996968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1j4Ac5IQ+6+9D1k6SckIUtWosXQv0uOSFAR7sYgbko=;
        b=qT0fYr8iScVoLiPOht3SUcPQoAaIoOcKuA/NYaQM1sZkymqVS/ky8qmy7YFg+IM9x+
         34hEGCJ3UDzF9iahyASezfylw1N3R0YHz1qJWuOz4Ekjhl16k6L37OPl7BucvlyTKrpA
         R0z+Wt+IF9z6qCkhJH+VDOZCsV2k3pnRQfDiLnD+rXPyTLbxKcDcUtfDHwelOnkmQMQm
         0yok/5sgkJIKnrnfzFcp6dW3OFZbG5lE97eEbXgvi9MnrhhzFDnE3mTFK4lrBnvQnuxD
         gCmclvyd1350oT2Biw3ksyZxzmOSSsCJywSIciBlEw8mQ6vlnSt2BOB9E0bSe/Z6W947
         Kuqw==
X-Forwarded-Encrypted: i=1; AL+hErGrl3DzUbc444U5zNO9OgyHO1U2O5tx7ig2yeH59uPsX7WPv4P09vd92iizB6D7mU77SjsniXc5GYO2Y2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH25bD6IG8BbYsv3BBQyDXiC/WhHgrZjb+Am1CNFrQ6hYpyH+Xm
	+JIUrHEDTymu1HuB5dyw4lD7terJOYUlTS2Ht6DlV4yV+mLIJ2vfULJhmLPAihWVwnUMXlR0xd+
	YQRWyp21WHnbHv03Ng4DaC1lJoMH2Ng==
X-Gm-Gg: AZFdTZf2enbK0XNyJSAo/qKtx6rENQPSZckvZkGZ/729lVaLvCJA2kD5z2szP0c3P/X
	SODenyrxK45WT9gB5sZ4CAcMBQ6weVEmE6QLgaNxVT/68/0PokytDQo/gdfe86ndHG3Vm1qU3rt
	4k4NPhHoibv+JaJoLKtHf3UbDx5gnjH264yZ0COHtkAYCsbJ/V+tWzRjhxehDHzsH3o1/saqoqh
	hzAPtP3l55MHBjyZeXUJKeH/e9ftE+sS4pw24YhqabaouHfW661Wktl5qnwMY6RBiDIJ96R7Qfn
	CIcLZaVfq2qhP6OKCRDoXIjUkkp1sFluw97aogtKKMla+8bm03iHWLrL+wo9WFIiTqywSocXZvl
	ofhhl3m1qoieX7xSXRJ3kT1Ug7uAg0+x2cM7n7FAA7xdpLMSjbPGx0idFIRPdQU2+MaBgbK1D6T
	KrbR0qDzl3vBs+bas=
X-Received: by 2002:a05:622a:454:b0:55f:b356:3c6e with SMTP id
 d75a77b69052e-5608f4c3f75mr280999201cf.36.1798392168320; Sun, 27 Dec 2026
 09:22:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOwZfAaHNrcQMY-0H3JA_+=bv7tPVewxX6vuemdqZN9s1ydadg@mail.gmail.com>
 <87bj676koo.fsf@mail.parknet.co.jp>
In-Reply-To: <87bj676koo.fsf@mail.parknet.co.jp>
From: Lintao Zhang <zaptlang@gmail.com>
Date: Mon, 28 Dec 2026 01:22:36 +0800
X-Gm-Features: Aa3M54p5ynS57V4R_enOa_napxps1jzsCdlTmsUdi_Vjrbv4ctwzvTvRWW8MAHw
Message-ID: <CAOwZfAZkhj+4kFHxOaEmU6suwBNVchGGv-L+5XqGwCxLY5_Zhw@mail.gmail.com>
Subject: Re: [FAT] fat_get_cluster returns an unvalidated final cluster link;
 file I/O hits metadata
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Thank you for the quick patch. I tested it, and it fixes the problem.

I applied it to 7.4 and compared the patched and the unpatched kernel in QE=
MU
on FAT12, FAT16 and FAT32 images, with files whose last link is 1, max_clus=
ter,
or max_cluster + 7:

  - Unpatched: writing to the cluster behind a last link of 1 succeeds, wit=
h no
    message, and changes a sector in front of the data area (the root direc=
tory
    on FAT12/16, the last sector of the second FAT on FAT32).
  - Patched: read and write return -EIO, "fat_get_cluster: invalid cluster
    entry" is logged, and that sector is not changed.
  - Healthy files behave the same on both kernels: reading, writing and
    appending to a fragmented file, copying and removing a larger one, and
    reading a file in the last valid cluster.

Thanks.

Reported-by: Zapt Lang <zaptlang@gmail.com>
Tested-by: Zapt Lang <zaptlang@gmail.com>


On Sun, Dec 27, 2026 at 7:13=E2=80=AFPM OGAWA Hirofumi
<hirofumi@mail.parknet.co.jp> wrote:
>
> Zapt Admin <zaptlang@gmail.com> writes:
>
> > Apologize for sending several emails. This one is the correct one: prop=
er cc and html tag removed.
> >
> > Hello,
> > While auditing the code, I found taht on the FAT filesystem, fat_get_cl=
uster() validates the
> > start cluster and each *intermediate* FAT value (FREE/EOF), but returns=
 the value of the *final* hop
> > without a range check. A file whose cluster chain ends in an out-of-ran=
ge value
> > (e.g. 1, a reserved cluster) therefore maps to a block inside the volum=
e metadata,
> > and ordinary read/write of the file reads or overwrites metadata sector=
s, silently.
> >
> > fat_clus_to_blknr(sbi, 1) =3D data_start - sec_per_clus, which lands in=
 the
> > root-directory region. fat_get_mapped_cluster() turns the unchecked fin=
al link into
> > that block at fs/fat/cache.c:319 (*bmap =3D fat_clus_to_blknr(sbi, clus=
ter) + offset).
> > The same value in a non-final link is refused as an invalid FAT access,=
 so the
> > check is simply missing for the last hop.
>
> Thanks for script to reproduce. This doesn't the cause of crash or
> similar though, check is simple.
>
> Well, anyway, can you try this patch?
>
> Thanks.
>
>
> From: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> Subject: Add a simple checker to fat_get_cluster for the currupted image
> Date: Sun, 27 Dec 2026 19:45:37 +0900
>
> Current code didn't check all clusters in the chain. So this changes a
> simple checker to check.
>
> Signed-off-by: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
> ---
>  fs/fat/cache.c  |    8 +++++++-
>  fs/fat/fat.h    |    1 +
>  fs/fat/fatent.c |   21 ++++++++++++++-------
>  3 files changed, 22 insertions(+), 8 deletions(-)
>
> diff --git a/fs/fat/cache.c b/fs/fat/cache.c
> index 1b87354..f42e522 100644
> --- a/fs/fat/cache.c    2026-12-27 19:24:42.934384365 +0900
> +++ b/fs/fat/cache.c    2026-12-27 19:25:53.800122234 +0900
> @@ -258,7 +258,7 @@ int fat_get_cluster(struct inode *inode,
>                         goto out;
>                 }
>
> -               nr =3D fat_ent_read(inode, &fatent, *dclus);
> +               nr =3D __fat_ent_read(inode, &fatent, *dclus);
>                 if (nr < 0)
>                         goto out;
>                 else if (nr =3D=3D FAT_ENT_FREE) {
> @@ -270,6 +270,12 @@ int fat_get_cluster(struct inode *inode,
>                 } else if (nr =3D=3D FAT_ENT_EOF) {
>                         fat_cache_add(inode, &cid);
>                         goto out;
> +               } else if (!fat_valid_entry(sbi, nr)) {
> +                       fat_fs_error_ratelimit(sb,
> +                               "%s: invalid cluster entry (i_pos %lld, e=
ntry %08x)",
> +                               __func__, MSDOS_I(inode)->i_pos, nr);
> +                       nr =3D -EIO;
> +                       goto out;
>                 }
>                 (*fclus)++;
>                 *dclus =3D nr;
> diff --git a/fs/fat/fat.h b/fs/fat/fat.h
> index cc706d8..3bebef1 100644
> --- a/fs/fat/fat.h      2026-12-27 19:24:42.934384365 +0900
> +++ b/fs/fat/fat.h      2026-12-27 19:25:53.800195061 +0900
> @@ -390,6 +390,7 @@ static inline bool fat_valid_entry(struc
>  }
>
>  extern void fat_ent_access_init(struct super_block *sb);
> +int __fat_ent_read(struct inode *inode, struct fat_entry *fatent, int en=
try);
>  extern int fat_ent_read(struct inode *inode, struct fat_entry *fatent,
>                         int entry);
>  extern int fat_ent_write(struct inode *inode, struct fat_entry *fatent,
> diff --git a/fs/fat/fatent.c b/fs/fat/fatent.c
> index acb77bc..061f001 100644
> --- a/fs/fat/fatent.c   2026-12-27 19:24:42.934384365 +0900
> +++ b/fs/fat/fatent.c   2026-12-27 19:26:59.715483906 +0900
> @@ -350,7 +350,7 @@ static inline int fat_ent_update_ptr(str
>         return 1;
>  }
>
> -int fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entr=
y)
> +int __fat_ent_read(struct inode *inode, struct fat_entry *fatent, int en=
try)
>  {
>         struct super_block *sb =3D inode->i_sb;
>         struct msdos_sb_info *sbi =3D MSDOS_SB(inode->i_sb);
> @@ -358,12 +358,6 @@ int fat_ent_read(struct inode *inode, st
>         int err, offset;
>         sector_t blocknr;
>
> -       if (!fat_valid_entry(sbi, entry)) {
> -               fatent_brelse(fatent);
> -               fat_fs_error_ratelimit(sb, "invalid access to FAT (entry =
0x%08x)", entry);
> -               return -EIO;
> -       }
> -
>         fatent_set_entry(fatent, entry);
>         ops->ent_blocknr(sb, entry, &offset, &blocknr);
>
> @@ -376,6 +370,19 @@ int fat_ent_read(struct inode *inode, st
>         return ops->ent_get(fatent);
>  }
>
> +int fat_ent_read(struct inode *inode, struct fat_entry *fatent, int entr=
y)
> +{
> +       struct super_block *sb =3D inode->i_sb;
> +
> +       if (!fat_valid_entry(MSDOS_SB(sb), entry)) {
> +               fatent_brelse(fatent);
> +               fat_fs_error_ratelimit(sb, "invalid access to FAT (entry =
0x%08x)", entry);
> +               return -EIO;
> +       }
> +
> +       return __fat_ent_read(inode, fatent, entry);
> +}
> +
>  /* FIXME: We can write the blocks as a bigger chunk. */
>  static int fat_mirror_bhs(struct super_block *sb, struct buffer_head **b=
hs,
>                           int nr_bhs)
> _
> --
> OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
>
