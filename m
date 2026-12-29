Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581156;
	b=J9YgKx09RLppmyQJVy2nnCbgdCrLw2tXNXZRld3S1daMWoJksNM7lp7oMAMzcuZYWyGM
	 blnH8nIgSHLJUNQWcAkf/+LULo5qJnTc04YvwtxaxqbZHcQ3FPgN+vGSZEshLyKZqcqio
	 PmpKwvrRj5nsldPnQj56JZtrQtG+3yK7VzqG9HQ5XKDNCTaGJeTywP3FGou/85AZbxrDp
	 Y14ZooL3nPB+OITWpELVf/WxV2nTxbJ9XoicLkC69JtOuHbfQQ3AN7XrMtPxPywW1qoPa
	 s5L469PgPICYfGeE9+foCuy/zwaHMeem3OB4TExUpE4UmpHB40nf+MdooMvFSSiS8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581156;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WVBGHY9b0lLQUAv/RJspFdgBgoD/2CJGTVf622VjetA=;
	b=F81vJ+s/c4gnMPX+jeB1PfpXiOrOceuMT2RFSAvcLesoIcDlnLgq5u+5LH8CDvEyeFmn
	 Or3Np4Xl89UIyEpCyPi2AeS+ZUn/enQkwab9wCcH3pRousDTBiQxRQgfBmvAvZULX3P96
	 gumjazKyAcMozfu/I0ipAwRKsshGGyKMZMR0VCXDXtLjh4bCOF/holluXb1vBJK3ApPom
	 kRqQZub1dlEuxT8/DEHAEWAigevwgyE/Y5xNiXPBlngqNRoS0kIGNiR7HTOKiQhWzVPUs
	 LkV/EQc05j/Qe+eOHinGSY4wSi9V3xsfpxWyc5s136Fwq7Kk80e7ANZTsJzt3gJ84uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiU9e7Jd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1CD606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiU9e7Jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B3061F000DC
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798581156;
	bh=WVBGHY9b0lLQUAv/RJspFdgBgoD/2CJGTVf622VjetA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZiU9e7Jdcj645XZyKeJWvuH0fODEg/syfdo/HDv4+ju9FoOwPUN/itnpWCI5sP4Lz
	 LyK9kfjG25WmCXTUMwNRGJUPGlnBYfGwqHtrolAehHXxd+vYFMQTM1BjkxUVMGZAx7
	 6hhbjWWi0AOvEQu+AP+PSMU335YGQqHPH9595XGjOmXFByrcrp/NfSQxM4RYcm22Fi
	 ztcqck5HD8x4Rf0vGcVwFVitBER6omj5RIAFXe+iclnN6IRTuXogCdsp83c+9Ous4S
	 xSYP7cDNmly8Xcy8L2ruZNTF/C2RtAGxUZaHj0UfKhAGSMYwQS7T5h81Kxs87ZvFCI
	 2NHU0My0on6XA==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b098d8ce5so526738885a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:52:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPksQDfHm7Qx7mkCrRc/AggqFkKKB9rHxZIKjgi+ZWhH7ffYqVCXje/nWA4bHUanno/ZEur/NTZdU1h/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFI7dGpPm936vQgzQtJlyriS+gR4MV2J9g7AFWhUBdiW4QNjQBc
	N22sGgqIXmg2DzVXZRZwwDZzmrLqBx3+Olt+t2d+Nc/ejdhadjO5Zd+Y8TUZxB5Q60dJlpfY3vF
	tblT48RlNZSmPFfm6sk3OZ7n6hmV7Zog=
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id
 af79cd13be357-9562d93af6bmr4419510085a.36.1798581155617; Tue, 29 Dec 2026
 13:52:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
 <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com> <20261229165735.1336595-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261229165735.1336595-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 30 Dec 2026 05:52:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
X-Gm-Features: Aa3M54oEEMXnsIovAt2XPa32yubJDK-BuIt9quwP8HrY_xThCgOvB8StpSwhh4g
Message-ID: <CAGsJ_4zTM_c4y8y0GwFLtMbo1-gGu7DBJM5QuMLp_1DtGSeRjA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ridong Chen <ridong.chen@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 12:59=E2=80=AFAM Xiang Liu <liuxiang.277@bytedance.=
com> wrote:

[...]

>
> For now, I'll focus on verifying the locked-folio case on MGLRU and
> follow up with a separate patch to restore !folio_test_locked(folio)
> first (while keeping in mind not to copy classic LRU's
> !folio_test_referenced() check, since MGLRU uses PG_referenced as bit 0
> of folio_lru_refs()).  I can look into the extra-reference cases
> separately once I've studied them further.

Thanks very much for the detailed investigation! That makes a lot
of sense to me.

I agree that it would be good to address the locked-folio case
first and look into the extra-reference cases separately.

There might be another related case as well. I posted an RFC
patch a while ago:

https://lore.kernel.org/linux-mm/20261003054216.9155-1-baohua@kernel.org/

I ran out of time and didn't get a chance to follow up on it.
Perhaps we could revive it together if you're interested.

Thanks,
Barry
