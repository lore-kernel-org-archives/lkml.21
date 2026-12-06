Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565895;
	b=aKbx3EWEmYaEnhy1DX1eAFC/1ze6otkk85fgrgbamW6L2VrbWS8lZagwGGvO1xeBnTGD
	 undgTQ7E+R1XG111rWaQYDrVDp8oScvF/1MOOFY0XlXfiaS59JdQJx18CqAAhnLcRT59R
	 G4RIC2eCTJr3qFNiKssPLSgmDdQHYXTcUnPY0ESsohhNsuXwZzIOat0LedwcH9u75Uy7g
	 BPpN1lFSmQqLO4rcM2NKsxlGCFT2n77Rb06mG95YQcjhhiX1YFGua8WhjmeEpT/3ZcFJ3
	 jZrU4xqy+9oAKgTL6x1h8UkwFeWehGiCd3Z843i7ugiBoM6OWluoClZ7c+NiNiJCIyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=4DCaF2DDzMXTDbR1AwL5a3BzL4DRdm4j6/MjwSj6G/55QhJiv92g9HdcL+Y2PIewAQEI
	 qfpcg2uuAr3z9FeehujqVy+9G3FqjH2x307yq0vLjxLqKHaBnSl4yUHM+uekefAUcueSf
	 9+oXWFRqOnaAPtehxbn4g6qXWLEvwoQkChMaiVNW36+n0/8CP0PIO/fZ+iKXpA3lwCE+x
	 B5R32TbPQpM67wI4Hl3yS9HvJsJOwhbnDMUQTpQq6E3onNgntrPk+dy2SbVePSVsC4Tf2
	 gXArWd4BdqiLZYx065Hw7OdcmpJtC5wijWlvPz6ZYBilwSAnC1eGZvkrgJqKHBCcoeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F80C606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F80C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5639223a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=BHRw3ko4mAUKH/l0Z5JqS+jKHPj7bS+PtFzUPLO8JefVAiXh6soIxaXCOWaGEJ3ith
         Ax0d0HSGaaUyCQRMKf9tDpPrE8j8CZtRVXSpX3lrmi5jTTM4m2b5yzItjMQhgsUz8PuO
         ffyzSGmtqDldbsiZBF03PfX1TFVHXqCBi9Rq6NjPl1sZfNAZVh34Kf54loPPJAe8d4de
         hT/ZzPWwld1GHxUIWrXvTYNtlj76BeTTO4zX1Aaj35AbhjW0kfVPTn0oTnUMfRR5rh6F
         CMgZxFQlkWMGV8cciGDvgT0SGvE2haLqjbyQW+NH3TRxHC/aU9ziXT/j7W/YtMzCpdXT
         YYug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=LY4APIdAtVw/Z5jXlQBTA7sEJJdhGa4NFR/ZI0Ruguk=;
        b=FbMBjgTnOsvUJDXCVqXJsu0Q3MJHq+TrDY5pnlikryV/C96ish8tjlu6KmZDbqnBqA
         hbfXKPiX8XIbVK0nLtqCtLhQOQC2AIcyIuGiYeMMBX+RxK9zBynG4wbMUBkJQt0sKBYH
         Fj+P9xZVWaWS0RMyXixFqTsJX59aTbI0ICtoqHNnQ02dtvlNrUtBrB793kq1BcXJPmJq
         tsh3jRHL4+is9Gmcp8fXml7f+GKkG0iH+d+wM2Lw7HbJtTyD3zplrY4r6aGyWN7Tes2k
         nwNCYqlOMfrEAbEr5hxEbNDGwq367G3jLDbrxa0jf6SUx+Hm5m9TNa5ndji8xFiWFVcQ
         +AEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=jcOJoDoNaV7yF5pmNjKpTdREgDj2YTTym/GI6IuSm1w1cz+6z9Qdmnxugd87bGzypr
         v/Lhl21HliliWxv08V6thZbprxENT7vy8aRboHuS3xDCNt5NZ0IgWxHMLT1rmvVrgVO6
         eHN0MMA8HHVrVfBdP/zJ/GN+p0+D2ZARmLoE92NCnoSh50qfIDveGXFLanmUtUflzO/P
         PzLYA1Hg57KjhnOFwGl0m+AyLszXW6IzraXX9lDDAQ7PDe/h1Ig+RxSjme5o86MbhagZ
         C3SkrH/903fHoDunrenSYa49pz65GlGbOVDWIvToJNQTvStx2C9uNA9c4MpGPUUClhml
         F1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=iOI7EbLozbKHLj5bbkZDdRzPvWoRntce+/+yPcI00P/nFmPUbU7Zu5dNVJDmngtmgq
         2An12SgYA3muAsVWR/uizS+1w+ypTCWaIVIp5dpA5GxOigxRTFzBtwWKf/DPtPUP6mF+
         JKbBU29VvKxG9gK8awGwsH4YbEK6ELT0AcD979CZeaHMCXwWSlhlQlyTTaPmj58DRv1Q
         wt1HJ83gfys/vJdZHD2VEUnSnnC1JWSnLti2zKu90G69pEm+05OrintqN+SadHIGNyC2
         Bm5QxzrSqmmkbwr4Gff4ISJApbFyihvNYPCHS/1e4Lu9a/PA6hlJDsYo1/ylIFN+mIvr
         5vkQ==
X-Forwarded-Encrypted: i=1; AL+hErF6JceqptJfvWpoyrofVm1Ip9XaY4W3G3Kw/mSBJH9O8Z10zL/ZOAvMRdesg9wX5yEi/KIs2zpQhbZC+xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb3Fdi1Gez0y6mv6It6Hb5uGBwfrZFSwaR70skxAlRS7xNaxIg
	dtZDcIFwLUe7Wn2C3OMUGm6vtfy2Mzp3MyPZe3axJX0/kRFZF+10Dm4jxpEkUzMGpxJ4V6BIiNT
	n2uBe1OqXcxEOz8/CuSgOf8q4elsft1I=
X-Gm-Gg: AZFdTZcUEuinbJsIjOjIzBoNdpDQnfk3BQDutxtSDFQITvjxRAJlioG0zLAdnaCJBwZ
	JHzPCMnWV9/OiBJOheNI8yp8/muOFHU6eMIJFFBKdzwYZ710j53vNYc9KGOFJF79YGJ+kZBubcA
	/OBP+FsIcqx826vR5v715LhvMcmdaOT4VKwtrnN76C4wiU/qERzEkUpngC/MRvyIWZWvScEvjHU
	zQ4UI3udnLEZ5ZR4O++rWTkvMATe8+wRWs5ZW5iBZkQ8zThZkI6vRDOeHPcu+6P+0B+QmE+HR+x
	l1GBjK7k/1AYwkMuSdVp2SZzcVe8uGaBqu6pYJAq8gnLWai8vRSx2SiGeNTuUO5w+ZvUnSuMbl3
	jXnUeBPMx5N59pAOjx/ZJwcz9YmkDQjSrrMsuQhBOoOjAnxeZr1aj0BdUmJ3Y5W/1DQ3FcA==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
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
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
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

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
