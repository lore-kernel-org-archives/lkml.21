Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277988;
	b=UfGMur3cyhP4d7tUHjuEJJLkmZKyLfhKNCqZtVYixLEYDVz5EB5SRGAjl8yiHOCd3A7F
	 W8A20LvJRX2/JV5Mj2uX6/9xFeYWamf+P/ABjGu+OL0Xs5I9EbEjLPq7U3FVnN8HIFC2r
	 5nkybmPLNsferDM0arKi/+Js/EhbHojaRMaRtaPqI4THeNIIF1QTn1Gb0vFCbDpnmSEYU
	 dh6E/batQhuGn+ntI0vabKjsFFeyuHbNQxFYNKCQ9KnPq4Hsmle2Y5BZsRG9TBL7gM9rr
	 +nwsHkDptIuz/2FMf5hdAwNis/V6cwrdaBRMiegw1BZOZfTk0sFDqN2P+LOBY1GJ2wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=3xqQ/P9R15nG6nBx+vD9hHrJpqKberN427rfc83qUT8=;
	b=L9O+YYIjf1B3Vzj5q52+07gEENxlwgxb8U3dKWJpldreiW2k9lJlehH5HDtmUW11m/eT
	 zL+9ysxVUCy6CZwV9tf4tjjK6dDiEN9XNqDAy2oJNxRLGa0yDFM4PirEG8DXf97edfKss
	 4PLutbhFlfa4TmtQbwprynZ8wuksgIXuPNt/FbkegBf4T45YkLDkIc8/HInPWMpFIYeAH
	 vlnmQS4rTrxEWuv5fbrKV0umyjw7M3sshKEhZqyhbrDL03nCnQHmMEkT1kDHEKJcGEhTV
	 vSWqekJj0eQxWy7AcUoQ16W7PDgzxKrIgVS/aXpoQZJ8ma4b5jsK3o/l1+jv1WHRS5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E2Z8cvZO;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A083606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A083606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E2Z8cvZO
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d543b6b6so25025367b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:53:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797277987; x=1797882787; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3xqQ/P9R15nG6nBx+vD9hHrJpqKberN427rfc83qUT8=;
        b=E2Z8cvZOLEB3bgz+Lh/YMngqeUZG3TJybvugF3pzbukath6OCvIgln4UqnJnrCLPgQ
         zkF4GIqjafPnDWNYb//N41/osuqLA8RK3rklrkYrT2A7bm7As+Bfgtx9iwgINi/FFDGr
         Q4OqwsuMHg0qyMZE+HwaL3peW26ahEqu3JPesgMFZWDhLBFrtZDaVYGPtFnwwhxY8x93
         bZe/y438Q3dMEUsFpFc5wY2lY/8A3Ig/5op/825/nI4Ny7ZoZEpP3qL7G8DLUtA4kI9X
         QmoVh/ZTd3QD7YINWOvUI92tKuRekinL+tZ5kqEM0COkTap76/eF4urawxrMkVhZhtGw
         8SUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277987; x=1797882787;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3xqQ/P9R15nG6nBx+vD9hHrJpqKberN427rfc83qUT8=;
        b=JSbLxiTt+W+EOpLVD/lQHI52SkUq7TDmb+bDUrnImZp40hVlAKGNCMMmqXkmoIi0nF
         SXfHPUYSd7OsW3s6r7D0UXwPo6GZK9LcG6rfrG68SBnibaJUz6QIhKD9SIrTrvCUuXEH
         rGQgUI7vCp8ZEeDe6ouPr4acdgjKjNXjFRuELQ8SAdItY3OnrJQSJZsE0LB/Oj6N9c6E
         ZiyfRHW7qaAuJ1VpZb7U2YhEVQS8TWmUzrAK9fKO0qVVPnE8Jopru88cDa45jRc/a4If
         rTn0IkTgC3fOffbnHNHdX3bSGoJszFkjKDvJmqFCCUtM0aKSJuEffh3R67Q31+8JcWfq
         Q2vw==
X-Forwarded-Encrypted: i=1; AL+hErFripAQS4u+LjVKUVOx1dQ7W2R16Nhavs8raQ/KCozO0jpDrkup8QXixYVIV7puJgt+JV97yunGKYyz/nA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0/SiRfEM/wdtF8nlZxfzrC1Pvunf878D4OjQVasPBzbPJy3Cf
	D9/YDD5QGR3V5RX3Bm4lR/JdySHHjCwKdegw28yG7idPlXDDj9M1bFIzCMTV8NqRLx8=
X-Gm-Gg: AZFdTZeLvmbsJW//ezK8PDHwrSwz046m50b237eS35zUz92ymTZLdIzc0A9Rnpmvmmy
	ezCnbzVhmnKbiYAFm6ishJBVr1dtjziZh3//IMUBxHDLWtSXgLMtrbF77JS8VQl1Bdzh1s4Tv8o
	dpOLGSkBd3/udS4Z4Vh1sUOXz8l6yjSDjULUlB4Q5DAdTZKha6P1Z+tY6OymlXeiZoOhmiu6C6e
	ZPLo0lqI3Sen55ZsjgvNWGi7lmHoKhVa5vHpxjsOpRtKhwfXu8r0MQIexo6QYKdpeDPRxShuTeh
	NYwl03hoMqSPjjD3aZwqdMxHLHmqhIJemtMKUOheOxmku1ZRXHLLRFdDPx38f3+XnVO/U6D5cJI
	juORqK+S51xGkXkt/BVOJ7+1n0nc5XqHdODqZQrmVeiA6QTAyK9VgtU+i9aP8RXtmpiRFGcojq6
	SEnwO64atcxcl66ukqqA1Cr8wDZce5+XIP97uFRwiqoT8aqg6nrno83YVNFyEENTqPoJSuiKxEI
	CMSeHc+IOriUl+DrB4HIMWnAtghGKDDbi2gIFeywjMK/abPj88vH6X264hAqa/L5rKIcUZGcsH+
	QuzL24RHghbm34J+hVOydwDVM1IDSvnDoL4Vf4waVKyu2mlukSjm9CceqEc9vx0QvMP9k06Lfn+
	vuUiN0dPsu9ugLqRCXt3XGugMdvK4ro8G8gbgb+LKWsiL7nRI3hw/w0OpltBXSRmghFrq1j2n93
	UVB+fLxXvp10yjmNR3dtE=
X-Received: by 2002:a05:690c:385:b0:8b5:6a79:627b with SMTP id 00721157ae682-8b7775ffe53mr30573587b3.25.1797277987030;
        Mon, 14 Dec 2026 11:53:07 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b84bac3sm30037197b3.36.2026.12.14.11.53.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:53:06 -0800 (PST)
Message-ID: <4ab38e459addd46677eef0ad1b91132b5661f8dc.camel@dubeyko.com>
Subject: Re: [PATCH v2 1/2] hfsplus: keep a corrupted volume read-only on
 remount
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Song jeonghak <thdwjdgkr123@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li	
 <frank.li@vivo.com>, Shardul Bankar <shardul.b@mpiricsoftware.com>, Aditya
 Prakash Srivastava <aditya.ansh182@gmail.com>,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com
Date: Mon, 14 Dec 2026 11:53:05 -0800
In-Reply-To: <20261212170915.92524-2-thdwjdgkr123@gmail.com>
References: <20261212170915.92524-1-thdwjdgkr123@gmail.com>
	 <20261212170915.92524-2-thdwjdgkr123@gmail.com>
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
> Since commit 8ad2c6a36ac4 ("hfsplus: validate b-tree node 0 bitmap at
> mount time"), hfs_btree_open() forces the volume read-only when the
> map
> record of a b-tree is invalid or does not mark the header node (node
> 0)
> as used.
>=20
> That decision is only kept in SB_RDONLY. On "mount -o remount,rw",
> reconfigure_super() replaces SB_RDONLY with the value in fc-
> >sb_flags,
> and hfsplus_reconfigure() does not know about the corruption, so the
> volume becomes writable. When the b-tree then needs a new node, the
> allocator can hand out node 0 while the header node is still hashed,
> as
> with the syzbot reproducer:
>=20
> =C2=A0 hfsplus: new node 0 already hashed?
> =C2=A0 WARNING: fs/hfsplus/bnode.c:642 at hfsplus_bnode_create+0xa8/0x2d0
> =C2=A0=C2=A0 hfsplus_bmap_alloc+0x45d/0x4b0
> =C2=A0=C2=A0 hfs_bnode_split+0x4e/0x4c0
> =C2=A0=C2=A0 hfsplus_brec_insert+0x104/0x500
> =C2=A0=C2=A0 hfsplus_create_cat+0x212/0x6b0
> =C2=A0=C2=A0 hfsplus_mknod+0xea/0x1f0
>=20
> Remember the corruption in a new HFSPLUS_SB_CORRUPTED flag and leave
> the
> volume read-only in hfsplus_reconfigure() when it is set. Check it
> before
> the force option, which only skips the checks for locked and
> journaled
> volumes.
>=20
> Claude (Anthropic) was used for the root cause analysis, the test
> images
> and scripts, and drafting this changelog.
>=20
> Fixes: 8ad2c6a36ac4 ("hfsplus: validate b-tree node 0 bitmap at mount
> time")
> Reported-by: syzbot+2bf21610eea63cb2ce93@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D2bf21610eea63cb2ce93
> Signed-off-by: Song jeonghak <thdwjdgkr123@gmail.com>
> ---
> v2:
> - rename HFSPLUS_SB_BAD_BTREE_MAP to HFSPLUS_SB_CORRUPTED and make
> the
> =C2=A0 message in hfsplus_reconfigure() generic
> - shorten the commit message and move the test details here
>=20
> Tested in QEMU (x86_64) on for-next, with a volume of 301 files in
> which
> only the node 0 bit of the catalog, extents or attributes map record
> was
> cleared. Without the patch, "remount,rw" makes the volume writable.
> With
> it, the volume stays read-only after "remount,rw", "remount,rw,force"
> and a remount following "mount -o ro", the image is unchanged and all
> files have the right checksums. The warning only showed up with the
> damaged catalog map. An undamaged volume can still be remounted
> read-write and back, and fsck.hfsplus reports it as OK.
>=20
> for-next rejects the syzbot image at mount since d4821af67733
> ("hfsplus:
> reject special files larger than their allocation at mount"), so I
> ran
> the syzbot reproducer with v1 ported to next-20261130: the warning
> showed
> up in 3 of 3 runs without the change and in 0 of 5 with it. The trace
> above is from those runs. Compared to v1, the code only differs in
> the
> flag name, its comment and the message.
>=20
> =C2=A0fs/hfsplus/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 1 +
> =C2=A0fs/hfsplus/hfsplus_fs.h | 1 +
> =C2=A0fs/hfsplus/super.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 4 ++++
> =C2=A03 files changed, 6 insertions(+)
>=20
> diff --git a/fs/hfsplus/btree.c b/fs/hfsplus/btree.c
> index 0a9b32d5c5bf..3c6f185adc76 100644
> --- a/fs/hfsplus/btree.c
> +++ b/fs/hfsplus/btree.c
> @@ -412,6 +412,7 @@ struct hfs_btree *hfs_btree_open(struct
> super_block *sb, u32 id)
> =C2=A0				sb->s_id, hfs_btree_name(id), id);
> =C2=A0		pr_warn("Run fsck.hfsplus to repair.\n");
> =C2=A0		sb->s_flags |=3D SB_RDONLY;
> +		set_bit(HFSPLUS_SB_CORRUPTED, &HFSPLUS_SB(sb)-
> >flags);
> =C2=A0	}
> =C2=A0
> =C2=A0	hfs_bnode_put(node);
> diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
> index dd8f7179431a..db9ea81f6f89 100644
> --- a/fs/hfsplus/hfsplus_fs.h
> +++ b/fs/hfsplus/hfsplus_fs.h
> @@ -187,6 +187,7 @@ struct hfsplus_sb_info {
> =C2=A0#define HFSPLUS_SB_NOBARRIER	5
> =C2=A0#define HFSPLUS_SB_UID		6
> =C2=A0#define HFSPLUS_SB_GID		7
> +#define HFSPLUS_SB_CORRUPTED	8	/* metadata corruption found
> at mount */
> =C2=A0
> =C2=A0static inline struct hfsplus_sb_info *HFSPLUS_SB(struct super_block
> *sb)
> =C2=A0{
> diff --git a/fs/hfsplus/super.c b/fs/hfsplus/super.c
> index 71ca14cef3c4..895b317f22cd 100644
> --- a/fs/hfsplus/super.c
> +++ b/fs/hfsplus/super.c
> @@ -566,6 +566,10 @@ static int hfsplus_reconfigure(struct fs_context
> *fc)
> =C2=A0		pr_warn("filesystem was not cleanly unmounted,
> running fsck.hfsplus is recommended.=C2=A0 leaving read-only.\n");
> =C2=A0		sb->s_flags |=3D SB_RDONLY;
> =C2=A0		fc->sb_flags |=3D SB_RDONLY;
> +	} else if (test_bit(HFSPLUS_SB_CORRUPTED, &sbi->flags)) {
> +		pr_warn("filesystem is corrupted, running
> fsck.hfsplus is recommended.=C2=A0 leaving read-only.\n");
> +		sb->s_flags |=3D SB_RDONLY;
> +		fc->sb_flags |=3D SB_RDONLY;
> =C2=A0	} else if (test_bit(HFSPLUS_SB_FORCE, &sbi->flags)) {
> =C2=A0		/* nothing */
> =C2=A0	} else if (vhdr->attributes &

I applied the patch on top of the current for-next (a3d51b7e9f42) and
tested it in a KASAN/lockdep VM. I cleared the node 0 map bit of the
catalog, extents and attributes trees in turn:

- Without the patch, "remount,rw" made each volume writable and changed
  the image. With the damaged catalog map, mkdir triggered "new node 0
  already hashed?" and the WARNING at fs/hfsplus/bnode.c:642.
- With the patch, the volume stayed read-only after "remount,rw",
  "remount,rw,force", and "mount -o ro" followed by "remount,rw". The
  image was unchanged.
- After fsck.hfsplus -y, each volume mounted read-write again.
- A clean volume could still go ro and back to rw.

xfstests -g quick on HFS+ showed the same 8 failures as the baseline
(generic/091 193 263 294 563 634 740 760), and there were no new
KASAN/lockdep reports.

The patch looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
