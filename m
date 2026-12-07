Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796682296;
	b=CH3nSyBuzcVHvt7z/W8eHtARmyhrQEoVJEwft/4jmL+I2wsqIS+9BsMhjU6/2JrrpBvJ
	 jbUNm3S6y6VoxekXVF8bu5yBJJwpCER6t7cUanRJi5XX3pFDvSA+AZxtHClpMNDBvI9CA
	 zDvBnL0Fw2ld3wnK0G5VIj014QK4z5Xvo1gakhJ2KB7C25ATx3KKg1BXQT6xThvPbbL0o
	 cDRvibDyszG+KZmee95N9D7sD4oQNYEE6EvJFpxN77c5dnrQEa+t7VYstMbpyw8qG4UOw
	 npl1ezcAPtVTjA/91mBurIjYGCH/yAJ+MKn/9+eIXIITlCj0aXia7vxQA9tCLpuEl4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
	b=IVpW5b88CcLsgbYTO6gkrllA/A4BvuALDFHG607c0wCctVySIvQpbR+drf5uXtO/CRau
	 Zki4FWT8pLNJjrqVuNdxpVbcfc1zvqIgUlawOx9z3N3rbZCEJ4+co6P0Wg9JmTx+IItYu
	 9+sfJQJePeEFphrnB0UgrysM4cWmxF4z5uxS48PmPOlBgjGO3RXgWnYT7AK5PwCh8VcqZ
	 DXPWeojo+kjJYpCFPdV52OYL7/Dwgx3hCBEUFf+cU3B9DRx0gklMXowx9uNGzPrO6fXUC
	 E/C+zNxJVlYIm5XtFBZr6M9LfexSpTHKJVS8G/oExQoLpVQ9TNA0AzdM0K3aCw2wA0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TzmgmIq9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C22606A69C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C22606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TzmgmIq9
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so148068a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:24:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796682295; cv=none;
        d=google.com; s=arc-20260327;
        b=kjLO79Qo55hR+bB4Db6RXhoxK/Xpu2BGATTUEbJ97v4KSzhtiAP4yYDFJ2nOi1ZvC+
         Wo3x3G78yBRX8okgjXLa41vhYZ8Amnpm4+ZTPd5f8GdPOs/kb0Yuw38kxhT887AW8inu
         hrqQLWJbFTOCGKHmX3Ywx4u8zZ8OOvg3/1C8VNPgxVBTn1oqCuyEsItadC79bg9WE5JU
         TOHSXC8VMIpGuh0hbSkQkY8LBlMAJs3nGmQbyxARJOZ6pwm6cdGfxjC5E1alzc/CG2eV
         dNgu/8VXEx/AuJpYrC0zv6273gzhRMwnMyq/zkBKFazJHlBkuYR4grRpM0B5KRi+TQ57
         Pmlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
        fh=O9/EjbP2dS58VYU9HOFCpfF1RCipxYQ9zD7u9VEeQHw=;
        b=KS2Ofr5y6JuYC7wojDCQqFmihyL5M0WGNCV/xUf0fGwKHm6eSbPRywFD8TqYEV+ZY4
         DnJU+LhiGrCkt5RiRxUzG6xBUJ2rtfURehxA/VBeaSQe6q72WBhm6IsLU7awv3eGVb3q
         XvZ75m9uv4aCyyYmjdrvZQm7jiHklUye9RYnIGLiaLNyJQ1smikRbTZx+IAkYcXfhQs3
         cVmqkHk2zFNjhH+l3plFyHKU1nrA3pJNQ4xrvvJZEWH+uFt04sTsPNe+bw45ef/sUD9o
         f9PF2r8WC4QduJwUpEuKfpy8JUeuQh5+g9vU0FhEnjJk3DpNsaOvasL64vJf9h1IXnjX
         Z9oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682295; x=1797287095; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
        b=TzmgmIq97QkEEe3PxE42JJRnoKKSKs7HC8AGfEPlVmrM+Udw6e9Dc6Whff9EQZGUnF
         sq250gCLb1HnGahEdj0lMiq66NlurMNKSDMSftZB4QdGg0iMKfF3fqe1pVXkxkzDVKvh
         M/hLNnqspgS+t0w7hiknN0pvCix64EkzrMws3cerAI1a1o44WB2TWwg3twEl+aKpgj51
         E4deWdGJGbXI2sDVxa/TQxziaVmHvVjj4KkAfJ+gqkmi/tLXRb5J81/vSx3WExqhL6z9
         oKCENh2TFbbd6gcKaqLgXt0AvQ0XNbAYU9VoASP9TMEXuyTf+tbkrzwvyD5g92wIyyNZ
         3E8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682295; x=1797287095;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uLKHJK9CWw352LOfbJ3rFbh9SwpY1yHw/FCVgKLdFpc=;
        b=nc+cIMgHxnxrIOTrN8G4wGso3vuZGMNJHyFv9a9aOJDg3EKK9QNbJv3mo+/G+qQsmK
         WGQvu5aIsX72Xf2FEAItu7AclIDSopxdNgSRntnqFrQK9S1vWc6aq9rUDxJsfeeE7UD3
         1M9FekFlVhvHu4ufzlGGkNH7/oK5cKgyVtFq1yLIhUyyn9FDVC163zPvye8dtLo2coaU
         aRHcglVpBYBUROQf7jf7+RzIebMkl/pLWS3y6yOu2TOlC5l2h7Qujc2ZYLki4oBiFI/L
         ODUFWbB3ehsxeFTT3B+Tg5f0m/9/dv7t9izZUBmdum/USSrI4IeSTiDahDOy34qitMSb
         Lo2Q==
X-Forwarded-Encrypted: i=1; AL+hErHVw3jNReXLkPCfIcFgD8put7p38tm7xosS5KKYy8hXBO1guRPDU+yKEaPmAc/hnDghflvFDByE78637Do=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj/mG57eLfJtrl0nUDO46VnYAmAqCVcnyX8QIvqJy3ehGpVV+S
	4o1gUHynDwtZ4msrA5Gxm6xm4o1FbjBvjxv1UGtQihoNhToT3gpp1tY3ORIrcT1Br+XB9RqZC/z
	cxptIA6fN1e6A0PAHWLRIdxr9VKK6Klk=
X-Gm-Gg: AZFdTZecYOZNKvwGbdwtpZqmxrkhJ+tTHCC/Pmfwtk+z2viO4XXGxkBYnSv9vRHQUPi
	6qVidYkZPSsah7kYxznj+g5pYs7PaQZ892hvvO+AhPbvXIsH2nKo/7fImJMUBc4BA6ebWupowFD
	GsLD8pN5sCTtYkw3tC0fbWqIKiZ/JaYccxvwnWnID34sHjm7uhn4KLkBz0toobmnqB/v6M6PBqq
	+a4xex7kjQYBtVq67pMRADfNTKMQLXWRplR8stPDWkl/wirkc5B0zQXEvwzy14ipbJJlurKBuDc
	JJ8CRDtACmP5OpOwr3aCNu6VjlwhJBVihJ92WvbeAYaB7PdZarAmq1QsF1FxeoR7oEraZZ2cGy6
	mzxZZH4Q0CU19g4KqADVEgnP2+zExd9j+XySjdLyvKoa9oJ1X4yq3ZwrbRiLijkQCDlE0h9XI1z
	7n38bAAK0M5PRFKMY6vYszXMc7MMLPkEkMv0AB5XGxSKug6GXJme8=
X-Received: by 2002:a17:90b:4b11:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b84bd607bdmr506265a91.26.1796682295118; Mon, 07 Dec 2026
 14:24:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207113926.491450-1-phucduc.bui@gmail.com>
 <20261207113926.491450-3-phucduc.bui@gmail.com> <axa66pNFekOtxKrR@opensource.cirrus.com>
In-Reply-To: <axa66pNFekOtxKrR@opensource.cirrus.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 8 Dec 2026 05:24:42 +0700
X-Gm-Features: Aa3M54r0jGL_HWfWh_0IlFEEBjPx51HqGUQ8McVK4dTSaCoCAeQZywFnTqE2P0M
Message-ID: <CAABR9nF8qV_-L1zTojOPuY9ozD93K96VjSC5vV5Dw0aTE5u+WQ@mail.gmail.com>
Subject: Re: [PATCH 2/5] ASoC: codecs: wm8962: Use devm_pm_runtime_enable()
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Mark Brown <broonie@kernel.org>, Oder Chiou <oder_chiou@realtek.com>, 
	Shengjiu Wang <shengjiu.wang@nxp.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Support Opensource <support.opensource@diasemi.com>, Linus Walleij <linusw@kernel.org>, 
	Cezary Rojewski <cezary.rojewski@intel.com>, Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	u.kleine-koenig@baylibre.com, Arnd Bergmann <arnd@arndb.de>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, amade@asmblr.net, 
	Hemanth Selam <hemanth.selam@gmail.com>, Chancel Liu <chancel.liu@nxp.com>, 
	Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Myeonghun Pak <mhun512@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Wentao Liang <vulab@iscas.ac.cn>, Tristan Madani <tristan@talencesecurity.com>, 
	patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> This isn't quite as simple as this, you would need to refactor
> how the supplies are handled as well. I am pretty sure you can
> end up getting a unbalanced disable if the pm_runtime and error
> paths clash.
>

Thanks, you're right. Reworking the supply handling properly will likely
take a few iterations, so I'll drop wm8962 from this series and send it
separately later.

Best regards,
Phuc
