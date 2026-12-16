Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383298;
	b=q6EBFrEwOthdKJuh8OM9pSG33k12ri4J0mN1gehjtNcyAzoEnm4cNkS9TBcFSr0FNtLx
	 wnYy8jQkUBy7A8P+HenokjoIsKPj9jQva0hFn4g2mGO/rygMr8U0E0Cf89j0n3ZwVHy6d
	 y/T7fcTvyZgI/DqOhxlTzJ6NN+4Ls6fix/ixiSlSIhuF0UfMFcq7xbnPT9Kds2W8PxS/c
	 WRfZB1ZUbbXgWF56Nys9HhApEvZcbI1nIm2sY4xHs1KkRAxMbkvwvaLuUlyi9RJ/lqmQL
	 39eGM6GrAd0CspxOJYzrEW8dCL6zPy71ynHdVLstCPx/6U5jE26KABz7PjT8VOMFx7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=pcrBJYJuwouKVC/3h1Am9F+Mw6xpDGVroZHnt0uy2CU=;
	b=TtdbUJcLHhbWXcdQBGB7DnM1WfkUGuU2D/OZgF/0yqAkZ2LLCcZotdL3SuKb+r8RVjTx
	 f9gJgqrVWWDw/i0NWA3zJXxqEDKL/bIOep4ZDhNfnfY/mTuPJ6GHbfCMCG6CI2NIx82xW
	 tW9B3m0tdZJFxg7qLz7fFQsVv48640ZKdzPLDPVCwHDX7yphtCtPqMCEsYsG+qHGRyOCt
	 2Py8Iqs+HceEnVdx5cvVz8/IBUlF75sgOD7e46/7PZ4L8p5OxPbrCrdvDl4n73ntlcSaa
	 DbWbvrBzZWS4PivhEaEnhNhbj/XEJmJMIxOz6u6n46LOKR40RQzi5pxCH02K/CrO2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E74Dg6IY;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AD9606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AD9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E74Dg6IY
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b360828905so14540167b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797383296; x=1797988096; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pcrBJYJuwouKVC/3h1Am9F+Mw6xpDGVroZHnt0uy2CU=;
        b=E74Dg6IYEMuXhJlPq6Cu0d9+cR7G70JoXntrWRePCLeiGfjHDsP4m8gf8whnIl0KNi
         r9M3p1sZLU+ZgA510McVQXUJ6DeSiAkBzOXrzI+5zTkkxMxUcdxLSBoJrC9ULL/SBAm6
         mqUNshDwppjwaONbVHp2bh1hPmgyQ8sblPhRkIqMWBqq7AU6taC0/meVuwQvtRaozMEm
         iwnVPbqnd0hnSi5pHMlAG4kClCztIMCU0zA8U/GLttG/Tii5YNDqMjhHMxJjBzSloWpM
         nB0n3OTkC5vNcBI0Jf7W+CbJhXyRT8XTnqwtX7HK8ooAXDMt8IcCj8PRwEWOAXLLQvlP
         eS/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383296; x=1797988096;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pcrBJYJuwouKVC/3h1Am9F+Mw6xpDGVroZHnt0uy2CU=;
        b=xn/BXNr1mohMfzSyafI9GACXNy1QNl8mLzVUVRslWNbfUtOOzL7l+C2vEl+iSJrCS+
         KXK5dNb53zfiD8pp3BC6DM/KUWYNk33nINWi/U4EQpFCAUlsjErN4nfzB+6GwCAFcz8n
         teNiN/V7vbxjD4z+lBhdJWZHG0ckqywEQ1hFZ4eOBDRU3A1dCIzoaia1/Z50d2cKc3i8
         f4Te3L1nswpQE//xNdkhfkr2NNaiX7UaFoJKQEyn3FTdtj1jcCGiVZ15Bz1FhqofxloZ
         /0A+f5OO51dKL0G6S0IF0vp/DwFLiGEpZsiNvXhipBHJLB3q5QRN7UC1N2ni7Dqweh0L
         0u7A==
X-Forwarded-Encrypted: i=1; AL+hErGlR4Ri83ZrUVWeggGbuYnzsrD3RO/Ttab1Zus3rXh+KS6UoCfHWBtJZC1ppGnx6OnJIyedTSuMspEtfok=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzmuHWpWtCd/xK/G8kA33yf4Lz9Hqqd7NyeGRz+6WQoPG+B+5S
	hMXTHlOUN5CLWUj1i8u4jd6VuQdJKB+cvbCkv7eBezklXeTSpouwe/Wg09RNRhRrfLg=
X-Gm-Gg: AZFdTZcNiUQ5fl7YB0cZpDbrCOzdGoKM5oBL4nHUiwm7wlbHMWmCzO1GwHQyoo00cYE
	ZzrlRLAznI39Pt4yU7NKSppku/+ccGFo9j/8Ws9JTUeioeIjYC5NaOOB07bEV/sN5plTJZ1XpBW
	/swokgfxE4aGX9M3LCWrXua9D/8CfYezXT9ZY57bk9HXu1Xq84ZE3ddhwsnLN8t0rQqO0yNErIP
	vUiuMQIx4qsNFl/QAMl/HreGuKWX25n9/H42IM8SZ3Np483i0zPxOyJzmx3SJ3wT6yF1wO5TFtG
	RRc2uryIVYUgPF8gWnWz4vHydx95yqmIU+kJumWh/ZEUBIlCu56DHPzorRiUXo2HqzouwFCiIUU
	Qmk7dkli8BRMbqDN9/VMLtot8VC+oTenTGbp6+WKgOitqnl3GZVu6lxkv3cEIAU4Fsju7Vh2TfM
	qJ1YJpl6xgVjQ9Gj/1p9wsATHO2NVQiyWaVTHsR6/0Q64OcwJcq2SAbbivHgvV6De0rUzZLZDwG
	MlifbxPEHjXqubc1neAqvyP4WztMtA3nwBfIO2FJbiC896g9v9pfMJ4LIQFuIdsGnYG1x6dVEk0
	FMfweqlcuK/rKEp6yyR6gz9Jc99IM9RLtTZrjrn7tVVktm+vGawKXaSjbYJu3lRLuCWDQeLg1xD
	LB5aXj2SgmeubExzEECCKlIfaMieqUwfbQV5MfoI1/J7NSCh3Iav3pLrMXe7s0WIHid1pvszvKp
	VQS1mPC9SKt0VvkWfq
X-Received: by 2002:a05:690c:a40a:10b0:8b4:aa69:a777 with SMTP id 00721157ae682-8b7bed8bba1mr1030087b3.16.1797383296194;
        Tue, 15 Dec 2026 17:08:16 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:98a2:b0d2:672c:983? ([2600:1700:6476:1430:98a2:b0d2:672c:983])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84492e4sm17337867b3.16.2026.12.15.17.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:08:15 -0800 (PST)
Message-ID: <92e37d827d6b8a81d46f7fac817c42b47534f8bb.camel@dubeyko.com>
Subject: Re: [PATCH v7 3/3] hfsplus: return the error of inserting a new
 extent record
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Kyuwon Cho <kyuwon.cho@skku.edu>, John Paul Adrian Glaubitz
	 <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>
Cc: Ozgun Kultekin <ozgunkultekin@gmail.com>, Andrew Morton
	 <akpm@linux-foundation.org>, Eric Sandeen <sandeen@redhat.com>, Christoph
 Hellwig <hch@tuxera.com>, Alexey Khoroshilov <khoroshilov@ispras.ru>, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 17:08:13 -0800
In-Reply-To: <fa52f081cc04de01f1e0d8062e35ec9da7d4c93d.1797297023.git.kyuwon.cho@skku.edu>
References: <cover.1797297023.git.kyuwon.cho@skku.edu>
	 <fa52f081cc04de01f1e0d8062e35ec9da7d4c93d.1797297023.git.kyuwon.cho@skku.edu>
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

On Tue, 2026-12-15 at 19:47 +0900, Kyuwon Cho wrote:
> __hfsplus_ext_write_extent() ignores the result of hfs_brec_insert()
> and clears HFSPLUS_EXT_NEW and HFSPLUS_EXT_DIRTY even when the insert
> failed. The extent record is then taken as written although it is not
> in the extents tree: the error does not reach the caller, and since
> the
> next lookup of the record fails, later writes to the file fail with
> -ENOENT instead of the error of the insert.
>=20
> Return the error and keep the record marked as new and dirty, as
> __hfs_ext_write_extent() does in HFS.
>=20
> Fixes: d7a475d0c4a2 ("hfsplus: add error propagation to
> __hfsplus_ext_write_extent()")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> =C2=A0fs/hfsplus/extents.c | 6 ++++--
> =C2=A01 file changed, 4 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
> index f910699338e5..73c4107f8204 100644
> --- a/fs/hfsplus/extents.c
> +++ b/fs/hfsplus/extents.c
> @@ -105,8 +105,10 @@ static int __hfsplus_ext_write_extent(struct
> inode *inode,
> =C2=A0		res =3D hfs_bmap_reserve(fd->tree, fd->tree->depth +
> 1);
> =C2=A0		if (res)
> =C2=A0			return res;
> -		hfs_brec_insert(fd, hip->cached_extents,
> -				sizeof(hfsplus_extent_rec));
> +		res =3D hfs_brec_insert(fd, hip->cached_extents,
> +				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 sizeof(hfsplus_extent_rec));
> +		if (res)
> +			return res;
> =C2=A0		hip->extent_state &=3D ~(HFSPLUS_EXT_DIRTY |
> HFSPLUS_EXT_NEW);
> =C2=A0	} else {
> =C2=A0		if (res)

Looks good.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
