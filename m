Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796505366;
	b=xwmMhMXo9fiqY7bsQSUfcbgBSD2Lpky+m6K/03vrpz3uh3IO5BmhxSJLWOO0nmCuLNdT
	 owH5kAeBhqQBwk+hrfG2ZG7yAOZuJjePhDxdGdYK6M3fbCEH6vD6hA8XHyPtoajvD5lY4
	 7F2OJs1NhslWf8VjJlDyim8siH8qLK/UbWkob9k2UlY9TkhqWoFU9GmsG7IroESgfWI9X
	 Di28oVtnZMS8Z13jf2kHUOkNBdMH8XTCFrYQg+mQfPGBPZulzNHY6T2DxfbHDfJ0zFn4Y
	 69wjWDexMa8lQKNKMpzdickbV2IaPvXH65s+Gcs8UExPLkrHLRaPCURfrgzSVZnJMPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
	b=kXDl/gAmDx8cOD/PCloBm1/J9x6e0HwT2g6RpXPnIM2uXl0LT/KqtYtfNrd5Hl2wAoIH
	 7DgcNRQvZvTM/Z1gnrxYY2FvfT4mhYSVGlesC6tYS9EJMx0Xfhbv6A3WJXN1GYvNlVJb9
	 mLExNfvBI6eZNGP7DCnF4ADKmK4wQTloQUepeajPyT4hGEE7nEtCaHdFmTQvxYGC0z2h7
	 HvDnnwA2SwKIHc1ySGmgovfLDYRTTF10hRM80vYPn3KuX+LmQf7nLBjA/evikwRxpywMB
	 hoEtAVbRQ6OGQ1TEvbhTnPh4IUdx4dwHxueXyMz+9xruQmzoOSYd5nsiday+C/iGitQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buQP7oY0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEC5606A338
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEC5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buQP7oY0
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2587147a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796505364; cv=none;
        d=google.com; s=arc-20260327;
        b=bnT6dyzELI4MjPuQIfJC9Qr4+sIwMclOYiX92BmnQprEAc4AlDvLlihpBIbeNjHCGP
         WRQ6e1stGNoe5sPr/b3eXyS1FGFJ8wllMn8Aes0oaIk7wUl8xRhBUwefrYI50D975CNH
         ESD9Y0cmXwp/qENfkLjEixpl7676Gq84vkl5UrLx/INkz/8WJUEFOZoCCYwt+qwnfsjd
         rBQBJHF93ZcRU9/9R4bViAPRABVYJK5s4YslDzuggrey24MGIl1teoY/XXmwDeRlgJmd
         EpuQky1NizASbdKBolDUCXSyGfTq3Fpa5DSRl/xbZoxN/f3yrR/kZxNhr2HAqZWmJwy2
         Krmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        fh=LW5OXMPtLQtCbBlcRBg4lW5SVRJ4esRaHecX6MRiI/Q=;
        b=Fp4ZrioJ+1deUjNR4fjS+90Yli5AvzB3v8SqhdwIx2hxryDWhGX1WGC5yko8odSIW/
         bAxWp0umWD907kVj3reLhKySWasewYwUX1+Z2N4Wa93s/xeHczQc/kbLBFOvod9dw0YW
         YxEMGCS/KaUqp42AjCig6fX87SxalFoHTHQpK98+LuTH5q6SyIfdGIdTNraf3hlQpt/Y
         c8gOlLLYf+bsjKq2aZ8GAqvIbayg+sgZ4KSGZRJ9flqqJ5SKW/G+ff9agaR/0CHranZL
         ROG2AMxhd7Jk/NqqlQKxMB84qeKPjdzFC53Pr8msuyhxJPpGmp4iTNttkqLRLLrjEaM/
         w/XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505364; x=1797110164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=buQP7oY0MLq7uTKwr2cVoFVDMcoT1Qm1r9FLxZ4MnboG501Dn2kaC7WmqdxDmkehXF
         9LpEufytXmNn7kBr3+XKS/4uXO8EgJZMyxr0D19Ol95Vh5AT+NFPjobKWdzBLyPyKhhg
         TW0RS4kjhj1bdoJTFcpdLJNpHmX8oFTIFaHb7nEVnSBe2dUSQ1fH28vAG5Q+t5xCPCF+
         f39iCu4tjfkI399CAnkpLvyaLDZNuhwTneAI9zugbvUUPKfCNfQsAJ1KnzwLYzUQlBH7
         Sxyb6n/FqlRxHqiAg8gjVpbudC/bKuFXwY+Le5JYO6vAy1eK1vSeBcmvsLe5G+BTPsDv
         Cj5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505364; x=1797110164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=rMdWC4ChZtK03nhO3C3u+8YbfYIGdpHxhmoqeaaWdgjHfa95Y8FDUd2ejHJqCwVjXt
         bzQlg1O9J+OHGTVGB6ym1dLGW9WUUIYG26fyQeG6FVnLPdcfliq+RMW3noWWF9T51/M+
         EtBMmLGGDZTG4aUH5mXj0KsBWGjkcr8PJo5hmOjkpwcimW16EsrAPkSX9APOmSZwXEJX
         lUPkvsq+NRAvkjAN8X3c09AUz8RJXds6yJfyajOoS0d9VDGfhKAhtuK5HH6ojkD3tTNP
         cDqS85Feg0RYA6KGZHJ5qi1Sxzm5bSNnpTXlnQL94dBVwdpLgG5t5PlcLsJKuO2RLcy4
         TjJA==
X-Forwarded-Encrypted: i=1; AL+hErEKwNCVTkkc8yGvn1reE2+bx/oFSaRxQKUzUAi8vq+Rsyd7vnBdFQLWAFWdGxqaIgVpXOA8+kx/9NJDtj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJoX9VLV37nfHutLEmS8CsuuuPvYRyA70hZufd24Oc3DssSgmI
	TGt7p55HJhgkvolX1yidcYrdweAA7xLqugrr5iHbOVtL7i1D2rhTE8KJzJZmeDWgRRWLe1Lv90x
	NRoT+VsujMj1GfIYntr6QZRPqEiAjsnE=
X-Gm-Gg: AZFdTZd3Eeyb+vAkXP/HkY+P69krGAMSbAi3ejsqV9o8OkdoHl8cBve0cH4bxS1ea8z
	ERZ8taBNCzkIMUlXAtpqotu61k7RkuQnIPqSY9SeaHBHjERLZRKJbG9Uj/A71l60yx/AA7Ex8Ny
	/jcNIBhJKnD+B9c6UG/SycI5bS7y/iG5wVKI3JC0MDu++Z6SZcMfHiXomYa0lmMoh3zx1oF+fAa
	fzPG88OTN8qJUEaMpnTICk2Fdn+zrPtiQsoRdZclLrszs7FC7oRHpUpwCfMTAfO6zMeuX9EK8/r
	4oACyntnLUswCF/LMwRTNemymxChUhgHUGcxMMQXdbMfQ5kzC+sgIDZ3Y50KKOaUye20smWa4N1
	MSVeRtm5jvjwSPN7DsyQ7A51EqGmoU+vG68BJChEZWP1itbRQgP+NbDg0luc6IzcENy/z/R8=
X-Received: by 2002:a05:6402:1ed6:b0:6ba:649a:34c1 with SMTP id
 4fb4d7f45d1cf-6bcc2253034mr3017301a12.35.1796505363531; Sat, 05 Dec 2026
 13:16:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-12-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-12-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:15:51 +0100
X-Gm-Features: Aa3M54pTj1fjzp0TRXvJJeSzO2kvNFrt8emAAYp3mRVzU2utUakcNSM9ayY_aqA
Message-ID: <CAOQ4uxgY4jTvhyf6Mw62v1=YPh3=1BRCogyVasrv3nwQxM+OMg@mail.gmail.com>
Subject: Re: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

Nice and clean!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>  fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
>  include/linux/fileattr.h | 31 +++++++++++++++++++
>  2 files changed, 67 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 68e66e7912ca..f20fa46c0d61 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
>         fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D NTFS_RW_XFLAGS;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> +       if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if (fa->flags_valid &&
> -           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;
> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index d62b1cafea84..d237465153ac 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file=
_kattr *fa,
>         return true;
>  }
>
> +/**
> + * fileattr_fsx_masks_ok - check if fileattr masks and values are valid =
and
> + * supported
> + * @fa:                pointer to the input request
> + * @allowed_rw:        bitmask of supported writable FS_XFLAG_* flags
> + * @allowed_ro:        bitmask of supported read-only FS_XFLAG_* flags
> + *
> + * Used in ->fileattr_set() by filesystems that support masks on set, in=
stead
> + * of fileattr_fsx_ok().
> + * See Documentation/filesystems/fileattr.rst for the full filesystem co=
ntract.
> + *
> + * Return: true if @fa satisfies mask invariants, only requests modifyin=
g flags
> + * in @allowed_rw and only contains supported xflags/values, false other=
wise.
> + */
> +static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
> +                                        const u32 allowed_rw,
> +                                        const u32 allowed_ro)
> +{
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return false;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
> +                        ~fa->fsx_xflags_rw_mask))
> +               return false;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return false;
> +
> +       return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
