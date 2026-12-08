Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694823;
	b=ck0643V6al6B8bPXFhmm39/EnivcW54C01LBLV7v+Plx6pG657w7I5oGnlVRgpc5T1aW
	 /3FT/CrjElUD6PAuZWruWwEIcstI7z8JpKATLl8N4c5NpIideQsiPMnt4YNEDR+YjiYPS
	 DmR72ry+iLmkg4xSEYAWE/Az7/zOs6m9TtqnQ+U9ndOECu7rntu1xuUVoWgf3hnXAe0JF
	 KC0nndaY/jjIzSFjQoiVg3zkbFe3cw95epyUIPcWNdaY2nK8fXjKVW/nONd2e4fnODbiq
	 pn0FVLhvgR9edYKDcvw9x5XNmwziYmvEX/t1AIvtyVFgGRC1KT5JIcyk0463cBk0a8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
	b=MYzK+gu4cm2J9Ln2B3tdhRpdnK9bZk2e97w8xJUk0qN6ZtVV7z6fEEikvO1yJo0K09mY
	 iduleKhWHrHImoKjGOsFAnpr92hXMRc+5YiFNV24RQHqJnE7iSALFC3slk/GjJeLwR0Sq
	 SYjDoYmiFpFKsE3wIhQCB13j+0BRHy3xPGa5u5tysCT1cVhlzHM+OOjgcT+KUv4/l6b/u
	 5K9Ai9Jt1vwww4r4zJvtLlEqQ5ay9BJp1+3SoIJ0BVMyMJJ0vqAenxvAPqGOIO9tDeE2O
	 ypUF8npPMR2qRoyWV5OIE3i5RoB1yarjVUkUd6SjQzTdWIe9PodXt6zc+immhu13sXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g8fQ3rSP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C69606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 01:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g8fQ3rSP
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so614229a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 17:53:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796694821; cv=none;
        d=google.com; s=arc-20260327;
        b=hRs6tGEP4pk6GXZvn8KsZQGhmqz1OH+D/3ncPdDxjIft+lipMlYSyvWyZWvYOWJBGe
         jfWN71NrejlMhI5CWDVOaUucy0ZDEVUt0JZXvMXLQ5vPDLz1EtpK0vSNV0zkAsqgLG58
         or0jrRJyrmXYlEV2hH9n3FYGrHY0f3yeLqbcZXk2WKPI/S/fXoffjj5znRly/7E6iUQ8
         eYrVh2ww2p425ATY7shaHNPK0FfHhyPhvs87/B9XCiWxD9f0G5kRaGG1cyJtW3tIqIch
         eUyrqRZSyP2JPUFzZY5xZ2adh5sUm/2GKDAdtyv88PzS/NuA8901HFMHvMbNoigYhlMC
         8MNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
        fh=YNC83MP5KMEDIacHb346yeACi2FIMD63F0NoHho85pc=;
        b=K59taSjDspCuZJwdHTiv7K/iDZFOtZvIjZSXBU0eIAAQgXuH/xvvtNCy8pNkhNEtRz
         TSddCD1saCTQswGpre3QuKEYUDrjxTS8o57LW4BeJ57atXR7zSMI7lTzhSbjtb6MnbrH
         xrqKRH49w4hkWEJkdaHXzTl76IQOiTj1dM5yXFaCyR77QyQJFzzYmCpToYY/QMgzoVFN
         9vq+cBtnLRLhjIrXzAL7iL3OEgSbCHe/Ep+IJH+r0u1wac3pKjY18SEdwUgjkjDlNgta
         v0gwCeRRkGiSgGgNJXS2hH7zQkgGP8Kq2vb/712PnDwvpfP+BUNDW1BkIxNd0mWXwXXe
         NVJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796694821; x=1797299621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
        b=g8fQ3rSPhQy8kF91z5BT4oMCAt1posIP0fYgK1gmw9gbHUCFM0DZsfC4g9U+iXjcJD
         EdJyEJ2eUXhJ5lZB8QjJ/Sg2RaWLUSVjsRVhU9J4u1YfLy5SddqZhT7cl+hqfeiJWdW4
         aMuPNNUeSoYH7FJjNovKxpV+0/BR44b8nSQKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694821; x=1797299621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
        b=Au4/IBRaw/hoUem0lsI09kyG13wRMO70xqc60GimyonY03wFw2vre/MQ4fEfDcVVPZ
         itSjGDR6myqhEPaXZoiGgReX8AnL6OTr3G/WBa910qYdqScmgVeLK9F53shereucmjxA
         0tU7LdfPtFG9sSGtro5rFnz+m9eEx82AqWnAwJHwjEjw2zeStLUOxPCD4TSI9Jwq9hXq
         S+nNervxmmetK0iqEMGU1a5OG2yqidUIHCinqaPxCX2CcmT5xoifDjgiCG/Pq3fn9mXn
         dzCroRV6/OL0/h9iGbHByWiCnY/K2eBCenZS7EumNPhN4kX8DWSIm1rcGiv1CrqNQJSJ
         KUug==
X-Forwarded-Encrypted: i=1; AL+hErHa1aNCPBFkA8ehAeqjDM1ktsLLvB1GNMnG93g0eKmyY09K7C2nF92rzpvNk5xOzm+7oDEq1A4eYTZyqs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYZv0yF7SE2gYhNQDOByMvHPR12yPvqGlEywktj8cAPWSEysGb
	Nqux0tGPrGClrAXIxWIX4DM6BkxKyCnLMuyEKg6ogC+h0YhJXRSgSiqQ4j/t/fAj0APKIl9FeOR
	lTA33l0advIbHUqxZN3Y8YJ2KOyq05akaV+td09qhDg==
X-Gm-Gg: AZFdTZd8Tvw98wycRCbIUBQsiVIo968lvbQeXMYJRJL8WIRKPKVhsOjGwThg4Jv9VEN
	RctwthBMXDbvRzDRaJ2+CCjrI9aZEiIucvuR/VwqugurcTgAEZWHwiy14sUPQcAskq2d9AeNnBd
	l/2GMis1WmmurieSYUr5OEas87y54o3dD7zuKors31h+WbnCIemir76q9IfBo+nJ60KdDulBGYY
	opgmnNN5LZpQ2nBdRbXq7uS+0MjYLhoUV3VmBNm6tYYpZnVY/4LWPk1OyumjrvEQi/HpZEAf1Ie
	FXPmHDI94Uf+b0QsZ+qROjIWyx/TR4Ny3/I4NWAnFKVOTRFHsdsvFeT057kQ625t1yOS7Lcg9I7
	y3nEcYg+Nc7dCZgCd5KCq9+GnoA1LCHXe19VKLMzgVG8K/ebw2ic0JIiJztJPdNzhR1zP2rdXkN
	MwoyfGyfFABhx2Olw9VRnJ+lOQjMHEOBy1deCvLk5KsN/tK+BMKxkGZnQ=
X-Received: by 2002:a05:6402:1f13:b0:6ba:37ab:bbea with SMTP id
 4fb4d7f45d1cf-6bcc1f2a622mr6873154a12.18.1796694820690; Mon, 07 Dec 2026
 17:53:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207140632.2586581-1-piyus@iiitd.ac.in> <3b02a58f-7c99-46cd-82b0-4a6fb054b134@suse.com>
In-Reply-To: <3b02a58f-7c99-46cd-82b0-4a6fb054b134@suse.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 07:23:30 +0530
X-Gm-Features: Aa3M54oUUr5gIUDOUeUNKMuz1agHRJtionmnjBE_Jupm_E5fgs83t2x8S4pa-ls
Message-ID: <CADq=QSyHAECKk-5g1q2LstYi3+fSMEbNSq0sHc3oXuU=Y16rtQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix out-of-bounds bioc write during dev-replace
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Qu,

Thanks for pointing us to the tree-checker! Since you've already
submitted a proper fix there, we are withdrawing this patch.

Best,
Piyus

On Tue, Dec 8, 2026 at 2:15=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
>
>
> =E5=9C=A8 2026/12/8 00:36, Piyus Kedia =E5=86=99=E9=81=93:
> > Since commit 1faf3885067d ("btrfs: use an efficient way to represent
> > source of duplicated stripes") btrfs_map_block() gives the bioc room fo=
r
> > only 2 extra stripes while a replace is running, and
> > handle_ops_on_dev_replace() adds one for every stripe on the source
> > device.  A valid chunk has at most 2 stripes on one device (DUP), but
> > nothing checks that when the chunk tree is read.  With a crafted image
> > whose RAID5 data chunk has all 3 stripes on devid 1, replacing devid 1
> > writes the third extra stripe past the end of the bioc:
> >
> >    BUG: KASAN: slab-out-of-bounds in btrfs_map_block+0x1017/0x1d50
> >    Write of size 8 at addr ffff888044fedd00 by task x/9446
> >     handle_ops_on_dev_replace (fs/btrfs/volumes.c:6977)
> >     btrfs_map_block (fs/btrfs/volumes.c:7466)
> >     scrub_raid56_cached_parity (fs/btrfs/scrub.c:2100)
> >     scrub_raid56_parity_stripe (fs/btrfs/scrub.c:2260)
> >     btrfs_scrub_dev (fs/btrfs/scrub.c:3170)
> >     btrfs_dev_replace_start (fs/btrfs/dev-replace.c:715)
> >
> > The ASSERT(nr_extra_stripes <=3D 2) comes after the write and is compil=
ed
> > out without CONFIG_BTRFS_ASSERT.  Mounting the image and the ioctl need
> > CAP_SYS_ADMIN.
> >
> > Check the count before adding an extra stripe and fail the mapping with
> > -EUCLEAN; BTRFS_IOC_DEV_REPLACE then fails with EUCLEAN.
>
> Stop doing stupid ad-hoc fixes.
>
> Do it properly in tree-checker.
>
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: 1faf3885067d ("btrfs: use an efficient way to represent source o=
f duplicated stripes")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Tested with KASAN on d70570cf8003 (fs/btrfs identical to mainline
> > c3500c5ef648; the patch also applies to next-20261204): replacing devid=
 1
> > on the image hit this in 3 of 3 runs before, 0 of 6 after, where the
> > ioctl fails with EUCLEAN; a DUP chunk replaces as before.  Reproducer
> > available on request.
> >
> >   fs/btrfs/volumes.c | 31 +++++++++++++++++++++++--------
> >   1 file changed, 23 insertions(+), 8 deletions(-)
> >
> > diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> > index d297acfcf2fa..a8bbc146a5dd 100644
> > --- a/fs/btrfs/volumes.c
> > +++ b/fs/btrfs/volumes.c
> > @@ -6935,10 +6935,10 @@ static bool is_block_group_to_copy(struct btrfs=
_fs_info *fs_info, u64 logical)
> >       return ret;
> >   }
> >
> > -static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
> > -                                   struct btrfs_dev_replace *dev_repla=
ce,
> > -                                   u64 logical,
> > -                                   struct btrfs_io_geometry *io_geom)
> > +static int handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
> > +                                  struct btrfs_dev_replace *dev_replac=
e,
> > +                                  u64 logical,
> > +                                  struct btrfs_io_geometry *io_geom)
> >   {
> >       u64 srcdev_devid =3D dev_replace->srcdev->devid;
> >       /*
> > @@ -6955,7 +6955,7 @@ static void handle_ops_on_dev_replace(struct btrf=
s_io_context *bioc,
> >        * the dev-replace process. We can avoid cloning IO here.
> >        */
> >       if (is_block_group_to_copy(dev_replace->srcdev->fs_info, logical)=
)
> > -             return;
> > +             return 0;
> >
> >       /*
> >        * Duplicate the write operations while the dev-replace procedure=
 is
> > @@ -6974,6 +6974,17 @@ static void handle_ops_on_dev_replace(struct btr=
fs_io_context *bioc,
> >               if (old->dev->devid !=3D srcdev_devid)
> >                       continue;
> >
> > +             /*
> > +              * btrfs_map_block() allocated room for 2 extra stripes, =
the most
> > +              * a valid chunk (DUP) can have on one device.
> > +              */
> > +             if (unlikely(nr_extra_stripes =3D=3D 2)) {
> > +                     btrfs_err_rl(dev_replace->srcdev->fs_info,
> > +                                  "too many stripes on replace source =
devid %llu, logical %llu",
> > +                                  srcdev_devid, logical);
> > +                     return -EUCLEAN;
> > +             }
> > +
> >               new->physical =3D old->physical;
> >               new->dev =3D dev_replace->tgtdev;
> >               if (bioc->map_type & BTRFS_BLOCK_GROUP_RAID56_MASK)
> > @@ -6981,8 +6992,6 @@ static void handle_ops_on_dev_replace(struct btrf=
s_io_context *bioc,
> >               nr_extra_stripes++;
> >       }
> >
> > -     /* We can only have at most 2 extra nr_stripes (for DUP). */
> > -     ASSERT(nr_extra_stripes <=3D 2, "nr_extra_stripes=3D%d", nr_extra=
_stripes);
> >       /*
> >        * For GET_READ_MIRRORS, we can only return at most 1 extra strip=
e for
> >        * replace.
> > @@ -7010,6 +7019,7 @@ static void handle_ops_on_dev_replace(struct btrf=
s_io_context *bioc,
> >       io_geom->num_stripes =3D num_stripes + nr_extra_stripes;
> >       io_geom->max_errors =3D max_errors + nr_extra_stripes;
> >       bioc->replace_nr_stripes =3D nr_extra_stripes;
> > +     return 0;
> >   }
> >
> >   static u64 btrfs_max_io_len(struct btrfs_chunk_map *map, u64 offset,
> > @@ -7463,7 +7473,12 @@ int btrfs_map_block(struct btrfs_fs_info *fs_inf=
o, enum btrfs_map_op op,
> >
> >       if (dev_replace_is_ongoing && dev_replace->tgtdev !=3D NULL &&
> >           op !=3D BTRFS_MAP_READ) {
> > -             handle_ops_on_dev_replace(bioc, dev_replace, logical, &io=
_geom);
> > +             ret =3D handle_ops_on_dev_replace(bioc, dev_replace, logi=
cal, &io_geom);
> > +             if (ret) {
> > +                     *bioc_ret =3D NULL;
> > +                     btrfs_put_bioc(bioc);
> > +                     goto out;
> > +             }
> >       }
> >
> >       *bioc_ret =3D bioc;
>
