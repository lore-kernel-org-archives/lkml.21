Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890247;
	b=2/dRpL6kUjH/PMSvqZvIzg7+ug3qOmKaPmO7OUxi0RbsYncRoWGJK4w+FK7wkv4DdqMR
	 x2/tVCMlA3cbY8S2fOzp+4gciCTc7P1CGatWHbjbaeisE/YuB0kpZWL6SL8MuISzZOs+8
	 M9Fmq4B1f6TdzVIRjyXer1mcYLASqV7D7RJdBFSsNoEu861svqIEoCu5dWckMSLJmt6tk
	 KES1D+rU4ihMUQmm++btaWMoPKTAx1Z1KbmzcSCfBRP4j+o/66bpK/ohRtHK6Zpoo12Vz
	 kzhWvJ9HCcdbpsonUhQz6aEwBFNJDsB0/38lDpzR2hr+UiiZdQzdzSppyw6zUx4LGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890247;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kqbJRv8x4XQltEL/SQJNoJPDBbw1RL9rbCOoCD/Bl+M=;
	b=xYOFc5mUq4Q/FO7JedABcgreEU3Tot+4SAJszWm4XRxhNRQD1otQsQE5O87f5mdQ7PaZ
	 V3o25vaj0gAk7+GZXtfRhsVeRDSIbZyYkN8wkBIZmvHOWZoFJpFlsdevZWE6/CO9i6ydb
	 ms4uEhCKh1N8yfLegnBcEXcQGiMrcbMl3DYzha1B2Hx+mKOK37kd1UUWT5+vLRsdgTDsO
	 HbBBsLSWeGRIHJFKYxJvkwqGs1vLtDBlvefbEk+ESnE/oBUZkA341vQBFl5NuPM/Ywt0+
	 coQ1hYKP72O06Y7U/iBYZ6/PY0tCgiuw/WMR+ja48su6/TYVpyQlDdzBhh6kfjLkl8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQqiiI3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22843606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQqiiI3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64CE1F000DB
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890246;
	bh=kqbJRv8x4XQltEL/SQJNoJPDBbw1RL9rbCOoCD/Bl+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TQqiiI3WCEX/IG0INli/lc2R6AoHICe3WYNrelnkYniazoiQJ5ZtsEXGMMcQ/q2Ua
	 QkL27Cnl9XE1UeEne+CcCkF03PRskkOQ6U7SQyoIS0Kf26bArrbwg9paLGbnyRSYoD
	 UyxiKWNQ+fC5MYcNck+lxuZ19xorQC0UuQmHTaMNuDWWAV3HreBkyWxx1g3zi+DKN/
	 Z5pgDtlCoODWzkOLpJGq8h+ld1Yvu2EnKpAGZx3Ul64uD2ssUq1yPnGQUcS/qy3/wu
	 1nNI+OmIPf1iCkYS120aDEmBzjK+CDj3FRGnNTMUGAXMGsZ45XVe455rvRbnOppNTW
	 QfRKvvtDkUwIQ==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9545d18b1bdso11102085a.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:57:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbpX6On1P9aB5L8tGg69fxp/X93VyUZTWfq3ClNrygQ7N+2Ui/c6mFTQJbX5ehAZCLbW4vWLS5HPiFA7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn6OyW3pgfqxM7DaUDM/8Mpfjs6WUQoMcNYfUAjKYbNX9D06vA
	eXEbyJldrBTnSK6pVta9FO5M7ZMnuAahMwqeCbjBdP32BJwScKLWQNsgH2lofwod3QcA3ucutar
	j/4xVAtrv2fGHoOzQBSoZjTEW00oWCS4=
X-Received: by 2002:a05:620a:6301:20b0:93c:6534:d04d with SMTP id
 af79cd13be357-951ddbabed6mr1088626885a.35.1797890246151; Mon, 21 Dec 2026
 13:57:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 05:57:15 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y5=ZM4FjVWKY+yhJ0J4EiEVOMsewhr0oPUBGvr7a+1Qw@mail.gmail.com>
X-Gm-Features: Aa3M54rWFNxCj_m7OB2rZ9E3y3-3N7kTg3D4xA7ZhwQks7_lB5Ad5Ql2RH-wkaU
Message-ID: <CAGsJ_4y5=ZM4FjVWKY+yhJ0J4EiEVOMsewhr0oPUBGvr7a+1Qw@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap
 is full
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:27=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>
> The xswap v8 series also includes this fix [2].
>
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>

Reviewed-by: Barry Song <baohua@kernel.org>
