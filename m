Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960642;
	b=j1aI3L9Uev0GrfhAmUdnDR6DqtdUcb5EKgQW7AwGqAy7f/Cj73M5ClQDyr8CsG/4NRkF
	 979iZc867Bp8WCCRgi0kdnZjaNQIfbY7sYPQKgevtnQeHJ07S2YLDZ6T7xBghDjjGrk56
	 1IAN3NR/ntL8Hel0Y2lZ4ENbx/p6Wh6FM4+MIMx9nggHrxFk3bghzO092O0NjSLkAyGZS
	 FEFPXVLI9kGuVsYZRDL1ojygVY89UogOjwkwRrJqq2qBbK9s0AflHy5VgUM0AXMSfUjuY
	 eTxUls8EPhcAOMABYe7T/pV88tKfxK8bzspj/byphalEC+401Eyu2j71pvHiJn8Q/RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=pwijZ8vaOmB9zIGBVZDLvnOGYVCx+ZXCck+/FeHe6l3Oyqz7Ok8I9ibUeglPyaF2R5n2
	 jo1EvG2lfBY+8BpGb+yyi+MUvHyclJlRyYOwSNV+zd7XZOhVi753vaN/Evu/wCZH6E0hx
	 HRCTq40ZnO04plBlPKoczia643gZLtc47moV0/tyRIWmFPH7t1OqbrfoxgwJFl7og6Zpm
	 Mkfmmq/sOrvCKlrBnHRX+zU/eo0uC/JraHpha656SjnYoDlV0QxneYHPL+cDK9t4TJqn2
	 aUXXEPSh9qNoiLADyVzcWMrIIq9TKdUiYzkZX4RjTS0hdAkcczec7QLwdwa3Vy144og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ULRfkc/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93774606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93774606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULRfkc/y
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso12847698a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=mlggsxqwAz0X9lo2HnZwvS4b5n0FBJTc2MUgkVgIg/72sPdigwDr5KV2E5uoWnPnmQ
         luF8PbX9S8vrv2+xAFVMr8oa2ducUaaydzTbJExxoaPupAtwKf9wyBTXoS2shVQZHgGL
         tJStUnBsrUDYsHOAITJqMh5Ffgfze1EHiiVDJSG2b7uaXrdzhytuD1vIb1pXWb/Fz1nq
         L6dg+WZFn1JZxPKZhrU4TlV9ykX4J3xngpZtjE5H5CfWyvQd389g5vYoPXCFsUjZg5Ky
         VqisEnysCBB5WwWMxcVr6D23C/hBAOSFVndX0hdylUakO23Pu1UnvFLZUDYr9T47nLS6
         DeSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=wIcdT88RIt/TvSofC9ClbShX0YFkz9X7BFo05dq4XTo=;
        b=mkz6ypVjkn4mTmExu6bTgoSqnL16u4HsAw3vZAwDWPl1cD3tepGdcSY+q4BqzmucVw
         ESGUmRpModl04F0R1Fx7QpKgXKH8/dj66YFBqaisKjSzLKUMWxAcqO+fQEBvwvXQHxA1
         MsUNI4/Z26xV6er1KE2coqx45sjY3WNaabzR1DHJeYgKu5XdJA/kKnVfC4s/8HGZUB3S
         eSWBSlueXt69ggtFaM8cxOnNG4gFGkZPx2zHmnP9RY8KsmQ27zNLsQJ6il/NndkVC8Q7
         Lq5BaNaUGqKCK/1w7sKPigRcBpRSJnzj9kUczaQV90kYoh2CKl/X0uC4izY6L1f3jzCu
         fQcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=ULRfkc/yprt4cPizXPbn1+ZF5m7dAmXQunO1IIdgDwsPt/S1SYTjKCiD9OMAmWs/6A
         nUNtRA9hOikNr+LIzTjxV+pJ+xaV0ys4pUQ0etPaB6lSW97JOdgDedaH/qRhi5Qg+Ps8
         KLLEpaJlCZukRUdLq9jjYLwHAxt7xIpnGD+2SCi8HDQZadOGBf8mQFkz0pdOtT+i1nR3
         j0P0RPcDcxjPrKhbvxjj0QnzvfGHnSYNjkydWiwyysdkNhAe12qj+nGo+qrQLO2XGCae
         +sHM+q/ORGibk8SoVX8YNtiBMyKRr3JfQ+i6nIfatF9JKQnI3lnQMDS7oQNmnsZfHQ2j
         2dtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=q1xUf+Uqoq3adlYd2kXaGOuv8sq1ePbncYiusQp8UfsadA67Bsy/6mHDjKXuHuTtPp
         JwyutAIoKuSv/mfFv7clVKXmNY7xW9vQshQCELJyAltd8su17ljX+19vB3UA8BYUvo7c
         EdB4+1zzhay7D/Lw8ArFGORQ0+cvcP4e/go2FTnKTfCY5PziKJ/NbWeyMP3GwCnjbm+W
         xMhuNPEFzWaGGW685ZkU0koqpN18BNlZ3HUrQ9pRktWqIMNaA2kmRK9XaIy3ZMFRmDr/
         OdAY0AojE96TwBwYh38T5joFcGzIf4sBwktT/ScWXSfGCXbnT8zsPr2ljOFmq899pLjY
         jqzA==
X-Forwarded-Encrypted: i=1; AL+hErHjLiU/wtn8FEAwaxVPNDaw6Q21BNYxcg+2SbXNrQmRiYum4c1F62vKfvXULPQlVuj8v8Zg8A+1I8Q7xrQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s7Jjao2HZkmwoVYntUwU98jOiqYNo4zLHQAPHuU65Hu/dX1l4
	kxfdSX3RLZuwnMPmXIJMdjjsd8kSC7umL6FgzUce+CvFO47Yf9zRyQOuCf+B9+Z1NWV6rvwoKoJ
	IlPu3ZyPdyrDL1hkWY3p61tQUjiLUi5I=
X-Gm-Gg: AZFdTZd2Mzg9WbWO4jsoXBcHlqxpkOv8rA4U2amMr9I+KAm5JmjswbIIK0PwplD/k6Z
	eSCSdBFpsDmsBX57T1EhhgHNMyH2A7MbKMujfi3t+9na4Z9nPxg4g9c8KbSWcHq7xKGaNsl1iBO
	luidk2LLCIYtWUg1FTF7tl9to24TTaoYe3AVLx2daPXqA76NiVMfSxl5+SFfoNH/K4J/uVQnUZk
	nOrM09/Y4Ol7gAV5VN1mIhhLdDiHF+72JKhfcCeBusSnsZ/2zY3+bXwxz0kvBE+3KaI1ZbTwuqa
	8URz5KwktTrBJkrzkkZ0Ng0laO/UBDTkmyJAyftXvAhZVR6dex8zmwmZz/kzGv67j+NGPiHKRUH
	7KZeOH4AOTz7bq8zuQfhC60WHvO55UOQ7RGtA6WtXvsdoKEfmkiZ7vvJaoahVdWVDC+OPDw==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
