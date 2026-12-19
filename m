Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675410;
	b=NX2SbDCUvRFBxdTiHnPJbcD6fE/JhruFTKTv+NRon6lMm86ripj9ilAeIsz9LfB4dEvt
	 38iwHcHg5WHG8YcQ67UmhzqysjbgYJV5U+OaNtj60A9Tbz1kdfftpBwArZdmzIC6ZoZ2g
	 lt5wxVgbnYMRLBYPwcLqtP4DwyEv5dsXsBFjx4VL+abA1Bdh36Wq2bQWdOymVOxW+r66u
	 /hZ9/mHVP/lTernKmQc9VJo/dzrlxmCXGDiYjB4T7kcLxqU/IYnrig7t5CD7Rw7Yx4RIb
	 sacVjiSYPtJvtlFrxQsD3x/cW4HUArbCFIJrjurWnNU5z7G9s7YP+/ghZiNB682hEGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
	b=Kzp0lnDcxw6/dfPbl+8YTVqYLmjdFHV5WxF560H55RCfwuG7Pi1j82s/Yanzv051EPgd
	 nGTilJ6jUZ4p2mzAv/QX+iuL0CPXRKhPdbwezJsI8EsOZSxujskUrAbEUArVXtLZ2R7cm
	 VTM6hXYuXko5jjlUCwBji3+OvzAImb9friWnANDX/BBuBFpcbsgDYquRt6Dd92/DxzIlG
	 /8brgW9wHw+ax5tEXSvv2TDabrBhxJILyn4PEZDmnclfbEPnEraf9xDjzuSyNmmjBqJtg
	 eLpdrQs+snFRv/aewcUM9UbV4sRPO274joT3aQvNWlAcpbZWPZdRsdwY9nXO6XEY4yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grssn9bx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1673F606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1673F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grssn9bx
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2173758a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675408; cv=none;
        d=google.com; s=arc-20260327;
        b=ceuJOUayV/gWOYta6VOkzMkTFXBj13ebV0My5GeurDFZjGFf7EIRq5mlGaXjMqLCZz
         4kPLsHvMuwRvWDz9CoxB6UZc4ukujH7z9eOAx+3ime0tNjybGvpftp6c/IAecIrzyVOc
         dQTrtF4rKMYA8fjAd+Ltx7crW0ybcQi85pcKEpU2x2vfHUjFHE1xEB7ZS6W5XJagQXfa
         SucIFKNXitQu2NJa/rCiAsCj+d7YVGOSAWYFnZ1qvxMpy5cVm2xbPecmbn/TiXkEgqBs
         iQ9eqFnJZtID1HVycSrIIIzJ9pD5udMtw/vadOm3ya1SvD1X3/D5UqY2rKO/P5+l+s4I
         I+Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
        fh=J52h16NsiWCLa8YMly/q9tNM6xEoWZkzqnWtkniOXHk=;
        b=BAKVeet+UK4HJpkeE5mwYPEgzO4PBcTGhEYjIWQEz4tgE9JJSXg4D9hNua2JOTDHUf
         q34RfwCjT6C1Pn6y9NUmQwNM1ExkOuXl4Cuaezso+xpzgynXidJSeRq6loaHAboXiyl4
         gGPnNbf+tA1bj1ER4ubKA25fBIbhYv3bmQ5J2/7pQGGSUsdUWiJbedywn4HDCj5pkTvR
         rTwOObpjQjliWUNqAN1zTM5JyNUIsbU8ICB7dv1j3tOMpGOwyXmuiKRnUDYiBODezAYj
         7m/QnYiTu/G8f+7/kCHzcJOkTtS9vTo+qMy6cUcTur6BDTRRXYb4u5AySPt8gGJEQj1F
         X+tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675408; x=1798280208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
        b=Grssn9bxSAtyTZGOnlOpaNju31ELqmx8kEfRbFrfL2E0ZKazsqPFU/XsvGrvj66d4m
         6tVs7covfS1RtCcAHbkVCxWyNBbHMHvpuMj3pN2LJPKoHzh1deqXWRy4yITIO+F1Xo18
         R0P7oVBjte7zqEYCxeBK4WNInxmHKU0dkgnNB6tJh3KVRJ5tYkOZgTpFxykZuoehJX4s
         LFIxM2vjRdpLoSftgD48LIZPXKtKZ6ZgTTeSBckZ0KWaFLA2ZHtSKg6yq76Wnc1T+dE5
         01nDwEflbS2D7031Y9SD1Nb7BZNcC888qVYnjgPsT0sotBEAmqqU/MIHKxCzc8zjEuYq
         Om8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675408; x=1798280208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
        b=KWvFC0DpZNqC/LTdN3jkmby1vPer1MNNgPsoaX5Pi1ZNTkRX5iq32S20FMvaW6C3hl
         A19EjTP82d+gpzJ0pWwkTID2qpomox2BRlfBboB686wE5prS2rBOvo+dNqpqDRmka/cp
         qakqk7kjGdCU+9ZLapS9Al0Jesv3WqoLYgQEtQ2ywWN6ieQG6M8TbcZTiW2Dqwyi4s6B
         o1tDLDnqG3isfVg8LCYn3OmZef5GUNlbkGC/sTK4bpZORW3/mhvEcObxpPy/QF+30a9+
         OOj6i5d/Ths8fu1S0p+c5B1NP2uwaKrGLLdTTEwseS2h9G65E/U6YfcR+Ojc0zkkkzYK
         QYig==
X-Forwarded-Encrypted: i=1; AL+hErHhSeUkSFejiGxtbL8rMwxDMwvYSiu+3t7uwZNGR3g5rd2fZrR3XzR3nv0d7sgqFxCn+rUrfkpb1S5Ecco=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP87kGVGknsgt1a1or6zjPpBeXE2kRNw2vsD+CbTB6zG6lIyLS
	1FjpHDm9Mt0SwfGy1DtTtlcmLbInjNsrjFS/rgX1m+tfkf8YHNKaBToiZVpq/5Ild3N9G1+zaus
	It6pQretx33bxsMHyHQfyzSEJtGvn6Nd456GfUHE3ww==
X-Gm-Gg: AZFdTZcyPP3469vaAgwFkGjloxD+v5TBFFVwjymB9h23plKYroyP2pQnRYeu9q6h3Dw
	MHyLU78Mg1+8LeBEbYkAy8wPASinHjcEcu5n7vhzCbpzdI9fxQvGq3B9c9bm9fzZeCTv8WOb5lm
	Ua0k5blaSwyWht+C9p+Z6Gb7i4AZXNPx+gKgEmrY3H7baeWFbYs59dlM7kst9AuTSOiyjNOqfba
	QjQiqCj+isdmeduAukh3jyexXa4Ct3qO2NXbQhDITRBMYwsJO9frxBh1FhAPqd7WYq4V46G8LLJ
	guz2458nutYxBW5CYWhq5H1a5D3NZqx6lTdY4Y9VAXC8NbJeg1yeiicgxnNFiJLxHW085LNE8Yv
	TWBxtsbd+0heKmv9ScXJb5yVw8Ljzy1ATpQ5XVruEZc9B20DrI7mXmiVFEgwil5myFDh0IzfX/l
	/kPqWjZbfF2ZXzjYkB9lSwkHQJGzO3iUOwNcELEg==
X-Received: by 2002:a05:6402:2712:b0:6c7:30df:f58 with SMTP id
 4fb4d7f45d1cf-6ce63ac1f8bmr483674a12.7.1797675407982; Sat, 19 Dec 2026
 02:16:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-5-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-5-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:16:36 +0100
X-Gm-Features: Aa3M54pYLiI6El7GY2Yvwi6ZQblb0KH3l9BFnBSAeSM1M_7f7Fl0oEd9-t2I5bA
Message-ID: <CAOQ4uxhE00U6-WfL=ge=3=dx6bKiA54Hta7JBPd84snTuZMsJQ@mail.gmail.com>
Subject: Re: [PATCH 5/5] ovl: don't hide an entry because its lookup failed
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:25=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> If the lookup of a file fails, a listing of a merged directory can leave
> the file out and still succeed.  For example, if the inode of a copied up
> file is damaged on ext4, cp -r copies all the other files, prints nothing
> and exits with 0, unless that file comes first in the listing.  On ext4
> itself it says "Structure needs cleaning" and exits with 1.  With this it
> does that on overlayfs too.
>
> ovl_cache_update() looks up files to get their inode numbers.  With all
> layers on one file system, those are the files in the upper layer if
> something in the directory was copied up.  With xino it's all files.  If =
a
> lookup fails it returns the error, but it also hides the entry for good.
> getdents() drops the error if it already has other entries for the caller=
,
> and the next call skips the hidden one.  Everybody else who has the
> directory open misses the file too, because they share the readdir cache.
>
> Fix by only hiding the entry if the lookup says that it isn't there, or i=
f
> getdents() would refuse its name anyway, like one with a slash.  The call
> that gets the error still fails if it has no other entries yet, but the
> next one lists the name.  The inode number is the one from the layer then=
,
> which can differ from st_ino.
>
> Deleted files are still hidden, because their lookup doesn't fail, it jus=
t
> finds nothing.  But if the lookup does fail, even with -ESTALE, a deleted
> file can be listed now, and opening it fails.  That's still better than
> leaving out files that are there.
>
> Each entry is only looked up once now, and not again for each reader in a
> directory with xattr whiteouts.  So a file that gets deleted there is sti=
ll
> listed for those who are already reading the directory, like in any other
> merged directory.
>
> This needs "ovl: don't check permission for readdir's own lookup" and "ov=
l:
> don't cache an interrupted readdir lookup".  Without those a lookup can
> also fail although nothing is wrong with the file, and a listing could th=
en
> show a deleted file or a wrong inode number.
>
> Fixes: 9011c2791e63 ("ovl: skip stale entries in merge dir cache iteratio=
n")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Thanks for the patch!

I staged it with some fixes (see below)

> ---
>  fs/overlayfs/readdir.c | 16 +++++++++++-----
>  1 file changed, 11 insertions(+), 5 deletions(-)
>
> diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
> index 8f68a6d28f9d7..b0925c2e3d25b 100644
> --- a/fs/overlayfs/readdir.c
> +++ b/fs/overlayfs/readdir.c
> @@ -29,6 +29,7 @@ struct ovl_cache_entry {
>         bool is_upper;
>         bool is_whiteout;
>         bool check_xwhiteout;
> +       bool looked_up;
>         const char *c_name;
>         int c_len;
>         char name[];
> @@ -200,6 +201,7 @@ static struct ovl_cache_entry *ovl_cache_entry_new(st=
ruct ovl_readdir_data *rdd,
>         p->is_whiteout =3D false;
>         /* Defer check for overlay.whiteout to ovl_iterate() */
>         p->check_xwhiteout =3D rdd->in_xwhiteouts_dir && d_type =3D=3D DT=
_REG;
> +       p->looked_up =3D false;
>
>         if (c_name && c_name !=3D name) {
>                 p->c_name =3D c_name;
> @@ -611,11 +613,15 @@ static int ovl_cache_update(const struct path *path=
, struct ovl_cache_entry *p,
>         this =3D lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
>         if (IS_ERR(this) && ovl_lookup_cut_short(PTR_ERR(this)))
>                 return PTR_ERR(this);
> +       /* Look up only once, so that a lasting error can't stall a listi=
ng */
> +       p->looked_up =3D true;

I moved this the out: label, so that we can abort the lookup also in
vfs_getattr() failure below.\ and to silence sashiko:
https://sashiko.dev/#/bug/linux-ecdd4998-66e8-4251-bf3d-40adf2e2cb8c


>         if (IS_ERR_OR_NULL(this) || !this->d_inode) {
> -               /* Mark a stale entry */
> -               p->is_whiteout =3D true;
> -               if (IS_ERR(this)) {
> -                       err =3D PTR_ERR(this);
> +               err =3D PTR_ERR_OR_ZERO(this);
> +               /* Hide a name only if absent or getdents() would reject =
it */
> +               if (!err || err =3D=3D -ENOENT || !p->len ||
> +                   p->len >=3D PATH_MAX || memchr(p->name, '/', p->len))

1. I hate this open coding
2. I hate papering over buggy fs unless its critical
3. ovl readdir result in EIO just like it does on the real fs
is the desired result, so I consider it a good change of behavior
https://sashiko.dev/#/bug/linux-86e1724c-c565-4285-96fd-da18d608b2d8

This becomes:

+               /* Hide a name only if absent */
+               if (!err || err =3D=3D -ENOENT)

and the commit message adapted to match.

Thanks,
Amir.
