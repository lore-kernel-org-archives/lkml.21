Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385208;
	b=LvutpSAXpJw0eLlgaroEWhJSmd+wDpizLRaNlQvYhqqCf56Fym30e/W7F4fwQBxCpGAj
	 JTHz7FwuID0WoaMwxCj/V61xg8g9KOZ5N6hxCgTaXnulO7BICod1lxqzDV6e7SgE/dWrD
	 weRdw/YFVJD079n7Lcm5eURW5t3VxOwMheVOdi2wCaU/tjZUVUK6vtGDWsgP4vwyQnlwF
	 tuyTgUWpGZNK60/rS7ibDGxWVMQS4YtH8+FKYFHPIB4OoCN8vksZKrv/aQIoUAfDSn3s0
	 rL+UTh6EKkBzK/1wREzYRiRV+puyhOM3JtLq06xdOYYkMdAyzDVfrFTrQZtf++pRe8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
	b=cFQ6pzEvgQaJTjyjn9QYd9eRCTIWwfDVFl5i01zh4/WF1+W5uBJ5pL4ef4cCKYaXfpOV
	 RghkS3iu5eQEM802IRLVZY9LAny7bNlqcgFGb2S3k6Rw2ugLYStsFojRNZODkgnHx44rg
	 k+UxhAZwWDQjugKspnpNb/GTPoDRaUn+ifvAcK1dktm/EGWMGBGFky9yahY6ORJ1/Et10
	 XYyda6rxOwBhAX/Fg7kssFgHJEJaVasXiLSh4V4ektcJypP4CakrYCGcUmNc18+sdrXZf
	 c2vWXYUE6Xj5RlZo8J4XSxgKm4ylsyQGrhqxBO3bbytwVXsCBwTbaRgRuhBNU3Xv5SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C8C606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C8C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1191199a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385207; cv=none;
        d=google.com; s=arc-20260327;
        b=OPC+At2qcjbCOvOqWKttVFTUmfs2zIz6pGR2j2oKvy/H3+Tznug3hN6ovIxR+ukovR
         5//ybcxsyjHkR/vpi4nHWzV0xYwNpDrGZvnzBln3BuVa8LfIq32tlswOLzkGMlDkPT6t
         9DlpZyaoF/jIu8sTlTfGqEjnpK6gQjzK56a84lUJw+SsLOmyVoH2GX+GWRsgmSmjx9u5
         yjPfZcom1t5WiM0as8SIKiZjyspUVdp/3vDMWCBcTCgpavGlR1J8qIMw58yMig1RNLRf
         F06ZLS/oh/Ow11dc/rkmboPVTDVjLH4KuUFK3Zfmbeh0+Ikl0rIZopKPCH2naPBhaAc+
         vXHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        fh=KoY08r4cl5Dd+9lv4VQ2GCCOcAJEmoGVgPsQNA85W/0=;
        b=hosOaIXAD7+3UU76NmVo7hzKisw8hXpVlpU2Zbp5UyWQHMq6nlA7P/BCN+WtQh6EkC
         d+SvrVU5RnYnvWyNBeOXJjw9fPwmE2wgkyUtkt1jSF2NcHy0bP4e9LqoPuOTyljMviMD
         MonT8O5nWoMJUzCq2V5K5BKYyswpQ27TFcnuPmz71XRNqyWpLDvjEQ2wW6194cCmBGzk
         rzQdPnBgl+HDFtUiGQtm48wRWQaaqgAtAbgsJRog0U5iWr87kvuYn5EeuCcYx1jJXsH7
         pcUiKD8A/lDCvY7HqXaIGsLH/M7tNlvMrDp0+Bnx83JBE1O73JrKHT38+DVne04tvsvi
         hjvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385207; x=1796990007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=Q4otmE6VpaqXYH78uiRHs1me7gZQsFudRbog4Cw17plnD8VeWzhotkTAaTEwjQ4e34
         Bx0nGqYCNST/i3KzCiyXReO97A+CzjX0H6Sg0Mr9PWlnHq6vtuDcQL2/2nr2tc242SzT
         48n51ydR6Wc7oBKWQx+FLBV69rBWMg7OE71tWSoX9mmVwoT/dors/1wwqG6TsUn+YT69
         hkUZa7DSlU19v2KJl0GdOoY9GG2dfZXhm4b6NGDxcv8HybNXACdXM4HK5E1NMH/wJlcC
         9AQQ6yirQbTu1ixmit5C6da1GMu+AF8CSXxz5mbH4A4OzfSddj56Kr5kwHAu1ykFfwOD
         f30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385207; x=1796990007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=XctXr3+h1ZNDNsxlBPfRXOsKQfJOUZu4ng3iEb9URbd4p9q4m8qNsH3ft3Wughztxl
         dCC/ntxv15kVX4ir+2IkN80VX2S6ZBcBl3SPlAoctkFbxNQsXrQIWeIS7USgzTTXINgT
         T2vJ/kR8mCtXxjztfl1wXJVhORLc/PnMMlk8Zp9CHO91+sBhH+Povm9jBQzYlBtfO7+p
         rUiBROxTCm0TCY7+CaMO1esf1cHldqoZhi323MG6+2wsDujkkjSXV2g0MOMvEbHZWin8
         4rm8ac4iMfdAXEB0W5IujhF8wfYeYCNK54Ajy43PvXi4xg5MKp7S9NqEFFvZ2KLRVa5K
         N2tw==
X-Forwarded-Encrypted: i=1; AL+hErGTiRGMkEJGwdCil4OzgN7bAQrisMyTAsJ9US7DE5V8nu6aLVz4aJthWTSYc36LKIiErhwxnORSkX2+QvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SoBLDZ5A//Kil3vXU/sIParDp+y6n0vC7GsUt2fB/HTZVOw80
	kyU1XieW1C2k6krMEswZwl26EmqRFdCb2Le2bx+PGKFUHphINAsuCqq4BD04feZ4BRzz1XFLWRh
	aSGbLDBs3vU8/9RTMBTMkAIeZMki43kY=
X-Gm-Gg: AZFdTZfSKj0UWRvu+Pdgn+4vvbtz6l5yIZxtP839vx0agms5OTdIGnDJEYaW8eDNUdr
	FC9j4mUsq6fQk0p654cC/AshRtWwF3SAs8PgllXl4Zf4idPbtmmPdvIQa6Gsn68mEBo+zdWylKu
	GfABDvABNOVg48Gdjw80C762THPMN33SWn4it0vZwb0kYRLKMvh7tQHXl8krYPWlrz5nx9+OuTD
	GTCUqjENAWTXlJKalam64vhQoA28oukOaZ0v4P7aCXogLf7bsYevPkXsUEHM2clzHYg1+aJyKR9
	9ThmfZwCeXcN1b4Be4fr/uxCS3bRwZD34rQk00R+glROBv6LNrKcKaWlt6CiOuRAkc8bD+PFSUB
	rdz1gmsQ9+oeH+ojSEaCwOCOrGR2jxYePlcKyTyafVY/5NoyQZ513P+cS49mOnwLV/DxQGA==
X-Received: by 2002:a05:6402:104f:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6bc9c68ba90mr2409457a12.10.1796385206229; Fri, 04 Dec 2026
 03:53:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
In-Reply-To: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 12:53:14 +0100
X-Gm-Features: Aa3M54qyWxjuSlKnDpWFMi8aONryy_cyYPQXGNDNGTgqOx5yRnNbhZf2jKTXwp4
Message-ID: <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:19=E2=80=AFAM Song Yan via B4 Relay
<devnull+imeoer.gmail.com@kernel.org> wrote:
>
> From: Song Yan <imeoer@gmail.com>
>
> When looking up a copied-up non-directory file with a lower origin
> after dcache eviction (e.g. drop_caches=3D2), ovl_lookup() decodes
> trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
> stores the resulting disconnected dentry (d_parent =3D=3D d, d_name =3D=
=3D "/")
> in oe->lowerstack[0].dentry.
>
> On the next cached lookup, ovl_revalidate_real() invokes
> d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
> dentry, passing d's own non-directory inode as dir and "/" as name.
> VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
> lowerdir this fails persistently with -ESTALE: since 6.16 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0

So it is since v7.1 (when both commits exist)

> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir:
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged

index=3Don is not needed for the repro AFAICT
decoding of origin happens regardless
(I don't think we have a way to opt-out of it)

>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Skip ->d_revalidate() in ovl_revalidate_real() when parent =3D=3D d.  The
> upper dentry is still revalidated as usual, and a disconnected lower
> origin (or mount root) has no parent-child name binding to revalidate.
>

Thanks for reporting this bug!

> Fixes: 5be1fa8abd7b ("Pass parent directory inode and expected name to ->=
d_revalidate()")

I think the bug predates this commit, probably:

   Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle"=
)

> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>
> ---
>  fs/overlayfs/super.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..51150b4e8 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -104,6 +104,15 @@ static int ovl_revalidate_real(struct dentry *d, uns=
igned int flags, bool weak)
>                         parent =3D dget_parent(d);
>                         dir =3D d_inode(parent);
>                 }
> +               /*
> +                * A disconnected lower origin dentry or mount root has n=
o
> +                * parent directory or real component name to revalidate.
> +                */
> +               if (parent =3D=3D d) {
> +                       if (!(flags & LOOKUP_RCU))
> +                               dput(parent);
> +                       return 1;
> +               }

simpler, before dget_parent()

        /* Like the VFS, do not revalidate a root or disconnected dentry */
        if (IS_ROOT(d))
            return 1;

Thanks,
Amir,
