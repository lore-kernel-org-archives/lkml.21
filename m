Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678234;
	b=MxsiCO3+ZknEVp8innRcTtpW3ZvTSaydJIVQbXNBudxMQ6EDnXE0mekG709BanNmslMy
	 zx5aMDDyFVXNJ3Hq2w2L9pFYRWXhB8RohNcDZqkDo72UypZg/Pmgo3N0HTIEBrXU57mqG
	 pTbg0+ZGoWsZXNhNu618BXjQkZJR6TETBtxr05o7JHkB+wy/8Ri9sOijPl41Ujp8mBKFB
	 rERev7LoBkw8lB+3XPZPrVTKQj01lJKQ5WnN9g5wxHHpDxokrykgdkywnj5KmSSw5XBPe
	 4BWtg0xZt8Daz9IAho28se+GyaEl9yslIlxpLMTsIM9AUvDEGgl4CO616WNDq9yufjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=o4QQQKSTMwW7AqmLp6xdc2ZtRdYm0X99xMpfx0FS4tc=;
	b=FocuZTwjj/T+uZtvQc0jsxO98v9Pemk+L3c8+pgrDE4fFpWx8Z+F73XwdEKGBn+bEbb7
	 6o2yTfvnyjHNVb/G71zc4CPtvOJ/a5RsNSwFFVsfK7/NmIGWMw3wYMCQxEpyre+TheBpf
	 jq8NDAPrOzg5+6uGq1StrScRkPkVJpQc0dqfL06owWDW9Rh0BJYUgoTminF6MGKb8bpE5
	 QWqMfpSq8jEw6saUKB757StkGe0GdNJg2pCXMfOAjerA8wMC9HcNkufHs0FTyWMJjOZHG
	 oXo8Mfm9eHnJP7FZislbLK7e5hH2sX3rgiA5NOvXkXN16mqQ7wS2FXiNlalGMNaYNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pqtEFs6j;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D996D606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D996D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pqtEFs6j
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4cd576f2aso28540947b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796678233; x=1797283033; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4QQQKSTMwW7AqmLp6xdc2ZtRdYm0X99xMpfx0FS4tc=;
        b=pqtEFs6jCfrPpfKxLgzk3DirsSzrf/qZfVCZ0MWIYp89P+jddzv2BDI2nZ2zuK2MF3
         sz7J4uneV94Ja9998yAvnLoB2UssPmHEWRsqkM6IvpulOE2sCupbP8K+rFbC8t4oDZL0
         HuH+cBoXLWvNwK0DL7dor7Imdh5QoSX/jd7j/MGMnzGkjLJ+q3XExNtt3QFEZzDz/JiR
         RUW0DlM62efGJAADkh0noa+gv02EtRGPuCstPpx+tUoBdS5+vkAu17JiUL5Uu2o9s//L
         6WpV+syNY/EE6pXeunUekOU1TXsTgz5BKqDFHDEHYMwCp2BliW5B0dBp9qW2UDrJ+0Z3
         i1uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678233; x=1797283033;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=o4QQQKSTMwW7AqmLp6xdc2ZtRdYm0X99xMpfx0FS4tc=;
        b=G3ZCrxWDcob7izIt+vAt6EhvS/BtG+cGxoNZbEDvC1OqepE/RlaojGkgsyqJ7Zw9Kz
         6upVPhxF4dNja9LGBG2jDxez020Qj1KbPyH5kQ6Bp7PMGSiHkzLXmi3B/fuiNnNG5Gq6
         EsV6qBK8LIs38vK4Xlr9NauJvalhw8eg4OqEG9V37Pu89H5bdDlFdcAjA7iNpl4y1+J2
         JHPrhPnPbsWXUCLYSmuprYYW98lsPy7klbz99L5pi0gILZ8u77u0+d/tpymYAcMH8aJW
         DkbUAa1YBH85NSMMz1X4pARdEkTMQ+hALL5l7DbDEWqvapJIliUN+/xqRMqccXPHoBgd
         8iPw==
X-Forwarded-Encrypted: i=1; AL+hErGA7KFpLP87Eh2dDI8AyAvtxNiujAdvFS6u0qPDqIRWx0ysokXM9RvTg5B6clExO5OROTU6Qrb3flgDLTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvmm7dQ7qVBDLGLVRdjAWuNK6cq/hr4ZQhTVdxKYAI1QAJ3oQN
	ZdYiWo6QhS8nJPyrexyZ0HHkIwV+etAQz0thZYfM48u5qFx+4RFqHYwj20rQbJ+oA4Y=
X-Gm-Gg: AZFdTZfn8D5KAru6V6JvYvx7Qh12O5XcQMorXZ4sgfUAq1FwBK1np6VA5GDjsYc1Bjv
	2OhOIgJsUhcKWvOOa87B3N2WNTdM/A5Y8UwyvAtJENO89Sbmw1552mr36HYOkXInt/QNcQYUngq
	r6DgIXFZULvD7YfbCSC+TkxwvamnZcJJsRl7RlpGUMJYr88R+fN7GC8XJ3IK774SdloRfBdOmBl
	cnHA3ugNa1b1RLjEslYZevw0BFhGJ5FDXWBOqNaGVDR5ZVewjIMtZIWP82csDnhc5iC8SyLAlmR
	BwaWWPTGGJ8RmcPsX65E0J8zDSgFqHEenPDnxEwAOO0qifCs129nIPPN+Mbnfy2nY7QQ7Lmdks7
	6FyG1LAHCRHj1MxkSsZyYBzz3ZoP+oJ43b8LYV7XxEP9cZgQBrZ4LSCvy6e8N3FytD9rEBy5F5s
	1st61csrb+0DXyrAa8OU5k0aoeWYTAiEoo9/WkKgNegBq/YmKbYpTl8QXH8iY1WDXsvF7dEMxTz
	uwfXQ/CGUj5JfSeDGRBuf4kKGYjGcra7xuRA7F71dC1lF27AGYnv4nCzAxIugOgAfXiCAWXVJzi
	5CCoKvOZrmvbzANpvkEzfGL95ZNdRJFANSSlI01JlqJgn0FeTM61Sq4l/W0KPh88Iz7KYswJiYv
	vHoUxKMcmWjcWDMO7XNWsadW905amylrJtGdCLN8Hcu4sg87QsqlCTlcibjz0SmIEMKPV25O3/E
	XnNPvY6SL++3N642nlwHQ=
X-Received: by 2002:a05:690c:4806:b0:8b4:ccfc:e3a0 with SMTP id 00721157ae682-8b660d4c7fdmr49677887b3.33.1796678232672;
        Mon, 07 Dec 2026 13:17:12 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm51079487b3.10.2026.12.07.13.17.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:17:11 -0800 (PST)
Message-ID: <de73f639403abb6a2923c7027f6f135c77f0397a.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: reject b-tree node sizes other than 512 bytes
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Mar Dominguez <mar@talkjune.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 13:17:10 -0800
In-Reply-To: <cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@talkjune.com>
References: <cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HWj@talkjune.com>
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

On Fri, 2026-12-04 at 22:21 +0000, Mar Dominguez wrote:
> HFS b-tree nodes are always 512 bytes.=C2=A0 Inside Macintosh: Files says
> the nodes of a B*-tree file are "512 bytes long", and TN1150 says "In
> an HFS B-tree, nodes always have a fixed size of 512 bytes".=C2=A0 But
> hfs_btree_open() only checks that the node size in the header node is
> a power of two, so it accepts any node size from 1 byte to 32 KiB.
>=20
> hfs_bnode_write(), hfs_bnode_clear(), hfs_bnode_copy() and
> hfs_bnode_move() only use a node's first page.=C2=A0 On a crafted image
> whose catalog or extents tree has nodes larger than PAGE_SIZE, a
> change
> to that tree can write up to 28 KiB past that page (with 4 KiB
> pages).

Thanks for the v2. This is much simpler than walking the pages of
larger nodes, and it matches what the specification says.

I tested it on hfs/for-next (a2c27efbbd43) with a KASAN build in
QEMU. I took a fresh mkfs.hfs volume and rewrote its catalog tree
with 1024, 8192 and 32768-byte nodes, keeping the records and moving
the offset tables to the new node end, so that fsck.hfs reports these
images as OK. I also made images where only the node_size field of the
header record was changed (256, 2048, 8192, 32768).

Without the patch, the 8 KiB and 32 KiB images mount, but the first
mkdir writes the root leaf's offset table outside node->page[0]. After
umount the catalog is broken: the remount fails with "get root inode
failed" and fsck.hfs reports "Invalid node structure". KASAN does not
catch it, because the write lands in another, allocated page, so it
is silent memory corruption.

With the patch, all of these images are refused at mount with
"hfs: invalid node size N", and a 512-byte volume still works: mkdir,
rmdir, remount and fsck.hfs are all fine.

>=20
> Reject any node size other than 512 bytes when the catalog or extents
> tree is opened, and log it.=C2=A0 A 512-byte node never crosses a page
> boundary, so the write helpers stay within node->page[0].
>=20
> Found and written with an LLM coding assistant.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Mar Dominguez <mar@talkjune.com>
> ---
> Changes in v2:
> - Accept only 512-byte nodes, as Inside Macintosh and TN1150 define
> =C2=A0 them for HFS (thanks, Slava), instead of making the write helpers
> =C2=A0 walk the pages of larger nodes.=C2=A0 This replaces v1 patches 1 a=
nd 2.
> - Drop the KUnit patch: its cases were for nodes larger than a page.
> - Link to v1:
> https://lore.kernel.org/linux-fsdevel/MNEd8Lar2cPfPtaOkVL2PispJ3ysmgFipjn=
u@talkjune.com/
>=20
> Tested with an x86_64 KASAN build with CONFIG_DEBUG_VM under QEMU on
> hfs/for-next: volumes whose catalog tree has 256-byte, 8 KiB or 32
> KiB
> nodes are now refused at mount ("hfs: invalid node size ..."), and a
> volume made with hformat (512-byte nodes) mounts, and mkdir and rmdir
> work on it as before.=C2=A0 The patch also applies to mainline.
>=20
> =C2=A0fs/hfs/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 5 +++--
> =C2=A0include/linux/hfs_common.h | 1 +
> =C2=A02 files changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfs/btree.c b/fs/hfs/btree.c
> index f07038403..21ab54585 100644
> --- a/fs/hfs/btree.c
> +++ b/fs/hfs/btree.c
> @@ -11,7 +11,6 @@
> =C2=A0
> =C2=A0#include <linux/pagemap.h>
> =C2=A0#include <linux/slab.h>
> -#include <linux/log2.h>
> =C2=A0
> =C2=A0#include "btree.h"
> =C2=A0
> @@ -229,8 +228,10 @@ struct hfs_btree *hfs_btree_open(struct
> super_block *sb, u32 id, btree_keycmp ke
> =C2=A0	tree->depth =3D be16_to_cpu(head->depth);
> =C2=A0
> =C2=A0	size =3D tree->node_size;
> -	if (!is_power_of_2(size))
> +	if (size !=3D HFS_BTREE_NODE_SIZE) {
> +		pr_err("invalid node size %u\n", size);

It would be good if the message said which tree has the bad node size.
HFS+ already has a helper for this: hfs_btree_name() in
fs/hfsplus/btree.c, added by commit 8ad2c6a36ac4 ("hfsplus: validate
b-tree node 0 bitmap at mount time"). HFS has no such helper. The
bitmap corruption warning in hfs_btree_open() open-codes
"id =3D=3D HFS_EXT_CNID ? "extents" : "catalog"" instead.

HFS and HFS+ use the same CNIDs for the extents and catalog trees, so
hfs_btree_name() could move to include/linux/hfs_common.h as a static
inline function and be used by both drivers. Then the message could be:

        pr_err("(%s): %s (cnid 0x%x) has invalid node size %u\n",
               sb->s_id, hfs_btree_name(id), id, size);

and the bitmap warning in fs/hfs/btree.c could use it too. To keep this
fix small for stable, I'd suggest doing that as a separate follow-up
patch rather than in this one.

As a separate follow-up (not for this stable fix): pages_per_bnode
is now always 1 for HFS, so the loops over multiple pages in
hfs_bnode_read(), __hfs_bnode_create(), hfs_bnode_free() and the map
page walker in btree.c could be simplified later.

> =C2=A0		goto fail_folio;
> +	}
> =C2=A0	if (!tree->node_count)
> =C2=A0		goto fail_folio;
> =C2=A0	switch (id) {
> diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
> index eb119a1c5..7260bda49 100644
> --- a/include/linux/hfs_common.h
> +++ b/include/linux/hfs_common.h
> @@ -532,6 +532,7 @@ struct hfs_btree_header_rec {
> =C2=A0
> =C2=A0/* HFS BTree misc info */
> =C2=A0#define HFS_TREE_HEAD				0
> +#define HFS_BTREE_NODE_SIZE			512	/* The only
> HFS node size */

I think maybe it will be better to use SZ_512 here. What do you think?

So, the patch looks good. I can pick it up as it is. But if you are
ready to polish it slightly, then let me know should I wait the v3 or
pick up the v2 of the patch?

Thanks,
Slava.

> =C2=A0#define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map
> (bitmap) record in Header node */
> =C2=A0#define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map
> record in Map Node */
> =C2=A0
>=20
> base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5
