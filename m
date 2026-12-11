Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000324;
	b=M9P2AyrNAuvXkt5jU3KAAj1yMUgSycyJ8CO5xy9x2WEXmEX/2bAlRly2hez+H/ylJcJp
	 e8jC9tc7ZETcl5ywT1O+1Kchf/AaBfzM82pOSUZzZr9ErDpS8bSvuWLTzjMUCiirPi50J
	 TcMlsRnH3syZnrZZywqjJf59RxPmGnWJHX7Q8ZeDcXJiLEXTWPVML+bqiI29d7Dy/2Bth
	 SfsG+B2Za7+24XCfSolaX+BuENlGyXgiE5/mD2rjk4+7aGMDrPA3R8b16b8FLDEsF+iZ8
	 3cdixVPSTI4lP6Sych6uIltijLREQ+7mzsBGLONOMR1Sn8YH1H/YX/VYPAM80K6J2+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
	b=g2oWH6k3HhdYfAmDh8sspclufqbp/adQDxl45TQ3kdfgw9el76iAWGox53AZ1nyz21S1
	 uE2ZmJL86Rq0PevgcX7HdFTZcXAwNh23knBI/n+mwp+N5Jdzov5VkoxG0dbKhscXlxFbj
	 xW304VJi4Oy6FCxj4QY6B/r0YmMzgZy5/jVsXlqzWxXtMfcl3R3YP7smYRDzUwRGIa0VZ
	 9gRBnPoUDCYgsEKPlSv4GZNY4Th+SpP9FEdrSQoo7901O1DOXwMcT8LdPq508VkXG4QPg
	 AFQwt/Pj6rvex3hT942xPnCyQ2GI2Ulv8f+9J1nDh+Ooqq9ayNjrYy+cL0nCGQ3gg5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VHIOyF4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083DB606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083DB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VHIOyF4h
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5cd9b3131so135343c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797000323; cv=none;
        d=google.com; s=arc-20260327;
        b=KJFOg6tvvHMBC40iMawfI608IweqUbyXnvF7v1rQrHtltup8gx7i26Fnjd39thZme2
         /D+imNiGGdCtSKMnZnOFnGGsDnHVRYHXvBm/bP6QhDcUtoZPIv9AwI03zmTl3Hi1jfHp
         j8utLvGZJqWGuGMDzBVeDLn/AR0T0SVuSTswWKznyMCZGzkyqBOMEZIrenfr5QOdfjD4
         KeloV66UBRxrzHwcLqWWzPQE2FG9CG5ZGYND2Y3dk0ombZJUxWlVbaJdvF20YuDCtz7b
         +/OiNjtxitHKeDCzs+rPzqydRQmImLJzGdBrxG0CKjQrXaKXWYtt65s3UqZaI2ZNpeQs
         odaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        fh=VvFR/agyvRutBHSLHJ5w1XiUMHC1QzptD+GNUxk3e2k=;
        b=F0AWvIo9C5EDtx311yzukOqLq7+AtcVIzRHCHp8/z+gMD7UvfWZp10xzmRfZiFLxkn
         cLyVMm1aj812cv4bwKBqwTtyBhlZ+kQbDmG4YsCgJ5vcHsmLLYLSQZd5Xhj8PMg3tXtF
         Bspkv8XYKK/VORc7WlMkMj4Xa+9tcyiQJYxWQXGLce061UMvPJ7mOPjNI7CkxeOZoUbz
         UVkEFz1uL3Uzim8uy4rao7vtLANmQTlBK/N3Idyn0864PafUlDbzQlusAmayuA6l09H4
         +lMVHvYYjveY2ZWelJpab4xfd7uAGoottGERfciGyAy7a/4LGOZrH6b4Fdmr4qgpD460
         87lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797000323; x=1797605123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=VHIOyF4hgmCo34XUZ7skzGvLrpCMOyEUJKDgnCyBtvT22Bd6RzDxlFy+zZ9+e0UF55
         PtcthLoXyx5lL77UbvPwVxVkHm/jmZhCAc8Znwyv77axSvpS46fguY+QtrrshxEBvp9l
         tGeEWjSp8YVgjPYyaPNoj7tEbGb1VqMoHJSJb74IqSgMbo/Yd8KC6wFHgcKLzQpu49vv
         mSD+30GY8wGBMiCxBCrVwaXOPqHLf8j3V07DCLe6UqZh4991C0vwCwR6lkY6snpBpDiA
         U7OIzp+nq/AgLmyQamuorxsarrHErYSlVMOzfX9FBErKiXZParK1ZeizdHxTu+qz40iv
         kKXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000323; x=1797605123;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGaW5jscAbi04URgGBRVJ3+orQjvr9KEHWX617XA1a8=;
        b=UEjgidJh+IBhJYkrDfCgJAS5YEEv6abuTKl9v8zMD3iFIK3v4OGFRevFD+rH14Hczt
         z/AoiW1faCQW2GsIUokJj7qw0rnsIVK/w627rlUN7C6m6Dv3+h6AHfil8to9r4JJiFaY
         yB3SRDXMrpFjF4ngC7NObvAWEzEDvPCN3Ppe08bRaAUCvythYN/ECbNgcDSXJSgpJK2O
         J5pMy6AHK63DXbYWhar4a1967VG858izoGKalOhCht5Ow/toIiznjdoqfuVAFTiNORaK
         JNhwOApDWNTb933B4019i49g4G3EMYgdVKNw0GeEChZFLKdjvMtm1RWt1JJJkeKwbtvw
         oZbQ==
X-Forwarded-Encrypted: i=1; AL+hErGhH7wwlYeczg9kymPOdtUPoLvomJ9Lox7Ntfe3YO7NGoKd+ifrgXAZGhz4+fFoqvNIbDGGq8dMNWqPiMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+A6Bb453HcHDZid9SJJHyZhfPRCu7nJpeyHZpOTAOD8J0WDHOZ
	4RHEfly86TZ7p1ZNcG6YlpyGcaBSWZIvXlLtlYzXhgNdsshh2o1Q2Eiik3O3wKquEtcrbft/55e
	wnD0W79v65kT1hn6J4tSNdUxHHBBbFk4tZDlTpCtv
X-Gm-Gg: AZFdTZe/dQO1eVaastihofuhTslGUN5JtFHzRMsa3dhiSA70aQm8pmWWZHyeqACtUeK
	ysLRleIMpnIrjjf/r8CWYpd0o8QxLQtHAIqS/Sei93Yr9uw7w7oEeWjfsV+yXNDfzN0BwUwj37P
	wDjUVkStlq4itj85r12jAiu7apI4itjuBYhO+Bg+9NcHdCto9vtsNzkr5lAKSMQ38tIDA7BK5p8
	b8oD+GnSNqsSWBhWpUtXCc5Q1ZdzfzKBuHERBSZOjU1TJeAX5aMR56mJHoZP5jBDMlLXAm9FxH+
	O4fSPxSepoeQnGwSQJBnprha23VqSR77MWh519NkvcH/i7XBAU9Dkwn5v9WIHwGEVihLG9o5MPR
	O6Dsz67J+T1pJIZvAVI+GsefC9h+w7UMUInXWrBwZvwsLqpq0XIFWqKYNkfMpDbcVZr8Bb105yi
	BfZR4H+9Dj59AC
X-Received: by 2002:a05:7023:a56:20b0:1b6:1016:b3ed with SMTP id
 a92af1059eb24-1b618ea6e99mr1293967c88.14.1797000322106; Fri, 11 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119065812.89959-1-songmuchun@bytedance.com> <20261119065812.89959-7-songmuchun@bytedance.com>
In-Reply-To: <20261119065812.89959-7-songmuchun@bytedance.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 11 Dec 2026 15:44:44 +0100
X-Gm-Features: Aa3M54r5DUi902uqgSx-IQUn7pQVpJzg-7JPqxIj8xN2p4cU0yn7Qxxtn4_pKns
Message-ID: <CAG_fn=WeLXXmzTs-mWBuZuZEHWhaz9fNCvNyw8PYPwxygHFr-Q@mail.gmail.com>
Subject: Re: [PATCH v3 6/7] mm/page_ext: inline unchecked page extension lookup
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Chris Down <chris@chrisdown.name>, 
	David Hildenbrand <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Muchun Song <muchun.song@linux.dev>, Joerg Roedel <joerg.roedel@amd.com>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Pranjal Shrivastava <praan@google.com>, 
	Ketan <ketan.kishore@oss.qualcomm.com>, Mostafa Saleh <smostafa@google.com>, 
	Sang-Heon Jeon <ekffu200098@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Sashiko <sashiko-bot@kernel.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 19, 2026 at 8:01=E2=80=AFAM Muchun Song <songmuchun@bytedance.c=
om> wrote:
>
> The KMSAN runtime needs an unchecked page extension lookup that can be
> inlined into its uninstrumented compilation unit while page_ext.c remains
> instrumented.
>
> Provide an inline lookup for this use case while keeping the existing RCU
> checks for other callers.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Alexander Potapenko <glider@google.com>

> +static __always_inline struct page_ext *__page_ext_lookup(unsigned long =
pfn)

Can we document the preconditions for __page_ext_lookup() above?
(pfn must be valid, we must hold an RCU read-side lock or disable
preemption on !PREEMPT_RT)

Also, since this helper is only used by mm/page_ext.c and
mm/kmsan/shadow.c, would it make sense to keep it in mm/internal.h?
I have no strong preference.

> +{
> +       struct mem_section *section =3D __pfn_to_section(pfn);
> +       struct page_ext *page_ext =3D READ_ONCE(section->page_ext);
> +
> +       /*
> +        * The sanity checks the page allocator does upon freeing a page =
can
> +        * reach here before the page_ext arrays are allocated when feedi=
ng a
> +        * range of pages to the allocator for the first time during boot=
up or
> +        * memory hotplug.

Is the "before the page_ext arrays are allocated" part still valid?
