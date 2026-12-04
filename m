Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423685;
	b=O5JKnZ+C5rBSbTyEgTWKsUBPg4eo7d4vdDI0MPu0MMI7ifr+vPig5zNs1Jo2p4AnDO2X
	 iJgfi1NLWtJJ6ucmI3w2aQngKiIsYY+Lmte1EvCg3n6dfvBijzGE5VqV5/f+qu7rqjTgX
	 Dc1Ov6rqJR4kzgvEDPBE2nufPGwmQ6sDPAiNeDuim4VGdltcGJUsDuD9A+GRistTVg9Xj
	 H7deEVsPvD+ybO2jj+f2W8khJ4L1OwQg1a4YFacd97phCWzrOleyFkdl+2RAF4NemQwxE
	 ytjtuD189+G33XauLH3csPDuXmSOcOJ5IRr4m0VwvvVsx8DmPaVL4MzKzcabAZskdwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=HcQSu75Aa3iXYSanJ0WNEsqeRopITwhMEu2a1CGiHzc=;
	b=fyj5QBz4M+Tbc2z2WpUPsqMm1XRZW1C6ZtZFsFWfcTr5h/vR+xcS5QJxH3jxE9Q8z4kf
	 iSaJNlnK26p8a0YA/d0xQv3VfBivpCI2ndoSEFe6l3v+OrUHVc9D8HVojFLiYQsaoJxKH
	 ez9Gbvm4ZxpyR7uTonXNFFqdXMLmshz0M3i+pkbH+BcTPT/hiwwXLb+Rcbn8gkGuQzf5b
	 YTD7O2vmGGIrBUJrqEMhg3aBjy35l0M/fQD4rWEcKiIrDn9TdDf7h2mE9UGyrbizP6hhR
	 ji71BOof1eNbceDcdFCiBcHa/ucdP2ooC2H0v1whm1bRd7AXTbE9KkYrklSSL+Ia7Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sj87dEwh;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C25606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sj87dEwh
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4fb5d96b3so22305817b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796423684; x=1797028484; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcQSu75Aa3iXYSanJ0WNEsqeRopITwhMEu2a1CGiHzc=;
        b=sj87dEwhGfEMRShRFJHg0MLX+8o6ZueAxoBhqj2F8XMHb+hIcmNEUO0mdZScp89gUb
         1dn02H5DdxKAu3gww9SMljHJcf+XalMG3b7jc+mnJZtszryfjgvbRSjSTdE49sf+4p+v
         QUCkRZD0xagI95VHgQFAi2kwLKDbyoW60ELheGe93OI2miLIEWG9qf20pHITyyEHN692
         OokVNRkO90GwGTSnsznuSKAQJlrTF+3WA3XjH28kKOP8AofVaqbFf0oFIaigwa9TkT5n
         /2tLFzhl14IQhi1jpLr+bEFAOTuFZ1UsgZk4GbWosMoonRXVbb6a1oJXY9SnFknGbGIC
         cuPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423684; x=1797028484;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HcQSu75Aa3iXYSanJ0WNEsqeRopITwhMEu2a1CGiHzc=;
        b=danSTXhBc3sC/OnGXhzbcZcXsjBwwDFIEU1Z8xs1+3jZU01DPFYBOhHuGkTgpzOlNm
         NTmMyk8Flej/lk6+PDdU1scbyX7OKxv/nawz2Om3cjiR1V6Z8SWJMK2+IMyE3dHrmgrH
         UTbN6JCXfTZ+pl4fUdHy7A7GWvDoPmKayxer2vz18AsMPmbxNyjw6DslK6py9uT2w1VC
         jKW+e/3SsdXlHXjx2ZJ+uF3ome6ArYOFisjTO5rfx46jTHwz27P8T05J6UQFnIcqy1aU
         lfbN3+HOVeh+pol0nhqp0WgbId1Zb2DSpIGZ3ocmIZb19JlSxC0uvcXaXgA4JvFYjANf
         wf1g==
X-Forwarded-Encrypted: i=1; AL+hErHJCUeoGvptTTVnMpC+5lwQ1lUGxJoffNc+6QW0vW747JgPC3fPyVRoGVRd01qRjx4UTe1BQKvO/QxndXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbhrEBXiuS2uymyCu/tmkyGco8qJgOe4/72WQAgomMAXU0Tgzg
	PJ35840+ARVQXJwnoLJ0X3Qmp90mAXuisaDvmRr7uWLBa1K1YGtgzT08FtdQy5cU0CU=
X-Gm-Gg: AZFdTZdIpJuBVVi44ezYSle/SouqK5HuBn3+W5PUlz+A5iPPvrxJW+TIda0IvHpbXWo
	GlRgtL2SgOzSZZ+SR9Rq9YqXCCSeGfkmt7Tl+mVxLFcr2pMnrWA4FLsZBeoSHw4ndJ6eD6MxAa+
	IbK9d2RnLBlWeW65ZZ2weR3WsKApsUDnjESenoeAZdJG1aYvI7+3km3H5FIS1medmw4HlNk/3nV
	NzdIZNmI4yROnx2rbGjOCZrqoqWKoHFoXlLvrAsDFSw+xJEeS+L44GsgwgnIcHssbRz6cXfPxeU
	YXCqx9RTbVadxeOSgYMo0TDtv4FokDc5f7qXxxWJtlKNR4LG7MpU4lrFz8BgBsL6/0ZkPiS7INM
	rtUqVAEQdB2GnSRpThc4qHY4dPR44e5o6dnKH7JNtXN4UTAYAOP25626Q30PgXF45nrJomdHi1N
	SW689T5e3VJmoVQPVXE3fFdogn2Gwye9qTkvrJf7Fiio4zT1VMnUDHJgQPPwhoL/Pq01WpteYlG
	JYVmmF09HgiVyYQkTLg/zRC+yIbdNXnhsE1dL62Y1f1YW7p01aIyd6P9GExmhghkn6rszQ94yzw
	1O+1a+Rh+OjwIy8Tq5v51mlaHlqoMZYY5a2hKfrdh15ecfdF6JXQrCxP3nwtfN5p/23kwSrAH3h
	zZQgtE1zPu1NrpPuV0eioBQe4zxWfjblaAwfVeJFk2Lhm2EoGM8Q4EurHOvyvywYdt+aoxtJs8w
	Vr6e2bVwFZCsivWPvg9Mw=
X-Received: by 2002:a05:690c:f83:b0:8b0:a30a:7f31 with SMTP id 00721157ae682-8b660dd867bmr19263467b3.29.1796423684296;
        Fri, 04 Dec 2026 14:34:44 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:d9f4:eaa9:479c:5d66? ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm15571987b3.0.2026.12.04.14.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:34:43 -0800 (PST)
Message-ID: <3e4cc0d3b1a8bf9288fc1ec8218ac67ce69c1f64.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: clamp catalog key name lengths during comparison
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 14:34:42 -0800
In-Reply-To: <179636379461.1106205.15423253231491526241@skku.edu>
References: <179636379461.1106205.15423253231491526241@skku.edu>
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

On Fri, 2026-12-04 at 15:35 +0900, Kyuwon Cho wrote:
> The catalog key comparison trusts the embedded Pascal string lengths.
> A corrupt length can make hfs_strcmp() read beyond the fixed-size
> name
> arrays, including on paths that copy keys through
> hfs_bnode_read_key()
> without calling hfs_brec_keylen().
>=20
> Clamp both operands at the format's HFS_NAMELEN limit at the
> comparison
> boundary. This also preserves valid fixed-size catalog index keys,
> whose
> outer key length does not describe the embedded name length exactly.

Thanks a lot for the quick v2.

Could you please confirm that the reproducer doesn't trigger the KASAN
report anymore with v2 applied?

Also, I think the KASAN trace from v1 is worth keeping in the commit
message, because it helps people searching for the same crash to find
the fix.

The bug goes back to the initial import (Fixes: 1da177e4c3f4), and the
fix is small and self-contained, so a Cc: stable@vger.kernel.org makes
sense.

>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Replace the record-size equality check with Viacheslav Dubeyko's
> =C2=A0 suggested comparison-boundary fix.
> - Clamp both embedded name lengths to HFS_NAMELEN, covering keys read
> =C2=A0 through hfs_bnode_read_key() while preserving fixed-size index
> keys.
>=20
> v1:
> https://lore.kernel.org/all/179619831256.1663618.8521911735854986516@skku=
.edu/
>=20
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
>=20
> Tested with a multi-leaf catalog created by hformat; mounting,
> listing,
> and looking up files continue to work.
>=20
> The reproducer is attached to my reply in the v1 thread.
>=20
> =C2=A0fs/hfs/catalog.c | 7 +++++--
> =C2=A01 file changed, 5 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
> index 76924783b136..ef9787d92f5d 100644
> --- a/fs/hfs/catalog.c
> +++ b/fs/hfs/catalog.c
> @@ -171,6 +171,7 @@ int hfs_cat_create(u32 cnid, struct inode *dir,
> const struct qstr *str, struct i
> =C2=A0int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
> =C2=A0{
> =C2=A0	__be32 k1p, k2p;
> +	unsigned int len1, len2;
> =C2=A0
> =C2=A0	k1p =3D key1->cat.ParID;
> =C2=A0	k2p =3D key2->cat.ParID;
> @@ -178,8 +179,10 @@ int hfs_cat_keycmp(const btree_key *key1, const
> btree_key *key2)
> =C2=A0	if (k1p !=3D k2p)
> =C2=A0		return be32_to_cpu(k1p) < be32_to_cpu(k2p) ? -1 : 1;
> =C2=A0
> -	return hfs_strcmp(key1->cat.CName.name, key1->cat.CName.len,
> -			=C2=A0 key2->cat.CName.name, key2-
> >cat.CName.len);
> +	len1 =3D min_t(unsigned int, key1->cat.CName.len,
> HFS_NAMELEN);
> +	len2 =3D min_t(unsigned int, key2->cat.CName.len,
> HFS_NAMELEN);

min_t(unsigned int, ...) is fine; plain min() would also work with
today's type checks.

I am guessing... We know here that Catalog file record is corrupted.
Should we inform about corruption and recommend to run FSCK tool?

Thanks,
Slava.

> +	return hfs_strcmp(key1->cat.CName.name, len1,
> +			=C2=A0 key2->cat.CName.name, len2);
> =C2=A0}
> =C2=A0
> =C2=A0static int hfs_cat_validate_found_cnid(struct hfs_find_data *fd, u3=
2
> cnid)
