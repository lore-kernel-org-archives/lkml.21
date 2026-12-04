Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796368366;
	b=cWLEkbu1eJfkk4HyTlYr3HmyhoU9/K9UMCoKIy3fl6EJrNm9D/BSIk8plJvnHlLOOPvj
	 GyxCLLeNK4zeIxIWTvOdhP+6N6NGoIrG0jXIoxvV6YHyva2a1Goj5LljvNX0MEQR8l/Jn
	 H/9fx2WnvtJIrUO3FzqrTWzLHWlXSkNJFiHLjFervVEdrYGzRdxdBTa+lKDJG/c8Jfhrw
	 P+MafF7Rj1OHplxXZVuai7+RSOFRGTDrzO/pQwUgLLFu3e1Wq8HtLAbBD6Sn9LJXfubEA
	 lJEy7AoFil4B1h6MrBYCc681yWPpH5CtEBl3AeRgkudKuMDzqshSJJrDwmjTiBbBfoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
	b=Gb1IPZlLnUfxK55j2Izi0Wl+MvX7bOTVGJxtyZIctxK07DlDlhcVP/t3LtxU6xNwIS92
	 ymSVtSvO/GnQNsHA4GgRaUDlPT3ioB0/rqKog9FTpRyKo7Ji682jQ+PrKSd+W6uDWAV/+
	 AdbJTIX4KC+jKCvIBvwIwiICOb+UkkTOmX8CbGt04Sz6c0N4Qy0qacja9m8cvbT/22B5j
	 pWm4LLmNIxH/rTaB2xSZm/LOZ0GmwuHrYHRPgblyn89nn/TdvZFeNJ8bikkYRNgtdLpP9
	 67L1kvFfmaqtBn9ZJv2/8a5XpVQAm1I1ibjqxzY1BY0oWgWKBdyIgMH3cEQ4ycAcVkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0LyGCe1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB20606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:12:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0LyGCe1
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-862a1dbb516so142670a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:12:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796368364; cv=none;
        d=google.com; s=arc-20260327;
        b=R0thB4VyYXUc4us/RwlmC1RcgUHfbSejJoEWV1fYn5spFoBvpGcHdmW/ynO4R39WBL
         uBMAuUrCUKzAsCzpHxUKf23+4an7QfyIE/Nm8qxSVdWwPVYWI+c4y+lSZG8+l2sVd9vC
         BGccbCVAryzjFGF9UK3sTwy4nqzc7dUKmxofswttTbFgIDBn7blBbk66H3KPOPfnN4sx
         UEEGgykY7PeQqLkGH4merC+oPghYv0IsGis/ResOCFl3np+mJjBvTLH6S3wcwiR/voH3
         6bhVsrsW28f7GKzaOtx02QYvP0YFOXHhNY7g2pVVSM737u6gMTSRYU6Q2BcM/AaNK3u0
         IaWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
        fh=qixIaWlX1ILYkJLPXZDJUv9XdWEAWG1KL+fkhUazWKU=;
        b=JC6JKG0x6MUNGfG8JNE4gpk1RasW1Ov7p5FIUn5z6rAtTh15aljlDg+8fnzagRZSH4
         x9kSIi2hDOI1nFL8sdCwE5ZtzgVjWFj74wIG+CsPP85xXdWj0l1oY4wGxl2/F/9+I2e5
         2BtZIZRcPr1QyY7t5Fs/yhn3sY5d0EvB1ulaA9j0V+OWT16rvIN8iOjc0xjfn16IyUra
         XNsfoL3tD1ka3zSwz0oVSfa6eq+XFUkEQHaLOGh3xE4+2/vdRCZhS6bUhcDlpYVm5NNo
         VorF0qKAEU3KmEWKOZ+G0idi8giaUF1wYY38B8VKdLpV1YfcspxER3ghG7Y3q0AMgBJy
         GODA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368364; x=1796973164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
        b=h0LyGCe1LFTkH8plFyjikFGbX0+FN6iTIQGlnjQi5DoAe9UKNICKRT+p94iTtz0n1a
         kDd5JDqAt/Dj6vABYx/twtlS2eUApv1d5mgauSXHPSMr030mT43uQwWzT3xAFTi9ANyF
         2NrkD8BFFIHuPzBMzdtzLj0zV8Vgb724WMxmxLTvJD6pzK7qCFpc2XJOmD+vksAmpfi6
         fH/2rfkURmFGVxu2c8m6ZU4UYPl8ej2crtiI/K6mQDlWad5liAC2Q+RAwpOphjNmflkT
         b1UtLYO1l0HGmYdQ037D/Y0MAGSfoJ+pYXAWci1Qh3Nc4Q3S6eaKqUFTH38tW+5yOoul
         wYoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368364; x=1796973164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2nWoywqnN0wMdJXQe03DQ7Wm00jKkuyf9g9A/h4iNaw=;
        b=0aC+q+alhD4SsTnUxJjC5DTHfGD9A0ZGL56eXZVIvUV0nN6MkEkODLokX29c5b4jC+
         egSsTB1YcktZmY2kwQO1IWY8E8mZ8hEbotXZxpVsL5+CykEIaZv40uD3DZFQBf/qkj0A
         CaMfVWzc34EHp9FR+JGIRYAK4aucB2R9EHb2o92zp1yXFmNGeH8HZb8U1g7UfRilsuSt
         rCQwKL6TvT/8QFzMEBRlg1yu8hetWtcuSj8azlTY7i+nXPkKr6003sNWcg8a0TAliusn
         Lk2lZNXbXu3jLs6EC6TOONKXHRSkxkRsem4eW1KikUXVlirlDfUOal8zrlkEws66SVGh
         onog==
X-Forwarded-Encrypted: i=1; AL+hErG4525CnKEavI1Oj4y8z9bEFzLaUYpndYyNLxZRlMqqZLPKgBBrLNKy8SmMdIb9DaXfL8RyBmK0wC2RWGs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HIo8aXhHT0wJEkSYnxmA1PoWIxJyQiMU3CCatGQNYsIp38NW0
	1xRxlImzFEPulQHdjiC9VGlZ/wSKLGCN2mCUmSRRsXCYpVs2ZG6hfu3ciHhHn97/WvBtflaHiUC
	47KLMLidgqD9p8hXmrUCJPE1JMsovMWM=
X-Gm-Gg: AZFdTZejGkLhdrNH6VPI220wqhOZhGjmFs92NnaYcn/LnEN20ZZjoxrHN4YssoRp0t4
	zXhwCXO4o1XcOtwTv8myr/xryK/o7Qe+jHIUkmMZRHOqFrYN3PodcRcOt6uc8ryH/+3vvyIOl+w
	fRcP5xAwtCeEwGApto73+yoDi8f4vce5jtgT4O3qZcVcWIFcO1g3fuX+WDdOcrs4DIabJZije1A
	3/LFYifUXSR2ayakV8MEFIP8Eembz0hVdb+ElyE9xpzG6+NXD03P7tNgAqmM38oXKfvyX/mTFEX
	sKLvnxI9bk2vLC5bHBJyiek1/GNMGLk100Mg3EslArrAdPZL7tGvcFlLX74Aye9/FoSUTgkbdJV
	ooS1N4Qg49U3L2uRoU3bQnQqGWGA5GCCi318VwSsE6Imlq7mj+95y9gXpY8VV6u6V9IHt735X+M
	JUVnFzAwycqn/5EAoR2EZyF7TMt66Y76MmHRYW0Mj8TaIx9xsTrr6u
X-Received: by 2002:a05:6820:1502:b0:6dc:a915:335f with SMTP id
 006d021491bc7-71bf21ac210mr829815eaf.88.1796368364488; Thu, 03 Dec 2026
 23:12:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261103060556.55571-1-dennylin0707@gmail.com>
In-Reply-To: <20261103060556.55571-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 3 Dec 2026 23:12:32 -0800
X-Gm-Features: Aa3M54ogOkgmgCjaYQgnKT4GT5FMosqMIHPp_QKyO4piu6Ogr46Cv_mWpT7KJ5s
Message-ID: <CAGEkeHd1Ov2KHrhemcJbjAvcdkjNkcUEkjrs4f-wsK7o8z=qWA@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs3: end trim runs at fully allocated bitmap windows
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 2, 2026 at 10:05 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ntfs_trim_fs() keeps a free run pending across bitmap windows. When
> the cached free-bit count of a window is zero, the loop skips it without
> ending the pending run. Free clusters at the start of a later window
> are then added to the old length despite the allocated gap.
>
> For example, two eight-cluster holes separated by fully allocated bitmap
> windows can be submitted as one sixteen-cluster discard starting at the
> first hole. This discards allocated clusters while leaving the actual
> second hole untrimmed.

Gentle ping. Could this be picked up?

Thanks,
Hungyu
