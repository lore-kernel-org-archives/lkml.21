Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357419;
	b=dQgqOlQuPozK0VtzUyppjDAVSJAw34uX7mFe0kpaJ6dyL2tWxxyJoLeC8fcCP2bqu0e8
	 1ExDYTvlJLcFf0dsYLxyQtmlZ1T8eK9O2Ycl1/KP/7VMC3eUoldUSM73v+71dvQsplgMl
	 RS2IkA3HixgKow5702As6iFr2li65NFjfhjChbZmrQFSmBYQ3guKsfJbZky8Y5AKbbe7j
	 UyoBVbY6SSjpx/YRup7Q2ofWHnRLOBxwFkhWrZaiLd+PDe/ZI1di6hqvd0IHMnLxK+Ge0
	 2ajtnGCWqATbWArAgOuh2YhOefpglqrK+leRoqb5q6us9QK9nMUoSFF8hCPdJzF7FCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=R5nMuWxRdVGkJoe5YoMT16MIP9BJXx6W92sNlw+cJKM=;
	b=KLGcqDu9TAgnyeN/T2tTZPeYTHstuU5Usm3HJIEpdLntD1hqhVhAEPcwDy25LCTyv+tc
	 QvnJPZ2DLKVsBQAwGaYNMlImlKEsOVGjamm9P9aJy/XVJ9Iux7kGWHf4S04aULm2ceikx
	 GVnmRCH+GjDQLDHwYP4kKTDJ6oNO51LQs6OTOKvR+KoQ7UZwjtYOPLASrjIqWzZWriXzh
	 FDcEa8dWvue/KJLjIto/ak00PfKZdNJoedBhwWkx5kqCMGG8Mqmm2dcDclCMwu6m+HUT0
	 OuUbGuL+BHqKT8uKZaSx/sFjHpxGWHLVhJSQdUDCRtKd72QvjoMEhFb2zgEKeOADXzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UXWn/Bip";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7113A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7113A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXWn/Bip
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so26125925e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 23:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357418; x=1798962218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5nMuWxRdVGkJoe5YoMT16MIP9BJXx6W92sNlw+cJKM=;
        b=UXWn/Bip2WdG6JYYoAhSDFAIlJ6HY+Uf1F6zbKgAPsnJ88pHiFs3r7IEyy4L1jLZ7f
         VMbotm/Op0WJvj3pnV34IuXv2D6NBusVVeDBibD8+A4FiiVmrO9HnFPek5k8vybUxF4A
         zfl2T6UrX/0++SDFt1XM2pNIIAwSWSQu1QzNcnf3Td0Cmo9SzrIEhQL61MI5gP0NibiQ
         bDasZXN8gz0M31h692HymPybfZ4ni/vmI192QmZ/4VzF2+GTcgnnqjmksnDrVLBzqfRu
         hiTIj0UL2U+BYQZu/O/xVP19g27o5AXgRYMRK1DjIcOu5mjfIdJoW29SUfFjRDKODphc
         mLwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357418; x=1798962218;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R5nMuWxRdVGkJoe5YoMT16MIP9BJXx6W92sNlw+cJKM=;
        b=z/4w2I0eqVQMFQ2V2jaVqt3YakP1BRMRPuNbKnYqwNKnAbdeYxsMKIbt/kwNAKgFOT
         xDbeqC6+WVcL2Ve82OR97ksgFZNFYhPmMPJIjFDA9sIcV4XlOQEoG6QzGF3yXCykFGzz
         11xBWoR1BoiUMP6pw98pjd3bzpKOyDjcVJSm4x2fsYIMvFt7cuHEqQEbcInvoGBrr265
         XUencRYLq82XlTG6mdA29fcoJ68ZX6vocPcphP67mZYXITqXcrc2zWTsqD4GpuNpUmMr
         CtkitrsZYPoXBCNHd85QcvyUsQEJ8c33B92hNUrjzl7FldDBBqP6ngi9vizb7uM4ZrFw
         5kjw==
X-Forwarded-Encrypted: i=1; AL+hErFt9C0SF3/yfGMYTToFagOeSHoskByXsx99l69AiXzcmHUFZ3GM5VRKuCV7DMUa5zBD3QzUQkALdQXrDLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHNtfOy35YCa5Zwmp2XrTCN+78KeVCqEGPn81VuwkCm28gmdTX
	4NGSOThIpp8N7KEPsAzVzBBfabyEMhNQypsLUWEV5Iscf26m58/pZivh
X-Gm-Gg: AZFdTZesdKCagNUWkezaHfPZVBImW9TbhL5TdhwM6QSNN8GAbmrjeBlURh28e5yUNPe
	Xllh9bH36X07Wwb4tOGg9QhXO87iTwE4BuaL0su8YCQkB7KwruNvvDNAL9JGq0G8GFc4YOLWKcI
	uhORCgt1+LpvToV7+mU8EpCJP3/bpYsGFdTggnqOtStl20/s1gmDc2xfQmc6X6VBRT8rMObjcb+
	c2LoMuMGJY9MeSHrXVSxO9uILQ1tkIumXe2hCNA5Ih6bHt38HZRaRdFhAccOI754Le0WRKhIs8D
	jt5tbawrWDvxc4K+XEjKbDy8J2kS5LkloUvgWQDj3tHXb6Ja7ih6UXegnCIRO5w5NTsNzfqmL6h
	gr5fzoL4lhUkljo3+PbOoL2yRjvaviJRuljrtDocsvxppnH2PhigJR/+QX2hQd9myTt5F64OOo8
	787VIqyg26XOTa4fW7AGcFdLXHFhOwqwpOiEMIY6SJv6dvSQCcLMZiNEE+qRKzBJctSCUR05uIX
	jUUTQubX0DTXBGEVnpLrnr3ElCzKqYlaKzKXswWV9FVCeQP0+ahSM9sS53VkPiLwuTW/pCbZLTL
	3lHOaZjIgBRNK4H8b9tQZFDr2q/VTRLh56xA0O4SDl+1oSBEdu2x
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr263931105e9.10.1798357417501;
        Sat, 26 Dec 2026 23:43:37 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm445690775e9.5.2026.12.26.23.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:43:36 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: ssaha2000@gmail.com
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] drm/vkms: Add KUnit tests for packed RGB format conversions
Date: Sun, 27 Dec 2026 08:43:28 +0100
Message-ID: <azDAbCahl-kdjLlL@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Fri, Dec 25, 2026 at 04:16:29PM -0700, Sidharth Saha via B4 Relay wrote:
> This series adds KUnit tests for the packed RGB pixel format conversions
> touched by Matheus's series "drm/vkms: support more formats and fix
> RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.
> 
> The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
> argb_u16_to_RGB565 round resulting values") was lost once before in a
> refactor. These tests are meant to keep it, and the new RGB332, BGR233
> and BGR565 conversions, from regressing.
> 
> There is one table-driven test per converter signature: packed write,
> u8 read and __le16 read. Each row names its converter, so a new format
> only needs new rows. Expected values are computed by hand. All cases
> pass on drm-misc-next, and the suite builds and passes after each patch.
> 
> An AI assistant (Claude Code) helped prepare v3: converting the v2 test
> values into the new tables, splitting and rebasing the series, fixing
> whitespace, and drafting the commit messages and this cover letter. I
> wrote the test structures and functions.
> 
> Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
> ---
> Changes in v3:
> - Restructure the tests as suggested by Oarora: one table-driven test
>   per converter signature, with the converter in each row and the
>   format in the case name (e.g. "RGB565/red-only").
> - Use KUNIT_ARRAY_PARAM_DESC() instead of per-table description
>   functions.
> - Fold the five patches into three, one per signature.
> - Rebase onto current drm-misc-next.
> - Link to v2: https://patch.msgid.link/20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com
> 
> Changes in v2:
> - Rebase onto drm-misc-next now that Matheus's series is merged, and
>   drop the dependency on it.
> - Fix the Signed-off-by address, which was a GitHub noreply address.
> - Patch 1: keep the {} terminator in vkms_format_test_cases[], so
>   patches 1-4 no longer read past the end of the array (Sashiko).
> - Patch 3: drop the duplicate argb_u16_to_RGB565() and
>   argb_u16_to_BGR565() prototypes in vkms_formats.h (Sashiko).
> - Link to v1: https://patch.msgid.link/20261116-rgb565-test-v1-0-27f49c1aa694@gmail.com
> 
> ---
> Sidharth Saha (3):
>       drm/vkms: Add KUnit tests for packed RGB writeback conversions
>       drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversions
>       drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversions
> 
>  drivers/gpu/drm/vkms/tests/vkms_format_test.c | 170 ++++++++++++++++++++++++++
>  drivers/gpu/drm/vkms/vkms_formats.c           |  24 ++--
>  drivers/gpu/drm/vkms/vkms_formats.h           |   8 ++
>  3 files changed, 194 insertions(+), 8 deletions(-)
> ---
> base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
> change-id: 20261116-rgb565-test-3d8f9c3c9b3e
> 
> Best regards,
> --  
> Sidharth Saha <ssaha2000@gmail.com>
> 
>

Acked-by: Oarora Etimis <oaroraetimis@gmail.com>
