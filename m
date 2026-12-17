Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529709;
	b=Gl/YjhSSF8hmBWTd/8mLZzj1E4OF83442s/r2sDgNjyPSjG8kjxIqQtSwTfqGsLK5LQQ
	 X0eAkASNSvhkdIOm6isM1PNRluf7hw0bKYnzvgWOyeeisfn93im6wdPJi+RG87MbVqZBE
	 A9macEHYh/qcvcOxCJJs87UFkV94jl0sfkc7x5mgk90iekfcPKQGCVnNmFpYwNyy6tDlk
	 CTT0KYlfDSV4kgD3XVjrAwnR1fuXjTBNERVe2xPS6ZPW8wbIeV+pXmbdhKINCyKk/1R0F
	 PGck9ovNtcahcD0FBv+9lkXhYHHglRPn9YszokEjO6f056GtNe+SspGh5iYWcl1h1Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
	b=eAInc81iLW5MEGOEbYBJ8JrDgglUiYnKm1xzkJv71dCqCoinzeg9eB0yyL98OZmdfDqE
	 MwtlJqVF580rvH2PZcOgp1tvXPwfgHYSUOmBCRKLyCmvtUnbbd8zaahAnW2a3QLqPR14M
	 tiOCPfgc+rvmchuDqsDNb6md9t23+vOoeTWD3X90IOVB2q5BVPQQg0wPDoG3MAHChGgPA
	 A2dntkv9ZC2zrclYi+hwWrOD1BarxPIDyo6WyY6BcTXcLYbUKs84hx82QkDmF7cJOmAHr
	 4AjRQDhLdJd/OexjRyn8VBiuH2VJHhTbUz7v+ISdC8IwB+qg4ehi/hNbiR9MGp5gVeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xphZ5kDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE0C606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE0C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xphZ5kDd
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so184559766b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529707; cv=none;
        d=google.com; s=arc-20260327;
        b=lcTTgwL5wImp05YM8TQscJkpTGKxWrSVI872L1bapIxUFE3Hijp4qsf/zRvupvPh/0
         oyBJnwonjf8klUUYvAmFnsJyxcIJDp4OZMlH5actWMfB2D0veHUZNNgLEnGD7Z3zVyle
         7OJnJrqst4ifdK7PPzIOH5F/yrKlbdVOMGeCIUBOUjFv3iZ1xZYKrZCmpgH+5ObUycEr
         rrdEJRRsrVWAv2KbtbCoxIQPSW/O810b4wq2cDJK8wNG3hl3PZT++tVWcGbElZmscnnZ
         7Z+NcsEmetL5sfjtWnrRkvHgkE3IoZi+npQvy05Id09hO85Zy0ZPx6yiVGRaQwWBQL+H
         dFiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        fh=od9SlZ/LadNknW/qi964qdL52PWdWbI1gwg8MFQjIOU=;
        b=g60tkYPNqjr4yQp7yOJv3uBUqTSEiKg2tFjnJQhVcdCIAWwS7+OSgCVcOBjXlsi0La
         gOZJnKkUJhNqvTLL/rfSKWiL31HjgMLmW/JtajXQldsruYOL/t1E1V29hFXRE4oePVP4
         OEgEl5R/uzjuZ3c4GfnwA1QXqIYqtu6V8oETinmYbIpvrTbHK3N3kynbBwyn5XopcPr2
         JpRy2qzJE2noBbwmnYKSHe6YVrnQDyAjLPy/8997nuHtRXKsRtcLWEyYvWVHgLIv6f7L
         joBwVgeddqI2l0yPVDO/rce1mobuZIhX2fhPIlNEoxy53Uead+sU62qF+gq9TX6JqThh
         U9Zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529707; x=1798134507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        b=xphZ5kDdRU6WnTMiTmZGu/+D4bdXJ/wGk7vod3t46aGdE+lERYQdoAV/rvhh0AFii5
         MXb22cUWet5JnrgZXCFcuzpoTGovbc55QfdymP/8AqJe+gsAAIX2sIMuka5773NYKahk
         8D2VXqa8l67aVo021XdOTEYnDWpRwH5ThLkaFgtnj/RzIcQVGTQmOOAMXrSIHZ1nh40L
         LC/bxQv5N4T2dj8CphGjw5wus71/KAec00miyCxOAlp4xf62MpngGkqB1yq1ZxtETIbu
         9xj+ukeqYAWVpVK2Za01pEk50mEpYinAoWKRG2nR/aFD96F5KrxDZxttciQaVTT/JsQV
         txSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529707; x=1798134507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        b=bC1xxymOK9/mRN6nPUkB9UOwORmwu8DJ9s0YmBPLb2gMu+zxaD280am4U22snvQv/q
         1LapWyG1ecFOCAnt0AEJ+3zcNVRdjusa7ErBI0VChogksnseupziqcR4m03dZYTBBXWU
         ozy8ZVQEAmfHPQVcFCSSoV4WT6BbFfDWNtppDCoZHqDAEfgQuzqO/xL7xWBEZlx8EwyB
         UnSkhk5rvqlMWuNuSO74FQcaZI7D1MDk9g/va1Speg/zvFqIfG29L6VxK0FxW1nldOxi
         6dkD21hX094z6ainbhfhiHVtcX8kp6J0A/b0aARy8TjH+8saKXYTyzsbOa74gXl9j5l/
         7rnw==
X-Forwarded-Encrypted: i=1; AL+hErHr4dm2Xm7FQ/bAlVtip1PSzQt6K75Up0IISH13grypTA1QB/PMLuSKDJ6CNmhAo+DxWOt882cAVy2WU+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE64VVD0rX4Z5PB2hZq1Oo9osKHxkvSA0PWoMKIxCztYDLGgvEv
	ssQLQXNETXI2yaIm+qA8JLeHz6xVrhofzOG1DQMFmxbZGQ/HJtkPm1VB0EixBSFIrXgOHgnjHIx
	ybHSJTJ/peD9TlQT2eI6vgDnIrXLeBEs=
X-Gm-Gg: AZFdTZe8YNqd/KoHYOrod2oGXixzZIeVZbAFYAPatrR9WDbBeF6I6Ucvw8aaW3ZfK5r
	HyHUJLjlpWf4exVLj6I4MThy5m0bSaOFWScv0QdFcIeuZOMJqZrP5xr+2oquDrm429qI8WViYKJ
	Srj21Gi+B3MbnICsG/L0VbNiT/+9x3ts3Q+gWebgCQbATtFCYDZGsFTq5Aiv48QwFaDh7QnrE3k
	3Og5JRJsiGw7oiaMaXhwSUJtJblULeRqEifSW/2VJFb1FgaWQ+Vydz6mjZOrJDYE23p+oaIN0JZ
	wXAhHtmKV7YkUF/OIOoiyOdiXvxOsouo6H+ITpu+Sg24cSodFMgb/H/x+7vozBIaV6Wunz8HKHc
	mFgoii49YiBXDDjnhaLpx/2btqogMZJD4d2pYcVqQckmhHD8X50YNhSAm8w==
X-Received: by 2002:a17:906:7956:b0:c55:4202:ade0 with SMTP id
 a640c23a62f3a-c56a35a1a86mr204295666b.8.1797529707271; Thu, 17 Dec 2026
 09:48:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
In-Reply-To: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:47:51 +0100
X-Gm-Features: Aa3M54r5gQFdzpBNGLQxl3rYsRCu1C0rinIUgOkzYVnA5yUNS6m-MWdOgCeSoiY
Message-ID: <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Chuck Lever <cel@kernel.org>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowra=
bbit.org> wrote:
> >>
> >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> >> > It might be more palatable to do this with export_operations instead=
 of
> >> > inode_operations. This mainly be of interest to nfsd anyway.
> >>
> >> Thank you for reading it. For these three patches on their own, I thin=
k
> >> you are right: nfsd is the only caller, and an export operation would =
do.
> >>
> >> I went with inode operations because of what I would like to send afte=
r
> >> this. One part has the VFS present system.nfs4_acl and its dacl and sa=
cl
> >> siblings from the same operations, so a local nfs4_getfacl sees what a
> >> client sees. The other has setattr_prepare() ask the filesystem, rathe=
r
> >> than the owner check, whether a chmod or chown is allowed when its ACL
> >> says so. AFS-style directory ACLs are the case I have in front of me:
> >> there a writer of the directory may chmod a file it does not own. Both
> >> need the inode, not the export.
> >>
> >> If you would rather keep it to nfsd until those are worth discussing, =
I
> >> can rework this round around export_operations.
> >>
> >> > Quite a few sashiko comments on this, fwiw. You should probably have=
 a
> >> > look.
> >>
> >> Thanks, I am going through them. Some are real, the ACL cache on the
> >> client in particular, and I will fix those before the next posting.
> >>
> >> > The main question I have is what your use case is. What are you
> >> > planning to do with this?
> >> >
> >> > Are you reexporting NFS from a 3rd party server with nfsd and want t=
o
> >> > pass through native v4 ACLs? Or are you doing this to get access to
> >> > native v4 acls with an out-of-tree filesystem like ZFS?
> >>
> >> The second. What I want is ZFS with its native ACLs exported by nfsd,
>
> A similar mechanism has already been proposed:
>
> https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.o=
rg/
>
> And NAK'd:

Which mechanism, or API, would you recommend to implement NFSv4 ACL
access from nfsd to a Linux filesystem then?
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
