Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394998;
	b=RiT4kwIHZYGwYaSpPSeohOYSZtCcblAh36fTNwCzWc/uKAxgcyXQmgMONwNCy6eZ2VQu
	 MkopoG932dpIjPw9F8y8jSiwVh2sGbKB/CPXk/9LZrIjqIJc9dE2pLmG5lhYfhBhg7ihq
	 +sX7PYRVvICHB28f/IJ5RV2lwenEi3ojTC+Wi68izQGcrHWCl5VzzLm/gnc1bypAARzRG
	 yOcvLFXpiLrsrcz2qAh/3VTzq2H2izwe8OoJ1qPHwnCa7D3qpYTthHiTx0nKA9d8EJpA7
	 88WjhdAXQrQlM1g9CGUAQbyyc+qobjrspLDbokImhg6VebGlK3C3FpcG+sIkBZ7hIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
	b=ekTykb7QG14Cgy5O6WxarvPDAbs4zfhKO4DEnFq5GlAxC633AobJ4XvGkhETnGWxn1k8
	 8vmfLrYtRe9Fee2/VuLmVPggs4hKWo5wletMakg1G5uz4LwwgbNM73S12caTjzJcbrfll
	 Jl+8RnF6ThxjiJsHhytWJFP3ovt+QbtxUA2Y5mhcZTP0dAYj55NsV9zX69Dmh61u04gHg
	 9TA4J3lCUg4TkIPXLKmNk+wmKDmznk41s+3HVPg4omCtoBHqIJgriiXcRaagBhTY8HMWd
	 WrhpKRb7wozooz0+HXRylbYeTSloktb87RDiLvK4sq1XakZXXf1DyrvZW2CrtmcePeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=RF0VxEwY;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737F9606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=RF0VxEwY
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b360828905so9054157b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796394996; x=1796999796; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
        b=RF0VxEwYrqKBYQCjDz5/aiJ4IM8LAmgAGY1C93Ax4HX5qSgbPV/GjitxpicotD9Us3
         ZdIvDTb8/1pehpXnJ5Ol4IvUah0B8UI+P7QXSUsaqNtcWS+NHxTeddRrSPhxUdr+RnNa
         9RGFKm93iArd8LyEfa0YNX+qcRMFaLxNFBXxv2oyVlEQRlvSc9oVOyEd5EjzEo08dnCS
         dBSF4U/oRs21+Q9UpuPJZaBSL7joR/z70y/YkTI+vNxWGgW4S1FgCdaIlejvgkgimbnS
         ASTe95gY4YuXKkQYhkvy+ib8wrE7Sa2/KkJ309uPETgaSD34rldZMMlkdz1ODvhb57Bt
         Z5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394996; x=1796999796;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
        b=UFlw6A5Eop8De9qFNO9trjRtuzcCsLPHTlQCOeUZTEiDhiJyPBsx2v36YSDfKdWEzu
         TJNZ8nI80nZtUq/RaGb3UWQQFDHk6YODQ/MxkuIIsbLc4kRVjTjmKHkyUN7uw2U/FQKS
         WTBhLUVCGJxNztVvk4G0cpPiOiCFNmjvf11vPSeh5S+cKONk7dBDgAZMX+A3oBTCPY5/
         87k5q0G7J3LFODbpEecPO0iZ/uenc+JOAvlVjIbS1EajRlmEIz/x/5W4i4NX9/5UN6rK
         icD/7994aJR3JgSGi7G8lfQUKYEcBvpqC7AnRW6H1gUDcOuIafQTVtHt2jTmyasG4KBL
         vNDg==
X-Forwarded-Encrypted: i=1; AL+hErErWWe/r0KnjtOo6MuzWwWenaiFYaxZHRHaIO4fSfEVNSV0gzga9Z8OJ1ZunEVjMYwFBwZPeOHVQmFXQRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmV1n3N7+urcq/f54rZ5LFM/AEckIZhJaJ+hMBVQ2Rhyv/Mrsf
	ok7OpbPG2YtJ23/IbPJoYDOMWVVgj6weOuom/7wEvBAxD7H+5WkkgWgFvljGl6fdcmU=
X-Gm-Gg: AZFdTZeiIj/JuSWQIvpgS57lfwN+s8qbUcf67oU2CfaDTW6zBtK+Wu/oPx2Bvi5Oq3i
	XMvBG+XDLGRrWSdvTZiBt7jGjPNE7VeN6MbtwssF/8hmguco85K8j4kt7ZUKMScoTmID01AfLw2
	qXvu+ZCw9eb4njGG8neYDZGeLWKozoEtEoqYQBAtnIfGjJG5AwqszQPY83yD6VyutLabs56OM9n
	Gf4t3XSrD4IosxGLPF5Q1vMY5Sa3xH/a409YfjlRcJDTZzzB8rB40bNZT8/pjTjxZoCSpuIi01M
	ytinRFKWTA4mf6VhB3K02y7jd4/L1Srx6AGPaXe81VTkiLVzv7GPnrIkse1bHWtnEAf21BCBBAR
	mTXAGIIgvq9GXPVNzTaenC4ZErcUY1jFrwOxygLW9gyEonS0zxKA9J78qHCu1FWcQ0F/q3qrdHL
	aW1PAbCT9gVck39GFXjqgD1Ka101XOyBBdgeHKR/o87JUafJry98fjkU39HzUFBBJUikeHIsspj
	osKWPJxYN0AG4Uew7khDM8wQEJeC/gOCIutScH7NUq+4JXJ3GUjYOsfVOJxyIqULsvLCMzuB3Dk
	xg6Uk5uffv+mr3qXCcAWHdc/2A==
X-Received: by 2002:a05:690c:7105:b0:8b3:5b88:a20a with SMTP id 00721157ae682-8b660d4739dmr9487137b3.61.1796394996342;
        Fri, 04 Dec 2026 06:36:36 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm10307287b3.0.2026.12.04.06.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:35 -0800 (PST)
Date: Fri, 4 Dec 2026 09:35:48 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: akpm@linux-foundation.org, mhocko@kernel.org, roman.gushchin@linux.dev,
	shakeel.butt@linux.dev, muchun.song@linux.dev, mkoutny@suse.com,
	david@kernel.org, ziy@nvidia.com, baolin.wang@linux.alibaba.com,
	usama.arif@linux.dev, david@fromorbit.com, qi.zheng@linux.dev,
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
	xlpang@linux.alibaba.com, ryncsn@gmail.com, gourry@gourry.net,
	cgroups@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
Message-ID: <axLPxM7DUjURvh1T@cmpxchg.org>
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
 <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>

On Mon, Nov 23, 2026 at 06:53:34PM +0800, Qinyun Tan wrote:
> With kmem accounting disabled (cgroup.memory=nokmem), memcg reclaim
> never invokes the zswap shrinker: a cgroup under memory pressure does
> not write back its own zswapped pages to make room; they are only
> written back by global reclaim or once the global pool limit kicks in.
> 
> The zswap shrinker is registered memcg-aware but without
> SHRINKER_NONSLAB, so under nokmem it is treated as a slab shrinker:
> before commit 03375203e1da ("mm: do not allocate shrinker info with
> cgroup.memory=nokmem") it was skipped by the !memcg_kmem_online()
> check in shrink_slab_memcg(); since that commit it is demoted to
> non-memcg-aware at registration.  But the zswap shrinker is not a slab
> shrinker: it tracks zswap entries and resolves the owning memcg from
> the folio's objcg, independent of kmem accounting.
> 
> This was noticed by Michal during review of the patch "mm/list_lru:
> don't copy stale shrinker id from non-memcg-aware shrinkers".
> 
> Mark it SHRINKER_NONSLAB so it keeps its memcg awareness and runs
> under memcg reclaim with nokmem.
> 
> Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
> Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
> Suggested-by: Michal Koutný <mkoutny@suse.com>
> Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Nhat Pham <nphamcs@gmail.com>
> Acked-by: Yosry Ahmed <yosry@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>

This also fixes

https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a

Would you mind adding this to the changelog as well as

Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

please?
