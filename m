Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683185;
	b=jEOpoK3bwAV44gRHo5e/xRpZ02XF4RrmKMOXdSjbWj5Zg4GI0lMvklsmKR9vnlO1LjIl
	 DwFou3UjPUdPp7cXIngeeak2PTg5TYAnbIag92jB8AZczOZTmPPaXDyBJstdhE/W7kAMq
	 ScenlotYi/r6q2BpMfMTa/BfVA/l7u/ASMVRzZgv4FLGoMiNBYdYJHbJm2B8LFmJ5PQr+
	 eRoMvhHAr9ixCNMIlYDo5qm0evuWWfRaDar5+AEBaPsWCaF1kSs6SOHTxF/GHJNJgnVzZ
	 pvW1dwR1ZZmhnlrhmVt6qJKeZEA53LSVJP+XgiHI/7VrRPx5LvWUljSCd4JIT9gbtGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=T95iDHW78WbH86Jj896mWqU5NWYdfXeYqs8usaw174U=;
	b=U17FYBpG3Tjzeu/k0RsjPQYIk7ZcWa5xtoCbkYLxpM0WHmRXM1QRx/i4nN/Mnux2quNv
	 BzoiTGItLAaHRydKKN/LZCTYOkId8dWGF4Yb6pdfZGMXab0KqyC4QXCdOWp4PX9f01Mhq
	 RAZivLArIbm5lFPYlC3QlAjTduWXB1wbokCejuv22jHC4hLXZxzAVMNBZXwul8NbmfYTm
	 QVYSpI/pVdEtfGDP9MNpqqGcFdOUmvseQTBUX0bu7csW/+9x3zILC15M2YyilsSpiHDk3
	 9ZyXgxTYpHJJtN1oaZ9MDDoLGper9rjmGjJrs24IktaB5N0LFMersyo1hK7SFLRRVhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCttdCZP;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82561606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82561606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCttdCZP
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b6fc6923f7so29376587b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796683183; x=1797287983; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T95iDHW78WbH86Jj896mWqU5NWYdfXeYqs8usaw174U=;
        b=sCttdCZPd60BU9u/GXuJDYxL935cMbVmMDVR0EqnnliuFNZaaj3RchlGNAA22WUOi6
         LU5vO7c5DSuy4OG6OxgKjccW8zutw42axB5tgo6v2IhpqXyt5/EyC9IEpmkwgMX+9WY1
         47DQs3XRUjxWG5/dbKv/Ruwx9MkHO+TG913XSPq52tJZ906bc0n4JDkaDuId33zCRxrs
         3DEVvS3DdnMkWV5rlpCLmOS9kMOOum5UNeoHSz/vFrKtY7mZG8EVSsrEBPdCbUXLg4lS
         CKK2venjurjCO1qiZrgFJY1QDIQhNI/M0d9YyqtUk3RvDOU6zWBM0SuVP1zLeU0PE6Yo
         obUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683183; x=1797287983;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T95iDHW78WbH86Jj896mWqU5NWYdfXeYqs8usaw174U=;
        b=UjbqK+Ff9T8KMJofXwLmU5uUDiQBxVllpW4MKaiKGIkWgMGsyfGUJuKK/m09pU0tQO
         jI6wdxJjjANGKvHOPjKRksHGRCV1Kv6S9aJfLwXQKQE/ByW7m1NnM9Bjv8ZQ2XvwHzWU
         ETq8Ez77p/Xy6iBe1QUSFObvOm0TTxbaLzvQKp6GiRiryULjnjC8uexPfzMAK76S6CxS
         nM+igVnfIuqK49dQcGfQ02DbjWLQbWE7fNm4Nc1+EWF0IIxqmxWNBjwS/mgL0cLG4qnQ
         4fgK7sRUJoDrp0EcppWIczf9idD+1MrfGW9pwXfFvtMu0qNC7vBEs+RZrYfATCLthxg+
         7MLw==
X-Forwarded-Encrypted: i=1; AL+hErHlzgb5aSovT1Pob+AAQiUlrefsJ0vro1giuIsN++ShPFcwxGtLztsNdw2jbbnonSa+nWp5kA3gfip4ZDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3iwozv/Dq8QDCV3q3o/dHZhZ/UtIAWCdT1bZ0s6JH/p4w16Nk
	WjHg+y8SMYdDUysrJyDt8R41igOokdwCaYXpsdbxusNKcNrAhRpBSsoHTDnPIFhcUy0=
X-Gm-Gg: AZFdTZcLXtDSC7wlPbt+vryi7rHTa1O3i6slraUiJXv7VbgES+xpx17QHqwquFv1p+D
	kaWZdGL/0LQ8Y33BOHVE1HHgHZVAEo909ltMM6Kuqy0PtAdUB6+6NmOaT3SPYfzgiidhkwKiYUN
	8HHLYG44OEZH2AeYHfVXIARBcZc+Asyb2PRg4yCCy0Y9mufTIsjBO9TPEP9yC5zdkRffKwDr9K7
	xgrL0GGNZBcol6GnBMHOcGqkbp22PBxZBWbfkcgTjGDsjCtP3og97LP+8FCr167vF26NsbtYwZv
	Ur8Dx1g0+v9pDFy0st/ftwf5130DQc8iqhkuavnrbugsdu5KK3FQAt1IdeuG8WuNXVh0+noJc5r
	yLHVgoMiIHdKFqKvowOyx2ybzy9dqutSm/xdhPGMuvLRtDiUO0UCa/aZsZkpmEoSuL72C63kVUB
	LntnucD+Hsml1JqJhYnqlEIHCgEG7b3E9GF8zB7BwmJj/SfAfzqBEKVmnn3DXL/Fv1ZWMidpEJt
	RPkjj8G6z7Ku1zyjKwnqZzTGIqe41jouHfpGPhR9/vnT2+9UBq+Arl9H7GDDEo2uMX//kHZXxn0
	edK8QYHTHCvsFHaw9qwjca7qsypNsCZHbp0Me9frrUtvjKlkBDTPDGhgLbzww+rQgHUxTVibgTc
	9jat3m3tx28qLYAAB+mD/sqR/UuMQqw2X92Dfc0Fzx/91zzM3SW/G6tpxLY+e0pozC3BktF4vp8
	3tbFj+kkDiPw3zNJEcl4U=
X-Received: by 2002:a05:690c:292:b0:8b4:d2fa:9cf3 with SMTP id 00721157ae682-8b660659486mr57685817b3.17.1796683183187;
        Mon, 07 Dec 2026 14:39:43 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086625dsm52110677b3.14.2026.12.07.14.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:39:42 -0800 (PST)
Message-ID: <1c190a8b3a9ec4a22b4871ed4cb8979257e89ccd.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: add KUnit tests for 512-byte b-tree node operations
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Mar Dominguez <mar@talkjune.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 14:39:41 -0800
In-Reply-To: <tRHvNuoAiBLt3aKUarIP1sTwJoGpSBPJHRtP@talkjune.com>
References: <tRHvNuoAiBLt3aKUarIP1sTwJoGpSBPJHRtP@talkjune.com>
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

On Mon, 2026-12-07 at 20:48 +0000, Mar Dominguez wrote:
> Add a KUnit suite for hfs_bnode_write(), hfs_bnode_clear(),
> hfs_bnode_copy() and hfs_bnode_move() (along with the u8/u16 and read
> helpers) on standard 512-byte HFS b-tree nodes.
>=20
> Because multiple 512-byte HFS nodes share a single page at different
> page_offset values, each test places its node at a non-zero
> page_offset
> and fills the rest of the page with a guard byte, checking after each
> operation that both the node contents match expectations and the
> surrounding regions of the page are untouched.=C2=A0 The suite covers
> normal
> ranges, overlapping and disjoint moves, copies between nodes on
> separate
> pages and on the same page, length clamping at node_size, out-of-
> range
> offsets and zero-length requests.
>=20
> Export the helpers with EXPORT_SYMBOL_IF_KUNIT(), as the existing HFS
> tests do for string.c and inode.c.
>=20
> Found and written with an LLM coding assistant.
>=20
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Mar Dominguez <mar@talkjune.com>
> ---
> Notes:
> Based on hfs/for-next (a2c27efbbd43); applies cleanly on top of
> [PATCH v2] hfs: reject b-tree node sizes other than 512 bytes as
> well.
>=20
> Tested with KUnit on UML with CONFIG_KASAN=3Dy (kunit.py run --
> kunitconfig=3Dfs/hfs
> --kconfig_add CONFIG_KASAN=3Dy 'hfs*'): all 20 tests pass (hfs_string
> 3/3,
> hfs_time 13/13, hfs_bnode 4/4), W=3D1 clean on fs/hfs/.
>=20
> =C2=A0fs/hfs/Makefile=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 2 +-
> =C2=A0fs/hfs/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 10 ++
> =C2=A0fs/hfs/bnode_test.c | 345
> ++++++++++++++++++++++++++++++++++++++++++++
> =C2=A03 files changed, 356 insertions(+), 1 deletion(-)
> =C2=A0create mode 100644 fs/hfs/bnode_test.c
>=20
> diff --git a/fs/hfs/Makefile b/fs/hfs/Makefile
> index be68c5305..c19138944 100644
> --- a/fs/hfs/Makefile
> +++ b/fs/hfs/Makefile
> @@ -10,4 +10,4 @@ hfs-objs :=3D bitmap.o bfind.o bnode.o brec.o btree.o
> \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
part_tbl.o string.o super.o sysdep.o trans.o
> =C2=A0
> =C2=A0# KUnit tests
> -obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o
> +obj-$(CONFIG_HFS_KUNIT_TEST) +=3D string_test.o hfs_time_test.o
> bnode_test.o

Could you name it hfs_bnode_test.c? That matches hfs_time_test.o and
the hfsplus_*_test.o tests, and the module name would not clash if HFS+
adds its own bnode test later.

> diff --git a/fs/hfs/bnode.c b/fs/hfs/bnode.c
> index ec1b0189a..1d84e0809 100644
> --- a/fs/hfs/bnode.c
> +++ b/fs/hfs/bnode.c
> @@ -12,6 +12,7 @@
> =C2=A0#include <linux/pagemap.h>
> =C2=A0#include <linux/slab.h>
> =C2=A0#include <linux/swap.h>
> +#include <kunit/visibility.h>
> =C2=A0
> =C2=A0#include "btree.h"
> =C2=A0
> @@ -54,6 +55,7 @@ void hfs_bnode_read(struct hfs_bnode *node, void
> *buf, u32 off, u32 len)
> =C2=A0		off =3D 0; /* page offset only applies to the first
> page */
> =C2=A0	}
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read);
> =C2=A0
> =C2=A0u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off)
> =C2=A0{
> @@ -62,6 +64,7 @@ u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32
> off)
> =C2=A0	hfs_bnode_read(node, &data, off, 2);
> =C2=A0	return be16_to_cpu(data);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u16);
> =C2=A0
> =C2=A0u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
> =C2=A0{
> @@ -70,6 +73,7 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	hfs_bnode_read(node, &data, off, 1);
> =C2=A0	return data;
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_read_u8);
> =C2=A0
> =C2=A0void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
> =C2=A0{
> @@ -116,6 +120,7 @@ void hfs_bnode_write(struct hfs_bnode *node, void
> *buf, u32 off, u32 len)
> =C2=A0	memcpy_to_page(page, off, buf, len);
> =C2=A0	set_page_dirty(page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write);
> =C2=A0
> =C2=A0void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)
> =C2=A0{
> @@ -123,12 +128,14 @@ void hfs_bnode_write_u16(struct hfs_bnode
> *node, u32 off, u16 data)
> =C2=A0	// optimize later...
> =C2=A0	hfs_bnode_write(node, &v, off, 2);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u16);
> =C2=A0
> =C2=A0void hfs_bnode_write_u8(struct hfs_bnode *node, u32 off, u8 data)
> =C2=A0{
> =C2=A0	// optimize later...
> =C2=A0	hfs_bnode_write(node, &data, off, 1);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_write_u8);
> =C2=A0
> =C2=A0void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len)
> =C2=A0{
> @@ -154,6 +161,7 @@ void hfs_bnode_clear(struct hfs_bnode *node, u32
> off, u32 len)
> =C2=A0	memzero_page(page, off, len);
> =C2=A0	set_page_dirty(page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_clear);
> =C2=A0
> =C2=A0void hfs_bnode_copy(struct hfs_bnode *dst_node, u32 dst,
> =C2=A0		=C2=A0=C2=A0=C2=A0 struct hfs_bnode *src_node, u32 src, u32 len)
> @@ -175,6 +183,7 @@ void hfs_bnode_copy(struct hfs_bnode *dst_node,
> u32 dst,
> =C2=A0	memcpy_page(dst_page, dst, src_page, src, len);
> =C2=A0	set_page_dirty(dst_page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_copy);
> =C2=A0
> =C2=A0void hfs_bnode_move(struct hfs_bnode *node, u32 dst, u32 src, u32
> len)
> =C2=A0{
> @@ -196,6 +205,7 @@ void hfs_bnode_move(struct hfs_bnode *node, u32
> dst, u32 src, u32 len)
> =C2=A0	kunmap_local(ptr);
> =C2=A0	set_page_dirty(page);
> =C2=A0}
> +EXPORT_SYMBOL_IF_KUNIT(hfs_bnode_move);
> =C2=A0
> =C2=A0void hfs_bnode_dump(struct hfs_bnode *node)
> =C2=A0{
> diff --git a/fs/hfs/bnode_test.c b/fs/hfs/bnode_test.c
> new file mode 100644
> index 000000000..b5253835c
> --- /dev/null
> +++ b/fs/hfs/bnode_test.c
> @@ -0,0 +1,345 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * KUnit tests for HFS b-tree node operations
> + *
> + * HFS b-tree nodes are always 512 bytes and multiple nodes share a
> single
> + * memory page at different page_offset values.=C2=A0 The tests place
> each test
> + * node at a non-zero page_offset and fill the rest of the page with
> a guard
> + * byte, verifying that reads, writes, clears, copies and moves stay
> within
> + * the node's 512-byte slice and leave neighboring regions
> untouched.
> + */

I think that its comment only for one particular test-case. But we can
add more in the future. So, we need to remove this comment or move it
from file's comment.=20

> +
> +#include <kunit/test.h>
> +#include <linux/gfp.h>
> +#include <linux/highmem.h>
> +#include <linux/mm.h>
> +#include <linux/overflow.h>
> +#include <linux/string.h>
> +#include "btree.h"
> +
> +#define TEST_NODE_SIZE		512

When the node size patch is applied, include/linux/hfs_common.h will
have HFS_BTREE_NODE_SIZE. The test could use it instead of its own
constant.

Thanks,
Slava.

> +#define TEST_GUARD_BYTE		0xa5
> +
> +static void hfs_bnode_test_free_page(void *data)
> +{
> +	__free_page(data);
> +}
> +
> +static struct hfs_btree *hfs_bnode_test_tree(struct kunit *test)
> +{
> +	struct hfs_btree *tree;
> +
> +	tree =3D kunit_kzalloc(test, sizeof(*tree), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, tree);
> +	tree->node_size =3D TEST_NODE_SIZE;
> +	tree->pages_per_bnode =3D 1;
> +
> +	return tree;
> +}
> +
> +static struct page *hfs_bnode_test_alloc_page(struct kunit *test)
> +{
> +	struct page *page;
> +	void *p;
> +
> +	page =3D alloc_page(GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, page);
> +	KUNIT_ASSERT_EQ(test, 0,
> +			kunit_add_action_or_reset(test,
> +						=C2=A0
> hfs_bnode_test_free_page,
> +						=C2=A0 page));
> +
> +	p =3D kmap_local_page(page);
> +	memset(p, TEST_GUARD_BYTE, PAGE_SIZE);
> +	kunmap_local(p);
> +
> +	return page;
> +}
> +
> +static struct hfs_bnode *hfs_bnode_test_init_node(struct kunit
> *test,
> +						=C2=A0 struct hfs_btree
> *tree,
> +						=C2=A0 struct page *page,
> +						=C2=A0 unsigned int
> page_offset)
> +{
> +	struct hfs_bnode *node;
> +
> +	KUNIT_ASSERT_LE(test, page_offset + TEST_NODE_SIZE,
> PAGE_SIZE);
> +
> +	node =3D kunit_kzalloc(test, struct_size(node, page, 1),
> GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, node);
> +	node->tree =3D tree;
> +	node->page_offset =3D page_offset;
> +	node->page[0] =3D page;
> +	memzero_page(page, page_offset, TEST_NODE_SIZE);
> +
> +	return node;
> +}
> +
> +/* Offset of the first byte that differs, or @len */
> +static u32 hfs_bnode_test_diff(const u8 *a, const u8 *b, u32 len)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < len; i++)
> +		if (a[i] !=3D b[i])
> +			break;
> +
> +	return i;
> +}
> +
> +static void hfs_bnode_test_check_guard(struct kunit *test, struct
> page *page,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 unsigned int start, unsigned
> int len)
> +{
> +	const u8 *p, *bad;
> +
> +	if (!len)
> +		return;
> +
> +	p =3D kmap_local_page(page);
> +	bad =3D memchr_inv(p + start, TEST_GUARD_BYTE, len);
> +	KUNIT_EXPECT_NULL_MSG(test, bad,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "guard byte modified at page offset
> %td",
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 bad ? bad - p : 0);
> +	kunmap_local(p);
> +}
> +
> +static void hfs_bnode_test_check_node(struct kunit *test,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct hfs_bnode *node,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const u8 *expected)
> +{
> +	u8 buf[TEST_NODE_SIZE];
> +	u32 diff;
> +
> +	memcpy_from_page(buf, node->page[0], node->page_offset,
> TEST_NODE_SIZE);
> +	diff =3D hfs_bnode_test_diff(buf, expected, TEST_NODE_SIZE);
> +	KUNIT_EXPECT_EQ_MSG(test, diff, TEST_NODE_SIZE,
> +			=C2=A0=C2=A0=C2=A0 "node contents differ at offset %u",
> diff);
> +}
> +
> +/* Check node contents and that the rest of the shared page is
> untouched */
> +static void hfs_bnode_test_check(struct kunit *test, struct
> hfs_bnode *node,
> +				 const u8 *expected)
> +{
> +	unsigned int end =3D node->page_offset + TEST_NODE_SIZE;
> +
> +	hfs_bnode_test_check_node(test, node, expected);
> +	hfs_bnode_test_check_guard(test, node->page[0], 0, node-
> >page_offset);
> +	hfs_bnode_test_check_guard(test, node->page[0], end,
> PAGE_SIZE - end);
> +}
> +
> +static u8 *hfs_bnode_test_pattern(struct kunit *test, u32 size, u8
> seed)
> +{
> +	u8 *buf;
> +	u32 i;
> +
> +	buf =3D kunit_kmalloc(test, size, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, buf);
> +	for (i =3D 0; i < size; i++)
> +		buf[i] =3D seed + i * 7 + (i >> 8);
> +
> +	return buf;
> +}
> +
> +static void hfs_bnode_write_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *node;
> +	const struct { u32 off, len; } ranges[] =3D {
> +		{ 0, sizeof(struct hfs_bnode_desc) },
> +		{ 14, 100 },
> +		{ 250, 128 },
> +		{ TEST_NODE_SIZE - 6, 6 },
> +	};
> +	u8 *expected, *data, *buf;
> +	u32 i;
> +
> +	node =3D hfs_bnode_test_init_node(test, tree, page,
> TEST_NODE_SIZE);
> +
> +	expected =3D kunit_kzalloc(test, TEST_NODE_SIZE, GFP_KERNEL);
> +	buf =3D kunit_kzalloc(test, TEST_NODE_SIZE, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, expected);
> +	KUNIT_ASSERT_NOT_NULL(test, buf);
> +	data =3D hfs_bnode_test_pattern(test, TEST_NODE_SIZE, 0x11);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(ranges); i++) {
> +		hfs_bnode_write(node, data, ranges[i].off,
> ranges[i].len);
> +		memcpy(expected + ranges[i].off, data,
> ranges[i].len);
> +
> +		hfs_bnode_read(node, buf, ranges[i].off,
> ranges[i].len);
> +		KUNIT_EXPECT_MEMEQ_MSG(test, buf, data,
> ranges[i].len,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "read back at offset %u",
> ranges[i].off);
> +	}
> +
> +	/* record offset at the end of the node and single-byte
> helper */
> +	hfs_bnode_write_u16(node, TEST_NODE_SIZE - 2, 0x1234);
> +	expected[TEST_NODE_SIZE - 2] =3D 0x12;
> +	expected[TEST_NODE_SIZE - 1] =3D 0x34;
> +	KUNIT_EXPECT_EQ(test, 0x1234,
> +			hfs_bnode_read_u16(node, TEST_NODE_SIZE -
> 2));
> +
> +	hfs_bnode_write_u8(node, 8, 0xab);
> +	expected[8] =3D 0xab;
> +	KUNIT_EXPECT_EQ(test, 0xab, hfs_bnode_read_u8(node, 8));
> +
> +	/* write past the end of the node must clamp and leave guard
> bytes */
> +	hfs_bnode_write(node, data, TEST_NODE_SIZE - 4, 16);
> +	memcpy(expected + TEST_NODE_SIZE - 4, data, 4);
> +
> +	/* out-of-range offset and zero-length writes are no-ops */
> +	hfs_bnode_write(node, data, TEST_NODE_SIZE, 4);
> +	hfs_bnode_write(node, data, 0, 0);
> +
> +	hfs_bnode_test_check(test, node, expected);
> +}
> +
> +static void hfs_bnode_clear_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *node;
> +	u8 *expected;
> +
> +	node =3D hfs_bnode_test_init_node(test, tree, page,
> TEST_NODE_SIZE * 2);
> +	expected =3D hfs_bnode_test_pattern(test, TEST_NODE_SIZE,
> 0x5a);
> +	hfs_bnode_write(node, expected, 0, TEST_NODE_SIZE);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	hfs_bnode_clear(node, 14, 20);
> +	memset(expected + 14, 0, 20);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	/* clear past the end of the node clamps to node_size */
> +	hfs_bnode_clear(node, TEST_NODE_SIZE - 8, 32);
> +	memset(expected + TEST_NODE_SIZE - 8, 0, 8);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	/* out-of-range offset and zero-length clears are no-ops */
> +	hfs_bnode_clear(node, TEST_NODE_SIZE, 8);
> +	hfs_bnode_clear(node, 0, 0);
> +	hfs_bnode_test_check(test, node, expected);
> +
> +	/* what hfs_bnode_put() does for a deleted node */
> +	hfs_bnode_clear(node, 0, TEST_NODE_SIZE);
> +	memset(expected, 0, TEST_NODE_SIZE);
> +	hfs_bnode_test_check(test, node, expected);
> +}
> +
> +static void hfs_bnode_copy_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *src_page =3D hfs_bnode_test_alloc_page(test);
> +	struct page *dst_page =3D hfs_bnode_test_alloc_page(test);
> +	struct page *shared_page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *src, *dst, *shared_a, *shared_b;
> +	const struct { u32 dst, src, len; } copies[] =3D {
> +		{ 14, 20, 100 },
> +		{ TEST_NODE_SIZE - 64, 10, 64 },
> +		{ 3, 5, TEST_NODE_SIZE - 8 },
> +		/* clamped to destination end */
> +		{ TEST_NODE_SIZE - 10, 0, 32 },
> +		/* clamped to source end */
> +		{ 0, TEST_NODE_SIZE - 12, 32 },
> +		/* zero-length no-op */
> +		{ 0, 0, 0 },
> +	};
> +	u8 *data, *expected;
> +	u32 i, eff_len;
> +
> +	src =3D hfs_bnode_test_init_node(test, tree, src_page,
> TEST_NODE_SIZE);
> +	dst =3D hfs_bnode_test_init_node(test, tree, dst_page,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 TEST_NODE_SIZE * 3);
> +
> +	data =3D hfs_bnode_test_pattern(test, TEST_NODE_SIZE, 0x21);
> +	hfs_bnode_write(src, data, 0, TEST_NODE_SIZE);
> +	hfs_bnode_test_check(test, src, data);
> +
> +	expected =3D kunit_kzalloc(test, TEST_NODE_SIZE, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, expected);
> +	for (i =3D 0; i < ARRAY_SIZE(copies); i++) {
> +		hfs_bnode_copy(dst, copies[i].dst, src,
> copies[i].src,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 copies[i].len);
> +		eff_len =3D min(copies[i].len, TEST_NODE_SIZE -
> copies[i].src);
> +		eff_len =3D min(eff_len, TEST_NODE_SIZE -
> copies[i].dst);
> +		if (eff_len)
> +			memcpy(expected + copies[i].dst,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 data + copies[i].src, eff_len);
> +		hfs_bnode_test_check(test, dst, expected);
> +	}
> +	hfs_bnode_test_check(test, src, data);
> +
> +	/* copy between two 512-byte nodes sharing the same page */
> +	shared_a =3D hfs_bnode_test_init_node(test, tree, shared_page,
> +					=C2=A0=C2=A0=C2=A0 TEST_NODE_SIZE);
> +	shared_b =3D hfs_bnode_test_init_node(test, tree, shared_page,
> +					=C2=A0=C2=A0=C2=A0 TEST_NODE_SIZE * 3);
> +	hfs_bnode_write(shared_a, data, 0, TEST_NODE_SIZE);
> +	hfs_bnode_copy(shared_b, 0, shared_a, 0, TEST_NODE_SIZE);
> +
> +	hfs_bnode_test_check_node(test, shared_a, data);
> +	hfs_bnode_test_check_node(test, shared_b, data);
> +	hfs_bnode_test_check_guard(test, shared_page, 0,
> TEST_NODE_SIZE);
> +	hfs_bnode_test_check_guard(test, shared_page, TEST_NODE_SIZE
> * 2,
> +				=C2=A0=C2=A0 TEST_NODE_SIZE);
> +	hfs_bnode_test_check_guard(test, shared_page, TEST_NODE_SIZE
> * 4,
> +				=C2=A0=C2=A0 PAGE_SIZE - TEST_NODE_SIZE * 4);
> +}
> +
> +static void hfs_bnode_move_test(struct kunit *test)
> +{
> +	struct hfs_btree *tree =3D hfs_bnode_test_tree(test);
> +	struct page *page =3D hfs_bnode_test_alloc_page(test);
> +	struct hfs_bnode *node;
> +	const struct { u32 dst, src, len; } moves[] =3D {
> +		/* overlapping, towards the end (hfs_brec_insert())
> */
> +		{ 102, 100, TEST_NODE_SIZE - 200 },
> +		{ 260, 250, 120 },
> +		/* overlapping, towards the start
> (hfs_brec_remove()) */
> +		{ 100, 102, TEST_NODE_SIZE - 200 },
> +		{ 250, 260, 120 },
> +		/* disjoint */
> +		{ 260, 14, 200 },
> +		{ 14, 260, 200 },
> +		/* small move */
> +		{ 16, 14, 2 },
> +		/* clamped to node end */
> +		{ TEST_NODE_SIZE - 10, 0, 32 },
> +		/* zero-length no-op */
> +		{ 0, 10, 0 },
> +	};
> +	u8 *expected;
> +	u32 i, eff_len;
> +
> +	node =3D hfs_bnode_test_init_node(test, tree, page,
> TEST_NODE_SIZE);
> +	expected =3D hfs_bnode_test_pattern(test, TEST_NODE_SIZE,
> 0x37);
> +	hfs_bnode_write(node, expected, 0, TEST_NODE_SIZE);
> +
> +	for (i =3D 0; i < ARRAY_SIZE(moves); i++) {
> +		hfs_bnode_move(node, moves[i].dst, moves[i].src,
> moves[i].len);
> +		eff_len =3D min(moves[i].len, TEST_NODE_SIZE -
> moves[i].src);
> +		eff_len =3D min(eff_len, TEST_NODE_SIZE -
> moves[i].dst);
> +		if (eff_len)
> +			memmove(expected + moves[i].dst,
> +				expected + moves[i].src, eff_len);
> +		hfs_bnode_test_check(test, node, expected);
> +	}
> +}
> +
> +static struct kunit_case hfs_bnode_test_cases[] =3D {
> +	KUNIT_CASE(hfs_bnode_write_test),
> +	KUNIT_CASE(hfs_bnode_clear_test),
> +	KUNIT_CASE(hfs_bnode_copy_test),
> +	KUNIT_CASE(hfs_bnode_move_test),
> +	{}
> +};
> +
> +static struct kunit_suite hfs_bnode_test_suite =3D {
> +	.name =3D "hfs_bnode",
> +	.test_cases =3D hfs_bnode_test_cases,
> +};
> +
> +kunit_test_suite(hfs_bnode_test_suite);
> +
> +MODULE_DESCRIPTION("KUnit tests for HFS b-tree node operations");
> +MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
>=20
> base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5




