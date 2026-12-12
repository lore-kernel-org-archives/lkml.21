Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089983;
	b=huiXLNC3G5/g0T9d1h5ADSRmxn9n1vSPM4lkDXfGqu0t0Sw6yiYrW79s4PZA4ZWbUslL
	 qU1pFIUIRVcz9pEwInEnU4bzJqDxM5i/jBXnRtE8vcaoyVwTnNLFGzOgAR7tZqlG7y0ZE
	 e+ar9rf+SSP/HSemE7992HWgSSaqrNwwaeXfVSQ4XDFfiLaPXOAJuop1qYrAVjShYsQM/
	 D987L+9yL/WDo39coT3rNMCZPYCRAyG+lwInrN8jS1p3a6FDSonf7zCbr8bqD7rgAMS8q
	 uvR5gN+f0BCN5EaLrGzH+ttXYyc6HG4OipAI4eTVJkWsVGbCVjC90sXTe9OLIhZ86hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
	b=1Xf5DaompQhA0IUv4r4JzXpIcOSWj48fpyYy3d4oBoHG1DSZqs1aouyMiUV8rM+ZL3Gt
	 e/k2iMlWAIgHpec/NkEiHy6dexDNbqWaGNP6utN1pcYs+dG1CMeYNIAXQNVHEN+IC4z9N
	 ZF9/xlgW7UxDPMAdxRKJqLAJisQ/adqDoyccmhgvwzcGVnsbo+LUW8l1Eu9cmpncoYHjL
	 tUYi1Qxp1l/9045OsaIYe75db23SAYZLcViipn388Ar99pHj9kpEeZ5dPLBixJ6oGnN6z
	 /so5eaCe1SsI6H8N0EsyS1c3jD4xU0J8Zht8DigIUX2oCz7DX21YC2W+hscvMnudq4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC80606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC80606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2130231a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089980; cv=none;
        d=google.com; s=arc-20260327;
        b=HHOoCVW6U5Lyt8zmLQlMM9Cx1zV1gXvvo8QIwHqMOFdvHfaN/FaTKwQg3jM0/0TydA
         n66od/0FXWic4at4KvmhQ2VUOnEJKcK/Vr6HRPkKJ7wWpKvuXroZPyVE5y5rhHbPEZW/
         4ZjLot7Csenn6ZrgqJr3rFcYy3XesgIMZ24jxanYfjgw8bjaSk3SpEymad1W2vrr+u0R
         6hFGWmod6fWHVvP+ksVaRsvooCIe6Lq5KrdLx0JHiEAedxZuORE9ajR5Vakf3h3JyurJ
         V9Imn4/690s1yW0ypN6LqO7TdH4uoYtRSdaeoKMY9icI1exjIc4I3z541EYs+Il5+jDV
         YhTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        fh=T+0qbdjmpkJShqX5aV0P94lXdlgPLvYgEVnaL/HserA=;
        b=ZwTJ4J2c/S2+P5Aai88V7IwGSDWGOkk6tixZ3iDK/teolxIEu2d5fYyjJNXDLmiBLj
         Mu+yMaoEZ5DIxHwXItF8IQpob2aqLQTC/Ln6o3GOZTZR9F8/1vutPa8UqZk5YVyacZa0
         Qv6V4z2CpsRmteUOoH6V9/GgImF/IiS4A5IGtsso+JtvCGiCzB7NnYaDrINhfk+dtbCC
         A05vo1RRN6OjTJezvAY6C+7Os4s9wdjIZEr8nSQQONPWK1xnuigRcRMsgintFWDHVjYW
         UByVEvxo9AoN6HVckU/0A8+t4dCwUdBAAMRYVDwp0ozHCyJE0TGR0Jsq+4K0Kxx0H5vw
         YFZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089980; x=1797694780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=osxtUmCacBF7j5C1iX395DDrsb1tAMDlfBf1o6Q9AYTzTURfVo34j7CJHtvReAZvTI
         jDuTAEqbMt7cvD00R/Jx2gewGrHi6ZRJj2aU/wkuZApjasfBJWzLR4mC5kXfeNYNCX9P
         4pxkduzOqn4vIeV4UaRuxti3pXibp0c6serTaxGtrRc4hdOszaPgXYgxLLCQIKRclAiW
         aJvrByI/y3sX8LPhje4/mikOM1cl5DNmq7IxI+RCOfEDs96VApSjrs9a+IAbaAMU0QGU
         g9Nh7w/fPrxZsXOC0p/+R+nULYq2yhgmWvqRZCG6T6zL4fB+MgxGUG4MZrFCBH5rSv2u
         4fFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089980; x=1797694780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=1rx+FUi5dHbu6OmrxgdKdvTs5GZyvdMruKaIot1VG0cOV3gmXREvk/25I/awep06J/
         kTcFIsID28rn2WXh9Dj9B7ND+FpSGAgT2Axe8zumBjy4dZsp8tk+1TCk/0M3ZVFc4Ph8
         MgxMG0Iklo14YOOvxmFfnDgbMLGCmBezdNfFHoTeKR9LIdICo4Nk+KzotAIBAznv9Wn0
         kw9cyfRXK7PyJsbIUhO9jZtdLdob65vLaMYsoPIlRP7vNs9PhX8SYOeZNmRhBGcP+Q7h
         Nr3QK4RnJh02MIvMyntqcxtnF7FndYuuGU8eSXJ1TlGoQtpa5MkgM1ZWyEP1YizpSbZQ
         /EsA==
X-Forwarded-Encrypted: i=1; AL+hErEcKCGaD26PYl2xSFtjNlWPrJaJNaBGFqlxba/oeuxg0qK/GrCBrx85L2D9D2o2XN82WV/5yOgcjCb3SXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uELNjj1BZamUGTxrqttwZPfE5nR2SAb4FQq/9j0kusIoO8tGb/w
	X3Pc/7XBHvscvCVhzLEH1gPxbvamMe86LVhluOhPQa8w/EqVrlqk4CescO0CT8L8mldl4gvl558
	VCHD1+1mNPM88HDleGI3B9X48KUxgITk=
X-Gm-Gg: AZFdTZctNPPvQhTQ5R2lT88gIehmdg+slVM8RpQ9yQO3B/V+Nn+W0wIrQi71Z3O1MGX
	eGhxcf/eaa7i/hSpMULozCBmD488vOxch/9uJX8y67ga6Hmwsux+25OJyuHkoIwcfaL9kGhgSTP
	tTJexzWzl66j7ynQcYNOuszoEK+srOgYiOJi5HLLBeszLkmG5TtZ6OLSZQqyHtjlC0MlmWvUDCk
	Q5sjmf//WbKdZFdRPuCbzZ7Tc1PMZKX1/f2wVHHZnEBE774irCq2+nE0un+OOBo3pxcDepzNL1O
	WorBYLE+QUx9D7fKrBwjZypk6ECGGgOQwkGm1qDyMlzpxZKbcFroiFENlzdRun/zyvYgCdD7QDu
	gM6KJS+mtOwhE5gj40vR9EbBpWDmammDMCO09qZmmLR8NHZjK5QLJILsk/VUiUGqB9ea/iQ==
X-Received: by 2002:a05:6402:2403:b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c36c194ffcmr868248a12.17.1797089979914; Sat, 12 Dec 2026
 07:39:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-10-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qjrbY4kMtXsgksW5Ri0swhuUFuHNuO9fE_0_OODls1EsENC--EpKCVesM
Message-ID: <CAOQ4uxg6H4b9AHLbQ9vRGOxS=E5hR9ciFrp1f7KJRYP4dQ82Ag@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
> the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
> FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
> encrypted files and rejects the operation. Fix this by checking for
> fa->flags_valid. (This doesn't happen with COMPR because it's preserved
> by not being in COMMON).
>
> Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - (drop RVB because of these changes)
>
> v6 changes:
> - remove ",ntfs" from title.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  fs/smb/client/cifsfs.c   | 4 +++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  5 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index a56363299b57..42abed47e1ec 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>

I included this patch in my prep series [1].
After some simplifications of the api, it becomes very simple and boring
as it should be, without any of these hacks.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
