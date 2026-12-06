Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559571;
	b=LUh6nxSQJ1S/XiedXAZ7cxv+QBZtDuobKtRX+A68VFfvW99iWVfeBpVP6wGY85naUdaH
	 Ak83ehvE/vjBmPqIYTg/UU+L60SoEy/w96/irwqjpKCt6eS4ms0F2aP4qb97ejmoPS6o7
	 s32XZC9TcyiucjCf1aAHB6NjQTn/2RPl5qa/DLoIrCG+2MmObebbvRVtkt/mK5k+Gdf1H
	 CFeMfNL4Z/NmErFuXU9LMCBtUcdrYYVDRV3tPO+xkL/nxCduOWDI329dB+F3NOUmsIkm7
	 J8djFC9xhNy+svCWknIeOYs1IDfesFGEZsm/d90eLKST1KvefE6kxzKgrikfD4leo0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=cLBWnX3BX3q63uL3eM5IpefPjiJteXxHweGQQ4dhhTg6Qt3H3B0rqBZkHZrU+GX9GJr5
	 0dC+OkM9uJ8pM/M5awYZxJcbeNoMhgjliFuxxu5rlfN1VKxY+OH/XHPHGnjvEfSYbKXXv
	 bl2kxx4tEVUBF/nVX4uZhi6C4wsOkE6782aX1dmOyc9qUqzvGJfWMl1XkDN5n1NnLxvJY
	 lImyohR2SHJUrCIaFiFG4yNEkICgQCCyJDgwgDPgxBphO5dNtXl5hkLeZ8BbnWFyxsLjs
	 nj1OsajFTRmzuzcWBD/RRjHm0B+YOuOKedD+4ezEpLnQUkGk9PXxCY0kKsZzQUv/m2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416E0606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416E0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3440178a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=K/LuT5QOM41bgmwq9KAVo0qtpogMtBxlpHCwT2EUS7MtJCSvWNotpQRm++Bwe+qGdy
         63mHlFUXB17RYLDv4glk77UTj2932wVe3ImavjDMawJucfmu48pYgPG1E/aL8ztsZRIi
         M1MJoq4xD9MZzYaNuxozXK1aep9dsjbuacT4wymL+Oodp6bxH7KOI1OwKniRey1tddlt
         lDQBNNpSulMNQfibWH6PvR6HAwG12EanYlaV/lrgWoote+O+lksHoR1nxR8NCoOKePSU
         o9Im5SVYn4iu49wF8CM1gn7wbcYoPxIsmgBdCoqfmmdfMs+7FZdHuy1+2V5qTXSfcsdi
         nTWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=ga7+qqdu+QhsuspMcy81cPlMH/sirxsSmma66SIPNZk=;
        b=mJl9jxZhnD3Ru9GUspRz4dukTJEDeUHujUrZFXnyEw8wVMWutPowzQt7pQE+wGHRi8
         b1YpfMwr7JlWRMnBtYwqer4aaL8/n1TR42ihL3PFFkHWYoceFw6MYe3tY0bBtwappR2c
         pW4IbszGpHEYhMQ04Lap09iOH5grJc56hGLQcojeN4Hq+B8HOSsUrvsfiz8Z7pERvdza
         lgxOwHlONnybB8AclhGHhdVxz9P6k/MPt3039tQewMnzyJZRKJdLPnmiSWwSWhHxCKlL
         5cBsqrrRFMnuQ0mJt7QCQvM2GOc65w4oRqwaqwp2JSLb3ZmHx6mDW77rSdb0v+32zxbt
         UwxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=v/bNHCmuoscGEeEM691uLs3gDkd/cjZ6TGgNX79b/I93fS0N+XDpegKFiLRpuRmDdI
         EHn2gZ96ANNr0qQ/qG1ZekOT8paPg5Fda02sbbU//RpCtnfrCqD/c1actbnEDVMknz2X
         v7G24tKf+ephVIVCpd5Vyn+vUaCIQl0+mARahl++Rjnht6j3P5QN3XDP98GKlH1rfOUa
         lc1kY1xOYszSlIhXXSncARDsTaA3xl63KfMqOS9wbqTFUX2jeocaQqz4Z5zBWknAw6+z
         2/j4A0/Iw8ka67RRCKwnQwvlFGf/KGF1hN+AYiVYLesxJBpvyCFtsqdkM/f+WR0PiF4B
         XE6w==
X-Forwarded-Encrypted: i=1; AL+hErFrtCHD2nNlyepcwMkGrXuqE3gpC/j1ZsGq5cJ3jCx+zd05wx4HTmUDyPm+x24nDsz75Lj7ScM3545nG3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOStaOjmwtfYTwFOIA5xuV3T4k34g76DTRsweXXenJcW5924k7
	I7sOAEngCFVYgC9K27r/1X+R3ipbouZxiFeTjXJjp9KWam49UIWbUdnYsY5IzNBzRYadN0Zsatc
	RYvGJ6iPToXID33l2dm1iCsz3zIHsoEU=
X-Gm-Gg: AZFdTZet0KY3s2jUwj8kBnAJ7X5iK3OZR1Tdf8IdgzynPpzpSENCzEGhLwsU65w4SjI
	7+rebVyOHICSxMEPgo976MDlp8789UU9o6cstWdJ/UDgN2SEip7gxyDwUlDVLy6RYpaYidLF6FN
	qHEBr8/hU3I1SdBuoXzqBLPEqe9uHpfobDZo1lzMtAOEwe57wazlyYheHCJ2F+bv0wNEwwzeS6P
	7XOOW0Cxtz+N974oHwgbZ2hh4uY4B7QQ2cclo9j+ajYwvbz2is5AhvLw3vOk2bOXpRjhdzRatGo
	QsAoq1yz1owV0icWy+CkN91R0DCaqK+zjtlwDPiaOgmQwlebahW1Zo8BHFyoCCMX0VSDqgOH+3/
	hS+W+uS7pRrWDRjzUXzOcvlV9YXX5l7JtFMBY/W/iL4VGQCokMtTDs4Ac5ZITlzIgd1+M9Fw=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
