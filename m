Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278466;
	b=dpjOzufWrmCmD90Emc3YJkklM9r0bnBVQM9zaSDywW3wQUzji1YICxxScph3txIY4G97
	 4n8JeloATDdFTHXnsUMAkoKo+boN+CDzsnSJL6/K7uO16bIFTMemeqJPaZmwp2s2OTFB5
	 govO7B2QNLX4mg82dqgUKT6cftoD8fk31BoOM965xeiDngiuPUfwKeduq3bPdij9c8sam
	 oHmg3cCcU6VZTZ8GzeT8bj2o7JLzuXRYIVko237SqW/daA6hGsmWJIqigBq4pprwfxcnH
	 sCVeQ1Y25V7mQOKgsKMtnEoUVreoKJgFT1Ot5eX9zR2wrhJCHE8/wUsnhGExYmbdMxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=hCeInPB0OH3ZCVf0Lah49AENSeHGbcwzHBHQrsQgI48=;
	b=tt5eNtur/ZBQ0IQfuyk6MUp8ofNvO7VvMqaAguIfK+5Q3JtWV6BM0sfdvEbXVBN8sCOz
	 qgi6eIDgfDW1GuxVDea8hg5ELdXxfuGuTmiYBUj/Pe+/lvyZkkp6/7h9eSyxcrIFhLA6O
	 NZjpTHMjU2pFGfY7e5ep5sp9ovSWRGUiTJtApC5YKA6cOXzsy1qqvcK6RPRvCBK3euAG3
	 MA1HnEo8wmfS2N9R0PnTu/ahO0T2FyU7EU27dNm/DffsFxynQK8pSJRHqfCVRA6d2sRnN
	 +u8msukIhFvpSJN4VArC5sApqcG+QO9exGbeb05g5VY+O30XY7MjTtoV0WKDM9Sn0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="B5p1nh/8";
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0736606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0736606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B5p1nh/8
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-677d35fd1d2so62438d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797278464; x=1797883264; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hCeInPB0OH3ZCVf0Lah49AENSeHGbcwzHBHQrsQgI48=;
        b=B5p1nh/8lOTBS1jzoU3cht2u2tq/Jno+o2s8AgSU35LhR9Q5IyYZckHdQ5qqGIil4j
         /gZUz7YKtVE7re59pDGzWZHPk55bYWlswo3g3RexHh68SAx8nCCLyZZ/oKtAh6/NZd9G
         kK8AXlCaqy/CdhuWH9KSakGC5URyoDXN0ou0FRuxqK0u86G0Bx1I7ryAa0s0OTI386ih
         lR+M/jCdIbu9xMXlURxbVPsmE38CfUCS6LSEZn1Z5tACn0oReknRkkAkOmAWgXBXoo5k
         I2LVI8Gju7Z9aQC/sWLVUBOE5duFMxTjDPinftgEUW9yLYGb0p5yflPQwCnGWIZ1mGGZ
         OohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278464; x=1797883264;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hCeInPB0OH3ZCVf0Lah49AENSeHGbcwzHBHQrsQgI48=;
        b=EjemTm/iARGnwpTe4WsibNBeNIEya2bkZpC/VO9jYt7AC2n7LWdr2y+7p+txdSasBr
         OQDvYUl0Ng/vXV8vmYRowp8ShPgTL5o0Jeiy4PmW+nrqdGWYqJ5LxWUti3avU2W5iilA
         7Djg9CWXGZmcXp3lBUgA7afhdWpOYjTPB4EcmwXcJjTLeUFRJXDot3u6XngFlaNVkxiD
         CXhjrOCzI86ca+JUHNPyqU0dbazdCNEdWaCuBGShVAQUQoetMvfcB4bnaCMNIgM5PMr4
         8d8uaHNSY9vgtEje1EippUga2fBTMmob76gTgPi366VCc3dm9204vd28GqW1SLjSRQpH
         hIRg==
X-Forwarded-Encrypted: i=1; AL+hErEKdLpbdfcWLfuRPTF7EXF5BS4QZMkj7lBhiHiuLtZ0keZ0laSlqIt8ilirKvl+sPrGCW8CqGSAowD+ef0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGId9IrKidEaCjQh7B5aeZM1Lvw26tk8BBEvW/9KzjAfWiwXNc/
	2HOU8Pi6eRbpzqgvGxSVwZbGHz9HxoroYuyOkLiHaPpYpbMoudaMENgV6JOiNLo8fys=
X-Gm-Gg: AZFdTZd0Wn5qjRqBCndlnAUVR9/BKzsLCjrewWNb3s6uuY2uit4Gkbw+5TQGVf/bo3O
	biXvuZ52CBk0QoKLWQB/70h8hhC2dHQZXPz61KqTlMHO/NvayVWS44aJkRgQwyWWgQoLzVjPRdq
	rXcUXtwpEcwquINcF4HPvctl9y5padztF0BugSCGLKwzbyqrWjLLlETXjY+il+YDeS94vlvlu4m
	zPCFwkyS7TdNKKCfO8cMUHGqw7GcRpRBaNJQ3+ONTA53GDlP2l9ayiwoBtifIOezCYbbHrz6bDB
	9LOdVSktFw0flavoSTJ6Gzz146h2MJV9wQDftntjmsfzNy8VQL+yhWzIW2SehvF/e7aLkN8gC6z
	j9oDp3PNE0otEAemQ6mpPSYCa+YfeB7b0Fvk31pAr2Xbr7Jwn486khKDfojVRNDDe8ZHJahH2lO
	6bgezN48cZ+OIV5OIASUD6Lzz652OclvHgYR+3XMqVwYSPNnIFwWyedlib+0/jpElt2ravwChPJ
	V20yjXPKVzI5nPMiFAkEkNEtyvaiLmRuy6aT1hUQ8NJAjbv0JwM+LOMurjXb2eEeeap8o+GK6dS
	eswBmgShzdfJzooJNOfeEkvGpbKQM6fP+BJoxYNWIPS5oxrO+/0HjyDd4ThEX0qacWbI1FcKAc4
	aWMiziMvMYJve9zAV135QKurmqLb9Ctr7XmhHYXvED9BqPMHdvA0oTcLK8k6XB/gz9XXJJZt/7C
	Tk1STRTV5DxdjoxiyIxws=
X-Received: by 2002:a05:690e:11cc:b0:67d:ab75:a921 with SMTP id 956f58d0204a3-68067dc8160mr2727259d50.34.1797278463467;
        Mon, 14 Dec 2026 12:01:03 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6806965d9e8sm3483912d50.10.2026.12.14.12.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:01:02 -0800 (PST)
Message-ID: <d2309ff773f9a544dc462a21b848ad7baa24cf37.camel@dubeyko.com>
Subject: Re: [PATCH v2 2/2] hfs: keep a corrupted volume read-only on remount
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Song jeonghak <thdwjdgkr123@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li	
 <frank.li@vivo.com>, Shardul Bankar <shardul.b@mpiricsoftware.com>, Aditya
 Prakash Srivastava <aditya.ansh182@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com
Date: Mon, 14 Dec 2026 12:01:01 -0800
In-Reply-To: <20261212170915.92524-3-thdwjdgkr123@gmail.com>
References: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
	 <20261212170915.92524-3-thdwjdgkr123@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-13 at 02:09 +0900, Song jeonghak wrote:
> hfs_btree_open() forces the volume read-only when the map record of a
> b-tree is invalid or does not mark the header node (node 0) as used.
> As
> in hfsplus, that decision is only kept in SB_RDONLY and
> hfs_reconfigure() does not check it again, so "mount -o remount,rw"
> makes the volume writable.
>=20
> When the b-tree then needs a new node, the allocator can hand out
> node 0
> while the header node is still hashed. hfs_bnode_create() returns
> that
> node without taking a reference. On a volume with a damaged catalog
> map,
> a mkdir hit the BUG_ON() in hfs_bnode_put() that way:
>=20
> =C2=A0 hfs: new node 0 already hashed?
> =C2=A0 WARNING: fs/hfs/bnode.c:491 at hfs_bnode_create+0xa8/0x2c0
> =C2=A0=C2=A0 hfs_bmap_alloc+0x486/0x4f0
> =C2=A0=C2=A0 hfs_bnode_split+0x4e/0x4c0
> =C2=A0=C2=A0 hfs_brec_insert+0x104/0x4d0
> =C2=A0=C2=A0 hfs_cat_create+0x3dc/0x4a0
> =C2=A0=C2=A0 hfs_mkdir+0x5b/0xd0
> =C2=A0 kernel BUG at fs/hfs/bnode.c:536!
>=20
> Remember the corruption in a new HFS_FLG_CORRUPTED flag and leave the
> volume read-only in hfs_reconfigure() when it is set. Also set it for
> the
> CNID count check in hfs_mdb_get(), so that both mount-time corruption
> checks are handled the same way.
>=20
> Claude (Anthropic) was used for the root cause analysis, the test
> images
> and scripts, and drafting this changelog.
>=20
> Fixes: b4160f6325a8 ("hfs: port HFS+ b-tree bitmap corruption check")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
> ---
> v2: new patch
>=20
> Tested in QEMU (x86_64) on for-next, with an HFS volume of 301 files
> in
> which only the node 0 bit of the catalog or extents map record was
> cleared. Without the patch, "remount,rw" makes both volumes writable
> and
> the catalog one hit the BUG above. With it, both stay read-only after
> "remount,rw" and after a remount following "mount -o ro", the images
> are
> unchanged and all files have the right checksums. An undamaged volume
> can still be remounted read-write and back, and the damaged ones can
> be
> used read-write again after fsck.hfs repaired them.
>=20
> The CNID count path is not tested: hfs_mdb_get() fills the counters
> from
> 32-bit fields, so they cannot exceed U32_MAX at that point.
>=20
> =C2=A0fs/hfs/btree.c=C2=A0 | 1 +
> =C2=A0fs/hfs/hfs_fs.h | 1 +
> =C2=A0fs/hfs/mdb.c=C2=A0=C2=A0=C2=A0 | 1 +
> =C2=A0fs/hfs/super.c=C2=A0 | 4 ++++
> =C2=A04 files changed, 7 insertions(+)
>=20
> diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
> index 21ab54585889..d26ef7f0b82f 100644
> --- a/fs/hfs/btree.c
> +++ b/fs/hfs/btree.c
> @@ -269,6 +269,7 @@ struct hfs_btree *hfs_btree_open(struct
> super_block *sb, u32 id, btree_keycmp ke
> =C2=A0			sb->s_id, id =3D=3D HFS_EXT_CNID ? "extents" :
> "catalog", id);
> =C2=A0		pr_warn("Run fsck.hfs to repair.\n");
> =C2=A0		sb->s_flags |=3D SB_RDONLY;
> +		set_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags);
> =C2=A0	}
> =C2=A0
> =C2=A0	hfs_bnode_put(node);
> diff --git a/fs/hfs/hfs_fs.h b/fs/hfs/hfs_fs.h
> index a07675e29fe6..7f4c53282be6 100644
> --- a/fs/hfs/hfs_fs.h
> +++ b/fs/hfs/hfs_fs.h
> @@ -143,6 +143,7 @@ struct hfs_sb_info {
> =C2=A0#define HFS_FLG_BITMAP_DIRTY	0
> =C2=A0#define HFS_FLG_MDB_DIRTY	1
> =C2=A0#define HFS_FLG_ALT_MDB_DIRTY	2
> +#define HFS_FLG_CORRUPTED	3	/* metadata corruption found
> at mount */
> =C2=A0
> =C2=A0/* bitmap.c */
> =C2=A0extern u32 hfs_vbm_search_free(struct super_block *sb, u32 goal, u3=
2
> *num_bits);
> diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
> index d17d7f9ac4f5..1512515cdebd 100644
> --- a/fs/hfs/mdb.c
> +++ b/fs/hfs/mdb.c
> @@ -238,6 +238,7 @@ int hfs_mdb_get(struct super_block *sb)
> =C2=A0	if (!is_hfs_cnid_counts_valid(sb)) {
> =C2=A0		pr_warn("filesystem possibly corrupted, running
> fsck.hfs is recommended. Mounting read-only.\n");
> =C2=A0		sb->s_flags |=3D SB_RDONLY;
> +		set_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)->flags);
> =C2=A0	}
> =C2=A0
> =C2=A0	/* TRY to get the alternate (backup) MDB. */
> diff --git a/fs/hfs/super.c b/fs/hfs/super.c
> index f4983e39daf5..3aab71023c88 100644
> --- a/fs/hfs/super.c
> +++ b/fs/hfs/super.c
> @@ -135,6 +135,10 @@ static int hfs_reconfigure(struct fs_context
> *fc)
> =C2=A0			pr_warn("filesystem was not cleanly
> unmounted, running fsck.hfs is recommended.=C2=A0 leaving read-only.\n");
> =C2=A0			sb->s_flags |=3D SB_RDONLY;
> =C2=A0			fc->sb_flags |=3D SB_RDONLY;
> +		} else if (test_bit(HFS_FLG_CORRUPTED, &HFS_SB(sb)-
> >flags)) {
> +			pr_warn("filesystem is corrupted, running
> fsck.hfs is recommended.=C2=A0 leaving read-only.\n");
> +			sb->s_flags |=3D SB_RDONLY;
> +			fc->sb_flags |=3D SB_RDONLY;
> =C2=A0		} else if (HFS_SB(sb)->mdb->drAtrb &
> cpu_to_be16(HFS_SB_ATTRIB_SLOCK)) {
> =C2=A0			pr_warn("filesystem is marked locked,
> leaving read-only.\n");
> =C2=A0			sb->s_flags |=3D SB_RDONLY;

I tested it the same way as the HFS+ patch, on top of the current
for-next (a3d51b7e9f42), clearing the node 0 map bit of the catalog and
extents trees:

- Without the patch, "remount,rw" made both volumes writable and
changed the images. With the damaged catalog map, mkdir triggered "new
node 0 already hashed?", the WARNING at fs/hfs/bnode.c:491, and "kernel
BUG at fs/hfs/bnode.c:536!".
- With the patch, both volumes stayed read-only after "remount,rw" and
after "mount -o ro" followed by "remount,rw". The images were unchanged
and all files had the right checksums.
- After fsck.hfs -y, each volume mounted read-write again.

xfstests -g quick on HFS showed the same 11 failures as the baseline
(generic/091 113 263 412 452 563 634 647 729 740 760), and the only
WARNING was the known flush_mdb workqueue one from generic/113.

While testing, I found another issue in hfs_reconfigure(). It isn't
caused by your patch (the base kernel behaves the same way), but you're
already working in this code. Could you look at it, as a separate patch
as a follow-up?

On HFS, a read-write to read-only remount never marks the MDB as
cleanly
unmounted:

  mkfs.hfs img; mount -o loop img /mnt     # mount marks the MDB in use
  mount -o remount,ro /mnt                 # MDB still marked in use
  mount -o remount,rw /mnt
    hfs: filesystem was not cleanly unmounted, running fsck.hfs is
    recommended.  leaving read-only.
  umount /mnt; mount -o loop img /mnt
    hfs: filesystem was not cleanly unmounted, ... Mounting read-only.

fsck.hfs reports the volume as OK, but it stays read-only until it is
repaired.

hfs_mdb_get() clears HFS_SB_ATTRIB_UNMNT and sets
HFS_SB_ATTRIB_INCNSTNT when it mounts the volume read-write.
hfs_reconfigure() has no branch for going from read-write to read-only.
After that remount, hfs_mdb_close() returns early because of
sb_rdonly(), so nothing restores the clean state.

HFS+ had the same problem, and hfsplus_reconfigure() now handles it
with hfsplus_commit_clean_volume_header(). I'd expect the HFS fix to
work the same way:

- On a read-write to read-only remount, set HFS_SB_ATTRIB_UNMNT, clear
  HFS_SB_ATTRIB_INCNSTNT, and write the MDB synchronously.
- On a read-only to read-write remount, mark the MDB in use again, as
  hfs_mdb_get() does.

The HFS_FLG_CORRUPTED flag from this patch would then make sure we
never mark a corrupted volume clean, since such a volume can never be
read-write in the first place.

The patch looks good to me.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
