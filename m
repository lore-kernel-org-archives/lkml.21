Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797725177;
	b=lQSFk07LQmZxvSkVIVYwR7gGzRUUeI9ggUdYwsERvWZxK5VV8TFIm70QoJI/5Oq0K424
	 s6eaSnOg4o4YhPxWFXLKZDDdUJ7oO+o44Qnw5IG6U/ZyYpHoDQl8XpFJ2YBVAqODqpyI/
	 PoJ0XeFaN3FhD0MrCYyPbkP4bxVNtU1gv3726v9bUM8cnk1hbFHVJCpY7Q9VSXRh2np4z
	 4ai9CpY4l65FlEdKn9s3ya7MCgQwjzrvFAk8GZDbVUiHSW3pK+5hMkvENsrKbV1tk194Y
	 4pK8zX+FRXb5RKj4/CcqEHtE7pz6bvPIgTM8lLFtNYjfsF3D17ZtyAAUZBNvfZ+5Bdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
	b=GEqE44B/WrFRpyxjljRP8oa2G3qPbEtcv6i4VDXATrf/ft1VynojTXsHz4cnuNdX7Qn8
	 45O311svWMf9hpltOJDOjfY3fNABB6EcghCR6OsV+w8CeK+2o6Cuvl87tZYU2moJ7qLTW
	 edIpDABZZF1fp/z3G6JOTkQNT3+NS4ScAkJu9VY7HELv4ukbUMA9IWBvfrYKclTHA1lql
	 q0JmTvKyrRLqhn3501VosjwvPBcKYpPOGLqQxAP+E8L0CFA3pfwyKUr0IUGQg0N/nwFGN
	 D7QDZlxfiexvwi4GqFzcKQKf9WWR1+aa7oe4IO91qod3omKItf+ccybio6DQSsA+qiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T9FP/QiJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC9606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AC9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9FP/QiJ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3980699a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:06:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797725175; cv=none;
        d=google.com; s=arc-20260327;
        b=UwYOFSAhFA/zCrdi+lmft5Ghobw2FxldsZ6DGXj3/sTLzSRGx5kio4spH/WMFir4Lg
         tC5FG6bQ6sLw7EL2jwsbodHsTrwkDnTNkegL4/s5cH252gtwr0L9Fcx2UBr8bHgu/kCq
         srgAb4HR/3BFO63NMh9T3mBUCs+gYkz0fihdy++9mcJFDjOcjKkIS50M5K8pb7SL8SEx
         NDqNA+Vd23/RBvshOHg9B1P821jE7AbnoCadarFzyfb6vfbROUngTaJLKOF9WKDsu94a
         zzPiTl0hyuV7yhn2xyQqB4vYZQR8ens2tPL2bTB88WxHii4MaMn6WSnGZmvh6eXPUOMu
         BGEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
        fh=nnfD+rm8wFsP+pyAe6FtCjgcuDTpMhr8KlKkkXFri7E=;
        b=iJOcldT6bJCn1BQ8FY8j1CDz1Ewb62AW6a/2fN16djQuiooH7kZUXQr9KHkvqqI7rR
         45UQcSIa7SW69M+6ETtNpMEgyZ/Cf2Q8fVzvVoPuGFJOVjhWUZfHxni3r91pfO3xvxtL
         2rm4YPCHW75PbPS7F3Mi8Y2AnGYSPv1e9aXFcZNyUqE+703DBUbaMU0JoMfKHG3KVYbA
         hBCWNkGKe3s6dKeIce/gkhy3xOSDeaX2PKs8Y2otDxC8Z10jlw+Oqj0TUAm5W5A8Em5t
         mQo1iWXmRhMn3HCiPiXIbhIU07QTjPeUA8XuPV3CPHNtIHmzOihttKwcDL0U2uFnf+SQ
         cAlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797725175; x=1798329975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
        b=T9FP/QiJFvtetnRkxUSB4DkDiD+AsBVTECFoK+scAymLSVxoPPMDm5oQXY2M2GKdmp
         CEYYuBaKAFHlQAERT4oApYGR+fP6If2nvyaAUBTLEorjiHmC3zm3MBHnL0XxaXaeQArW
         D7n259E22YSM3mlDNhP7lsdlo1cTVs6MfhDL5r2lTCSOR0pjN7ebfMT3EZA8V1FTAEIT
         5dcI0R2W6iYUzIqZ3Bx5CBx9S/T9viAlTt7krgG7p8mCfVisyZ87FFuilasDxD/HzcpG
         azM/+R2ucAiujFeH14+tsAP9fSMbQvdt8RQcWxbJS3W9E9tc8XHx9DxE8DzcnZsrDtE2
         rFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797725175; x=1798329975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
        b=jn2qx9liCP3LAoEVd/BpdUc6p+8n+HYZQB7WlC+wMeYOM/OizjDAUqUj++GP99ZGCm
         U+KsBteHv2PDbQeCh4oqJ9kBq9ZUk5pwRD0JUEXf0Pb9vVsR0GBxDSYe023o2a+diWRr
         tZKE/0lDh+ylNocQRQAvqJpEh8eWDJvTITC6rZcpMnNmvlEYa18iMdUonvs9VClYvYA9
         MZAIkkr4/OgKV8UX0W+A/Is12zUKz+APbEJEFfbgy0weVMAItjMg+u7HUe0R+pyBefA8
         qvNV3OQDEReAkH+yk2lDzYBRmWigiaCKGBaAqXmfBbeSDrYM2l3fp9wrFwiIUv9ZM+GZ
         PGog==
X-Forwarded-Encrypted: i=1; AL+hErGGqTb11dShYuAjNDmO9PpTV3EZFeWEQBWLD6uz1ta4H7AR8r7BzoPyApBWBmMfpDpN3xanm52nQG1btS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4+B+1PoyvE6tTKCYq3pLPOUodXC8Ya2qofrUxdKUMNtXzSdJV
	vRALgFnb31w6Vs1Na0G7edAblGuh8vrxGkZLO3y57ftCGjJbNpc7wSlla81kfIJnoQiMxL93782
	ahfIAmblbBcowz203UImMHjjSWlRzIXU=
X-Gm-Gg: AZFdTZeHdDflWMxT+QLb08AEuwcJlHo5ye4Vn/v/uSrW8ImAqd1I3BsQY8Wz6mOO57d
	C3TJzP0kviHEGABVaWdRmqGJ6MTPvr7ZhcvCNsCC/4siN3Mv3rWhennoY72G+dJ6nPfxoGH2OiV
	xleQDTI9b4BQu0b0saMaCJZ9myzilygTgyX9vraEcUhAJxDbRTekOqrjHsdzPw81o+MeqPLLndS
	iA6aBiFV5BmmrIRYSDJki7ZKTCwms89YeYey5Qrl+Q/NM8PgRx5UlvdvzcPQa4/6+G4pX9PhFiW
	jzHliOa5RuBbB/D53Airi21MUXaXG9Hm+RPRXp3yU8oMgBJJbLS4WIfYOTKiPs9QbnjmafbX0fU
	eZEYRYzY/Es6E0ElTsOFOYo9XXTzqey2IN00V+sT3FOaetEc9GpRyX3CGe+6olR/CRAmktFOo//
	LM9gJEhDtmvFfGOUc=
X-Received: by 2002:a05:6402:1d48:b0:6c8:726:c3bb with SMTP id
 4fb4d7f45d1cf-6ce6504cf61mr1296981a12.27.1797725175041; Sat, 19 Dec 2026
 16:06:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-8-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-8-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 01:06:03 +0100
X-Gm-Features: Aa3M54p9cplfmtEvJ2yf8pUa4fO_CgxaICos1hAtC1lBojmjF5-kxtl5lNQnKRs
Message-ID: <CAOQ4uxgyOk6ZR+nn-4rByWCwhed-R22r7nFBERJRfzjBS0v8uA@mail.gmail.com>
Subject: Re: [PATCH v8 8/9] ovl: implement containerized syncfs for overlayfs
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> From: Chengguang Xu <charliecgxu@tencent.com>
>
> Now overlayfs can only sync own dirty inodes during syncfs,
> so remove unnecessary sync_filesystem() on upper file system.
>
> With many containers on one upper filesystem, stopping one of them stalls
> until the dirty data of all the others is written.
>
> With fsync=3Drelaxed, which the default selects on most filesystems, take=
 the
> steps of sync_filesystem() for the tracked inodes only.  Do that for
> syncfs(), unmount and a read-only remount, and move the code to sync.c.
>
> In an emulated guest whose disk is throttled to 100 MB/s after a short
> burst, unmounting an overlay with 4 MB of dirty data next to 192 MB of
> other dirty data takes:
>
>               before     after
>     ext4     1896 ms     28 ms
>     xfs      1881 ms     28 ms
>     btrfs    2957 ms     99 ms
>
> The writes of the overlay still queue behind I/O that is already submitte=
d,
> and a sync spends 31 to 55 ms on 10000 tracked inodes that are clean.
>
> A sync now also returns the error of earlier writeback of a tracked inode=
,
> unless the upper filesystem is frozen or read-only.  A read-only remount
> fails if it is the first sync to see such an error.
>
> Upper inodes that have no overlay inode, like whiteouts, are not tracked.
> They rely on sync_fs_and_bdev(), which covers them on ext4, xfs and btrfs=
.
> A sync can also miss pages that a direct read into a shared mapping dirti=
es
> after the last munmap() and close().
>
> Signed-off-by: Chengguang Xu <charliecgxu@tencent.com>
> [josef: everything after the first paragraph]
> Signed-off-by: Josef Bacik <josef@bacik.io>

I am going to need Jan or someone with more writeback background
to review this one.

I can offer one nit below.

> ---
>  Documentation/filesystems/overlayfs.rst |  10 +-
>  fs/overlayfs/overlayfs.h                |   2 +
>  fs/overlayfs/ovl_entry.h                |   3 +
>  fs/overlayfs/params.c                   |  14 +-
>  fs/overlayfs/super.c                    |  39 -----
>  fs/overlayfs/sync.c                     | 216 ++++++++++++++++++++++++
>  6 files changed, 233 insertions(+), 51 deletions(-)
>
> diff --git a/Documentation/filesystems/overlayfs.rst b/Documentation/file=
systems/overlayfs.rst
> index 61d6180c9e3d2..1917d47b1c4f1 100644
> --- a/Documentation/filesystems/overlayfs.rst
> +++ b/Documentation/filesystems/overlayfs.rst
> @@ -840,7 +840,15 @@ Traditionally, syncfs(2) and unmount of an overlay s=
ync the entire upper
>  filesystem, including the dirty data of other overlays that share it.
>  Overlayfs can be told to only write back the files that were modified
>  through the overlay, and then ask the upper filesystem to commit its
> -metadata.
> +metadata and write its block device.
> +
> +In that mode syncfs(2) also returns the error of writeback of such a fil=
e
> +that has failed earlier, like fsync(2) on the file does.  As after fsync=
(2),
> +a file that is opened on the upper filesystem later does not get that er=
ror
> +any more.  A read-only remount of the overlay fails with such an error o=
nce.
> +While the upper filesystem is frozen or read-only, a sync of the overlay=
 does
> +nothing, so the error is only returned once that filesystem is writable =
again.
> +If an error has made it read-only, syncfs(2) fails with EROFS.
>
>  On traditional local filesystems with a single journal (e.g. ext4, xfs),
>  fsync on a file also persists the parent directory changes, because they
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 818d085f35a25..37a810478327b 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -914,6 +914,8 @@ void ovl_untrack_unlinked(struct inode *inode);
>  void ovl_drop_tracked(struct ovl_fs *ofs);
>  long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc);
>  long ovl_free_cached_objects(struct super_block *sb, struct shrink_contr=
ol *sc);
> +int ovl_sync_upper(struct super_block *sb);
> +int ovl_sync_fs(struct super_block *sb, int wait);
>
>  /* vfs fileattr flags read from overlay.protattr xattr to ovl inode */
>  #define OVL_PROT_I_FLAGS_MASK  (S_APPEND | S_IMMUTABLE)
> diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
> index 0446c1afc4410..3d150c846aff3 100644
> --- a/fs/overlayfs/ovl_entry.h
> +++ b/fs/overlayfs/ovl_entry.h
> @@ -97,6 +97,9 @@ struct ovl_fs {
>         /* The inodes that syncfs() and unmount have to write, see sync.c=
 */
>         spinlock_t track_lock;
>         struct list_head tracked;
> +       /* The part of that list that the running sync has taken */
> +       struct list_head sync_todo;
> +       struct list_head sync_done;
>         atomic_long_t nr_tracked;
>         /* Drops clean inodes from the list when memory is needed */
>         struct work_struct release_work;
> diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
> index 9133a2ea1c53c..724a25bfe9789 100644
> --- a/fs/overlayfs/params.c
> +++ b/fs/overlayfs/params.c
> @@ -789,22 +789,14 @@ static int ovl_reconfigure(struct fs_context *fc)
>  {
>         struct super_block *sb =3D fc->root->d_sb;
>         struct ovl_fs *ofs =3D OVL_FS(sb);
> -       struct super_block *upper_sb;
> -       int ret =3D 0;
>
>         if (!(fc->sb_flags & SB_RDONLY) && ovl_force_readonly(ofs))
>                 return -EROFS;
>
> -       if (fc->sb_flags & SB_RDONLY && !sb_rdonly(sb)) {
> -               upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> -               if (ovl_should_sync(ofs)) {
> -                       down_read(&upper_sb->s_umount);
> -                       ret =3D sync_filesystem(upper_sb);
> -                       up_read(&upper_sb->s_umount);
> -               }
> -       }
> +       if (fc->sb_flags & SB_RDONLY && !sb_rdonly(sb) && ovl_should_sync=
(ofs))
> +               return ovl_sync_upper(sb);
>
> -       return ret;
> +       return 0;
>  }
>
>  static const struct fs_context_operations ovl_context_ops =3D {
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 7921c2510bc28..b0a508d812b56 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -267,45 +267,6 @@ static void ovl_put_super(struct super_block *sb)
>         }
>  }
>
> -/* Sync real dirty inodes in upper filesystem (if it exists) */
> -static int ovl_sync_fs(struct super_block *sb, int wait)
> -{
> -       struct ovl_fs *ofs =3D OVL_FS(sb);
> -       struct super_block *upper_sb;
> -       int ret;
> -
> -       ret =3D ovl_sync_status(ofs);
> -
> -       if (ret < 0)
> -               return -EIO;
> -
> -       if (!ret)
> -               return ret;
> -
> -       /*
> -        * Not called for sync(2) call or an emergency sync (SB_I_SKIP_SY=
NC).
> -        * All the super blocks will be iterated, including upper_sb.
> -        *
> -        * If this is a syncfs(2) call, then we do need to call
> -        * sync_filesystem() on upper_sb, but enough if we do it when bei=
ng
> -        * called with wait =3D=3D 1.
> -        */
> -       if (!wait)
> -               return 0;
> -
> -       upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> -
> -       down_read(&upper_sb->s_umount);
> -       ret =3D sync_filesystem(upper_sb);
> -       up_read(&upper_sb->s_umount);
> -
> -       /* syncfs(2) only checks the superblock of the overlay for this *=
/
> -       if (!ret && sb_emergency_ro(upper_sb))
> -               ret =3D -EROFS;
> -
> -       return ret;
> -}
> -
>  /**
>   * ovl_statfs
>   * @dentry: The dentry to query
> diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
> index 8d5c25e4c754f..d204daabc1c72 100644
> --- a/fs/overlayfs/sync.c
> +++ b/fs/overlayfs/sync.c
> @@ -14,8 +14,12 @@
>   *
>   * OVL_TRACKED says that an inode is on the list.  It changes under i_lo=
ck.
>   * ofs->track_lock protects the list and nests inside i_lock.
> + *
> + * A sync walks the inodes by moving them from ofs->sync_todo to ofs->sy=
nc_done.
> + * Those count as part of the list, and are empty when no sync is runnin=
g.
>   */
>
> +#include <linux/blkdev.h>
>  #include <linux/fs.h>
>  #include <linux/list.h>
>  #include <linux/mount.h>
> @@ -247,6 +251,9 @@ static void ovl_release_work(struct work_struct *work=
)
>
>         nr =3D min(nr, atomic_long_read(&ofs->nr_tracked));
>         ovl_release_list(ofs, &ofs->tracked, nr);
> +       /* Reclaim cannot wait until a slow sync gets to the clean inodes=
 */
> +       ovl_release_list(ofs, &ofs->sync_todo, nr);
> +       ovl_release_list(ofs, &ofs->sync_done, nr);
>  }
>
>  long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc)
> @@ -278,6 +285,8 @@ void ovl_track_init(struct ovl_fs *ofs)
>  {
>         spin_lock_init(&ofs->track_lock);
>         INIT_LIST_HEAD(&ofs->tracked);
> +       INIT_LIST_HEAD(&ofs->sync_todo);
> +       INIT_LIST_HEAD(&ofs->sync_done);
>         INIT_WORK(&ofs->release_work, ovl_release_work);
>  }
>
> @@ -303,3 +312,210 @@ void ovl_drop_tracked(struct ovl_fs *ofs)
>                 cond_resched();
>         }
>  }
> +
> +/* Start to write the data of the upper inode */
> +static int ovl_start_inode(struct inode *inode)
> +{
> +       return filemap_fdatawrite(ovl_inode_upper(inode)->i_mapping);
> +}
> +
> +/* Write the upper inode and the data that is dirty by now, without wait=
ing */
> +static int ovl_write_inode(struct inode *inode)
> +{
> +       return writeback_inode(ovl_inode_upper(inode));
> +}
> +
> +/*
> + * Wait for the data of the upper inode, whoever has started to write it=
.
> + * @inode comes off the list first, so a later modification tracks it ag=
ain.
> + * The caller holds its own reference to @inode.
> + *
> + * Writeback of the upper inode that has failed since @inode was tracked=
,
> + * whoever has done it, shows in the wb_err of the mapping.  Unlike AS_E=
IO, that
> + * is not cleared when somebody else checks it.
> + *
> + * btrfs records an error after it has ended writeback.  If that is too =
late for
> + * the look here, the error is reported once the inode is modified again=
.
> + */
> +static int ovl_wait_inode(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +       struct ovl_inode *oi =3D OVL_I(inode);
> +       errseq_t since;
> +       bool tracked;
> +       int err;
> +
> +       spin_lock(&inode->i_lock);
> +       /* A copy, because tracking @inode again takes a new sample */
> +       since =3D oi->wb_err;
> +       tracked =3D ovl_untrack_locked(inode);
> +       spin_unlock(&inode->i_lock);
> +
> +       /* It was just unlinked, or the work item has seen it clean */
> +       if (!tracked)
> +               return 0;
> +
> +       filemap_fdatawait_keep_errors(upper->i_mapping);
> +
> +       spin_lock(&inode->i_lock);
> +       err =3D errseq_check_and_advance(&upper->i_mapping->wb_err, &sinc=
e);
> +       oi->wb_err =3D since;
> +       /*
> +        * An unlink could not untrack @inode while it was off the list, =
so
> +        * this relies on ovl_track_locked() to check the link count agai=
n.
> +        */
> +       if (!ovl_upper_clean(inode))
> +               ovl_track_locked(inode);
> +       spin_unlock(&inode->i_lock);
> +       iput(inode);
> +
> +       return err;
> +}
> +
> +/*
> + * Move each inode that is on @list now to ofs->sync_done, and call @fn =
for it.
> + * An unlink or the work item can untrack an inode at any time.
> + *
> + * An error goes to s_wb_err before the caller drops s_sync_lock, so a s=
yncfs()
> + * that has waited for its turn reports it as well.
> + */
> +static int ovl_walk_tracked(struct super_block *sb, struct list_head *li=
st,
> +                           int (*fn)(struct inode *))
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       struct list_head *todo =3D &ofs->sync_todo;
> +       struct blk_plug plug;
> +       struct inode *inode;
> +       int err, ret =3D 0;
> +
> +       spin_lock(&ofs->track_lock);
> +       list_splice_init(list, todo);
> +       spin_unlock(&ofs->track_lock);
> +
> +       /* Let the writes of small files merge, like the flusher does */
> +       blk_start_plug(&plug);
> +       while ((inode =3D ovl_next_tracked(ofs, todo, &ofs->sync_done))) =
{
> +               err =3D fn(inode);
> +               if (err)
> +                       errseq_set(&sb->s_wb_err, err);
> +               ret =3D ret ?: err;
> +               iput(inode);
> +               if (need_resched()) {
> +                       /* cond_resched() does not unplug */
> +                       blk_finish_plug(&plug);
> +                       cond_resched();
> +                       blk_start_plug(&plug);
> +               }
> +       }
> +       blk_finish_plug(&plug);
> +
> +       return ret;
> +}
> +
> +/*
> + * syncfs(), unmount and a read-only remount with fsync=3Drelaxed: take =
the steps
> + * of sync_filesystem() on @upper_sb, but only write the tracked inodes.
> + *
> + * The caller holds s_umount of @upper_sb.  That keeps a remount out, an=
d keeps
> + * a freeze from going past SB_FREEZE_WRITE.
> + */
> +static int ovl_sync_tracked(struct super_block *sb,
> +                           struct super_block *upper_sb)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       int err, ret;
> +
> +       /*
> +        * SB_FREEZE_WRITE does not count as frozen.  freeze_super() has =
dropped
> +        * s_umount to wait for the writers, and has not written anything=
 yet.
> +        *
> +        * Leave the list as it is.  A freeze succeeds even if writing th=
e data
> +        * of a file fails, and a later sync has to report that.
> +        */
> +       if (sb_rdonly_any(upper_sb) ||
> +           upper_sb->s_writers.frozen =3D=3D SB_FREEZE_COMPLETE)
> +               return 0;
> +
> +       /*
> +        * Syncs take turns, or one would miss the inodes that another ho=
lds.
> +        *
> +        * Only syncfs() can be killed here.  Every sync holds s_umount o=
f the
> +        * overlay, and unmount and remount hold it exclusively.  So they=
 find
> +        * the mutex free, and get it even with a fatal signal pending.
> +        */
> +       ret =3D mutex_lock_killable(&sb->s_sync_lock);
> +       if (ret)
> +               return ret;
> +
> +       /*
> +        * What is tracked after this is left to the next sync.  Only the=
 last
> +        * walk waits, so that the I/O of all inodes overlaps.  It also t=
akes
> +        * every inode off ofs->sync_done.
> +        */
> +       ret =3D ovl_walk_tracked(sb, &ofs->tracked, ovl_start_inode);
> +       err =3D sync_fs_and_bdev(upper_sb, false);
> +       ret =3D ret ?: err;
> +       err =3D ovl_walk_tracked(sb, &ofs->sync_done, ovl_write_inode);
> +       ret =3D ret ?: err;
> +       err =3D ovl_walk_tracked(sb, &ofs->sync_done, ovl_wait_inode);
> +       ret =3D ret ?: err;
> +       mutex_unlock(&sb->s_sync_lock);
> +
> +       /* This also has to cover upper inodes that have no overlay inode=
 */
> +       err =3D sync_fs_and_bdev(upper_sb, true);
> +
> +       return ret ?: err;
> +}
> +
> +/* The caller holds s_umount of the overlay */
> +int ovl_sync_upper(struct super_block *sb)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       struct super_block *upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> +       int ret;
> +
> +       down_read(&upper_sb->s_umount);
> +       if (ovl_should_sync_upper_fs(ofs))
> +               ret =3D sync_filesystem(upper_sb);
> +       else
> +               ret =3D ovl_sync_tracked(sb, upper_sb);
> +       up_read(&upper_sb->s_umount);
> +
> +       return ret;
> +}
> +
> +/* Sync real dirty inodes in upper filesystem (if it exists) */
> +int ovl_sync_fs(struct super_block *sb, int wait)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       struct super_block *upper_sb;
> +       int ret;
> +
> +       ret =3D ovl_sync_status(ofs);
> +
> +       if (ret < 0)
> +               return -EIO;
> +
> +       if (!ret)
> +               return ret;
> +
> +       /*
> +        * Not called for sync(2) call or an emergency sync (SB_I_SKIP_SY=
NC).
> +        * All the super blocks will be iterated, including upper_sb.
> +        *
> +        * If this is a syncfs(2) call, then we do need to sync upper_sb,=
 but
> +        * enough if we do it when being called with wait =3D=3D 1.
> +        */
> +       if (!wait)
> +               return 0;
> +
> +       upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> +
> +       ret =3D ovl_sync_upper(sb);
> +
> +       /* syncfs(2) only checks the superblock of the overlay for this *=
/
> +       if (!ret && sb_emergency_ro(upper_sb))
> +               ret =3D -EROFS;
> +
> +       return ret;
> +}
>

Would have looked nicer if we moved ovl_sync_fs() to sync.c before
this patch. I wouldn't mind if you do it in the patch that adds sync.c
even though the function is not yet related to the tracking at this point.

Thanks,
Amir.
