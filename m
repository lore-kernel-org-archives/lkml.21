Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285403;
	b=UrZvFHcc1CM72TCUAQBA30P42nR7Za5QAkcYjZifPAgh45K/F3o3ozqQJX5LO57wntPJ
	 Ksa8MPou5z6itN4XXdsuSUbZxF/s8YXDT7txT/5Sj+E5piAf18TbzHqY1OoJ7krlb70JC
	 wpns8+pjVi/t0MzVemPEcmVNiARIQYdnEkdiFIYBXq5bzcsJnb4ctmwcoGzDUHTaFg2rP
	 UZaTgteWvodWVZk/+z4cOBkC3VQw80iCVynDFWZ3n+AaOZha4G7bhOmCdzJd/5uxKr1zv
	 0UaP6PgQz7ITMCuwsheH7xBInAlG2N7+VL2RsN0x2SyKgGsrK76u3LSq38FESD+4sQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8W2nAPp5/CZVL+wnncr9E8jN6N5ddq/XLVS8Vle7pcM=;
	b=3F9ooiuunsUeCxMZO7mFq+G9k90Wf5MkRhL4056GiUYis2EylPh8Kxt0x3XTUl1qTLW2
	 GaCua8+kE99ATHe6dNJod46JbXRYjinNk67THxjU9XmIaiTUR9YbMwEpj4xMG3T6kAxpW
	 agb+Dw0gb2wzUMiVGRnVzFsE04ijsJYTooz82y8n9dA2714DpNPn1oOozvcG05nBRRC3u
	 lVoaiBu7xvzy/m1e1Upf0XxBNqT2dn7mSKJg7+y4sA3OjThbVTmsVJp9SNyZGPeeBsIan
	 wEUG2hUg4yIfch54F7E8YAwUeLea0HkcvtmvtvqgJoteM4ejle+iVL5luyx9bllw66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DRfQ9YZX;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B048606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B048606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DRfQ9YZX
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b30cbfa628so781127b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:56:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797285401; x=1797890201; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8W2nAPp5/CZVL+wnncr9E8jN6N5ddq/XLVS8Vle7pcM=;
        b=DRfQ9YZXjmE0BqaBsoKYMll/4Lc5H5e7OeP2y7URLHGGx12ZC3UgMnfbLPZd0O7mxu
         8+rvmNrC9MnJQPy3L5g2zeBInNrBubWgclgjXq7J8gjZAjSWcCBryN3xnx9x03ZwzD+f
         HsiH5K8QX227XONUZa8nBV6X6yVJpv8MBv2TWQqMPWhgunH4mh6gzQYW9+/78ZzrBiJx
         ZrGXImRYimaRkWaS1G2CMlA/ztvonjcHUdIKS7mFINtkn5b/vL0R8xBFrOGTaRFhNcxt
         4q9OuSNBOEuyD4huUSa7ky6QdSfCOQ+UrLqlTcnAOGUja3z+y0slXUEzpeatzNWtVJMM
         v50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285401; x=1797890201;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8W2nAPp5/CZVL+wnncr9E8jN6N5ddq/XLVS8Vle7pcM=;
        b=PSARNHhLLc1kj3EzpYAMAagSQjJvFWo9axuUtEfkFaog5WnnLu1JIc56bLy09cjLl3
         CD/C9CwSBpxda/tNWz9Cf+fZRbt6XRcJVUIOBtYPMIZybZNCvql3SgngDrCtL4ZU/Q9u
         cvqJS5xBWXnFxb5Yq/ZYk0GL2Tkg2IxXjOLQH8hbZjVfY+ZgfIKU9aLLPNMERWKgpPJU
         aj/Z1QLzJst7imaAiu+7iThSh3tEKXQ2v20fj21QGyWUnOmnKv+QMwDUzsccnt3sOyN0
         bFwfM/zyQGyoJfkipLhvY1qFS94p7kgo/uoQ0tnZiw/SjFB6tT2WvebeFncR6O0MgbX7
         go+Q==
X-Forwarded-Encrypted: i=1; AL+hErHJQ1edG0OW19X48lHYkrl0FZMkrlq+hCeRz6S+khRml7Im5duuFXoJCcl3QgYNrQCCqyqrcESl3b097GQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uELopetlV8vqHMis/9bos7nVm59o5uZfFLBVn4Afqvm1PZaKbQC
	nw2tlZV/7gxMtkwcvU3Qtkw3tlw6Ov6hIDFH5Y++7Z7WADlfzaA6karj3xRivQMH0YM=
X-Gm-Gg: AZFdTZfT9Vu2KnlDozrs+CmivTrpm71DnEZpJGeMpiSbcz7oKgzI17P1HM4RVecwuvP
	VDlD8OBf64fZdYcEC0ICpFWx7WqS8KQxn1hXnV5fpmcGdwXIKjwPYlyr0A5ZFfKtpN0tB9KEtE3
	RY3d/A8IKmpg049rjsjuQdo1LdWrOtwPI8qRQS0f3fJ0pV0d0mNOoP/Dm+4JhEP2qrzYugGcl5+
	hui8rzsJATTmL5YbV0NZyN3gSZJiaCLxSgJgK4encqB4BuJj8N8u3SbmvPM94Qhu8XenuwZYRlT
	dyj42xPsrc2oCUiG6SoMQ368tijyPVUjAevcJBMqlFPhf2QrTe6xPoH2t1j4fOrztXCmrMh3c9Q
	ytMJ9dm0B39ITdbJnA08JRgOJi/k1iE9ImBmE0Uyonsdyj+2tHXFz+NTx4jMKZE7icXK5Eqoacx
	LYub8ZgyqJOsfP0JgrVjD1/yYb2LFcPDo++T4K62U8+fU5M1aTLgwoTw1fZ03UAfWpcLopNi+Az
	qpmsyS3v+JL2Zm0v2l2UIxa8h56LQtzKueHOaNsL5H88+BzG/VDMlrNEckh0QKcJnrVElzy0I1M
	HKGvAwPbcH9B0K4phBAjlZjjtO3bI1P7Oo25O/Rv8D1itAXRZrDdMwGzRFODswBbjkrRgc5Pm99
	FoqyZLiJ1zGMQxYKROByWRGggaH0ydHRBqiK2fNjLPQcFkPiQTxGQh4sh2tMRUeMC4Z03djWNmZ
	bpRb9SrNpnY8f2l7nQXwI=
X-Received: by 2002:a05:690e:400a:b0:67b:fe86:5d5e with SMTP id 956f58d0204a3-68094422c63mr68557d50.89.1797285401591;
        Mon, 14 Dec 2026 13:56:41 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:bfed:7aa0:59e3:d6a4? ([2600:1700:6476:1430:bfed:7aa0:59e3:d6a4])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680942e323asm65898d50.13.2026.12.14.13.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:56:41 -0800 (PST)
Message-ID: <672d3c8125903c01314cae2a1b7514a5938d1e5e.camel@dubeyko.com>
Subject: Re: [PATCH v6 0/4] hfs/hfsplus: pass the key buffer size to
 hfs_bnode_read_key()
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ozgun Kultekin <ozgunkultekin@gmail.com>, glaubitz@physik.fu-berlin.de, 
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org, yangguikun19@qq.com,
 stable@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 kovalev@altlinux.org, brauner@kernel.org, 	cengiz.can@canonical.com
Date: Mon, 14 Dec 2026 13:56:39 -0800
In-Reply-To: <20261212104137.78568-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
	 <20261212104137.78568-1-ozgunkultekin@gmail.com>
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

On Sat, 2026-12-12 at 13:41 +0300, Ozgun Kultekin wrote:
> Changes in v6, following Viacheslav's review of v5:
>=20
> - 4/4 makes hfs_bnode_read_key() return -EINVAL on an invalid length
> =C2=A0 instead of zeroing the key and returning void. Every caller checks
> the
> =C2=A0 result and hfs_brec_insert(), hfs_brec_remove(), and
> =C2=A0 hfs_brec_update_parent() propagate it. The extents insertion path
> no
> =C2=A0 longer discards the error either.
>=20
> - The ineffective key_len < 1 check is removed. key_len includes the
> =C2=A0 two-byte key_len field and is at least 2. Short keys are valid in
> =C2=A0 index nodes, so this common helper cannot impose a catalog-key
> =C2=A0 minimum.
>=20
> - The original comments in struct hfs_find_data are restored and
> =C2=A0 key_capacity has no comment, as requested.
>=20
> The code in the first three patches is unchanged from v5. Their old
> per-patch revision notes are omitted from this series.

I needed exactly the rework of the first three patches to accept the
path series from Kyuwon Cho. So, I am rejecting the v6 of the patchset
completely.

OK. I am going to rework the v5 of the patch series on my own if you
cannot do it.

Thanks,
Slava. =20

>=20
> Ozgun Kultekin (4):
> =C2=A0 hfsplus: pass the key buffer size to hfs_bnode_read_key()
> =C2=A0 hfs: pass the key buffer size to hfs_bnode_read_key()
> =C2=A0 hfs/hfsplus: name the node descriptor size and the first record
> offset
> =C2=A0 hfsplus: stop after rejecting an invalid B-tree key
>=20
> =C2=A0fs/hfs/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 | 15 ++++++-
> =C2=A0fs/hfs/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++--
> =C2=A0fs/hfs/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 | 49 +++++++++++++--------
> =C2=A0fs/hfs/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 9 ++--
> =C2=A0fs/hfs/btree.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 4 +-
> =C2=A0fs/hfsplus/bfind.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
| 11 ++++-
> =C2=A0fs/hfsplus/bnode.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
| 11 ++---
> =C2=A0fs/hfsplus/brec.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 | 89 ++++++++++++++++++++++++++----------
> --
> =C2=A0fs/hfsplus/btree.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 9 ++--
> =C2=A0fs/hfsplus/extents.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 6 =
++-
> =C2=A0fs/hfsplus/hfsplus_fs.h=C2=A0=C2=A0=C2=A0 | 12 ++---
> =C2=A0fs/hfsplus/xattr.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 8 ++--
> =C2=A0include/linux/hfs_common.h |=C2=A0 6 +++
> =C2=A013 files changed, 158 insertions(+), 80 deletions(-)
>=20
>=20
> base-commit: d536283b12c4597f8fc8cc65a034edb8753a9880
