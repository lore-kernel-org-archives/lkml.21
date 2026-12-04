Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372267;
	b=2c9T/nvpzxU1nprkm8qAMu14jRbwbpEC8tCdtO2UmCC/EGJEQt+CNg6YyM9M1Fa0Pb1o
	 8niqniFGFiikLiXa5RYPjt0AAr0ZQmbl3riBPhZfvJfQhT+1e6s52z8MiHYgAuQlIOQdo
	 9CZjFjGTWtAFwYxHxBiWsGpxSD4/mxyjkByZuTbB+5wa3TY6Bm4iT75tMd1yGeQI8/5uZ
	 VkbC7Zh1WbfsiN6Gl0Pg4mjWwLh4CXzOLcyeiXatpW3wGPTwP3RkQWwHq7GJ+LuTihzU9
	 ty11YweAS2otH3uXCaHs62coD4gGl0PmNxuRq24pvyrpQvgywWCRPNGB7I+lhtajQhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nJuW4jEXs2uwBeNpDSRCPwONwDIgqt5dPbGbcSoNkVI=;
	b=E/Wdm04x3xysj4pUe5YN7OPRJ1W6V0fcSnik+60u6Y72vL8SbNZkgbhUSqg9geRQFgHQ
	 Eqk7BWUT9Mml+5r1ws0wCg7T4sDxnn5scuxrNQRvyUwa3EbDWyV8oTbJLKDVhd4wM35t2
	 hGh+MA9rzEMKSgMVeVNZxMXno9rbVQjT8g5705jAdMXlEjYXD9BCGqOyVLJlRlOp696Sw
	 EOEFia/guR+4itO0NV66tghABXza7EKIGjiCJpiqd0+Q4uHtqT5jX5kHk5ospCBYHEKk9
	 Zmk91COaT2GOiX98NuB3RSCMDGI8+9DY4vKtCT2OHrSxwLAZZHMzpxRS9BdCJwvlsvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs7xLTXq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F5A606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4F5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hs7xLTXq
Received: by mail-oo2-f10.google.com with SMTP id 006d021491bc7-716d85c01f6so123183eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:17:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796372266; cv=none;
        d=google.com; s=arc-20260327;
        b=Cj9VKX8CLBJaL14/oB3EL3Pv+PoCoeGxumMs17XQZMLOGQpDljsYiQx1XuD6WftbNI
         cOyxMm8PyvvF3vh0nC7VAaeoZvC25MHY9mGtzQhCojUTPXlznqo+ET+/K+TfQrhQta3t
         UOC5dpjid7DCrdoTtCS9JsG0kkXVoy9ntDk89b+fYeyHWifg/F8Mcss5dZfjKXQujfdH
         pq3tGd9JxetBWGyBulH2uJ7PWp9i4KoBOZo8TOnDMwhFJPKAa9p/GJpfvnPYnn9ab/KE
         YJiPoRsq6u9/najTY4skeGUaeaka6+8XkhzDARP4uBmHZbDyeVgmrjIblD96hVgO3bje
         38kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nJuW4jEXs2uwBeNpDSRCPwONwDIgqt5dPbGbcSoNkVI=;
        fh=Vnf7r5sF/9v2PAcVLMFzHh8ZMmbY9U+DotNGXwefQBw=;
        b=VKM4+RvZN5vV6EMV8mL2+17l5Iw/yKO99Is8HcizuPwbTp0De137gz3EHi4BCRDbpZ
         Dxh+GnV9kR+btXCja3AX1gaZVXsKZvST02W2Bvcze71DAWl1CJsEOIJ7wsyhWjN6cjFs
         aKJcv3GHFDxohQlnzsqAB8ajvQ5uHACdWhgMExo3dCRUu0C3v33nRsjXitHWVEU85VoF
         AHjYzux2sJtRuSXyK0FRYu+o1FwJxv13tYwhiqiipO1d6lB4Nl5HekPsrjwrNdFjtky8
         2JI6qnUGF3gcxgTn80IXD08MjcGZMhapbq5GPgtp2EYkeemO0IzhGv60Fu4MI6KnLyJI
         1R5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372266; x=1796977066; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nJuW4jEXs2uwBeNpDSRCPwONwDIgqt5dPbGbcSoNkVI=;
        b=Hs7xLTXqqEreHm8/BAxb5uWa4qebfXNkLRx40Zdxbnml9zCEp8vuRppYyra0hg8i7c
         nN3my5PAG6itpC7SYq7sCNbSto/K4+d4HP+uOm295lt4DQK7IxFY0HZx6WFkdacixGC8
         +5KsTkyVSwBNRDGC6Iapa6aowjZqI6Xjsalj+eL5zJI/n9Vu+PdM15lkwQSJ2dl7rdYy
         zLODcznmbiVVmrMUaqJvS4TpokcVs4bt7V09COZnXeOsbrvme2LbADY51emzj5czR0YY
         GGkpqevSp8McvKFxkofTbg5oHgt7U9DpCe0kg37hs+H3eHoLWmZJ5wu+nRI7iXAVZK6K
         jNOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372266; x=1796977066;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nJuW4jEXs2uwBeNpDSRCPwONwDIgqt5dPbGbcSoNkVI=;
        b=H8nv+cX6rWbmQ8WYmr6Y1Tj3C40K1gOHYr6d8PloKsEJVZkh+x1/KjiNRtfbww9j6y
         uZdXiHWxwqURcazrCZMdsB7qSHdHbN2heFobVKBaZQSd7X2iU24vvbOTXa1NM37i+3Q2
         48oa8L4zwTb8sVj+iLv8YDSXuc3mcTRhxLp7lbJnxBV/R83tWazA+H/b70gDt68+PqMj
         L1q6d4ZpCqVKHJAZ5R70lctf04SbuQt/+sXPqoM6p5qhUPv8ehOGXK4xqVn1D+HkGfSD
         4abp3SNArndGArgtIUnMoJLoCqdpGnIb95mAXCpSm8fYyy5/LHo3n1pAFdxKU3Abu+ZX
         fJ/g==
X-Forwarded-Encrypted: i=1; AL+hErH1KFgrYxYzA1zYpWYbkzh4+Al4bobsBO2MGHnu+yQoWvKtNpB9XzFH0IDmCkESHus92LjNCR6zWA5XP/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W3UUNLDeZWmdYuWC7gj9pxjWu+jzCbtmcmpCMBwWjnljbwVLt
	gfOn/gMOnAAXt+OW/m5Mc2EXp/GIhyiv2azl5CoYV/lvZvH+Tq6F0FHgV0yYi89oxBQehCTBqVa
	bO8Lwu0/Cy4CK6CGHdaG8jH/qet+om6o=
X-Gm-Gg: AZFdTZfSWa9hWT8dy4Dh0ZC52d7d87MD1uUxhgewbkizsvKGC04jLaoRioqmfQgY3yo
	cSTdolMCYDmlC10HYGH1WTaUmew0nXIa2dU9Qh2hpKHuYmV7nyrYlle3WuQPjzFlf/LfHQWwMpg
	lvzHq5gVTSyB1RmcEje/XDr+VSm8sa88FaPHQXVWye6ivdo01+zZpXG/TP1BlybqTfzD91FZy/H
	sPSOzc97tQ48fvoRz/89pQHNQ2tJVwzDUq2g1UQTkWMB+M7KNjWOzTNN3qCHE9OHE9f58G30Nnr
	PzdPHgPjxwVfmr0LyR0FXDWoizlIISXXvejND4gRu0gjydKNN8dFxWYDot3w8x5T5+NOakyM6my
	nhl0nbXtEgQM+uFBUqymfx0zQyBqCHiBu7K8i/z+ztrkzfA8RlJYw+IlVH61JWdq72XNzbWqIQX
	wp+Ut1NB6DA3/Hh8mvURtgI+kczT9W2D8f3O/qPzsLyigSvLB2XWaeZQ==
X-Received: by 2002:a05:6820:a703:20b0:71a:eb63:f390 with SMTP id
 006d021491bc7-71bf2076d3emr788411eaf.57.1796372265737; Fri, 04 Dec 2026
 00:17:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102214201.55330-1-dennylin0707@gmail.com>
In-Reply-To: <20261102214201.55330-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 00:17:34 -0800
X-Gm-Features: Aa3M54qHhxNDx1B4GHDZA1RD3WXJsc0BLxd_D06EXHm6fArz71wVtU_aM5vvr5Q
Message-ID: <CAGEkeHdx0T7agh3UDsDajbehQTqQBD7qsSL+4uBZHxJZ4Rx0=A@mail.gmail.com>
Subject: Re: [PATCH] jfs: allow xattr values of USHRT_MAX bytes
To: Dave Kleikamp <shaggy@kernel.org>
Cc: jfs-discussion@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	Jie Liu <jeff.liu@oracle.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 2, 2026 at 1:42 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> The on-disk EA value length is __le16, which can represent 65535 bytes.
> However, __jfs_setxattr() rejects values whose length is equal to
> USHRT_MAX as well as values that exceed it. This prevents setfattr from
> storing a 65535-byte value and cp --preserve=xattr from preserving such
> an attribute when copying a file to JFS.

Gentle ping. The comment added with the check in 0439e091e3b1 also
says the overflow happens at XATTR_SIZE_MAX (65536).

Could this be picked up?

Thanks,
Hungyu
