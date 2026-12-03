Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336996;
	b=N6ZCE1seU253z/dBCUKshw1DW69gCx2jb5Y8vkostxBjMy0/9YT5QDS95qI0NE6gUPoN
	 LS1+3Fl3Qokn+5YLQCAhT3JugBG2HyCGSuYPz9Ip+SbMMavfVDK59GDVbRI7SDAKnHDhE
	 ftu4IiKYSZUmQrdAsC1rGb4w+4PyavCQKx8KJFKob4c6g7DGwj5J2lOLGmb+vJUTvW/Wl
	 +jz2mP4tR2xSyV55Xa+LohFEXRA+/HE0aRcyA2inmWvkup2pZrWq134/2SbrPhDPsmrkA
	 IFWKd4M/6UUz5uyKIvLR1rDYGn740qVoS1SBzwXBnT5EcooZ+BLTJ4rFiV0sv2dtmoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=XKyujeCi41tM5xxgwiyyaroZYBHR8v8muNseoL6bNJbwR/EIs+2V8XYJLysZY+8h9A+W
	 TNtUlZdWt9mmr7yK3DGRsDspzv6llTULXINY0wVacgoAsogx6i4EmZl4sceHiEI+lnRh9
	 zLEm2RMrG1nSkZn38SB/6k6O6l4y+fOGpd62Nb/lGG9j81DOh9phv0f5cQxblYUgIgX0z
	 I0K/AtaZfZkYDBcCwH28ltv3iJhSvysYSvtrC5DjhKliZplTc8L4YpN4FHttq771vSMXW
	 ZL7YWEkRq8k6+fP6X1gbljXSTgATc+16FhFT/oX2T4VvjEleO7TpINWhfp9QTf34V1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BF3606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3BF3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso373941a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3k3UAhWhvwsSOs8eiOY1TlWB5OAqkioz2FDR2VxKLa84o7PpDe5JC3fCfMAuhfjh6
         mXrvCyVDUVR7Mo1BjxdEKePvvBYVopTzMaesjgh5ULHgjFxDrP/mx1NwpvAsJ4wZsHL2
         vqx0LXouIj5kvfycNsYkMd9C3BpRhKJ7rbT+rh5xi0Koc0U9k4ggZCXH+x45G1SyfJbQ
         XqxtFB36Y/t13ftgC84/8NJjS7qcpiLNf7e4BATY09P8amTpUxeqltiiLdVKbmktPpeT
         9g+8JEHakkCPyo66IB1zfLmd5XOf8141qjmg9xuRBK3hcWidRLU+7bNluD9iGJ8TVpSe
         vYGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=CKjScSD/RaPEXZ+sktDx3XresTdGuIpDrwGFlEOhNoA=;
        b=O8TYKOGNe3IxYJyA8wib/5C2kYammgnPSQCl5kmFMKrHeLnCRarqVHYak7YWXetjA0
         taSCcnhUJ2e+nWU3izNbFWDYzYzzbn49DIR4C2jwmaU9q8YmmR8JSEXcx2EsXE4HTfz1
         /bulS6ZInae2FI0HbBM72GSlJ2VtInFrHdkPUlX0nf6OE03Zp4QOX4BOHkoiO2PRuIWR
         Zpy2aLMlslwHr5Ezd5ZTLkgRluJqz2MzCJycjgTQsgJxk0toM0A1zLdHQ3ovZub/Fpih
         ElOzmvW8/KLc8CWk3iXpCJHON9i3ZP8NvtFwitDeCQA0poI3VzqfH6V5l7Fy4sYASYf9
         h0UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=uuqW24Vq7Q/oJM3HAPuyMiSbyKmXaaM0VkIC5nOI/6khjXbMxxUOrgKdx3MAKgcLrU
         wOlREhi7CIOeecoXDuDZ98DGnf7Gpq7rfX3v6dUWXFj9lOL9a1NONWCEO6Ca2V9BUA+h
         r0NREZ4tOHRXuui0EjzushpfZROnedOBIBaIDXp89Pi1rDynSZNyMw0iJiuGAYz40sH0
         VEDrrIjtRNiznSMmCBjDk02RD2vWSqk/TRrtFdx1nwV6e2UTsgvUf7mECatwSHq2kMay
         VZEKhLzgYnX4aOmSm0ocWjW0fYOXO4chtOSGj493CqiY1cwyZgrgpFqYg3pevS0g558Z
         PR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=JuDjMD37evsk3KC2ObkD/gmSSGuPvyQo0SYhIJygyEqfwJQ/M/aQM2+sAoDYCmvS3K
         AJxpkN0jmfqhDEdhWaq+QK1pRUP2P05zTOlI5VvGHqA+7KdTOOYuUPFhtovPPLBRbtAQ
         hvoNQZkboJRcJQRuap8hAAaBStO3t2RVoVSSS3bd5qY0lTife2j02vs9MmnkqwvRFZYW
         gr1BvFm/tDABDEkJeA7ISMbYS67Fe2Df25V4I1asynwcyj3Mek/c10fAzKXGQmbClAX+
         J4niM3Rdn98BnvK8uFuDUKw/clti8p0ps9e5hR/zZvOzR/pIK8oBKHxWd+P8nMYAJWc8
         0jbg==
X-Forwarded-Encrypted: i=1; AL+hErHb9x/MViFS2Boan7YIcELlPIPuL49LTlQa0myOgjnd1UOJx59DQVp+hAmJAJMLvwnKA+sy6v8j3QthL7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YdEBu4wQ3SU+SkwDJdDn2OyBk/UQL5G0/4K74sqIR9QIe/fAm
	AjrMGljMtMy8Jz5WwiKhVBWa7e175QKpSrlrlyHLizhEoLw6Gz7ARtF9hKX4CWPUipgm4pOl2CE
	+gisr4ZRv21q3jH9+9xnbCX6OzEg3LOk=
X-Gm-Gg: AZFdTZcfeA7LAU4gheWmm/89jGDFt2fc0C1X0cNr6u41u5LdV0cfhkxw2kk98+NHJpB
	ruQSOwezroN4nEDXRUeq0tRm6Zhboy2FKFzzZV0ObkQJh1oxj+MI8BcI1hZBbhGbCetSdzZc+o6
	Z6Okp3kU2S15xK545sTMFUYG5hAnSfJWzV/4MPTuL37O2SFk3uuckfke1BnAKeFxzGFd7n3YgSE
	BSQS55ZGZ2plGa0K3cCqU+TnjJlhKJ4IfyQg3TAc9S7JWflgam7dZnG20gbiedOCLG6oES9T5Pd
	ZYu3fWuH+yjiXmFuLKYmX9VcFzn4tAB5k3CUcmlWyKcUyr+eGX7NZJyydcrsd8zNrDalW5FFD95
	mqbPs7CjGeDJ/H5QZCXEgNhzOJ+Kh6jdqi3iJRFEBj1KZEIWZwhKAZBZ7fiqzdXHZaMuPFOL2tq
	4MP/UwfX2qJNIQWHo=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
