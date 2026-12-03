Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=3gKT93dzxcEWYTTMAuM3Rim8ml/3/XYakejWsM1KzcM1x820xm7VfYtn25S2pyfGL/Xj
	 g4vFRYP7EYOHrI2GJ5AWBMOToDwkRytrzA2G8gOuPpIzs3oHWPYama7YnYMuLxpnU53cU
	 +ZZZRzbCvcE0rX99qAJDJOgE9xy8DN4ZL8SwSKV44WNTzzosHeADRAy53q1aTjPZ2KNxX
	 Iz1bBBmAcw7VeS/L4hk6HYbW6G8CJWm5HOJmPtQzmXlHi64Jyf6MtdT0y/D0Ts1cFnX5t
	 2pPhiDhKEl3sj8m2F0kibWHB/7+fdBwG5H6mPiznzLiInpwPapszObnmYunbu1JUIbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=hIyjTBEq17qc6TMuyLPetOvUEi4m4Li8PHZoZYVFkR+/qZCw0nAV+TNRT9nb+9xjQHOl
	 vFPofv9vEQD1dKx0zude1xy10mElw6mnXS8kkh0BlkT3b5M9NP8oL1x8zr/te/MTm1STs
	 r3hCAFOaGm3gnVa2w1bmIE8iaxZ8EanDfLGp4cF9Dq1jnimjpDT/awzznkcfOXAw2q2P2
	 2AvrWeWPdZU/2ilk46yRAfzG8YcksysxU8HDg3kxdf/0OLcfgB1Vvnxw4tTJaRebxkf6D
	 QXnwju2irxyRgxtXMjKP5dusUZlkJyTECgcRnMn/TG3SUjEkZThPx/TXRt8pBhh4fhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F17F606A680
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F17F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so16401791a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=BeZmcwsrp5iFbpFvTQQZwBP/mRudaJl+2B3BosL6VVoUYn2yDT0cGkq7xJhPBp581+
         kXgEWTsMZNJrOMencppEbsrA7XrS+50LHpOgkzJfWXQsetjMpnaPrVbkTs78QKQmBzjS
         zy7Z7WNqFCRHhMagcL5Blko92c/NzVe6FU+U36IKrrVl55vvxsh9zQxpBoBoGwFRAgJc
         inlEOHNDZvwenxrzdw5frLt/XJIe8TkfGGQgsVwMeJ6q9NNYloHgU0vxJwvtP9Vl+Crj
         WSsX2RU1QZ3py41kE5XdrlY1nGpa3o9rsIRsK/jFqSvOX5v/z0xFyt2heuoN4ALWRNkl
         dWFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=t/xK0lPeujXkXlu+3/HTCbeUPZEZRoyyHC7FJNsn0jM=;
        b=BiuAFySyfVvCqG7qS2uRy7O3SITUVcYt9eZzeaApJZ2acUYl2CEJle3KOAeYkxUWgf
         NCjCPiwfCOAMKHdVaoepi5a8SAKe5Jru2FkoouUWk5fwZGHl9fSwz95GPHg/zhqP+lZy
         w76c18DvWKrB63bE5h350QYXBRgDA2v4ZlKzFaPA5MrDsgMkXYh5sAYe/Z4b37F5nuST
         U1ziTGxC4iE0KjRu61Rta5VglDYV6kFsFn22bCthZ4VNilupjS0kj3MNDmgNlFYLz6Yu
         NHRIHNWvEzoV0BoBb80TJEi87lPGEKIxVW0jJug3FrTIefeQ9SLlHKK/Gjd/S944pY/D
         8vsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=xOPiOB1psx4z4WTbEt8msalo0o4oHviQHdHixNFbIQtfODDRHoOIlOkbGz5BPCujzR
         YpWvs0mTMWy1Oi2pRQcqDC+nCTJUrKZGpnH8yqJGTTt8D10aMLDXzWEcVwyy84MU4ovT
         ZnaRWR4IP3LUuGwhsNRyrcTLz677C9b3JYq7BJFYQkfxFhHrofcdQl+DzGXvlBowE1+f
         2jyDTvRryGUXxD/EPQ6k8Yjk4p0V7S/sJ8H8QxqasbbhQ1w/CP6WHx7izARm5Rz5Tzau
         UzOtatxfZilIWzd74joR/iVLXX+ND9AAe4PUjOV+t6hWkz2NhcR95mNLkw2a5cEIc3DY
         ubBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=cP1WThuem99KTIthgO2/SONY+wycX+D4+DDR0TQWEM1VjkHSZk5lrZElgfFGUJTlOm
         rr2C0ZUFfl/IHEKGTBiVPAWuMn27iyJMXaeBdDI1X9Mi+NGi+S8o4piKDmIbFZFFSKoD
         kxLCYB9qW6rwEAV97r3Zn7b3SKPMl5Z2EQTOWxsnsvm1PXzmZ6m/mpIPFcd4UBAno59A
         1LcYk9VIfvcIuNpZb0skfOgqwlvlkeUxym9lWF/FFmq6W/q+CdorRKPT4M6epQOQJ+6V
         QX5ZwOkMxrn76EbWkRaPjMN6BEZHQM57egGcGwY4iLYKO2B9W/y3QVB/RAFLfRdmA7eg
         rDgA==
X-Forwarded-Encrypted: i=1; AL+hErG87N41l90ozn+rSQxZzx3zf1tyc/ggHqmAsxwWQ2LtemupgESNpZCSzD2uy+jaKKqb4cRniuQnGj6UNfc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GR/FrKZGPjQdJQQPRODX3e9QK1KGbxsB8Apa5eMRli98d78M5
	SNv7k3IjKsAwA6bX5xkZVqzjmht/Oh8lmK4pVQm1QEi57GD5BtlFYIFO+WO2sOIDLePnduXUCoz
	nnvnFeEYL/Z9fcx0aNnHJM1c4i+DSRZ8=
X-Gm-Gg: AZFdTZfzJavx66V3oRmwDDfUOiGiyCaRlppdP3Yow/BMzoIzoyvstlSOlSynvaEuOze
	DoqQ+zIYDIjio+O376nw9MGfzmxObFFWWcW62X7w9oP47kLRe3s/eyjnRmCPJf47N9myRwaQuxq
	nR9M+xoaVWW8u5eDfDtQCKMGFDN2IMZU2jMhaK92GAeh1Edsa2q0EG4DmhHD8uEkJ8gqXQ4FbeQ
	BGFPUCiXgMvX1FZPIQTtOHAWh08hLfKPNAtz/tiMYvuLOhvmtU6CoraE8nCx8ipmSxK2SXQQ1Lm
	iywyo3wB3Qm4fee2NemTcCFgypuh5KbdvpbU5ol95tqIs5JtbDKMHNaUgScjxjRQbmExtn2vGg4
	wjfn8Obo+0XmbYhOeBnEqrg67LnAiiE/Sxmj3ciggch/j1+/vbAkfG3hNkx8MTXIJRSLmeWVPsZ
	J96nlLAQeS/ChEDXE=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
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
>         return 0;
>  }
>
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
