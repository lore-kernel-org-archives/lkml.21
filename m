Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941926;
	b=KNd9CbkiTiG2pna7wR7wyFg35eLKOHrW1GaSCmK+erp14o1bDSAqLZ5lssNqb4KJMTIH
	 JnENQUYY03ZYonY/0J5obVF6TvTyVm4zsAdoM78sVbBIhrZFibXJUDzYpWDzFheK24ioP
	 DEG0LbMrGLiDRUtkGC7d6IT2A21dxrpgNtVL4dNZ8C9UulX6XTKYK+iB8rXKAq5rN2YHr
	 bLlkEShvvYAxOCx39FEes0Nvf62y4IQO6xye452QjyNvdjWFYyPIjneZ5TYr6OXVJEZ7H
	 DQIMJ7qrsIkppnEhd9gvSBEW/0R1FZoqd9sMeeOXVgWf5KFMmZMtISYFHF/7R6kC4eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=mqEsEge8mnN2+c0aOzprFNUQwY8eGOBKHf7wdKoH/gs=;
	b=RUvK4QE2897uFx89t5Bpj5yGKjH5huTuyfvVIPkHjTgF+bXOu9x2ZT5r+EcZWqvNnbD6
	 uMLCvPFBmf0Nb1oLujCNZyV9GBMhYlW8VT2Tw5LE7e5UedT82vme5JiYjt4LMFA2IGRL0
	 IDsze1S2BHfNJjms+mwkH28LSrZsewT3RoqNL78Oyd75JahQn7rw6xibvcbM+lkoW85wk
	 hipIbzJNHGxbJvVReFbKFNqLqkESPFyL4VeToLz+p/nwBAtY9AyviDZwO61A38JfZw6dk
	 K67Z6NJlgeBomqFxaidQwoHZtSBJIoYFZ6aRrY2zXQib7UPtnZpB4KyZbsPx+cmO+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cdUbTCDV;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58D7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cdUbTCDV
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4efdc8c20so1980207b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796941925; x=1797546725; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mqEsEge8mnN2+c0aOzprFNUQwY8eGOBKHf7wdKoH/gs=;
        b=cdUbTCDV7b6ErbWbm66aEPDHE45d5eDmyxE3Y0vxJgMggBXVtc5ji6Zs35OjPMBKaP
         DCQgASfU2SEsxt5q0UopJ8CV9K6pTtSkL0+Sy+KAkCzuDCa0hQZcgxRkoFaq0wxcTf3H
         kWBCnMyjSBEz7D6q1knJJgNPnrjLZTa3fI3Qq4zqyaCxFRC7L5jdFyoYgFXac18qRDwf
         6ZngoFCMEwuiWbTu/6L4niyexfCGTZFqAvUQxCP1qCwYng/AxG7vCRZ1pHBP2uBkRGwp
         P5nIav+6pnsDKkz1lbvy2soJvgO+XfWZv11CihpsBrWDhVKgY8KgSJP/cI+z2A6mhDcD
         IcNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941925; x=1797546725;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mqEsEge8mnN2+c0aOzprFNUQwY8eGOBKHf7wdKoH/gs=;
        b=p3WAEgJ2H8yyCRbhEeiZP6cCtYrUtjbPTAjCl2PDJOmeIZXej4f7x5SMFOqufV8RHN
         en5AO3LGAifkR5emqkORbhLzO3ytQ2LogYfxyH1ddZnTjErRKbm43BOmaji6bYA7KQOl
         O5iKi411BXjHggWeR4+Cv5Ofe6yiZbaAY/aZDjvZn96nh6KCtYPAzT20bHEdzQjXxMzK
         7sfmGywgHtonp50WU0shQL7KPx6TgXjGFR/dcEKPLvJSPMtGhJpFgRfvQ5yI6qwOXJ99
         Md3T8hcxNmoP1oWPQysSk9b1SP7QkyB6FHYgZ3ytfbjKLxTN3T0NYzV0TUrMybjjWXWm
         M1xw==
X-Forwarded-Encrypted: i=1; AL+hErHlYEUMKkfKYiQF8xd2Aq5e8zLv5tDXj2abRZjxl8HGBbVtQvPaJkxBt1pJ/xrbIGToq0iXvKnSb79yqOY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fJMblcR/7lQl5vKgbit1f1gAcVcd7D/u4l3thiiLYUKNHOFkQ
	Z60Gi6ceC2/KDDZ2HAoHVcFS9TFSPgo/hDsBn8aNVeQNjHmtTp1NyPeJJLwemt79Mo4=
X-Gm-Gg: AZFdTZc4S6MjsmfgtLz6SzC88zGFahcV5sNFnkFpbU+S0Cd6VRX6parD2+3Z0TAOHB9
	CQGm/fV9fnbsgdu2J734fJfCBGPG1KxV0rkdd93S4o0D5HBu3YxLgPF7+MbK+9tOLekLpxc7y2r
	iVY2YeRjfOAH4b3O4hhjo3wH5oyw19CUAJ0P7Asf0rx7wLEr5Y7werlj/mJgq8As6RtwwbuGaU0
	7H3GoGUA3vYsB6gG5Dbf2BfjPYT2oVmbWLRirJhZh7Ss7vGdvWPKojnbKbkdp7f8yWRQBQTsxWG
	K9LtZnQfoCD+oec1saPqU69iEeN/wHgRdqrBpd2VlBz1hgigMbeVa3e4mE9xK1xuSmhSBByUVBE
	O8V6XdDtfa0SC07YqEDNO1jMf8sRcn8oUTJJS5d9bdcG236W2a6/dF8i+RtrC1JHBaw1CCtAS04
	88gd4q3UHC82bChV1+jAWo9xWzB3jiXWimWsrb5VbocHuWD3aOOjL3wV2M+mGB8Qvu9v6JGJ4AD
	rgpZM483yr8sJh83cxvAQf+Ivpu4b9yls0bpOSkcLtUxAsQL9SfmhW/ea24YDqfFcPAw/Olkd24
	m473d763DHeR1hZVYNRIGutarDg2Eyv+F1Bjbt0LILJfFymMv2mEMInBIKQcWwtwmirIGfPKSvM
	LNV9Uo13gxNe835qBgRjNVJBNaa1P+gFy8Oxs5nAdqx/JByoj933Y8TVPGx1Zw18/5WRWWgd8aY
	CgFkhuxWHD2fPrO9yxHQk=
X-Received: by 2002:a05:690c:314:b0:8b0:a4c4:1b16 with SMTP id 00721157ae682-8b75e9bb78cmr5573037b3.1.1796941924690;
        Thu, 10 Dec 2026 14:32:04 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:83bb:3d9c:7968:6970? ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm2152217b3.44.2026.12.10.14.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:32:04 -0800 (PST)
Message-ID: <024dab0144592f221ece89ead7b0f64a665dcba3.camel@dubeyko.com>
Subject: Re: [PATCH v5 2/2] hfsplus: validate attribute key name length on
 every read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 14:32:02 -0800
In-Reply-To: <f84e8533416f239b734891febcbbe32dccef3268.1796890047.git.kyuwon.cho@skku.edu>
References: <cover.1796890047.git.kyuwon.cho@skku.edu>
	 <f84e8533416f239b734891febcbbe32dccef3268.1796890047.git.kyuwon.cho@skku.edu>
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

On Thu, 2026-12-10 at 17:08 +0900, Kyuwon Cho wrote:
> Attribute keys carry an outer key length and an embedded Unicode name
> length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
> inconsistent key can make it read beyond the key buffer.
>=20
> Have hfs_brec_keylen() check a key by the tree it belongs to: an
> attribute key must fit in its record and have exactly the size its
> name
> length gives; catalog and extents keys keep the existing checks.
> Build
> hfs_bnode_read_key() on hfs_brec_keylen(), pass it the record index
> and
> make it return -EIO for an invalid key. Return that error from
> hfs_brec_insert() and hfs_brec_update_parent(), releasing the nodes
> they hold, so that an invalid key is not turned into a B-tree update
> with a zeroed key.
>=20
> hfs_brec_insert() reads the old first key of a node only to find the
> node's entry in its parent. Do that only for a node that has a
> parent:
> the root has no parent entry, and after the first insert into an
> empty
> tree there is no old first key to read.
>=20
> Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by
> records in attributes tree")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 30 ++++---=
-
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 163 +++++++=
+++++++++++++++++++++++--------
> --
> =C2=A0fs/hfsplus/hfsplus_fs.h |=C2=A0=C2=A0 4 +-
> =C2=A03 files changed, 138 insertions(+), 59 deletions(-)
>=20
> diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
> index d91714e97b9b..21e0a5720410 100644
> --- a/fs/hfsplus/bnode.c
> +++ b/fs/hfsplus/bnode.c
> @@ -71,27 +71,25 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	return data;
> =C2=A0}
> =C2=A0
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> -			u32 key_capacity)
> +int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u32 key_capacity)
> =C2=A0{
> -	struct hfs_btree *tree;
> -	u32 key_len;
> +	u16 key_len, off;
> =C2=A0
> -	tree =3D node->tree;
> -	if (node->type =3D=3D HFS_NODE_LEAF ||
> -	=C2=A0=C2=A0=C2=A0 tree->attributes & HFS_TREE_VARIDXKEYS ||
> -	=C2=A0=C2=A0=C2=A0 node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID)
> -		key_len =3D hfs_bnode_read_u16(node, off) + 2;
> -	else
> -		key_len =3D tree->max_key_len + 2;
> -
> -	if (key_len > key_capacity || key_len < 1) {
> -		memset(key, 0, key_capacity);
> -		pr_err("hfsplus: Invalid key length: %u\n",
> key_len);
> -		return;
> +	key_len =3D hfs_brec_keylen(node, rec);
> +	if (hfs_brec_len_invalid(node, key_len)) {
> +		pr_err("invalid key in node %u record %u\n", node-
> >this, rec);
> +		return -EIO;
> +	}
> +	if (key_len > key_capacity) {
> +		pr_err("key length %u exceeds key buffer size %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 key_len, key_capacity);
> +		return -EIO;
> =C2=A0	}
> =C2=A0
> +	hfs_brec_lenoff(node, rec, &off);
> =C2=A0	hfs_bnode_read(node, key, off, key_len);
> +	return 0;
> =C2=A0}

This makes hfs_bnode_read_key() a bit stricter for the catalog and
extents trees too. A leaf key longer than tree->max_key_len + 2 was
accepted before (only key_capacity was checked) and is rejected now. I
think that is correct, and nothing in my tests triggered it. But the
commit message says that "catalog and extents keys keep the existing
checks", which is true for hfs_brec_keylen() and not quite for
hfs_bnode_read_key(). Could you mention this in the commit message?

> =C2=A0
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len)
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index a6d890a6399e..226bcb4677d2 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -18,6 +18,65 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd);
> =C2=A0static int hfs_brec_update_parent(struct hfs_find_data *fd);
> =C2=A0static int hfs_btree_inc_height(struct hfs_btree *);
> =C2=A0
> +/*
> + * Size of an attribute key, including its key_len field, whose name
> is
> + * name_len characters long
> + */
> +static u16 hfsplus_attr_key_size(u16 name_len)
> +{
> +	return offsetof(struct hfsplus_attr_key, key_name.unicode) +
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len * sizeof(hfsplus_unichr);
> +}
> +
> +static u16 hfsplus_attr_keylen(struct hfs_bnode *node, u16 rec, u16
> off,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u16 rec_len)
> +{
> +	u16 key_len, name_len;
> +
> +	if (rec_len < hfsplus_attr_key_size(0)) {
> +		pr_err("attribute record length %u too short in node
> %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rec_len, node->this, rec);
> +		return U16_MAX;
> +	}
> +
> +	key_len =3D hfs_bnode_read_u16(node, off) + 2;

It's hard to follow of this adding of hardcoded value. I would like to
rework it everywhere in HFS/HFS+ code. Could we rework it?=20

> +	if (key_len > rec_len) {
> +		pr_err("attribute key length %u exceeds record
> length %u in node %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 key_len, rec_len, node->this, rec=
);
> +		return U16_MAX;
> +	}
> +
> +	name_len =3D hfs_bnode_read_u16(node, off +
> +			offsetof(struct hfsplus_attr_key,
> key_name.length));
> +	if (name_len > HFSPLUS_ATTR_MAX_STRLEN ||
> +	=C2=A0=C2=A0=C2=A0 key_len !=3D hfsplus_attr_key_size(name_len)) {
> +		pr_err("attribute name length %u does not match key
> length %u in node %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len, key_len, node->this, re=
c);
> +		return U16_MAX;
> +	}
> +
> +	return key_len;
> +}
> +
> +/* Catalog and extents keys */
> +static u16 hfs_brec_default_keylen(struct hfs_bnode *node, u16 off)
> +{
> +	struct hfs_btree *tree =3D node->tree;
> +	u16 key_len;
> +
> +	if (node->type =3D=3D HFS_NODE_INDEX &&
> +	=C2=A0=C2=A0=C2=A0 !(tree->attributes & HFS_TREE_VARIDXKEYS))
> +		return tree->max_key_len + 2;

The goal of key_capacity was exactly to remove tree->max_key_len + 2.
Could we rework it?

> +
> +	key_len =3D hfs_bnode_read_u16(node, off) + 2;

Ditto.

> +	if (key_len > tree->max_key_len + 2) {

Ditto.

> +		pr_err("keylen %d too large\n", key_len);
> +		return U16_MAX;
> +	}
> +
> +	return key_len;
> +}
> +
> =C2=A0/* Get the length and offset of the given record in the given node
> */
> =C2=A0u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
> =C2=A0{
> @@ -44,30 +103,21 @@ u16 hfs_brec_lenoff(struct hfs_bnode *node, u16
> rec, u16 *off)
> =C2=A0/* Get the length of the key from a keyed record */
> =C2=A0u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
> =C2=A0{
> -	u16 retval, recoff, len;
> +	u16 len, off;
> =C2=A0
> =C2=A0	if (node->type !=3D HFS_NODE_INDEX && node->type !=3D
> HFS_NODE_LEAF)
> =C2=A0		return 0;
> -	if (hfs_brec_record_invalid(node, rec))
> +
> +	len =3D hfs_brec_lenoff(node, rec, &off);
> +	if (hfs_brec_len_invalid(node, len))
> =C2=A0		return U16_MAX;
> =C2=A0
> -	if ((node->type =3D=3D HFS_NODE_INDEX) &&
> -	=C2=A0=C2=A0 !(node->tree->attributes & HFS_TREE_VARIDXKEYS) &&
> -	=C2=A0=C2=A0 (node->tree->cnid !=3D HFSPLUS_ATTR_CNID)) {
> -		retval =3D node->tree->max_key_len + 2;
> -	} else {
> -		len =3D hfs_brec_lenoff(node, rec, &recoff);
> -		if (hfs_brec_len_invalid(node, len))
> -			return len;
> -
> -		retval =3D hfs_bnode_read_u16(node, recoff) + 2;
> -		if (retval > node->tree->max_key_len + 2) {
> -			pr_err("keylen %d too large\n",
> -				retval);
> -			retval =3D U16_MAX;
> -		}
> +	switch (node->tree->cnid) {
> +	case HFSPLUS_ATTR_CNID:
> +		return hfsplus_attr_keylen(node, rec, off, len);
> +	default:
> +		return hfs_brec_default_keylen(node, off);
> =C2=A0	}
> -	return retval;
> =C2=A0}
> =C2=A0
> =C2=A0int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32
> entry_len)
> @@ -78,6 +128,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void
> *entry, u32 entry_len)
> =C2=A0	int data_off, end_off;
> =C2=A0	int idx_rec_off, data_rec_off, end_rec_off;
> =C2=A0	__be32 cnid;
> +	int res;
> =C2=A0
> =C2=A0	tree =3D fd->tree;
> =C2=A0	if (!fd->bnode) {
> @@ -147,10 +198,14 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0	 * update parent key if we inserted a key
> =C2=A0	 * at the start of the node and it is not the new node
> =C2=A0	 */
> -	if (!rec && new_node !=3D node) {
> -		hfs_bnode_read_key(node, fd->search_key, data_off +
> size,
> -				=C2=A0=C2=A0 fd->key_capacity);
> -		hfs_brec_update_parent(fd);
> +	if (!rec && new_node !=3D node && node->parent) {
> +		res =3D hfs_bnode_read_key(node, fd->search_key, 1,

Why do we provide 1 here? Let's introduce a named constant or any
variable that will make this more clear.

> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;
> +		res =3D hfs_brec_update_parent(fd);
> +		if (res)
> +			goto out_put_new;
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -162,8 +217,8 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		}
> =C2=A0		parent =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		if (IS_ERR(parent)) {
> -			hfs_bnode_put(new_node);
> -			return PTR_ERR(parent);
> +			res =3D PTR_ERR(parent);
> +			goto out_put_new;
> =C2=A0		}
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		fd->bnode =3D parent;
> @@ -174,8 +229,10 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> 0,

Ditto. Let's make this 0 more clear.

> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);

This is older than your patch, but it matters more now. With this
patch, __hfs_brec_find() returns -EINVAL when it meets an invalid
attribute key in the parent. Its result is not checked here or in
hfs_brec_update_parent() below. On -EINVAL, fd->record stays -1, so
the following insert puts the new index record at record 0 of the
parent, which breaks the key order. Could you check the result, the
same way hfs_brec_update_parent() does at its beginning
(res && res !=3D -ENOENT), in both places?

> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> @@ -193,6 +250,10 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0	}
> =C2=A0
> =C2=A0	return 0;
> +
> +out_put_new:
> +	hfs_bnode_put(new_node);
> +	return res;
> =C2=A0}
> =C2=A0
> =C2=A0int hfs_brec_remove(struct hfs_find_data *fd)
> @@ -404,13 +465,17 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0
> =C2=A0again:
> =C2=A0	parent =3D hfs_bnode_find(tree, node->parent);
> -	if (IS_ERR(parent))
> -		return PTR_ERR(parent);
> +	if (IS_ERR(parent)) {
> +		res =3D PTR_ERR(parent);
> +		goto out_err;
> +	}
> =C2=A0	res =3D __hfs_brec_find(parent, fd, hfs_find_rec_by_key);
> =C2=A0	if (res && res !=3D -ENOENT)
> -		return res;
> -	if (fd->record < 0)
> -		return -ENOENT;
> +		goto out_put_parent;
> +	if (fd->record < 0) {
> +		res =3D -ENOENT;
> +		goto out_put_parent;
> +	}
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0	rec =3D fd->record;
> =C2=A0
> @@ -436,8 +501,10 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			hfs_dbg("splitting index node\n");
> =C2=A0			fd->bnode =3D parent;
> =C2=A0			new_node =3D hfs_bnode_split(fd);
> -			if (IS_ERR(new_node))
> -				return PTR_ERR(new_node);
> +			if (IS_ERR(new_node)) {
> +				res =3D PTR_ERR(new_node);
> +				goto out_put_parent;
> +			}
> =C2=A0			parent =3D fd->bnode;
> =C2=A0			rec =3D fd->record;
> =C2=A0			rec_off =3D tree->node_size - (rec + 2) * 2;
> @@ -476,16 +543,19 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		if (IS_ERR(fd->bnode)) {
> =C2=A0			res =3D PTR_ERR(fd->bnode);
> =C2=A0			hfs_bnode_put(new_node);
> -			fd->bnode =3D node;
> -			return res;
> +			goto out_err;
> =C2=A0		}
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> 0,
> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;
> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);

Same here (see my comment on hfs_brec_insert() above).

Thanks,
Slava.

> -		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		res =3D hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		if (res)
> +			goto out_put_new;
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0
> @@ -493,9 +563,10 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			if (new_node =3D=3D node)
> =C2=A0				goto out;
> =C2=A0			/* restore search_key */
> -			hfs_bnode_read_key(node, fd->search_key,
> -					=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF,
> -					=C2=A0=C2=A0 fd->key_capacity);
> +			res =3D hfs_bnode_read_key(node, fd-
> >search_key, 0,
> +						 fd->key_capacity);
> +			if (res)
> +				goto out_err;
> =C2=A0		}
> =C2=A0		new_node =3D NULL;
> =C2=A0	}
> @@ -505,6 +576,16 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0out:
> =C2=A0	fd->bnode =3D node;
> =C2=A0	return 0;
> +
> +out_put_new:
> +	hfs_bnode_put(fd->bnode);
> +	hfs_bnode_put(new_node);
> +	goto out_err;
> +out_put_parent:
> +	hfs_bnode_put(parent);
> +out_err:
> +	fd->bnode =3D node;
> +	return res;
> =C2=A0}
> =C2=A0
> =C2=A0static int hfs_btree_inc_height(struct hfs_btree *tree)
> diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
> index 43062f056f8c..8beaef1e7025 100644
> --- a/fs/hfsplus/hfsplus_fs.h
> +++ b/fs/hfsplus/hfsplus_fs.h
> @@ -405,8 +405,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
> =C2=A0void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32
> len);
> =C2=A0u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
> =C2=A0u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> -			u32 key_capacity);
> +int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u32 key_capacity);
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len);
> =C2=A0void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data)=
;
> =C2=A0void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
