Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975447;
	b=gNASX/3wkce4zkGmfz4upF2w7G9Ol72vo+sksPL9IbnGBSRKX1jnUM6m3llaKPDA8HL3
	 F8bZmmF4aBatCPpOBWgLEMS9iAgFb8pkHvHN8QBICPJ6pjUcLP+pQHLz497kCTBpp7mkJ
	 HeOAdgX/aHz68aBBEbebNH5H9mWRKDbpvOXwozWlsw2KMNU49NelahsPgmehF1fBSgOd3
	 xhlreXj5gwWE9l+yqBekJAbWMlP/Cfz9ptG+qY1X8rOyAuSI6mc+oiyNvfVs9Tzxm82W4
	 sV8dXqpcH7zGMu6uMKSnECiJTbTwFxmMCkAPilPaE7y/PPBnpWycfpn/XcfJYR7xBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975447;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=M9pBVtZH1wPPtQNbn4kjegvLcKOkZHKZduQjmUTRqa8=;
	b=N/yHbYfxa4rxdVi3Dz6OXKnY2K6bP33RGT+hfCNKCsfyML1gUry0yj5NrvG5tf2P32qf
	 Mif0vjWChKZskfDHiPwll46J56D2NzvZdQphDq84ZGIWA8P8jwD+oXAqB0ctiRtdSCHhN
	 5acNPt9rL39cTu+YJdUwvVMy42kBN/gc+0KhT0Qm5pUdr5dNGx5+PSEHbQRzge1o2cNhe
	 /MSoDJLSg8ZgyvPlHAbX+vPCocZT9ipyUtpTEWXmkF96UCYrY2RBvfwPO0MzHq4B5WF2Q
	 ibrJqILcbIY38wLkyLCK8TQN6DOpXQjrsUWsVvR+jxrXYZVe4hSZdPmIEPIKZpDy5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="krzu1/Eg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76AF606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krzu1/Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44FE1F008B4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975447;
	bh=M9pBVtZH1wPPtQNbn4kjegvLcKOkZHKZduQjmUTRqa8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=krzu1/Eguez27MjbCrTroa4VLPDTPJZ8G9YwWeMyzXUWw+nghaTioTaHWXgI3inkP
	 EabnLofzMHwZKOCMcAbkG5GRkP5AaE2W7jD+mgEyrynAu1XEmKvkcOGD9b4o1/yVAN
	 O0K40CW3j0avwRGBYMlp85f5CrY/+6HNmq1wlOjzCAG3aUZd4cyaKORedcfFUD908P
	 7HX9B/1KX56VKv7IOcQn0CIRUvmm7U1hlAWFqjFXc8c4M688B7Y4ZUOLrwYtnal7Gx
	 GxtpClr0gFXA7Mgfwzq3hCASmVJ7V6IHXkCudvY0Vn12og7aunwVXHjJDp8wVxu2nI
	 WNOJq9X8EojwA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c598afac7ebso188437366b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:37:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEIdwWynSETjDcgESclo/HMVl+GrLWiyxTXZmaBgFhfnVHL/mRLfyo1D+8hOuFUMBS57U8+EIDrrSfp3ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSLymt4DlkhsXrDneun4//DnMhvesjfb4b9t3SHd4aH0YXrIaa
	TA+qgDmvAQ0N/zjf1R9IioDlEsHOQHK0KP6iVpXUgQIGal1vmkg150MgzfmD5fBEs/uFDIGoC6L
	vCnkPvWnSVFlBBXruArD4XOjNIrbaJLA=
X-Received: by 2002:a17:907:9611:b0:c59:bf78:7048 with SMTP id
 a640c23a62f3a-c59ea960f85mr222072066b.48.1797975446587; Tue, 22 Dec 2026
 13:37:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
 <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com> <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
In-Reply-To: <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 13:37:13 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
X-Gm-Features: Aa3M54psJbrnhnmNYQ_AJqOt6KvauK_TzzBQEw9mACfPPb30xBkbexrJCtOZP94
Message-ID: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > > Hi Yosry,
> > > >
> > > > Thanks for sharing this. A quick observation: there is a significant
> > > > slowdown in base metrics, as compared to what I see. Are you fixing
> > > > the CPU frequency, if so, can you share the frequency at which the
> > > > cores are running?
> >
> > CPU frequency was not fixed. I am not sure I have access to change CPU
> > frequency on the host, it appears to be firmware-managed. I am not
> > sure if fixing CPU frequency would be representative of real setups.
>
> That explains it. For performance benchmarking, the gold standard** is
> to do all the following to generate reliable apples-to-apples data
> comparisons

I don't think people usually do this for performance tests, at least
not people sending patches to MM, but I might be wrong. I also don't
have more time to spend on this. I did reproduce (minor) improvements
in sys time with your series, but they came from patch 2. I don't
expect this to be different with CPU frequency fixing.

I won't discuss this any further. Drop patches 5-8 if you want to make
progress here.
