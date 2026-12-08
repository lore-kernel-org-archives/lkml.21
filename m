Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796710445;
	b=nuKxZOO9ytFJk8H1K2USAkl99m+OZE01vFREpUca1MBC/PidwYVyzw/75uS2+kscIuHG
	 rdbDvVOWe8hcg+3770G1LAocDk+qAm3ngzLiQ52V4RDOnxGyfUKP049my/K5fu5axBqN6
	 KtcVIcvexZ6BuCyFYEZR1iT5WNAcEHo0LR/N9rRE70gFG1pmAEaKjO+jNPdKtsUwokXeI
	 DfHd0cKKjham15ujUK1y+6QUzym4FC1NP1ECG5Zw3fRQNXF4q38p9lARMKCEzE1ZN9MHc
	 b5SXGH0lxWWOxcWWhm+cEfykXd3b8kTpRnNHm0hWpAdK68au+jrJ8uj52U1f+LsVfNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
	b=YQa/nwgl7goJczkjC3bDPDLIqnpOt1pC4FtjEGLcinWSAhfwdmpZ7yE8Q8xJCIdIX6Nv
	 j1/i9MZ5DA0BH6Lc7gQH27a7aMlksv52qTaGcmgZ5Ntqibdf7ibx3fgIf9QB3c/7xvn0O
	 ZbSCtL6aFSrzuRhJHmreiVfoVejZNuKmWvAyD7526t3f1nGF16+ClCYDadrZJrd0H0XTO
	 9J/lmRRMF/TMhWnCjdAQudEC8vkuEJtQPSzdDVie1OmVdmDUbwuoFUOm4raZyH0m21Gxw
	 zBfM1lUUdd/XsCFPbfE9FYZCj3/r+fNbSDGg7Q0XRW9G2eJ7NacCXXzwYt/hk6R2Nlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MbsEQ71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F61E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F61E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MbsEQ71
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so180819e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710444; cv=none;
        d=google.com; s=arc-20260327;
        b=D20pdiStnS4UA3o8u3eZKitAjG7zm/sR03fehoZ2yq2zQ6R/MocqeF6ZARnVdzf57F
         L+nszVMqQZjiUVJpaz2N6V4rsXIDhZ4UlVRM1cx6GzKwZcHV0mh8HdZUTPrW7Uyc9j1s
         5vwrBMt7YQTvxF7H5/HXM9g53hj+tEJxu/2MeucVOtrYvCWpcwEH/mxuiB4OW2tvRDl7
         YQYqRuXRZFqzPVluDjt7BY8gKiYgogmsl62YB7oTdUMmgmbZkd2prmgOSIRATQNaZkhD
         r4+3Sj19GQl1fuetWZdO8GXfhBQAHdpDcmffwHMJvbcMbaAPpaHeGiyJMaKIW/+SRc1a
         BmCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        fh=EWwLxgTmNDDzIdyLNuFkFwrNNp8ly7mx7jXVJ9UBMWw=;
        b=aYkFRWv0GsR4oQlcNwPVL5rEU5UiGAUsdNJZ5xKOi6FftIxDNFtwOnAEJtYjy0Fx05
         cp4ySVuXrTDhP1cEqW7a33ynZKEjxWkQzLOfuX8u3HI7Qy3NVm4ORE4RDsUd8+RiK0cT
         nKcROdGlrnQ8Px1BEpbbuJ5tb0cPCc7LFkvttZJiPt8HRS1vUqOYYTsTjwsRtq7yucKP
         MpZxjjsRIlSdXo/2HoGAI7PvkFYQBRVuw7ijckUioOB8iv654BXnTREIsACqJZbX1c0v
         qe7znueLnEZeQRL3XKdtjndjzAULk4DEJv7C5aSEpIWay1xqnv9oHiyvS//bC6EAZgr6
         HfHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710444; x=1797315244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        b=0MbsEQ71a3kF+SIZPFE/ZJwx6s5wgiJnarcYiK9g6hkg0Rkc4sjsqddvjpoNB7T6qo
         eqgXEiTsO1sLLm/HPCj0zedS+pFBr8iSq00rLCPb6FEY+VhnaJvMcjhvs2vP0CkF4/XP
         rC5YZqYSLH0zvpQzJBZt/ofib35D5qhwa+miL27cWmihfNgNSxde5NLBVtE8JRUYkmEo
         0k7lNwPOIIdbg5R4Spy3+CGcZH7L+kccKNuNR7r8xEOZ8FGj3jI9Pt0/U9qog7UoKgH1
         /I4/7My6br9TDDcQvh6HNT30OGNgacxrtwPgLc8bAlO8K75+r/bUx4KkdP5Mg++G82oI
         r1TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710444; x=1797315244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2F1zxzAZp1cm7CKNgDthxT4hzTaRVLEloXkhIqlGoQ=;
        b=hcOPHWuD3EJxmfRJldUpTKFPYRh5yO+G5FWv9CLCyhK/atZ1SF8NeadAKXBCpCRoSC
         jcnRHqnKX4Zjg10+vaRVG1V0AhxL2qSj+jgzHPXFTiWShonTxh44X3wIdlXNVlQYd0eE
         DUubse163PkGQP9Wk48MqAnRF1OI3NSLZyJhR+vrGw3G5fFfzXYOQ+TCOtx72iEgL3IO
         ydVOnXj3f4+Odc8wEg7ykTe1ps20HMFn1WX4xO8gYsZb6DG+sDCJHtyB8rUvdgw3R5an
         eaqBqTRnxG5kHrOrLiW/IvoFEbrO4khzISh5WeA2Q9sdF8jhtKOv0mz3ceBXerjU2mKr
         W7dA==
X-Forwarded-Encrypted: i=1; AL+hErFHRe5o2MbfAG4NirKnVLGq7l3ydSQCD5RsOOm5wafFT8qlbO54vNWN0ICDAFknZftw2vBDqUAqI9p/nhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1ouSGDIN+br5qhWN2hO/vpqN8p1blPB/U4GjX08MullyvxbNr
	ealG4JqGPfUIs3duOZlaFsYaO6xMMfxo0uvjm0lwkEeMBoW2n4JBc/DF05FFKGl63N+/5zV9auE
	JF7o/WgQn61LlWyXWQOZFCZNgy9QYffo=
X-Gm-Gg: AZFdTZfI6cM54Z5/2owQ17yn7x6IpIySLKQfnZ9gJ+247IFSdKqyrB2CjRlHPK+XZ8D
	BvP8+ZttN2EQenn999Y5FGOFLF3JeqsISxEuVqeUpafato760h/59/VdCntrDg6hbu3Ks6iD339
	3U95S+TVb/GxygSPE5b1juvbfiUE2rXvouir4W9xBVyZnidqiaCksKpCy9l38GpR9jmovLIiAmz
	ujJnzs1bzEqKVhpHrZaGw0qmcFaV+IWFZ0NdDL8wXKl+yKOhouXD92ebK4Tj5npBFmTokSonBL9
	vBBWHhv3fW5ag1XY2p7CoiketqNXPZrOMPCZcFZIFCUu2bDt/gPypr4D6Rpa5Rygu+YPeGrETZb
	b90ymgxKzazJsm0nxzXjGw1d2963beiLZ9+PEgJo=
X-Received: by 2002:a05:651c:e0d1:20b0:3b0:3bf2:dc4d with SMTP id
 38308e7fff4ca-3b03bf2e29emr1499741fa.0.1796710443584; Mon, 07 Dec 2026
 22:14:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com> <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
In-Reply-To: <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 8 Dec 2026 14:13:52 +0800
X-Gm-Features: Aa3M54qK0lq8xFhgvyLfhMidocHfkZ9ftKOEg1PbXKysCoBe4qsbihcQ9t8hCyg
Message-ID: <CAD0eUra-8mHoKF3H1EsKZfisyGN_4UvGpK0_twJXfCsmDkMsbQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Suren Baghdasaryan <surenb@google.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:20=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> Hi Chuanhua,
> This is very much in line with my planned refactoring but there are a
> couple of changes I want to get in first, which I think should make
> these later changes cleaner. I started the refactoring over the
> weekend and I think they've come out quite nicely. Let me clean them
> up this week and I'll post the first version either late this week or
> early next week. It will include try_lock_next_vma() function which I
> think you will be able to use as is.

Thanks, Suren, that's great to hear. I'll hold off on a v2 and wait
for your series, and I'm happy to review and test it :)

--=20
Thanks,
Chuanhua
