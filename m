Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944742;
	b=eQO4X7cDj2ie1ppBFNW878Pt+4KxksdjTby2JsxLXOrv7Q3q0k7W58yZKKG8YQAXznCA
	 HoHqBFiEPNK3eBSlLQd38tb4DAZ3iM9eWzFTJ3VgeICFib69PC/4ggQ5BzNbim/5rpLL8
	 9EQoW959J+nFIFKriHEXeAPTyUU+hOcQ8XivsRBWl87pr14F4+OqqyZzcJKEyrmzg8LO6
	 FWHqpIQdVDVWnPdlY7/xSibG4ovgCocYupe+7JQt+g0r8W1Q+rnI2uwRJkJpZ24tWh4ov
	 HeU7oHIyjI1qtuXtU4PUvRzAQFVx4kjuF9Y1aJ9vQzAtkl+fYS02uJCciL4m1YEeiCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=D0OsILysYWPINJebUgYX4svZa+Q3uhm27XMtxQl2jA2/ikoff3f9AiVb9EikXVWvEEix
	 3iomU2PKNhs6n/M8ESdfJdeWY7CDLjImE++eICDloQIdQ5rv3tjMKJseXv3qhdy/JqXbf
	 wgFcWItLnDzxiT+k+ocyHM/WfKjrogNqXbx/gssSFNzjBjAMSn1d+I0qMePwtRgFye8H2
	 qOC1qRc9GjNViEnBxzLhJEs8wuFTWk+7X9uOe3SVmtzK5dq79Y7q89Dxo1SYtwqeY25oy
	 t/MbWVkKJuo2lAaNccyLMh+3jDKCG1XEBVYs+z1Sz7cUNb1Tnux+2e6E/pq2YYbjWkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31181606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31181606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso12491241a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=CBKEoZOqb/AbV5PDTCB0uIJVKKlZOEEBX604froKSeW/2OhPJsm9+ID7BCc8QRzuna
         FU7qwHs+gxPFFInFr6+7uovURWAv+6/S07wSCeJdFFvPeQNVGn9NLWN+iQQ2QC2hKCkW
         rTJN2sRSlUvViyabsd6Fp/xe1GcwcQlb6qCM7yR1PvalnpHw+E2ME5kNQFyNaoaQuXVO
         K6uitBZvr6J+/lkypktejg/Nn9K1o3yojoq+VwuCdvpRi6R++KQJ42mJSeFAbYfs7k2W
         O3XlydsWFdAwGBRoRlUt0krStn04eVJIBYxEZnuk3xRSZaT3zBNB9r5ZPEFY3QocfIpx
         d/Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=RBlSWxKMWWZADE34prIyiSFGGb7szLJPRLVznGn2Nuo=;
        b=p1+FrujBg1DgQVZtf9uKKXNuDXzv0Rzd1GZObBnp1/psOdoCBMq9z4eIqEgYFn3M5U
         VU3uZsMvBQpLOKDki7orKvdB1Pwcl1bFslCcNIDY3hU4zeSgEaTCbrtyDi5dAa2z0oix
         KGsc5hwbQ0FTdko8TORX0nDPrL2IOcoJpWjr9OUCs5N5l8W1FkAifR1YpXB7tNBb6s3x
         2t+XhJ+cOJEdv7L4Y78X5dmMotoTz7RC2HVjpkphH8kwoViCkAx8/lgBG2CFflnO4H6M
         L5boyHBi0EuOgwGoqp7OmOaOxOC53N3PEz7MztQX/KbfL6CFA1YikqsHrn7GH2LmVhNG
         G/Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=WmEmzi0mPnhibd71UT3w6IPMmAb3XRzun1LqfrzENtPHyTNGQCqPUj8ihdU2qFAsDQ
         dJNZgSRv77f7zghGtNYrgqLUAqN0PK+4oR1EX92/rg1ue1Xcf9Qz3r5CHol5ry+YVMLV
         Q8cVmjlOhrnrTGgwzwTOQ13p37tStyaTMaYyX8hyf+GkgicRfHiTbRxBb6Me+Z6Y/kIV
         tGGwyUwb3i5D61Q0J6JyCVwoWnit6nfBvvp4+5BZyCNf26XAUQo6NV2xqeCBj/xdj8TA
         iMZyP47r+XoeMGdgyDZcPzxgmc87RjMvb5iMmWR4ttniaULnG440MEOLdiASLklG0ToI
         9HrA==
X-Forwarded-Encrypted: i=1; AL+hErEHZ6pTkAacOJkO7140sGFG34yCCI8vmw/2O6Ccx6ZH2frqif25iUpH7AnOBn2r9icpzDloDQrecHv+bow=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gyTnakMcSi+5Rf2AfHDCp+bwyhofK8Iu6hOWO0mmkRdQMc0qR
	BfUSyRm+a+40H46Rb2OyXKPrzfFinG8tRwgNM9QcUWlZ19kyt5W36iw/0e91Dq+q0Zx5dS5N/xz
	0fhL+T4aLlZtMk/jlLOGl+I28SsJEUzc=
X-Gm-Gg: AZFdTZdbpItI9Jwt86FIrteBODvyokbWcZlOdECH7QTuE1qonuW46BL2G+F7Bsl6Xhw
	NK4hpxNZk8S+W2lKmbfOsqvjlCBPilX0lTsRLZEBX7YXQ5vYifEySfX9opdhjFVb72GYUG7B+fo
	8VDufWRc6I8vaIkWFtslDGAukFrmCGbA+f4E936uwS6EXbt3OgmauVWvhum8fRlyGOLtjxv053x
	EYBdDjbhy2s9qigUn7K++tJOydofgJJr0BQHA4RfV2OckGD8h2aTARkHH3iWRuUQRi+s9Pwec2U
	vyRx6HRT8107qjNH5nqMxkiK5NeQ3wl4hKd+Xx/bTQbRfKwY8JhK9irJaHOVM1Xyii/LdfqimzV
	I5S2XraCd8Udi4c5v/hD1pSGev8FSxsTE3xhh6qxfjEOMxjIjvH28f2tEsa4nabO9n5BxYw==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
