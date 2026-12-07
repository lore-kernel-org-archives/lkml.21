Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681472;
	b=CWfcfO4PJJNfujnq/qpuv2f5WJYo56/ntk/s2hfjw3lmDKqvPkXX50tyxWTISfaqNbm5
	 Eej272RRihC6+MnqV928lbNypQTWXRb6fB2RXgJsJ7CH0XLzZfgtA6WLnIIggUPwOF2iI
	 tPhP722HyPCNzXDCvK4zcfRwQK1fTor12oH9hwwzBm8bZynvhep0nclOmXgcnouqbJ3f4
	 kpgM2UTjpk4BGOWMyHtdnwTaPzDy6e2WKkxmGvn5YkmQgPwEgqgY8XVqdkMtYB4PqPtY9
	 GPgsyVD6U7ItVUDw0EFvbcQMfI3gxe/RQBsh9Atl1i/tcG9D60HTT101lcVi/KMn2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=aPRY2T0hDHJ7ljfqxo53WJwF1dunh5AimLCs8tPkY+g=;
	b=dEnqF9NI2sAhw2zvo8NA8c8UzsBL8igDDDidQM1YR4FGSSwRqgSwC1mH+Y48z07VaAhL
	 JReffabD3F1SY6jR7GaZ5sGppmn5Z8owX5h15Y4YElzdDnOADJ1H8ZLn+xOQvuAE2d3qu
	 j2394XscyIa41ApBcOi8Ume2PLELOFq4xBu3KFmQVq8Uffar1zo1rcyas+eaQAbco2DsY
	 Yop5iqGc2m+2huwcQdSX+Iy+EVVRjI3lks32cDxHVQK2VNOZjL4+Yu8wJdgqKSXSgJ92G
	 cDp+24w1XJzUmFdEdBQe2DpnxpG860CTHlgkjw76C43Napv1mMHH2vp2psgHF/gAsYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ltd2glVp;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F8A606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F8A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ltd2glVp
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67db5e13b0cso3784087d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796681471; x=1797286271; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPRY2T0hDHJ7ljfqxo53WJwF1dunh5AimLCs8tPkY+g=;
        b=ltd2glVpZhEjau3XRfKFA6uzHj5u8/LoEAxQLbC0tGOikuBA2RPiKTf4MaCuidIVMd
         FpqValmmCLmum/ZRqLWTtE8WKu/BMhZsqpJ/CApSRNo2ixg2dip/8DK7+C9YZqJH5HHg
         40HMpOH2OFTwxJwKPrJHN0TMi7wl3wpw9ma6tK52/yFi1VWh5ZLH0l0BSpfN7AaP0irW
         3FzsF3yosW+OsSMkzGKXNyD3fzi0K9e4gAXvR2qaGSIVP8xZYRbMPsWwzKdnqRfUTX0G
         9pyd+U+u7StZE0nGz5KZasbhaQxLQZCsiI/2jOrTPHg27hIXVcf6TZMMeS1TAjvz4QJg
         OiJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681471; x=1797286271;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aPRY2T0hDHJ7ljfqxo53WJwF1dunh5AimLCs8tPkY+g=;
        b=W6yY3j1R/qkVgBdlcv9O3hItD+BrO+4wB/rUIW00EjH75vy9tB8Tq0RXvCak8e3xsB
         WsM2MqlKwy5hqHl8MgGqPH6zWHtwLFZvNWF4WHUD5zFbH8qq/607TJlnQr3EviUUGDqA
         M43mdYtWNS/MUl74F+68dbcw0xYkc3eUJ4CJH5haP/+xKOSm5wLNxuOMa04zO0j6LW1d
         9lrqMhZopJz79tG0ZL+B+IMmGIf1e2uHBUOS3pwcvIhFtfDr83Q84CDj/wggxZmwSO8X
         5muWAO/Bh2EEfJ58bANOG1FKpj/GQafXGpz0QSnBbv1cpBaxP3ZdKlfYu9BxGeGYZvA5
         mwKg==
X-Forwarded-Encrypted: i=1; AL+hErFcBqA3Fu/Akeu8PTG3P4hI9dQ93P4d3D5AyByO8a5yamQTEAh1oPiIsfT84Puw3u0s0ls+407QTkcZf1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQMT9zoFeReUvXypRn1NgR2BGNis3N1owFDNRWDUN6Ud7vSMIJ
	KMUUdAh6YUSHxDpVZ8dEaGCdfcjicNHAbChpDFWZLtr5HOnbZdNMa0g0Gfs82gDVaZ8=
X-Gm-Gg: AZFdTZcZhxNTiqS1JXLZmaJFJhFXw+EM8QV21Z/Mwh/i5NPa1dabe1DtFodBWdkAalp
	GtGLibnujz7ySoMUu/CqOS+k9auE2iXggAFWC/aTTS5A/tCfvtA0WymozRk1FMj3T2Pv/ZbFjrQ
	Po+j0HT2ry3S/hTFrq44ujX6fjqSpUCk4hLJyic+rgmmj2WQCeD1gFl6iLLl8cGWOdQjNaipG3+
	WHeph3fyeOpbcD5x5+CC4JMK/0RuBbQRxNY+f51hK/sJpv4HEv+X9yLJf86UP9Au0Nzpyd85bAZ
	omN3597QjkaPb7rrxmnUsCScusqIE1uAQ2xU+sIQ12VNBB9e74j0NLlODzDBtnIT/Fwug23YM99
	/7d5cE01BKTmrxQ1Z3c2xr/FBW8kAaqKu6phGPaQwVa0VJEIbZ2rWiAZwksYNIsii7NeOpWd+ct
	TP61r2cJq4mtHc/gMctcWaiOycLJ9L5Im0OZ/CwiPgCi2hDXfu439R2jf7uzbZxFDw+C3JRqe3W
	Is4nTa1VnF8bRfDVq840bGVb5IxvXEzjVLPY8NMiAXtlYciMsin+5qcsCTW2pGiJCYCN5h9YjED
	m+8l2xz4nhnC2db/ghlpxzfjDw197mbbQVpYN2FZ5AaTz44KuxN9vrHEqrh3yW2+8UkXsF/EjxG
	8SIA1LlJvlolDmPwsvfiHCN1VJXSCg0xYqG+OoKxAEok+eoW5AUTbOrXib3zShVaUN6QmPnejX1
	ryzpaQ7Ditv0he5pgC2vE=
X-Received: by 2002:a05:690e:12cb:b0:67d:a69f:b31e with SMTP id 956f58d0204a3-67f724a34f3mr4191547d50.109.1796681471075;
        Mon, 07 Dec 2026 14:11:11 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:f33d:3145:e744:5227? ([2600:1700:6476:1430:f33d:3145:e744:5227])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm5327015d50.8.2026.12.07.14.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:10 -0800 (PST)
Message-ID: <23335df273ad7e69b85907b34f707e24bdbb497c.camel@dubeyko.com>
Subject: Re: [PATCH v3] hfs: reject b-tree node sizes other than 512 bytes
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Mar Dominguez <mar@talkjune.com>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 14:11:09 -0800
In-Reply-To: <KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS@talkjune.com>
References: <KAvqzgZqK2um4RMFOgD9QYWvCXEJPqY4bPiS@talkjune.com>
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

On Mon, 2026-12-07 at 21:24 +0000, Mar Dominguez wrote:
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
> Changes in v3:
> - Use SZ_512 (and include <linux/sizes.h> in
> include/linux/hfs_common.h)
> =C2=A0 for HFS_BTREE_NODE_SIZE (thanks, Slava).
> - Link to v2:
> https://lore.kernel.org/linux-fsdevel/cqBIXnOxXx3ey7plxkEtHUghzAOub4g70HW=
j@talkjune.com/
>=20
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
> Built with W=3D1 for fs/hfs/ and fs/hfsplus/ on hfs/for-next
> (a2c27efbbd43)
> and checked with checkpatch.pl --strict; applies cleanly to mainline
> as
> well.=C2=A0 Runtime behavior is unchanged from v2 (tested with an x86_64
> KASAN
> build with CONFIG_DEBUG_VM under QEMU on hfs/for-next).
>=20
> =C2=A0fs/hfs/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 5 +++--
> =C2=A0include/linux/hfs_common.h | 3 +++
> =C2=A02 files changed, 6 insertions(+), 2 deletions(-)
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
> =C2=A0		goto fail_folio;
> +	}
> =C2=A0	if (!tree->node_count)
> =C2=A0		goto fail_folio;
> =C2=A0	switch (id) {
> diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
> index eb119a1c5..b2800721c 100644
> --- a/include/linux/hfs_common.h
> +++ b/include/linux/hfs_common.h
> @@ -7,6 +7,8 @@
> =C2=A0#ifndef _HFS_COMMON_H_
> =C2=A0#define _HFS_COMMON_H_
> =C2=A0
> +#include <linux/sizes.h>
> +
> =C2=A0#ifdef pr_fmt
> =C2=A0#undef pr_fmt
> =C2=A0#endif
> @@ -532,6 +534,7 @@ struct hfs_btree_header_rec {
> =C2=A0
> =C2=A0/* HFS BTree misc info */
> =C2=A0#define HFS_TREE_HEAD				0
> +#define HFS_BTREE_NODE_SIZE			SZ_512	/* The only
> HFS node size */
> =C2=A0#define HFS_BTREE_HDR_MAP_REC_INDEX		2	/* Map
> (bitmap) record in Header node */
> =C2=A0#define HFS_BTREE_MAP_NODE_REC_INDEX		0	/* Map
> record in Map Node */
> =C2=A0
>=20
> base-commit: a2c27efbbd43d2e3756860ebd1bf891d7481f2c5

Thanks for the fix. Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
