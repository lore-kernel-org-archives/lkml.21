Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796873877;
	b=J6rsMtLF1TldiAQPEWNFcx3RjVdwytGMTRtFhn60cSnIDFB8mmqxSpVKPW4HQXMFyQD+
	 BzVE0R4CglmZAtBMrN8o+ZpgDvYeAlAA8lQwql1saq+5dDH+3i3VwPPPbtm9FA5XoBuyj
	 tnJoO+s6kfHc1lHJarSnCVC72YsvO//oZbPc29XRyJkBKk24PPdVxrOxVrhNy/pOksxjR
	 ULp1hbQ7yrCeCzWnK0VM7KEX600FZ00QaZs9/QAeKFZN/UH8JIxTWlaGWkHBex1oXI0wj
	 ZcUvodpr4b0zZCdoRAgeLBkDqywsxT1nsAp3R5LDRCOxDdBnWi5xIBGHiKJrTVJf7hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
	b=r4v7e2Gj/gJo3WWgN3+OigVs5jvxEWSbqNhg5tp2v6vMPqk7a9+/B7UDlTaaTkMxSGmT
	 bt3botPBhjK4F+UPXezYO2ZaC+mMmUXUSZQ1LX1DT35mzdm38oc94jGCXpVo5IlQcLOgk
	 CXbKYn2/CvOQvzUsFQKdl1NLcIUtR2yukf6plxS4C4UtKqwrRK2qUoI6M85JB7+3+6HrR
	 z3pU5h2095GPf13qRYsd0rU2s9y3TLzZ6SfC0NHv4EVJ1yX7bQIeEtrwRbLnbpBW5ztHK
	 t00AiG/MwegoihUb220cA92ycrJU+SdcBlT7t0htYYdJxxSNo0sqKgZEkchuJ1Ug64A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdELMt96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A771606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A771606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdELMt96
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1034632e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:37:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796873874; cv=none;
        d=google.com; s=arc-20260327;
        b=fv2yZyalXe4OwlQogpzt1ZtHrRzAdnyN9etxDZy0+wiN+rvD1wv63/fU/khnj7YGE8
         x6YfJUtmQ6hr8AEBulzOHBI1D8jXF/ma8yTjjtuOrDUrz52ItCfnAwuLEbZcd9wxnJ66
         meBTlgu2CW7xq9V/Yu6Ajf/1cd9VVbbPXfLS72WS9/+Z2G33ZyQGv7Yihc1Eb45m4bQ3
         U66KEUeOsrnpIZ1E1TzkNqhuGdO/yyffns+sul9ZPOyrijiE3klESI2505BeBsslq2w/
         f4bhGmbgdtddP0k0NGEMrRgB0OZ9zhHCfcNLx6mO52OuWKt/NPeHY9/i5gtvPfXk8NIa
         XS0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
        fh=5PtFu+t2917UHhtwaCf3huulef+9Gx7zwVkDRKTmO88=;
        b=dkd9W72LuX7nijuGzM8+E1/jiy0q8zw+N3e6CYpVvVQ0nr4/pKWWuBhRR2R9Hpmosr
         N6kY6gxqHYeVRldNF01DOVN9t2nQr2LrkdEiNs/OQZRZ2JTw16fGNIorZZMxz3P3IN/p
         SvpuedKXM56YbkQQf87mdxyZxPdFTS08VXLOntCdFJbqZ4EXJNQvU2xL3BU5EWnVM0Lw
         EMTmP6BEvPNGthbFIXwPygW64+Vc+xOmTJkHpCLtnwODvS9xShGUgc8k4xhxdhDLwcYZ
         g9DCepz/H/p2BAmnf/O23eCXYTNDq0951g/Hd7YfXcobjF542saARAhO3eT8QBxdAiqA
         nrJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796873874; x=1797478674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
        b=hdELMt96Qk69mhxn/99i+4azSvmvbR0asOgj8UrpenvM+BeIKKTXqosKR4pBQIDx+w
         o08BMV3BBZavZVDKLqSVnkAUwLBUak3BDBPcO5BqQCa2uYA6yp95grCRftmNWyJTf0pl
         xj7SvqJFuUjlBCuU9TWjbhpPiv1Hgwg/pgOcFpdW/YA8aUam7V/nGYQCIF4kNbJZLddi
         pLeechgJAGSDZVmuv3B8b83v63PX9Rwd+9LOKc68gdJyD1OTHqkbzdBaw4hKPvoilYVY
         bAfOMmhUArNhykoA4sSELR/KjMVoyCW7wFyfmU4Ot97DSnK8Xa1z38YanMoqgwK8zvZT
         MoWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873874; x=1797478674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xt1Q7Mpu+QbILZ3DEcmxelJlWCQR9BEu1w6Eq6WGDU8=;
        b=1G5jtb8Q7qlymiuv+7Ye87zbXMMtfLnymi98f7njsezKgrkqrMW7Te3jcU0URuyIgn
         X7zE+0OQ1tgqbLQ6G11Hm/AtSeAsiAUFJUY2ZqFUzH2CUbzXB/l1UHzPmOabiFf7g+5Z
         aTnmi2CjCxt4FRasQ5XFsXqTCN/JBvxl8YGekmLO6XnXdbFNzuEdC2Y+Pr9P65l+x2m/
         YqNSjn5XwFhQgI6KLcxxnnZO8av2luYdHO8ltmdA99vPxVaOVRmRwSMaY1Ul+disJ7ZX
         IREGfsMAZfuqxJUT4pIHw1tVGgzgvqs5SnUE5PBK7SO2wwq6BBY7JGNQAoqNgPWl38y7
         LblQ==
X-Forwarded-Encrypted: i=1; AL+hErFswhj8u1/K/+tZdeoB+lO5oWy2MXIuzvmDNC3akdIUyefeecQ9FUHXx8F/X4VHyBB+z2urCYxSzJftWcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1qaG5GZvRhG9v9Q/8zsF5Zs68JC7cEILoDGK4yuXVWEUmYzLu
	Y6O1ZC8XR/MtkGn6GoyjlLGdiEQtjsFDk3mRq/tDo5iLAxeYIDOrK/pSZ1/Zq19VUZ92a1dYu5B
	Vrj4bsDTPIpRS/ZyX/dtQQvScf1Zg0kY=
X-Gm-Gg: AZFdTZemvEc2gfnH1s4d4QgJr1ZVzrvznmQW3iAg67drzsjgXOSItQsnnwy2DYazRrs
	K1mBJV/I8IGFwYZQVt8nNv1pjm0PqW5ial52mleqJQXv4Tpo1FhJ9RfDDqsifNL2s0QXPbfSan8
	Rj0P+DA2HmUaQQvz0rIwJizOBqnSkzKtPj30Yav6m7FZbKZ7LlXRkuLbTTHFi8Vie8i099oS4mD
	NDQL9C0qZfeOuj4JfMH62ShBdLL0Hw+OP1DrxAicyXyF/9vv6ijEIymq7Pk+CTOWwvsMU47BMrE
	6CvEQv3/8DVdk/7smn3U9gyeZIt4S00iWDIPwc2SC9Np++KKuDD8kMdeWds+HvLy0DBJpV8EgAY
	UfjgY08V+jNAeJLrh5a+J9WlL6GoWDkG7l7HeI9+wVo3HPI2qDUbl4H/ZNfFUm6YOE12qiqQEdU
	f6Z1kykhAlP9XF7AC/rJa7DGE8mQ==
X-Received: by 2002:a05:6512:3d91:b0:5c1:5e33:6994 with SMTP id
 2adb3069b0e04-5c3b4c26dd4mr1069995e87.12.1796873874194; Wed, 09 Dec 2026
 19:37:54 -0800 (PST)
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
 <CACOAw_wqQnrHiHomi7xEu+BHpj31XFqP3MdjAipfdh0aAGTONQ@mail.gmail.com> <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
In-Reply-To: <b93b0742-f9c0-405e-9f41-c675174d475e@kernel.org>
From: Daeho Jeong <daeho43@gmail.com>
Date: Wed, 9 Dec 2026 19:37:41 -0800
X-Gm-Features: Aa3M54oP5m1REWsUm0_GSz4gRHVoyNkg8PMOk-cNgmD6vKNA2K-oSKy0F1NaY-Q
Message-ID: <CACOAw_wZbJX-Q=eY0DhnWckBTMXyi4Q7yaAGhPVE5E6WnqvVRg@mail.gmail.com>
Subject: Re: [f2fs-dev] [PATCH v2 6/6] f2fs: atomic: fix to disallow shrinking
 atomic file via truncate
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, Daeho Jeong <daehojeong@google.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:46=E2=80=AFPM Chao Yu <chao@kernel.org> wrote:
>
> On 12/10/26 00:55, Daeho Jeong wrote:
> > On Tue, Dec 8, 2026 at 12:59=E2=80=AFAM Chao Yu via Linux-f2fs-devel
> > <linux-f2fs-devel@lists.sourceforge.net> wrote:
> >>
> >> From: Chao Yu <chao@kernel.org>
> >>
> >> In f2fs_setattr(), truncating an atomic file to a smaller or the same =
size
> >> calls f2fs_truncate() on the original inode, which can't be rolled bac=
k by
> >> aborting the atomic write:
> >>
> >> 1. It zeroes and dirties the partial last block via the original inode=
,
> >>    while the folio may hold uncommitted data and have lost its atomic =
flag
> >>    after it was written back to the COW inode, and it frees committed
> >>    blocks beyond the new size:
> >>
> >>    write 10000 bytes of 0x41, fsync       committed data
> >>    ioctl(F2FS_IOC_START_ATOMIC_WRITE)
> >>    pwrite(904 bytes of 0x55, 4096)        uncommitted data
> >>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >>    ftruncate(5000)
> >>    sync_file_range(0, 16384, WAIT_BEFORE | WRITE | WAIT_AFTER)
> >>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >>
> >>    After the abort, the original file has 904 bytes of aborted 0x55, a=
nd
> >>    one 4KB block of zeroes, w/ 4KB or 16KB blocks.
> >>
> >> 2. In atomic replace mode, i_size only covers the new data, so even
> >>    truncating to the current i_size frees committed data:
> >>
> >>    write 512KB, fsync                     committed blocks 0..127
> >>    ioctl(F2FS_IOC_START_ATOMIC_REPLACE)   i_size =3D 0
> >>    pwrite(0, 100000)                      written to COW inode
> >>    ftruncate(100000)                      frees committed blocks 25..1=
27
> >>    ioctl(F2FS_IOC_ABORT_ATOMIC_WRITE)
> >>
> >>    After the abort, 103 of 128 blocks of the original file are zeroes,
> >>    w/ 4KB blocks.
> >>
> >> SQLite, the major user of atomic write, never shrinks the database fil=
e
> >> in an atomic write, it only shrinks it after commit. So let's return
> >> -EOPNOTSUPP for shrinking an atomic file, as commit 06dfe4a7eb69 ("f2f=
s:
> >> disallow mmap write and data-modifying fallocate on atomic files") doe=
s
> >> for FALLOC_FL_PUNCH_HOLE and FALLOC_FL_COLLAPSE_RANGE, and skip
> >> f2fs_truncate() when truncating it to its current size. Extending an
> >> atomic file is still allowed. Then ftruncate() returns -EOPNOTSUPP in =
1.,
> >> and the original data is intact in both cases.
> >>
> >> Fixes: 3db1de0e582c ("f2fs: change the current atomic write way")
> >> Fixes: 41e8f85a75fc ("f2fs: introduce F2FS_IOC_START_ATOMIC_REPLACE")
> >> Cc: stable@vger.kernel.org
> >> Reviewed-by: Daeho Jeong <daehojeong@google.com>
> >> Signed-off-by: Chao Yu <chao@kernel.org>
> >> ---
> >> v2:
> >> - add RVB tag of Daeho.
> >>  fs/f2fs/file.c | 15 ++++++++++++++-
> >>  1 file changed, 14 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> >> index 5ad772a41f9b..fcf326e3d19b 100644
> >> --- a/fs/f2fs/file.c
> >> +++ b/fs/f2fs/file.c
> >> @@ -1279,6 +1279,14 @@ int f2fs_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
> >>                                 F2FS_BLK_TO_BYTES(sbi, CAP_BLKS_PER_SE=
C(sbi))))
> >>                                 return -EINVAL;
> >>                 }
> >> +
> >> +               /*
> >> +                * Shrinking an atomic file would change the original =
inode,
> >> +                * which can't be rolled back by abort, as for falloca=
te().
> >> +                */
> >> +               if (f2fs_is_atomic_file(inode) &&
> >> +                   attr->ia_size < i_size_read(inode))
> >> +                       return -EOPNOTSUPP;
> >>         }
> >>
> >>         if (is_quota_modification(idmap, inode, attr)) {
> >> @@ -1338,7 +1346,12 @@ int f2fs_setattr(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
> >>                 }
> >>                 truncate_setsize(inode, attr->ia_size);
> >>
> >> -               if (attr->ia_size <=3D old_size)
> >> +               /*
> >> +                * Nothing to truncate for an atomic file w/ the same =
size, and
> >> +                * f2fs_truncate() would change the original inode.
> >> +                */
> >> +               if (attr->ia_size < old_size ||
> >> +                   (attr->ia_size =3D=3D old_size && !f2fs_is_atomic_=
file(inode)))
> >>                         err =3D f2fs_truncate(inode);
> >>                 /*
> >>                  * do not trim all blocks after i_size if target size =
is
> >> --
> >> 2.49.0
> >>
> >>
> >
> > Hi Chao,
> >
> > dev-test has "f2fs: disallow size-changing truncation on atomic files"
> > (ab95d49c8188) now, which rejects any ATTR_SIZE on an atomic file in
> > f2fs_setattr():
> >
> > It comes before this check, so on dev-test neither hunk of this patch
> > can be reached, and extending is rejected as well.
> >
> > You mentioned that SQLite extends the file via truncate during the
> > commit phase. If so, ab95d49c8188 breaks it and should be replaced by
> > this patch. If not, this patch is not needed. Which one should we keep?
>
> Hi Daeho,
>
> Thanks for your reminder.
>
> I feel we'd better keep this one instead of ab95d49c8188 in dev-test, how
> do you think?
>
> Thanks,

As you confirmed SQLite uses the extension path, I agree with you.

Thanks,

>
> >
> > Thanks,
> >
> >>
> >> _______________________________________________
> >> Linux-f2fs-devel mailing list
> >> Linux-f2fs-devel@lists.sourceforge.net
> >> https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
>
