Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835363;
	b=aBKkyTB8gKZ8CEEnezOlg4mn+0ZEQ6qRidMZjWEh1klvdFqATQv9xvzpTWvzwfW8MFmm
	 VK1wxKbMHThWfgc63plnopjy6wrS3aD138pqQk5e3v3b9FRNYE5In/BhIQTwtyOriwAEI
	 QiRkduxNZDXB4iAgtTkxoBc3gVQHm6yIbFdKjr1QD6dUqOAXWFDIfNJLo+XkoT1X02JFe
	 I3bnZpBi0CqIC5qpindVtRjfxEfJmPxcNxma/rZVLUYU1fD6btLLBp7h/ZfAuufOYN/yX
	 grwMXdtxF0wWrA2CbnPaLIwdrXq++zIAJQgQQ2vTMcSQw78VONYr+wmHhCeeHXGvWvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
	b=LiI8pBVO1qXVxLK6u87tchVn/zGXb2T8MoJGHjorb4wg6CC5yzwedUxyFOMEgBB8c5GY
	 uEZ4WLoHPHm/2FSjh05eWoQXbClkTiJ2Dggpv5cgRxfXUY1WtaxrxEGtq7dW3iguR8Tcs
	 DurIC+gpU0r5XoSwBuv3/6pd68KXAr4W+uxeskYECH6IIyMSadNKgBX2Pi+g8neX/n1wl
	 uxr2U05AZ5QfpGcmFoifoVVLAYutjxRmnPCKaKfS4bb7eYcdgfHZ9Pmq1PaIHwl8mf60W
	 F167vBa1m/CyYKGuIpoveq2JJdJ+XrjxzTuA4C0WzdupxvYKPHU5YtiDGjJel1Q8wwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3+ouhjy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF39606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3+ouhjy
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b022db5538so9727941fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835361; cv=none;
        d=google.com; s=arc-20260327;
        b=dhL0aY4MaNrumnHD8Skl0cViAyR1Jj6uo/w826vs31srBloKbOHWSPVvkAgliEa7lP
         2JrO4sGZM5df/5XUCenSAUioo6LQUYbmijXQE7DWp5ugsTAJRn49oZVDH22tK2O5944A
         Go+Zsb8wdiyx8QVsPMZSCbxuvj4sh6z5BPkAp6rhf56cCaiGp2yFfXhdux9ftBL4IdHM
         n0IDboIZaSLVdvtfiOfNW7C54WGEr2qN8FJHjHuMhHQnpMQLjWOe9y7kzfcxh0SHtCsi
         v5s+jBfFd9bIMDRy3Zl/vw2yq7aq0hyfQu6eQLUqFPaHNCNEgG7/Bzy/wGUtH1y46lLM
         44XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
        fh=tqRdY6ZnDn2AJDCwk6WYgSi5y8C06XIk8YgLD/z+9+4=;
        b=ShR2NUM915yx553iAy87KS3R3HeH7Km+zgDmPsb1rxLJHycHoVMQ7x648h3WDTm2+A
         AcZZ46C2IVaXrN6H4O4bwjFsUPLCIPqAI46lXJikH6EdN6EMzVHaDcl1qvt3To150EGy
         vEHIFbUnDROMkGREnCZyN5rPt5C0HJb8Z/Cil8e7gXNnWAf2zYM994Fh74xL6nU/ifgt
         XHUTUHTygdCWJ2YcguEzcEbC/tj0HiRJkaPMx7xyHUNomG/vuezibQMoEDDwZArpbqBL
         PoXC2lMxoK64jYo4PlFnfDcz8kNdekooYNDk6NqVNlJlFAtjQVLVkGwULzr0yI6GdmZG
         u9hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835361; x=1797440161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
        b=K3+ouhjyMJQpv6zbWxrHIiKLLoN+Qn1ZYB2pYiLqAlm1rkiiAPICPRzvMuru1dpURP
         FC2GubEEOQCBeMF7Gh5Ix/niHaqFsJpyI7SPeHgSZjlJs0XwyQ+X7gCILBdyPUP+0mWD
         XDeaoBJEoUAbX/OveZC/PL2ttmhiA6h8ysAMNbYp6wqTDYTRknHUtMyIVQuzjfmbu8Eo
         m2a77bhUhOdskdIgDsc1+Qi7kSH5cBk5osBNIzFRa1jgdN9nRLQwSvkPa+jzgd5tZujX
         4p14P+Byp+CEPZtASQYVHuRMP9xP20NVvQecEQi5MHqkQt1Gd4BtE3q+O/Oobeo9PLI6
         GMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835361; x=1797440161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fNicPOBwDBx8N7smZUattRlWMQeXypHhYkINXMCj3DY=;
        b=FeDiPMn35s249r3vD76V/kvS0qnh2e58tiWGm1mtwiR6kN0OkPsLlRRVYosNvc80Ud
         xS8jNi8KjtV+U0PXf4zG09tY0c/8KGyGqaO2Won1/wmGCvnNI6JOIcA747kuZYTliERj
         5rjHjTEpPkw3SbGJBX8DRoKlQu0lfKfRo3ff8BmZKPVyDsg4Gcvbf7tZ8W229c4APq+1
         K/RwKqSXgtHK0K7WLb4Hoq3/Po/BHCk0OMjAguQlI6kozUq6vndbRLO01WxeSwn5uGlg
         FJ6AcDPNGlYq1/+k5dx0CbI6MN8u50xMAZxuTSTnL4vjDlDmchol8ecNYb53q5IABohn
         TYqQ==
X-Forwarded-Encrypted: i=1; AL+hErFZzaa7k7Gf3VCqGMipbqmYO56W+ZJlAlAZY3muuCC29d0/nT4GVf4c+ussZ2np9EMhsPchvRb+S2xEz+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDq4SCWjgGWaciAapa3MDIB2RQH/ej+jtdlL95DybnVGu8n1R/
	Gi0Mv55FvvnUI7cjcBNKiwLVwfkb/hoslxEKMlqMQrRLagbTnzC9qwmg0w3+kldCEzLO2dJ47GW
	7oJUkDnfOh4K+owK32ECaiYPATaW0ZJY=
X-Gm-Gg: AZFdTZf5ngQHfi7VfqPz4u2KBA8mH/D/yYKL2G4KJJhZI+C3V8RgLuDSwyzUF5EVX8/
	SRthGarQkVbts4jsTB+GXfw7Z4M7GJ3liEtJPW9X1/jPkm61e5ldwosj3qR3gR2JkcbLTHrrCyM
	LRsjMAKQv5rxJpziwKbXJcW/49gDzqz/fPFroBbAbyiH/zGIDqNhIf+9ydktVo89x4lfsmy35Jr
	BJS1hZ9LCCZ1JjOEepET3TH3m54uGxMWuHaWDF+C638IXRJ5q3vBr00jHQD0+Tknh09/redV6y7
	1RFdC1sWYaa5Byl/82DVxs9CqyJgOxN1aWG7UsQfMpVN7KQLQrZUr485c7q99DlBEFsA7oMAl/J
	senes2DFKNKfK+4Xoe7TwFAJ1NIXKCxV+rkqCLeuG3FikaPAsudg0eIrqytsYZ0dyMiJXHbYCai
	NLTqiTS+iR9M0rQ4CuQL/Lp3WoVgw=
X-Received: by 2002:a05:6512:252b:b0:5c3:9e8c:3f92 with SMTP id
 2adb3069b0e04-5c3b4b7cc2dmr1055221e87.53.1796835360351; Wed, 09 Dec 2026
 08:56:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208085814.1779213-7-chao@kernel.org> <20261208085814.1779213-12-chao@kernel.org>
In-Reply-To: <20261208085814.1779213-12-chao@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Wed, 9 Dec 2026 08:55:47 -0800
X-Gm-Features: Aa3M54qOIvClYxXF9X1bsd_0ip9JVAs08fflqKTOIW12j6eTEphihnBsZVr0KtA
Message-ID: <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:59=E2=80=AFAM Chao Yu via Linux-f2fs-devel
<linux-f2fs-devel@lists.sourceforge.net> wrote:
>
> From: Chao Yu <chao@kernel.org>
>
> In f2fs_setattr(), truncating an atomic file to a smaller or the same siz=
e
> calls f2fs_truncate() on the original inode, which can't be rolled back b=
y
> aborting the atomic write:
>
> 1. It zeroes and dirties the partial last block via the original inode,
>    while the folio may hold uncommitted data and have lost its atomic fla=
g
>    after it was written back to the COW inode, and it frees committed
>    blocks beyond the new size:
>
>    write 10000 bytes of 0x41, fsync       committed data
>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
>    pwrite(904 bytes of 0x55, 4096)        uncommitted data
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ftruncate(5000)
>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    After the abort, the original file has 904 bytes of aborted 0x55, and
>    one 4KB block of zeroes, w/ 4KB or 16KB blocks.
>
> 2. In atomic replace mode, i_size only covers the new data, so even
>    truncating to the current i_size frees committed data:
>
>    write 512KB, fsync                     committed blocks 0..127
>    ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size =3D 0
>    pwrite(0, 100000)                      written to COW inode
>    ftruncate(100000)                      frees committed blocks 25..127
>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
>
>    After the abort, 103 of 128 blocks of the original file are zeroes,
>    w/ 4KB blocks.
>
> SQLite, the major user of atomic write, never shrinks the database file
> in an atomic write, it only shrinks it after commit. So let's return
> -EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2fs:
> disallow mmap write and data-modifying fallocate on atomic files") does
> for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
> f2fs_truncate() when truncating it to its current size. Extending an
> atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in 1.,
> and the original data is intact in both cases.
>
> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> Cc: stable@vger.kernel.org
> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> Signed-off-by: Chao Yu <chao@kernel.org>
> ---
> v2:
> - add RVB tag of Daeho.
>  fs/f2fs/file.c | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> index 5ad772a41f9b..fcf326e3d19b 100644
> --- a/fs/f2fs/file.c
> +++ b/fs/f2fs/file.c
> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>                                 F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SEC(s=
bi))))
>                                 return -EINVAL;
>                 }
> +
> +               /*
> +                * Shrinking an atomic file would change the original ino=
de,
> +                * which can't be rolled back by abort, as for fallocate(=
).
> +                */
> +               if (f2fs_is_atomic_file(inode) &&
> +                   attr->ia_size < i_size_read(inode))
> +                       return -EOPNOTSUPP;
>         }
>
>         if (is_quota_modification(idmap, inode, attr)) {
> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap, st=
ruct dentry *dentry,
>                 }
>                 truncate_setsize(inode, attr->ia_size);
>
> -               if (attr->ia_size <=3D old_size)
> +               /*
> +                * Nothing to truncate for an atomic file w/ the same siz=
e, and
> +                * f2fs_truncate() would change the original inode.
> +                */
> +               if (attr->ia_size < old_size ||
> +                   (attr->ia_size =3D=3D old_size && !f2fs_is_atomic_fil=
e(inode)))
>                         err =3D f2fs_truncate(inode);
>                 /*
>                  * do not trim all blocks after i_size if target size is
> --
> 2.49.0
>
>

Hi Chao,

dev-test has "f2fs: disallow size-changing truncation on atomic files"
(ab95d49c8188) now, which rejects any ATTR_SIZE on an atomic file in
f2fs_setattr():

It comes before this check, so on dev-test neither hunk of this patch
can be reached, and extending is rejected as well.

You mentioned that SQLite extends the file via truncate during the
commit phase. If so, ab95d49c8188 breaks it and should be replaced by
this patch. If not, this patch is not needed. Which one should we keep?

Thanks,

>
> _______________________________________________
> Linux-f2fs-devel mailing list
> Linux-f2fs-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
