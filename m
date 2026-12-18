Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598849;
	b=08BB2fpsuQ/VMHeeiV/nbrmDTJXxjqZhoYctKIWVD4LU6zoBiYdgkSsVqd41kZUHpNTt
	 LIg8rgJexugS/C0H156zMs3CKrGEOWdEfypHN1liyrTYPQhYHmB8vkuE31zQeZdFJK3++
	 Tf2oN0M5qdsk7VUdryUultZpXnUcZkXVQ2Y1Ep8au/8Lh+aR7q6R+RJ7pePwXkGvroB49
	 HSYleoOf+ExF6OyLZYZOPGbYfxiZDY/+GtqpBXqf1sH1eLv7ZaNHAzz6uSFsB5hqgkQAV
	 6e42XTL89GrFsIkR/u84n+oBdbsk7R1lnHh2ukG5nCaG6RRSr6pkwlaYI4VLDvBwzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bNmU5EBS4vLY5z7A6DJ/pMRE6BEBURflezEJopbsUf0=;
	b=ANud6wQv5nI4xYi2k6VBhZJ6luCFkw3IH/kK391tBcqSHl/hHkFNWiGbayiuLsvNqo0u
	 +mw4n3A/72ixMpmt1vrXmSAtMezeke63kn3o+BvqjnlNQADA8+YLvxuhdI1FU3G+QsI0A
	 pAyRC8l9TBwtqOhvj8FBNx6op9nWXjaoVP1vttwhsiycxtp8+yn1E/o7mN4/fnAJV4Ak4
	 kkRBZ0qJx3hvgB5eOs926VINsCFANkawaBGaxECEN7yrm1+jsC3Qch8W9O09jYRBAhg+x
	 4YKAqa1/2iHL+tjtk8CL8LLuEITjL6aTZGWpD7H2EjkzcbftiQHIZbfAwH1EjSYvSnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zwTeELD2;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C734606A69F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C734606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zwTeELD2
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2082212a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797598847; x=1798203647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNmU5EBS4vLY5z7A6DJ/pMRE6BEBURflezEJopbsUf0=;
        b=zwTeELD23jUD4FLVTMn3hoVL0qR+drG9qSsG28OWDHpVwGHdmPeNqjT5rf/6J6Udzk
         xz6sA80qplOTAX7BwATIqYfW7WaZwHIpwA/k81MFv7/9UgnzU32DdIAKMQPmmwbAFJBM
         ZQeaY/m3b/9kj00atT9gIwjSIoZJRwEgSDCVSqrhTXPck3XFfbONTX9Ax+m9jvLctUOy
         fC1GOqXi6CIWbhLaz6Wb1Mbe2JkcizWovt+U0FNxBbRNVl4D2zBQAZ+6PwZ9elpJCtXg
         Ur5npHXDXUtLAtGdRaP7HEEUyNaLWSVhKNzVeECxw6mcJ65oBxYlT8ipKmOvEopaiiNt
         YacA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598847; x=1798203647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bNmU5EBS4vLY5z7A6DJ/pMRE6BEBURflezEJopbsUf0=;
        b=q9dTBg1VdaNaxDTEQBgZnTUuH2Hd1VR4TrqDvv02h4zwvrPnPqXpVwKz7uDvIIC1M0
         Han7ShQBJ/XenbcCbw25mATpNQrxLudNLKLlIEaPh1IRuCnqhONhRx6yz1LOJgm0BBLc
         MD4mKDHa/4q2IwQXoUvgtzQQXQc8sv/busEb4tjf42HMdj4CYstJopkYgYELPmfUZ64C
         GjUNL55WMrgXG8mSfWHauQ0VKyjExKAgkR5TLfdHr8aNTD/H1+ygkp8vPvOA87fR/k+i
         3Rsq4NpcmeRswenpakQcGmhw6RFeBhfl1laOjpOQMlwMOsizUQx1y9eYENSxuxBT3910
         pg3w==
X-Forwarded-Encrypted: i=1; AL+hErFBWwbFeBwRU+GhAPROcuNaGxPEX9TeSyQ49wcEd6YRH5UvjITShZXCGzc5TFqnCr7D4a6aGTILyfenqCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgyOs+AacRbhb5J2I4oguviS/KjURCsru4mSmBaxPcl53VJZBq
	cTjbAIQGx2xYB59iR0FPkkN/6Bk+PrCSpQDDG0SbJe50msMRbHEfoyVgjvklWkrryg==
X-Gm-Gg: AZFdTZcumtrN3VdF69Ni63I70bFvJnJRUONl2ee5YeeAr0iUbeDXwMwVmd1c4oARkih
	oTgD4sK+7spSkvq1onBG0MNtpkXGHBU6TpzL8ye1z7+5BRREEmoDLRbIQ3M4UQE0lux9C29KMcY
	N9Pq5o7jhy5gjrxHxxv/SgYDcYPiK6Qdap1hcIq7F3/M04VwoX/JhazRLZuxL1XquSiPPtui0JK
	2g+Y3VKnDNRdDJIYhfGKfmv0lMyGhgy0H2wBaYC3kqxbeScyhEtAo7h1bm5mS0//GC3D0BVpu/l
	G+rvfdlbo4WUcBVmR5uhOkijvL6nxwHYLlaRSJaO3RZKl3LYgbXl9Nf5ROt1l/JDeEmlWKQDFfx
	2nq6A9X4QotmL3AK/Z1CDOxwVsS5Fo8bCqtxU0bsi/rfl69FrX9V3z/QloOrtf7HXe3hnD3dIU3
	R+bGO1VE7mTisb/TufX6D3Y+vw1ceNljzgjBFqjFJkV2Ohieo9aSG8NOj0cfJlH6CNHNtD9MbjU
	0n5zD/5lfiFDpzsM/yEVIc/C+rAtqHgOx7wXsCcTMCQZHTqEUOI+U9qCagVe01LPLU9TdluC7gG
	Xm83oHgmELlbaxTDedUvn10w9iAkoQNM/A7KsXNhRjX++vNuBBXSAp9FOp39YW7ufUFL6W6e4CV
	xYIWKeg6HYP1j4pGXcsnL4kqkyrPCV9i1nGSPlo/BSZJ1plpWGNjEW26ydpPFeWGriJimbkMT1U
	sxWfI0vDh07qi0efYCYqq+qiDyxgsKI4kfd5HqdixpmshlkaXHatyQOrMIWU5Uq9/U2wSZSMV+L
	PPEbGsgjDgDi7qbdRowX5OWRrNjpuJzFPU2tc96souxXWipx6Gtx17gOf0ij7EGyfTt/+z33yaB
	DNOJsYOPaQc7Tm0I4DndnLW2Y9EjtEYdaVI=
X-Received: by 2002:a05:6402:c50a:20b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6ccaf58f7e4mr990681a12.19.1797598846469;
        Fri, 18 Dec 2026 05:00:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8d15sm3958145a12.34.2026.12.18.05.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:00:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ernis@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	gregkh@linuxfoundation.org,
	stephen@networkplumber.org,
	linmq006@gmail.com,
	juvazq@linux.microsoft.com,
	namjain@linux.microsoft.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Date: Fri, 18 Dec 2026 14:00:46 +0100
Message-ID: <20261218130046.1511128-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <cover.1797087109.git.julius@bairaktaris.de> <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 04:09, Erni Sri Satya Vennela wrote:
> would it be okay with you if we fold those primary setup-error improvements
> into the initial VMBus patches of my v2 series and credit you with
> Co-developed-by (along with your Signed-off-by) so the maintainers can
> review a single consolidated series?

Yes, fold both patches into your v2 with Co-developed-by and my
Signed-off-by. This series can be dropped once your v2 is on the list;
please Cc me on it.

Julius
