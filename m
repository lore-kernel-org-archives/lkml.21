Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775450;
	b=WWxOAczb4aPDlTpsBH9nJWrnIq/bjaM7pX33vG8Zd3HiuIFNvYQsbbgf1KhJzN3rtyXT
	 6xdK4jCEJm3Oyn19NN1eD9Y7i3CgulN4WXQJpnGfMZMCascWquaUNOHfpybdxvTsFJdF7
	 q89d3ii0US2pWlwjdjVr40+/8+2OK7FyvLltDj9cmc4OpEiUL46k6aOOyuftjbP5ICVUG
	 gEgIsPXfcX+RPX9HzBVJ2yYoANycUdtiffzzN/P+3u/WChWZXBvIzXBduLEsHtQOkeE3C
	 2F1hGO0bAZVHdHcJQ9v0YJgGfJNUBJNm22uqhZH0Ild6xiLQArQLxoo2CB52W8jaISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ypfbSa/U522AgPa3ahLwEOxa7EvW2eEgHqAZy3IUkDQ=;
	b=PFraBHzAueoenv1XPo60OZIvO6fu35D5zO1hT8pXRku2t8919oBGMegwFmhCbwEwqvk4
	 cB8uizY/IA0bBYWvfO5grKZQdFFhS1/VHQ2EK31hxccTtPxqRMXmuUB5g6Kkz1nWayf26
	 wee4fibqNmbniWg6ylUF9157b07+WMV5TGNz97Z7eC8hK/Mpr3vMtl1bL+Juj6BZmIH4h
	 Bev34BbyLDLpZ7bD67MmEvq2Ru51xgDk3o7DtL1t+KLCWaw/xWbog0DZ74ejqPotwVMnL
	 8YH76T6naz4tJyv3haK0dFNhy4tP9ZXW1Ii5uCtsz1l2uu9gJaeLOE0hTaw/ypVHwlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pla3sKlU;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F730606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F730606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pla3sKlU
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67dabd38cdfso403447d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:17:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796775448; x=1797380248; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypfbSa/U522AgPa3ahLwEOxa7EvW2eEgHqAZy3IUkDQ=;
        b=pla3sKlUvIYRAo/j2BDNs+F+sXLaSzykre20fmor/xSdwVQkD9Wf/vMQZyzfErlQ53
         HQSCMRl73Lu742q4sskITg8vhnUYkEyph2otQte/sPLdiVMutMrsLgVxcZpUqDRfgtQU
         BnoX5UcyOrcc5BLo/36+IlL4J3WHcykzEtPoLUZlpLN4Tqcnv/gdrK275xPZXYRywycg
         Ay3t9HhaZZi0JuH640ylHY+oY+ZFQv4Kx35ODNC+JTWkHAJACbtRArGglQZu5aGCnOnY
         j+5n0dbRvFvkdAhuXJp1pD24omuUkM4TFF4zmtOsuh7nxfQiPYNreUfD1gT+OO1TWjZv
         /ygw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796775448; x=1797380248;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ypfbSa/U522AgPa3ahLwEOxa7EvW2eEgHqAZy3IUkDQ=;
        b=HADi4V/ZPSFynyIud1s7AqKYdhMZDeQAOuIynLe/yfCHcIih1B75OKQNHcrhbl3PQn
         XAjOat5v1wh+1CN6J5zYur3zw5N7N11bEYMW8XzLX0Dw0tQLog7edQaqmykAlwI7CjPx
         guysx2H8uNW8IlyOFZChq1FpsZ26ClWsWN/rTpB5I4snWmvDIaQf7Cp3DQuAgQawBpIs
         saaRXC3pjTd1N9CAlSAPaEsUrLVo3KjyKWTdAPL6qhMKLAJBWFb0MFJ/JK5VIp9M9Qak
         75IixqcQzA/TlSnq2+Ezc5MW+5MSFCPF3s6YKytzGQ0MNqjNK1tFxj/LhUUxn+8xGNqj
         B7iw==
X-Forwarded-Encrypted: i=1; AL+hErGRCGP5plsOI8CP4DqO7uBCJ855z1qOKbQKzsmpQmxa1ehrc/WA/Rft6wcgbwnZyrxhzJKw7V5IUfQGAes=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9G3Jqan7qYtV759eqeq4p/NvVIiduo6H03jM7EFtVbmJ72DS7
	iCpzbUO2BeNGiHwdkPb9jGE+AbQeg8l4Gh8l+xGL9u/Q4UmzoR8Fk/qqKarX/V2CL50=
X-Gm-Gg: AZFdTZdB78Wj6Ini0/JWfBWo/POKR2ItPu7jHQnVOTZlBtQ011UQQmLEVMTfqhXNtWP
	/mT7iouEyIieFriNZ5jpGgp1S94Twtpf9YTIILNk1ZVjNlERMrqOvnyG3WuXdS7uE0gt3XL94Sm
	Lfj/WZWm+zsuEi9JiZx1UBR64uZ8++pikmTmhaMjuF2TEpp+Jfqb70w343GAtxz44e/wZpbAUlR
	vwGV2SXX5YTLVIoHEY+uyzkKGEmnCLo7wQN9FrnNKabn0ERqXh+j7bmE7hWj1UuXHEyuRJUQtOa
	woX1dxxLeFHZ6sWd8Rh4YZahEKzdbFE0tuiN5QXncZtxCUoCPal6LOAeivKTAuC9P+FSV8g092s
	kQkQF9CtG1LEQpC/W4lIuVypBDLeXW5geUEiDvra/LlRhAQKYVKpGGWbJXVpe/Bo6NPA3mnlsMF
	PSoWmXfLoyB2v0EP2iY41gTtplIDy50uqHCMJGePow9lWBLa+2ppniK+KKDkrBij/9BPBOV/FcS
	gq0Sc5bQvOm3bHLS8dDY1NLUvurI6nYiNMKbOZH19/Z3Jt1npI4MH47+tv3DeFaX/RKrUFM+TAI
	R7Z3b3IidlWmWaviHU0B2U1xGRNEZsM2SB4Sm+vtDU6ABds6IOhrjfigUfCBPM1Kbd4LsqzbYSC
	tzGDanvqlV5900pUGCRFQZxUpNd7eysXjVsFllwxCIT5xhTk1bM0QWI3AUglgwQIqppxKm6jaJ/
	6lZhRptg4BYmn8IkWdsPi1Opdr+bclBfCbMYGi9WDy
X-Received: by 2002:a05:690e:1442:b0:67d:ac2d:d813 with SMTP id 956f58d0204a3-6802db58b52mr357678d50.101.1796775448281;
        Tue, 08 Dec 2026 16:17:28 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:5087:c90e:9751:abe4? ([2600:1700:6476:1430:5087:c90e:9751:abe4])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c2894easm599953d50.0.2026.12.08.16.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:17:27 -0800 (PST)
Message-ID: <3f446750bfcf166aca9214a6aa4750979c95841d.camel@dubeyko.com>
Subject: Re: [PATCH v4] hfsplus: validate attribute key name length on every
 read path
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 16:17:26 -0800
In-Reply-To: <179672579464.2041177.14929362768468661331@skku.edu>
References: <179672579464.2041177.14929362768468661331@skku.edu>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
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

On Tue, 2026-12-08 at 19:29 +0900, Kyuwon Cho wrote:
> Attribute keys carry an outer key length and an embedded Unicode name
> length. hfsplus_attr_bin_cmp_key() trusts the embedded length, so an
> inconsistent key can make it read beyond the key buffer.
>=20
> Validate the lengths in a common helper used by hfs_brec_keylen() and
> hfs_bnode_read_key(). Have hfs_bnode_read_key() derive the offset
> from the
> record index and return -EIO for an invalid key. Return that error
> from
> hfs_brec_insert() and hfs_brec_update_parent(), releasing the nodes
> they
> hold, so that detected corruption is not turned into a B-tree update
> with
> a zeroed key.
>=20
> hfs_brec_insert() reads the old first key of a node only to find the
> node's entry in its parent. Do that only for a node that has a
> parent: the
> root has no parent entry, and after the first insert into an empty
> tree
> there is no old first key to read.
>=20
> Fixes: 3e05ca20fb57 ("hfsplus: add functionality of manipulating by
> records in attributes tree")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v4:
> - Read the old first key in hfs_brec_insert() only for a node that
> has a
> =C2=A0 parent.=C2=A0 v3 failed the first insert into an empty tree with -=
EIO
> =C2=A0 although the record was written, as reported by Viacheslav Dubeyko=
.
> - Release the nodes held on the error paths of hfs_brec_insert() and
> =C2=A0 hfs_brec_update_parent() and leave fd->bnode on a held node,
> through a
> =C2=A0 common exit, as requested by Viacheslav Dubeyko.=C2=A0 The older r=
eturns
> in
> =C2=A0 hfs_brec_update_parent() use the same exit.
> - Keep ignoring hfs_brec_update_parent() errors in hfs_brec_remove(),
> as
> =C2=A0 before v3; the record is already removed at that point.
> - Drop the duplicated "hfsplus: " prefix from the messages.
> - Ran the xfstests quick group on HFS+ with and without the patch:
> the
> =C2=A0 same tests fail on both, and the xattr tests pass.
>=20
> Changes in v3:
> - Make hfs_bnode_read_key() return and propagate -EIO instead of
> =C2=A0 continuing with a zeroed key, as requested by Viacheslav Dubeyko.
> - Pass only the record index and derive the record offset internally;
> =C2=A0 remove the duplicate attribute-tree check from the validator.
> - Add a corrupt split-node first-key test.=C2=A0 The v2 code continued
> with a
> =C2=A0 zeroed key; this version returns -EIO without modifying the key
> buffer.
>=20
> Changes in v2:
> - Move attribute-key validation into a helper used by both
> =C2=A0 hfs_brec_keylen() and hfs_bnode_read_key(), covering insert, paren=
t
> =C2=A0 update, and node-split key copies, as requested by Viacheslav
> Dubeyko.
> - Reject short records before reading the embedded name length,
> return
> =C2=A0 immediately after an oversized outer key, and report the name
> length,
> =C2=A0 key length, node ID, and record index.
> - Rebase on Ozgun Kultekin's v5 key-buffer-size series.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.16544869010167759924@skk=
u.edu/
> v2:
> https://lore.kernel.org/all/179636379461.1106205.12507366887678809732@skk=
u.edu/
> v3:
> https://lore.kernel.org/all/179653694340.214440.16243261264542319861@skku=
.edu/
> Review reply:
> https://lore.kernel.org/all/179643157800.1720719.12188333346797756271@skk=
u.edu/
> Base series:
> https://lore.kernel.org/all/20261201094246.80197-1-ozgunkultekin@gmail.co=
m/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> Reproducer:
> https://lore.kernel.org/all/179635949724.947420.1149298557052345751@skku.=
edu/
>=20
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 21 ++++++-=
-
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 104 +++++++=
++++++++++++++++++++++++-------
> --
> =C2=A0fs/hfsplus/hfsplus_fs.h |=C2=A0=C2=A0 6 ++-
> =C2=A03 files changed, 101 insertions(+), 30 deletions(-)

I've tested the patch and xfstests run looks good. But I still think
that we need to polish the code yet.

The stress test also found an old bug that is not related
to your patch: listxattr misses the first xattrs of a file whose xattrs
span several leaves. hfs_find_1st_rec_by_cnid() picks the first index
record with a matching cnid and doesn't go back to the previous child,
which can also hold the file's first xattrs. The base kernel behaves
the same way. I think that somebody has shared some patch recently
related to this. But, maybe, I am missing something and issue still
needs to be fixed.

>=20
> diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
> index d91714e97b9b..4fceb8ade9b3 100644
> --- a/fs/hfsplus/bnode.c
> +++ b/fs/hfsplus/bnode.c
> @@ -71,13 +71,21 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32
> off)
> =C2=A0	return data;
> =C2=A0}
> =C2=A0
> -void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
> -			u32 key_capacity)
> +int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u16 rec,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 u32 key_capacity)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> +	u16 off, rec_len;
> =C2=A0	u32 key_len;
> =C2=A0
> =C2=A0	tree =3D node->tree;
> +	rec_len =3D hfs_brec_lenoff(node, rec, &off);
> +	if (hfs_brec_len_invalid(node, rec_len)) {
> +		pr_err("invalid record length in node %u record
> %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 node->this, rec);
> +		return -EIO;
> +	}
> +
> =C2=A0	if (node->type =3D=3D HFS_NODE_LEAF ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 tree->attributes & HFS_TREE_VARIDXKEYS ||
> =C2=A0	=C2=A0=C2=A0=C2=A0 node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID)
> @@ -86,12 +94,15 @@ void hfs_bnode_read_key(struct hfs_bnode *node,
> void *key, u32 off,
> =C2=A0		key_len =3D tree->max_key_len + 2;
> =C2=A0
> =C2=A0	if (key_len > key_capacity || key_len < 1) {
> -		memset(key, 0, key_capacity);
> -		pr_err("hfsplus: Invalid key length: %u\n",
> key_len);
> -		return;
> +		pr_err("Invalid key length: %u\n", key_len);
> +		return -EIO;
> =C2=A0	}
> +	if (tree->cnid =3D=3D HFSPLUS_ATTR_CNID &&
> +	=C2=A0=C2=A0=C2=A0 !hfsplus_attr_key_valid(node, rec, off, key_len,
> rec_len))
> +		return -EIO;

All this block of code looks to me like key validity check. We could
simply have special method or code here (something like this):

switch (tree->cnid) {
case HFSPLUS_ATTR_CNID:
    hfsplus_attr_key_valid() <- Extended attributes key check
    break;

case HFSPLUS_CAT_CNID:
    <Catalog record key check>
    break;

etc...

default:
   <default check>
   break;
}

If it will be specialized functions, then we can assign proper:

key_len =3D tree->max_key_len + 2;

without checking the tree type.

I think that returning -EIO is good. But, potentially, it could be not
volume corruption but internal driver bug.

> =C2=A0
> =C2=A0	hfs_bnode_read(node, key, off, key_len);
> +	return 0;
> =C2=A0}
> =C2=A0
> =C2=A0void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u3=
2
> len)
> diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
> index c56ca7a852b1..d8bd956b9882 100644
> --- a/fs/hfsplus/brec.c
> +++ b/fs/hfsplus/brec.c
> @@ -18,6 +18,31 @@ static struct hfs_bnode *hfs_bnode_split(struct
> hfs_find_data *fd);
> =C2=A0static int hfs_brec_update_parent(struct hfs_find_data *fd);
> =C2=A0static int hfs_btree_inc_height(struct hfs_btree *);
> =C2=A0
> +bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32
> key_off,
> +			=C2=A0=C2=A0=C2=A0 u16 key_len, u16 rec_len)
> +{
> +	const u16 min_key_len =3D
> +		offsetof(struct hfsplus_attr_key, key_name.unicode);
> +	u16 name_len;
> +
> +	if (rec_len < min_key_len) {
> +		pr_err("attribute record length %u is too short for
> key length %u in node %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rec_len, key_len, node->this, rec=
);
> +		return false;
> +	}
> +
> +	name_len =3D hfs_bnode_read_u16(node, key_off +
> +			offsetof(struct hfsplus_attr_key,
> key_name.length));
> +	if (name_len > HFSPLUS_ATTR_MAX_STRLEN || key_len > rec_len
> ||
> +	=C2=A0=C2=A0=C2=A0 key_len !=3D min_key_len + 2 * name_len) {

This min_key_len + 2 * name_len is not very clear. I suggest to have a
special helper function or at minimum a good comment. But I dislike to
introduce the hardcoded unclear values.

> +		pr_err("invalid attribute name length %u for key
> length %u in node %u record %u\n",
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 name_len, key_len, node->this, re=
c);
> +		return false;
> +	}

Nit: this message is also printed when the name length is fine and only
key_len > rec_len fails, so it can point at the wrong field. Maybe
check key_len > rec_len separately, before reading the name length,
with its own message?

> +
> +	return true;
> +}
> +
> =C2=A0/* Get the length and offset of the given record in the given node
> */
> =C2=A0u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off)
> =C2=A0{
> @@ -62,10 +87,12 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16
> rec)
> =C2=A0
> =C2=A0		retval =3D hfs_bnode_read_u16(node, recoff) + 2;
> =C2=A0		if (retval > node->tree->max_key_len + 2) {
> -			pr_err("keylen %d too large\n",
> -				retval);
> -			retval =3D U16_MAX;
> +			pr_err("keylen %d too large\n", retval);
> +			return U16_MAX;
> =C2=A0		}
> +		if (node->tree->cnid =3D=3D HFSPLUS_ATTR_CNID &&
> +		=C2=A0=C2=A0=C2=A0 !hfsplus_attr_key_valid(node, rec, recoff,
> retval, len))
> +			return U16_MAX;
> =C2=A0	}

Ditto. The same remark like for hfs_bnode_read_key().

> =C2=A0	return retval;
> =C2=A0}
> @@ -74,7 +101,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void
> *entry, u32 entry_len)
> =C2=A0{
> =C2=A0	struct hfs_btree *tree;
> =C2=A0	struct hfs_bnode *node, *new_node;
> -	int size, key_len, rec;
> +	int size, key_len, rec, res;

The res is variable for error code. This mess smells really bad.

> =C2=A0	int data_off, end_off;
> =C2=A0	int idx_rec_off, data_rec_off, end_rec_off;
> =C2=A0	__be32 cnid;
> @@ -147,10 +174,14 @@ int hfs_brec_insert(struct hfs_find_data *fd,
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
> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;
> +		res =3D hfs_brec_update_parent(fd);
> +		if (res)
> +			goto out_put_new;
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -167,8 +198,10 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0		entry_len =3D sizeof(cnid);
> =C2=A0
> =C2=A0		/* get index key */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> 0,
> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> =C2=A0
> =C2=A0		hfs_bnode_put(new_node);
> @@ -186,6 +219,10 @@ int hfs_brec_insert(struct hfs_find_data *fd,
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
> @@ -397,13 +434,17 @@ static int hfs_brec_update_parent(struct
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
> @@ -429,8 +470,10 @@ static int hfs_brec_update_parent(struct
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
> @@ -467,12 +510,16 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0		}
> =C2=A0		fd->bnode =3D hfs_bnode_find(tree, new_node->parent);
> =C2=A0		/* create index key and entry */
> -		hfs_bnode_read_key(new_node, fd->search_key,
> -				=C2=A0=C2=A0 HFS_BNODE_FIRST_REC_OFF, fd-
> >key_capacity);
> +		res =3D hfs_bnode_read_key(new_node, fd->search_key,
> 0,
> +					 fd->key_capacity);
> +		if (res)
> +			goto out_put_new;

This is older than your patch, but the result of hfs_bnode_find(tree,
new_node->parent) above is not checked with IS_ERR(), both here and in
the same place in hfs_brec_insert(). Now that out_put_new calls
hfs_bnode_put(fd->bnode), an error pointer would also reach
hfs_bnode_put(). Could you add the IS_ERR() checks while you are
touching these paths, or in a separate patch?

Thanks,
Slava.

> =C2=A0		cnid =3D cpu_to_be32(new_node->this);
> =C2=A0
> =C2=A0		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
> -		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		res =3D hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		if (res)
> +			goto out_put_new;
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);
> =C2=A0
> @@ -480,9 +527,10 @@ static int hfs_brec_update_parent(struct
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
> @@ -492,6 +540,16 @@ static int hfs_brec_update_parent(struct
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
> index 43062f056f8c..271565e9de37 100644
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
> @@ -427,6 +427,8 @@ bool hfs_bnode_need_zeroout(struct hfs_btree
> *tree);
> =C2=A0/* brec.c */
> =C2=A0u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off);
> =C2=A0u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
> +bool hfsplus_attr_key_valid(struct hfs_bnode *node, u16 rec, u32
> key_off,
> +			=C2=A0=C2=A0=C2=A0 u16 key_len, u16 rec_len);
> =C2=A0int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32
> entry_len);
> =C2=A0int hfs_brec_remove(struct hfs_find_data *fd);
> =C2=A0
