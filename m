Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943574;
	b=oPE8tU1XFKnOta13Lev+CcwWVUylD/2aTl/WFiAhCS1JY0nOMrf0F3hqArpmvlu5YwWH
	 /xUHja42PD61BB8HV0NMDRR7j6Z1yr3iFFt7z9YcoW7DnuxL80BV0evOknn8urnbsPB6a
	 TCOQ1nZukujjNmMtaC8OmuD1ADSV8rDscK6+d0Flvx7pIN5xRu63Z+hqODE12y2T53un0
	 /qgeZcdWJcME+IvkMoScMezpAEP7S9J1jlh397/KwUEmYEP7UUjT02v5zLfIdf7FPBEif
	 6EUaNtxeMaJjWNyS98yY5HLZf/T02K6LM3WfTmvLZQqHLOJm0s8ZoWucspIOUYl9NQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
	b=nP81JdPpdLPVGQz7fJjb5xJNKIn9xZPgL1VCS6YhILaCibTucOHOp4KtQ9qeze1na1xa
	 S1NOKB7ZsvqPFqnf/teXY0ohNcRy/0MCsXj7XeRIqqcUT9uO5FE74Om0Qwhw0bMmNhiNc
	 MkZ8IWUISN7xpQFI8KHwRowHGdVd3Es8ygItEcu+FoXomczikS1kaQ+qHvtak4z02b5AD
	 4xmnbayWrmNBX3zzQjmOs8v3cvkwuYIKGbIVHhwrstmw1SbDewXDA5G/hAnPrH09lP4ad
	 qgbamSKW/w+LS8drl1pEZrUbM3z4NwC7tG9lGg+jFZ6Ms3G2qAyON/XKuz140/vFNtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E60606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E60606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so14221530a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:12:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943572; cv=none;
        d=google.com; s=arc-20260327;
        b=CkhO2dYu4Hf0NKBv1zWISDNYcS2TF68mdxAJIUhG/zVd3AYZCL1gZvkNM4nLP/0zss
         vzG+2TNun68qaowjXosLDPYCbnqDkGI7E4U6KXTp9mxj5SWim1nSlfkd+Md8/DkVIpmY
         WPE3FVpF3za1+OWip4W5+fYAA8VBdgEwbk0YIxZ/2bPJ5lZ3qwOdzE0PRrqtXB4mlBC0
         w+nizM9A0kg4EGqVGBmR0BBFbQ4t4RGjOMOe9ls1nT2Byf1rcyfZOmOkOPHcf6I+URM0
         K4RUxfUKZxNYPQwfoX9l10aDcboIGwntESHaLcSm0yDm2Up7PM6oSqiG0XgJP339dy/9
         Igwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        fh=g0xYhqsim1EmSi/u9ditGXvEc7BesHT/8nDivfVVylA=;
        b=XqxiCWKcTQY2sWyljFjdj97Pdz+qfqLbWzKW9db1VFBtgdIsgeQ6jyLhJvya5Ab1TR
         D5wXLxNHAuzSpsz5wOR2LQwPQt2Zsf0IrOlOuBr1mfXSK0rlzZfEcpiHJFe91iMWAfAl
         +zY4t6FHWurUN4gBnF+D4cZato+dkmdoVGJ/JZYTYKrSleTdkkn7CT+/sDuNJXbuVARm
         wYUXmB/VEo4gwIB/n7lf7qNeAd+VJTOFzPh8xcLa5WWkAWgAM19JVtQ2GUUg7678vXVf
         bXbm8JT1V9VxV59U4ZdNUAVLYBYf5WlXRk0nKEmeEhYr0nALSU3c8EkZa72PkimHi40/
         qvQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943572; x=1796548372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=xSeC380InsuYMs5MKzUEmFRkS9ZfG57fpzxBlAFfMv9T8IqjgKN2mm6TLNmNcvgOdz
         tuMGG+wyuIpa/YUBm6u28nJyCZ2ZDMOWlXJ3LJabZM/rWipk0j6jNsMDdiHYacJZUWRj
         XVx4G7wQEr4zC9FbgEFHVCdknU3K3W/yFeVbcV4Ed+gbZFkmx+68vZR7Ypr/GzRBAXFA
         FrKfhjrVmJ8PBz1VkyL8HKC9C2vZiUpCszhx4/so/8LKFr8j0vHKmeaMQakM0aXPvGXF
         uWYXecHrPEDAAtB0lmHmzsbpaRcyTyb9BGFWtN6Hf+DLa6C/BLAUHCn/5O3+dlg70cR5
         1Eng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943572; x=1796548372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=Jf4bvzFZ6qxUEOuXNkNWWDFsWV1QZRuxd2mFMbgbMFh0y/uOgymHcrPUMwS++B2ddd
         Ma1eICC90Ca0f64qzJkj1z74BtS0USTtqe2YqNTXGzNQFNhFZyOTSwUkA3XuJaQXNsin
         sOScRm5DF48RxQN1J9SuOEfT+G54PY1FBeYcRVk2EGe7dvFWBls3Vk5yOgamacJ1katE
         aK1keMFVJGPdCzrlcg38pAh8Cssnj5Y/OtgkM86CXJ5sQ1DXKMP+67Li6/dpCWmoIAmE
         At507irmJE+zNcmlYZ00wruxhxdUJYX7IK/VWf0ZMGr2FToIb2ZYRbOhupQA0wb8Vh1l
         l9cw==
X-Forwarded-Encrypted: i=1; AL+hErFZFD3YmEz4OYy9BsZ1eqaMiEL05ga5Z9WuVEF/5uGpYD/nR0004YxOkps0OKf6GJ4gO+SOdzFTg/xdvCg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AQGD6CSQ71wbASWrhfMYAg2UuvdHmIQ+KBFDurwjGL/kkDyBG
	2qsupzynXINp6EElQksIZPLgritTvdJsFboNK93iv9fVqipKaFGDk4na+TYj39ERRXiJZ7eypfW
	LE1iL10uDJnIXIMo01WZhttdTeU/tlN8=
X-Gm-Gg: AZFdTZfTGIkqZ5i9pyjeZADpOcKsQSzojdesKm4YlgJbpBVKFXvBrgZ1XeIZ8zuGZYU
	HJkqFBIeVdg/9qB/JQONkgsbAFi8y9HWglgbyFRY8BNQ+MU7HnxQMP2CF/JoCpRZW+QuQXUZRcr
	y1ZXJyBEjX7XXEsxqfEho83ObxoxnE+4tte/d1S57gd/T1wQHFGyrpunNiyPCmcPUxIC8l7rbpo
	49vGAs6wlR4i+hmSNGBf8iRmIhpVuDrVwH3H7rsqEhRNPXf8D9EQhjz+eR0Jr5p64mXOhMsPYH+
	1D1yChukj8EvZ5NbYGfty04l74yH5OIvFHme64ApCsxaWXDmgs2axs4+76baLA2bAO0G6SJd5JC
	nyZKzFBQt5S8Vpjn0i9NCZUS3PfrTsOqyQv2GVjhiPwVoSSu679bnUEsSD34jQaCb6qiD1IHMOT
	F2XebQ4B2qLV+EpCf8
X-Received: by 2002:aa7:d849:0:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6ba37cc0d05mr15287514a12.5.1795943571872; Sun, 29 Nov 2026
 01:12:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:12:40 +0100
X-Gm-Features: Aa3M54pjeJHxxAwBeb-ZLcmUKXSy9VxN5ZeKsuRbalKbX3nqGfUdWvqpdGNXJ14
Message-ID: <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
> modern xflags (FS_XFLAG_*) fileattr API with masks.
>
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11

You know you are not required to add this tag anymore. Some vfs
maintainers would prefer that rather than specifying the model and
version of LLM to describe the how/what you used LLM in cover letter
or notes, which you already partly did.

I know how much extensive personal effort you put into this patch set
and for me this work is a great example of human+LLM synergy, but new
reviewers don't know that if the scope of "Assisted-by" is not spelled out.

So my recommendation is to drop it and add a small section in the cover let=
ter
about the essential role of LLM in auditing all the filesystems and all the
possible UAPI compatibility issues with legacy UAPI and internal vfs api.

Otherwise, this is a very clean patch and very nice reference example of
how to convert a filesystem to the new masks api.

Some minor comments below

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 109 ++++++++++++++++++++++++++-----------------------
>  1 file changed, 58 insertions(+), 51 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..34acf9333c41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>   * @dentry: dentry to report the flags of
>   * @fa: filled in with the flags of @dentry
>   */
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>         bool forced_immutable;
>         int err;
>
> @@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> -               return -EOPNOTSUPP;

Something about this feels wrong, meaning that the filesystem should
protect itself
from getting called with the wrong fileattr and not fully rely on vfs
to do that.

This over trust is probably part of the problems you see with overlayfs
and also creates problems with ksmbd over ntfs.

We discussed at some point a replacement for this helper - I am
not sure what exactly it should be called or exactly doing and maybe
it even needs to WARN_ON_ONCE() if an internal caller passes
unexpected fa format, because this function now expects a certain fa format=
.

> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> -               return -EOPNOTSUPP;

It is very surprising to see this hunk removed when reviewing the series
backwards ;)

A commit should explain itself without relying on the reviewer keeping
context from previous patches, so the commit message needs to
explain why those protections were removed.


> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> -               return -EPERM;
> -
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> -               new_fl |=3D S_IMMUTABLE;
> -               /* Do not persist an immutable bit derived from the mount=
. */
> -               if (!forced_immutable ||
> -                   (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
> +
> +               mask_fl |=3D S_IMMUTABLE;
> +               if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> +                       new_fl |=3D S_IMMUTABLE;
> +                       /* Do not persist an immutable bit derived from t=
he mount. */
> +                       if (!forced_immutable ||
> +                           (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> +                               linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE=
;
> +               } else {
> +                       if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE)
> +                               linuxflags &=3D ~NTFS_LINUXFLAGS_IMMUTABL=
E;
> +               }
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> -               new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> +                       new_fl |=3D S_APPEND;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_APPEND;
> +               }
> +       }
> +       if (rw_user_mask & FS_XFLAG_NODUMP) {
> +               if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               else
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NODUMP;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> -               new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> +                       new_fl |=3D S_NOATIME;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> +               }
>         }


It's a bummer that email review has so much diffstat for what is essentiall=
y
indentation. Sometimes we need to accept that but I have a proposal
If you like it, maybe the diffstat will become even smaller.

      if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
              mask_fl |=3D S_IMMUTABLE;
              linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
      }
      if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {

[ no change here and no else ]

...
        err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_mask);

consistent with inode_set_flags(vi, new_fl, mask_fl);

Whether fa->fsx_xflags check should be logically in the nested scope
is a matter of taste. I personally like better the smaller patch which
is easier to review, but it is not a must.

Using linuxflags_mask instead of the else is definitely better IMO,
because it makes S_ flags and LINUXFLAGS handling consistent.

WDYT?

Thanks,
Amir.
