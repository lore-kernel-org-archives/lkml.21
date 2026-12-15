Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797329758;
	b=hJiYUqpvR/4UIt1ypSy09EPkmcEb2tPWsr5xuP7EIDryP5cZFITHjbut8Jt2jfTOWUyh
	 +911xRae7dCwUB5x2tG3g8FBYVhEMOPjWClZBTwu6xs0zSbQoF/VdtOWcbiLBV+U6JB/j
	 NhJvjhcaL0Y595zlTQo6QLeZH2H1Rx/e8ccSRI1HHguFwjQtbUo7hBqS8mozovde721E+
	 X8jwlaVuqsh6QicGDBfIKLnbodeSsJVPf3e8TPDxi5L+uEsrrDEAcVdMS4rptaK9TkrRu
	 4RWiNqHzTPY1fTHAg7FT0hhH9Hj2d94CpmXRHHHHUF9d5ZJeTPyg1XxfrF8qXxevrfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
	b=DLtxgQ8dnQIojQxLGiJ5niVWJIGYdIbou1IdaVEPYZtWXwfjKhyQzPAOvEr6q84uwxhB
	 +Ofal23qzEyNt33GAUX+RRcobELgxafvZWCFceDaCNLZWhSAToPT7/QUUQdLJqDARcC6m
	 /hOisiBVHRUyFyqUeUQ9IvYtCzPgq5fNOJITfz9ItGG6/09Ayy9avB10stXpJG6e9rjO8
	 K+l8HwN2hupnBlsqKzgbNvRcMJsrjb5V9qpOCslZlOPsj/VW+RJiS2oRX5FLoTZRNEUT/
	 kKiLBCeAtPPDOl3bErwgdzlqRNvLFDClP6YAIRL5FCFCvyWqEmXrLrAZAzOYoT6OCBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qX5oNVZ0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E206606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E206606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qX5oNVZ0
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38692f62b22so1055469eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:15:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797329757; cv=none;
        d=google.com; s=arc-20260327;
        b=mj8QjffhajpizvikZagnJX3ynlF9IzGWAieC103mXokbyPDAFREKiWspnbEda0+1G5
         pAYlSl9Zg6JaUpUHkMzMHkKdOncx1NkWHuHJ1bKd8lBeLXGsB6oTqh9yrjoimNdG0RcU
         H41uYjqQV1A3UgweXcexznKRQg+p50ld79MAdG5BW+awtfCODTHoA4BrNJFjEmi5msOE
         bTmObMCjTVQ4ShZXzoLGA+FdR9oyblzhJUBrYizXcSWBoTpxn0Xso4QsWYm7YPuMdSPH
         TnA7pMvL4qm9NJYdMk5f0EEb7eIZ4iUf/jdbabG4aR6pbXH7HXA76Kxejgk7xHFv+0ru
         Hb3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        fh=PWXXCHThBdpa29EtqiYpmyZW3lYY0PexbbNFMQ/cdSU=;
        b=gASAc2tUiJMYRcyhEGAIOYurZ+qsbknPMyL4J/9Gvram1wMwONcKUMoeMUen98RR6g
         7YL+qau0exJJ5kPAUnbshx8P0+oQc5uOINSajgNArYGrfPDWLC7A30eXpgd87kUhgAR0
         GpLgHEEbeqcYsJH81qO5eG5Dc4q9JRWwzojgc0rgXKqLuYsDpOv4kRedB7F1j6nsf5hd
         mO/IW4CuvGpdB9B3Faa6SWvGA+aR63cIzublyv/vd4nIK2HWXLf16kouZjwvc8zQXZJM
         htujfgOeQyvc7zBTB/Ol3Yi1WEzNCC6GZFnDMTUi0WVoTh4x9nmdxe54y55i7IcBMpzL
         xXzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329757; x=1797934557; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=qX5oNVZ0GJ6nn5c4fruZr92MoVpeCcOMpkxGs8iUVGYdUp/kj/zDjcxtR8dog4+2xT
         LYhSxK2al3dxT4pwDbKn9VjJPwqQcPrDEz9AHhN8j8BRRyDYcZbTsdl6RYn4hJyUzI0Q
         ZWcw2EKgYyq9dRhbZRlb3LFtIlSXwFfsaK4LEZ4gXZqzeAfJLrwcRol2jbei02NFhqFu
         Yxn2vH5g09mX+HuIviQlC611Nicv0AKNhrHjy/WME4iteBUqDIzlMppOjQO3oHH4GSsv
         81+DT+ex2voK1flP87i01GfrFToGW66n7iOYlEm7f/5ZpUFRJaoMUyIMWKuk5jzTG8te
         H4QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329757; x=1797934557;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ETunhEPOqgcVneUw3H/yR6AEc385yRnn5oliIiVffgs=;
        b=xwzRgLdpfmAtCt+RDTc4KHHsqjOawlHquy8CltZoSHlkPq87tkwksUESx3l8jW53S3
         LhAEZpQaQrrSZagHy9inchIUsq2ZsLCf/eeUnQ5lvTb6yYpbsJOxsiMXAhVxZGX1Jiqc
         LNuQf3YBHxdGCgWrGSWlYBPFWlAzc9lRn8bAVDpqVa8+BgTr2AunBCJNfgGKOFqTbbGN
         RN5rHQSxdCwnHchor5UOy/guIM/HYoNLvj7XoZZmAEt9CgwNjU+5RSn3pAvoKsxw1FvK
         VgUhTZbucyURVO91cqETWNtfuNJGprs9v4UDNDVqY24gMLEXVvwTtQji0M2XoQQVgbsx
         QPOA==
X-Forwarded-Encrypted: i=1; AL+hErEc/jj0AoJeTViRaJUHLoFdZwGMRi2KmdbJ2NGMoZ8LA1YNHXeBCLlq9eam5JhsMBoH3jdokNw4J9PpWlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6x2gjChS+ax0k4QMNMrOotPxzv3YU/KttXhmOyGFKV8zdDJvL
	uhNlMthNBYz/NOn2w6/zF0UDFPGUhuE9JtU7J9X8hsYzr3PRcu0MpsuS0w+A79CzXWJrSzl+6Nq
	7J0rf1BleTv/wqxrenGSiEmPRCeVMIcs=
X-Gm-Gg: AZFdTZe4YcZSczdmUwXnThIuz7jlnSQ4zIAlz4/TuSc7xcZpv6k7/h8FYWDkWrBIgdc
	ErUd5Q2n84CvTGXWmgkwVJ+WrcVSU2WIbaUCXyzUy/b+5m+AmEJvYvwSZPh8dXP4o90TJVNKi8Y
	wUzvzVp32Ujk0lCOYGXxElMNaan+bfQLLGaiginq+HVH9nWQX0EsRcYd3MMr30NN4T+EPBO7Ab1
	+41YjhxkbC4itsU0UJL2x8LnNu6q3rXATCewzNUWGAmRpXId9FvKUi87ciKjVgENX6QnapJDv6o
	HAfY+KxHQ+zt8jZJfuQJeGOQzjKARmDsCMDWASXRNEQ3+9ReHD0EpFaHwhoqE+Gy5Z/m/d1l9hQ
	stN2laRnn7rm7q5VkKPQDR/lxyCAC2Q1IBIvtPi8dECCLiB0sgr61W6MqTR+5JJYknIc=
X-Received: by 2002:a05:7300:8182:b0:387:49ca:50e5 with SMTP id
 5a478bee46e88-38a40ad6d11mr2438303eec.20.1797329757332; Tue, 15 Dec 2026
 02:15:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com> <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
From: karpacho o <karpacho8@gmail.com>
Date: Tue, 15 Dec 2026 13:15:46 +0300
X-Gm-Features: Aa3M54ojI3tOZQCbO8kcfLd26X8XtjlBogGdbHU_qI-xazH5t1St7GSUe0Y6OAI
Message-ID: <CADnuhziUd-xozvJ0tf0nRt4pSoi7SNvUAHxjsmBh7X6B8+Kntw@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 15, 2026 at 12:45, Roman Vivchar wrote:
> There's an active mt6768 effort [1] for more than a year, with initial
> support already on the list [2], and display support in the fork.
> Before sending any mt6768 patches, please coordinate with us instead
> of duplicating work.
>
> [1] https://github.com/mt6768-mainline
> [2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2447e@protonmail.com/

Hi Roman,

Thanks for pointing this out. I wasn't aware of your series, and I
should have searched the list before writing "will come as a separate
series". I won't send MT6768 SoC patches on my own.

What I have is a port for one phone, the Samsung Galaxy A13 (SM-A137F),
booted by its stock LK, with the SoC parts written for that phone. I'd
rather build on your work: I'll try your series on the A13, and send
what this phone needs on top of it, after talking to you.

These two patches are about the drm/mediatek core, which is why I sent
them now. I'll answer the review points in the patch threads.

Best regards, Karp Arabachyan
