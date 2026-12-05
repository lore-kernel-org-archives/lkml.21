Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796474439;
	b=LGizmFWc0ykXGKx3M6o7PUw0BrfyG/4WZ0sKk6L4KAGNYVESPN6A7gC47YzbolEd/Miw
	 UArHBED9NJggCLIbD0WR1JjdCa5o6TUw3k8Y5pxOJuNjLvxx2k+wlOOeGqkIDmgvrpIc0
	 8EakrTuUF+Bp9Gf5JOuGR97+y1RuoD8IorCR37Qgbqe1s3jw+Rayn24fq4YMVtEUgOstC
	 6xXKE8D2jhDmzfFE3F8QrFmxfoMnAEfoonw2jjyZp0ZNC5UJ551VtWk+8Ds/qn9seVb/Z
	 8LhYABPgekY5ig6Jr020wjapVtX6G+SXXIxjPRPXu/lACMi62ngsxTPox/tc/3pYPIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
	b=BpGZijliKNmZZOHy6BSU/7bK8V1SlFNG4IvYfem7BU+vBHCQB5GCjeQIZ7B8C85ZVtRs
	 DC89MXPEGX6Crqwz5HrWWKyKa2A759Ksr4USU/kPmrEKwRwDe1zWPqoO1CJmRjN2X5X5r
	 c0skIsAa4TMooLbnAXNXFWEUA06iBUOiEO0r8p/6w5WXjqjsCbZ49GOiGCPmXtWkAIOwE
	 UR3yWfncR8556W9LJ1VpoXClaqvgThKtyLSldAu7qKFDiyXdr/8/KhycGgp8eBZ80TGuY
	 cG/obEZHkNBoif9M0p1a4aWOSveokeFIex7g6EInoIgZUwH+E/OS0qZN1cFN9g8sfAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9EC606A332
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9EC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1830174a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796474437; cv=none;
        d=google.com; s=arc-20260327;
        b=NT7bhCEVcNzn3QyPuWguI+7NzJYQ5UHz/adaa2oqW+wd+6RZSZoIz/LWZ00eR1p9vI
         XoVF6zDK6VQnDEGnJgpMGFR9goXOGFKRl7ZWGqrtULJMIgJ+Umlep+ZGvMTRvYfk5Dm3
         mI8DADaRt8kI+XknPTGudnIE/tZqMfDOsxQATZL1S90Br2rl02xYHvnPK5FjmOJZtoYi
         ZdiapsBl9AoNpj90136mpyBzTA4qtnfDT30ordFy7ez0KtZbMVehWv6IdVrHRz07/nXu
         0ciSmlJOcG+P60q1FPsnXzAQ+FeZRBsE+KrVU+VPwdtBS03zbFBYH8MS0FDvlVbBl/sB
         V0Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        fh=lAqQU7YE8D419UxRXErIKNlgh6ppJN/QwDoFLZSEjfQ=;
        b=BMtmGj9kWWctdqrVO7f9Q80GFHY7PErGYptdijkG5M8/oGhhYZG2TtLv7nPKLeyoQc
         z1mT8o7OWlBX+clC+r/ITHjSfmEu8ciLzWBESRBJDAgctk+YO8dwPRFSIAY+qxZfnoln
         FD4B+zB44LtSIWMrur3rLXbmkMayEPvWdiEJjckZjMAOwZ0lT/NEaHIPMwLsKLyfR4+r
         u0Pi7LNJdd32aZwTchL3rEPg16lunfc5CKiA77ZnEvG6o8S7uD+TPpDAgOMG+aKd5rCp
         Rrgq+YY9PVe8nqlUZLYpeGGQefsg1M5AYNIkMOFIbE6Gz+yzS1zodyIXrAQJozQsRkhG
         yVxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474437; x=1797079237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=lxeW52QbudEBZCxWn20AWR5vdPqOOqrniL0Sk2AVBp5haBexToWblpQrl5cVL617Fo
         GjpxeV5LHKCijkSnGMTCnYa2GwEPqdBsdp4zSM8Dir41myKlVwkJzWtWDU+fTWtl9X5s
         cnGPJZ79R1JV9dv94DFh2gO9cSkLCeYGjWO31L9I5RfI/yE9N0TYgBbmihQYkJOA4Avi
         CD/u8Y6gzIuRPopKJr5KzhxBFeeTZY3H0AkSafUbN8tcnYAKu1SnXz71pjesiTzpFebp
         FLvu4ezcrroSGy+5rE8+m3U6R1F9J+0iSV4WGXgshl+0bU7ek0hvFSvjqXMQvSHwVHWY
         1EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474437; x=1797079237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=a3lo/0hwiN08g5D+n7CHUx/H3/fCYf5WLeDzyzfHW7mfR6gHnTnomjinucH6W1f1Dq
         FB+33ffP/hWsHdZBRNdMs7gv5uBQlAVIlnjzdGrrDiwGUfy/KkdpG1eWbrVlLEY8LSYX
         cBsTIyIrL7V6UfvhuO6VgCI4PSV++gDASpx2bpeBcdM4e5VnKC06lxP28YxP3vbes3uq
         EeL33rishvrjNWWNKUBRasIMPKN3TZPf0Sr6/RrUhep2MjdezxpjgRBzjrJwM7Zu90hO
         5Bf0Nlh7eGln2SQ1mWVn4A1F3gkdzJYTNIQAaePkv5PXFr2Qn22Bv5nuzam9RlRl0zWs
         EqVQ==
X-Forwarded-Encrypted: i=1; AL+hErHq1+QOv4AKVm1nB+K+wDk8mFc04YhC35HO+nuKff/FoZkdrncYrinyrbaJi9mTuRzoyVAHaCHNCvO7um8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQMft0GHgwQdPzaGogdXdriN2RwaDnxvpJOTaEdmMHaXPrNmSm
	cwyJxn2clDiPAXEmuGHtg/sMESWX8WjJSouYFUJUhnf0EscJaQefHdApy0OadHcI3+6xj4ekyPz
	yU10v/zi333twY979dVF4fJgabhfohak=
X-Gm-Gg: AZFdTZe6D1p4kxUht7xw2c34T5o9nEtbWcrehr5iyD37BzHyYKIvBaeq1bub92ojqsU
	8qAFOOjgCYXAeqaj1HvYITEeZblcKKy8AJOhtenRuG7L77H2s+GLEj5wy1m3uaNrrEurh0R05rl
	awp1rZ8RcKG1AWh3RLuppYv8Z76nznxngX1xubyhGvdeWz1tUYdAOODxbChdrY6vAtqlZ+bS/z2
	ke4euytLBYTAfXKUdzOkNNDCCa3d+1Tj/CIXP20djHIbL0XrTn+uKRUvohufvyIyG2ZeTsKasgJ
	S3nc/A3EYu/jAOEcIjN4UO78l3hyIYva1FoMKAoiXu3J0DX5ljaKB/0n8dD7Z53gPETiue1onCg
	VGO7ZCNBxhFmPvfjVX1V0mKjQ/iSqS1z1s4LH+RIYnx01/twcp3Ce4r6yhsjYnuTn1xofXQ==
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cdebmr2992368a12.31.1796474436771; Sat, 05 Dec 2026
 04:40:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
In-Reply-To: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 13:40:24 +0100
X-Gm-Features: Aa3M54pVNq_02UNnD7x1kXoytcRVPb7eD7gpRdoDvdsWwnKpYt_gXjG0L4xVTAA
Message-ID: <CAOQ4uxgKFzFpNTCJFCfXmCa+TEw6_HNkDtM05LeX06HzSfG9kQ@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:14=E2=80=AFAM Song Yan via B4 Relay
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
> lowerdir this fails persistently with -ESTALE: since v7.1 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir (index=3Don ensures origin decoding is
> enabled for FUSE's null s_uuid even when redirect_dir/xino are off):
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged
>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
> and return 1, matching VFS behavior.  The upper dentry is still
> revalidated as usual, and a root or disconnected lower origin dentry
> has no parent-child name binding to revalidate.
>
> Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Christian,

Would you mind picking this one through vfs.fixes?

Thanks,
Amir.

> ---
> Changes in v2:
> - Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
>   as suggested by Amir Goldstein.
> - Update Fixes tag to a9d019573e88 ("ovl: lookup non-dir copy-up-origin
>   by file handle").
> - Update the FUSE epoch regression version from 6.16 to v7.1.
> - Keep index=3Don in the reproducer (FUSE leaves sb->s_uuid null, so
>   ovl_lower_uuid_ok() disables origin decoding when
>   ovl_allow_offline_changes() is true).
> - Link to v1: https://patch.msgid.link/20261204-b4-ovl-disconnected-reval=
idate-v1-1-f9bf277d1a43@gmail.com
> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..94e1d00ce 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsig=
ned int flags, bool weak)
>                 struct inode *dir;
>                 struct name_snapshot n;
>
> +               /* Like the VFS, do not revalidate a root or disconnected=
 dentry */
> +               if (IS_ROOT(d))
> +                       return 1;
> +
>                 if (flags & LOOKUP_RCU) {
>                         parent =3D READ_ONCE(d->d_parent);
>                         dir =3D d_inode_rcu(parent);
>
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
>
> Best regards,
> --
> Song Yan <imeoer@gmail.com>
>
>
