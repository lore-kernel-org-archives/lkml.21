Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042347;
	b=CqEsMf0vNbwfG4P49qmt87WTbhk92FgGA9BTm2rJYBv4Tg3iBoLDhJ348C4F19lcC/4O
	 n7WUvJn7lxPrcTUExQ0EaVod+lbgtKco0xha9mQpzI29dpVw3PSTexLG1aOyz1GPyTArN
	 wIhttUzMO26kubSyh8eN6VlsBVZplBM4r48l6j8FL+OffLyGWBPcB6j5+e6OqFOK1HXYz
	 SN6vNUHyBQp3COLyXtfmtBI3NMlSbTNTSFuEEyXgyRjQdnyxnSw8ZWkkDw/g+Ti7biQtR
	 nPbd2b7ATq2/s/kqPiAZqpahIoWyT4XCMYN4qaZQ89lYs/UJdVRX54fyje6KqHZ1arQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
	b=b/AeoFaCMyZGl6KC7kSzR2LW+45rodqosPNLGIlD/kFQoRNws0GFrAx4rrKBzIyPZY5H
	 r/q6T5whtSkAeAgbuM/ikbQ4yvwAEDu8Y2qavnwYHqGotgBrO7Q5dkhOv/yJDOBpyDMKO
	 dJ4x56+SnW6yJ8DGIxHriUQckGd1dH9xa1LPMTT9KvFN8jK+0Gygz1simzefuTczx10wd
	 jIqllIrNrMGiYfZ7LBEta8Vy5PVany/qdmRAMUrkspBAURKUB8Y/pbH9dfTHvgo7E8ZRd
	 nx7wMZH6BCg40dGQWlkiuQw27S2qSVUvnbcfkMcZFS65lejnbwCcttH1aVDOH6FAvgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Q8QMtuso;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301EF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Q8QMtuso
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1764053c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:12:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798042345; cv=none;
        d=google.com; s=arc-20260327;
        b=X0YKjloDFlSMJmqTOjb7Z/jQLCk2nwLPkAHRera2s+Tok43p+BwkdVeDf9fb2psdOz
         XD9/Bc9przhWRLdnuNcSvMVyR/FeylzcmaJ3oNX81tFuFUT6lBDFmz/j7AABpIHheV2z
         xfddYRmwC9v///Jb7v19+OKSSkr+0z48Ki3kjy0vd0O4BkVmEDFg9XGPnLk/sFa17aD2
         cN+eIXPW1EGgCvHx3a4fN1/tomQgeZbFfzOuwtdICP6GbI6L3lDVMeoYTN6rP7IP3wP3
         NVbVTiZQS8VgmNiF8OCA//bDjjw3flsGDZFBhrB2ZI7/ULaKqsBZIqVa7pz7AEudKdNn
         MahA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
        fh=cGYhEAikH5SYLPJy5vLAMO/i377ZcUVfwrC6YRMDE30=;
        b=F5NuVqJoFnFcwEg5QEeaiOPhvkOJG9+huK816djND2rwClEKW47Fc8fjDG/+0fSC2P
         gmxWAXKSfhr/TgqfIInRHtYuNbstyLEgsiYoUo6O7IlY8BebO+k02Np1GAy7QOf0ITQN
         hAb6oYPxFtc55Evuukrja9rdhLaOm0hZs17q5p2JO3SVUgKYfP9yw553/52IQzrukrnE
         yaH9fS95BUyPOqW1MbHHNbVT8g+v8+at8wJXjLx0ts7RJQWfcFsMWMp0S2pk6+c3Q0Zw
         /ucvxU21qm/x+0sQqOy+djLJs/xm5QfIhjj6/rDDYZoXSyOi1NryqjxlmsWUo+i6+a9v
         /KGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798042345; x=1798647145; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
        b=Q8QMtusoAcfD58b6FNvzvruo3uHII1bC+Ba4XcplRbdnNyhLryk4tB0Q+4iCaj4rKL
         anpDjJ1Tv7KfuwZuau7S+Z5sHF9tgkOXFJiud9IBe6JiR3rE6qu6eOeGmUn3t9A8SguG
         uEOEvRf5NDl1OTPL2pVyjumckWL3gYRZQTpHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042345; x=1798647145;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
        b=wgZ26tSKv6w+GeNasJbYk6tjRlNwCtHKFNMvZiLGjGxOp6O+FPLMigRqJBpu8VVIOf
         m3cXaHVaPgayNFzuz+LsWcCLdXDpV8XuX6dzkiSv3tIZiEMYZFwS1By6yACrEX3PQek9
         /bG2cAMhPSUUD9o5eBIv3TPX4UuZfF5RJAqf/Thjyh4Mb+bQgvOI+yczN+kR+vApquFT
         QSidcJYJ3jAo5MYWERbAFf/d1aLljSgfDOY155W5VkWuBtgtJOBY9FdU0uoev8+EGj6+
         xiy+X6tk8euUTeSt/R289YY8UxERIbU8iaptpJU5/4JOrj9FcsGpC45UVhNaU998WxSY
         J0Bg==
X-Forwarded-Encrypted: i=1; AL+hErGyOojdsQzAKe4JCfAT+Y9ojkng1vOpNuNhAIR/X+bKyacnl2dnyfMHIMdUOuOdhum2S+DBziC5hRme9Pc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8fYjdlCOCVEuucGzF8bHB3DPdGy6/6kTxwbzFuBVYz1GB4NYP
	yTAcglPr3dHLLBoKWGvjBbntweL7rnPObazmqonVKUbvW8H3AqS3SFoMR4fSN+Aoz/JWAgJykcq
	LjU5GqsDA/zVLS6nYktMloESnthKdDeuL+MOgi7DvnQ==
X-Gm-Gg: AZFdTZfzvvEifGkQQ+n1ud3eVAZUvnNHrEq032uzFdVdi7D0aUAsXe5rLXSvfjMrH7g
	M7etrlJpQWb8gRZyCI1ncERtXT9r5/nXPj3Wvl01whsQq7FNUKfsxVYVGfm5wYut0cmgA1DK8kZ
	1x+eZfqAHvNuE8NhM6kNDSEfDB14RfaGnw8BsdFGnOiY0bKk8TbHxbtXatelvgsiHll/0ZQEpBH
	JMw8ML6PVrfo8BKzJSNhzdekzS6H1Pgh2RMOhsGP+Soh3xmxGcYVOOTWdJu2vuNFhMOTy5FqqQL
	wM3FVOykKOZYNMp4YZngjHz2vQNjsiLbNVh+0rYi327AaG+rNreYZAGJNA+jLaW6lIUwlItIFM+
	gu0pundM8CKvYmSNJf0FCLxYfoX4yRaZXbtTLbb2r///YE2DOQXlxDi1rM4AuTp7hPINq31j1t0
	QK3wSpLAn5IzPykwyY
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1c9b6b6c44dmr4848304c88.16.1798042344856; Wed, 23 Dec 2026
 08:12:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 01:12:13 +0900
X-Gm-Features: Aa3M54qUDG2wurucFOeHrLTuNycFwImecSS21cixb-S2SmWTseVRvUBSgO21yr8
Message-ID: <CAFr9PXk-D4Q=4h0qhzrukZ-R_TZQEZ-JLCUv12hk4ucv5UwR6w@mail.gmail.com>
Subject: Re: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Dave Airlie <airlied@redhat.com>, 
	Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
> R300, SI and CIK changes and patch 5 are only build-tested. If you have
> an SI or CIK card in a big-endian machine, please try patch 2.

I have a HD2400 (RV610 apparently) running on m68k in an Amiga 4000.
I have my own set of patches for the radeon driver (big-endian fixes,
reducing the load on the CPU side, disabling any memory access outside
of the VRAM as PCI devices cannot see the Amiga's main memory) and
fixes to mesa.
It works well enough to have 3D boingballs bouncing around the screen.

I will merge your patches and test.

Thanks,

Daniel
