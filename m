Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401503;
	b=bEnP4DuRbjQJRmlm6AB9NHuc3l419QQ0Dz3laaeVe0ddPfCdmNIbV2wDZFJ32jbA/0nW
	 S+nQDb31cqrqoJeIogwbl4k8JrspBwbEfeAOcSH3bcm0UmVX+xn9v0Lng5mlIxdHk/VKt
	 /S6JKAocsq/G4Fom4XZeaUKWRoGgAcWfgpf/gZznqYAdyFxTKTt02MSSJ4dwmbOGmuW/8
	 T56++Wp3sWKUkBZOhYm+3u1BHsCp82zLnvRk6fICreyuwpUppM0fsjz09yzeu4mR14XPC
	 +9gc5g3+5cOvhsmQVM1mXvd9l2gIp7ZHDWDJhYTm7dXHenrIeAgDR+lIrV2uHw7KU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
	b=VtodzxtVQlXSTwI2H8pxH84WFrOf7ojuL2SNhMshTPtPKu4WfC/q7HVuzQYMQ6gcXeVL
	 03QJ6u/lUQPaCY8Oc5uiXJKd5G9yqXT2nY4FWzjU0WRFrie9cYik1DGnmJ9B1BTUvl/YA
	 /RAnHCo7znaYLEPDOLnwb5ddC3ZAOURCdePeX/Ho1TzOK+BqYL0e5i4xDxDukOlfB6n2m
	 nWzYE/5mdpKvBuevc3r82ZLao1qTBQPlP8NEv94G+VkY9ftZ8j/XiAID8nK9X4D86gJAA
	 dO0cQYguN22BUWpmN0zvoZtj6/jvoRrGGWSw18fF3Xk1E3V9wROglog5LJU8zB20bUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Rv1ZOQzN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4EB606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Rv1ZOQzN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2962345eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797401497; x=1798006297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
        b=Rv1ZOQzNxTOLWc9JzGWDXp5kgfaGn6a8Vkk2HvLPWIcQ5lrzHNS7NOoICVK2hbh/vE
         8WzFEjycOPE35pIQAeQ3GGjly4V2oc0iPR9/pKCZeh4kZKUkO5+k7W6RU+vvGhwxlB9Q
         DwrJsGPqJK65sjKjRiRZKlyq61pS2Rcy/rRew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401497; x=1798006297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nORAx3ppkszsEQVwrW4lb68A8N7O5rD8XX3cKZca+tI=;
        b=Cky88AmRN/yY5KOCKvCa8aqCn7rtaA6VQ4lKNLWBm4K8puBwGixGPlnwi87gWpQ1u5
         +qZMsg85G6N4qKPzsVGE/z4Ifp+wc0YK5GGMvdbBKQO0tWdzWNhaCJL1QlUHoPDKnfWO
         rEJrkw26OmOBUO59NwtSlrBHfoEntceUMV6HbELjyUXv20rkfrvVd1fijbQiyRobAhR0
         C+mVttwgsOlVPMyW6SnPsttjPPDwU74qZGYnCrVIRIJ6eQrX2Kv3TfemlyqtjV1pbkge
         nwwYq+STKq/hp1aRQ8HMThGbhoCc2+X+YB9Cn5eILpUGwdpqTaLtt0Ju5AjK+hE8+dZi
         KYXg==
X-Forwarded-Encrypted: i=1; AL+hErHIWNx8GZ89hfESPUufVcc6N4OzVk61UkDWe+bgTT6couEfoddreaFKBwkYaP3/ZUGpNyiHrYBOFGnyfF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmqp5H4+C4LPYSRh+5MQ4LSXEVN2JCuM0GOrWycqnrMR7MNhDN
	3nz0iw43sHPFjlEM2r85JUSwG9U0DTErk45Mm7A33gRSioUEZOk39YrEDBDLcivoGw==
X-Gm-Gg: AZFdTZcnFX7f2s36ZYu5fjDoUerkaYOvgKTapsXaTKpwgFDRnEINBuKjCaEr7QrZtWI
	tFj4ZZHouhlaU0211ehiAAP3rYFapdxcukGwj3/oC9acVyipvzTA9bjL7stShEKU9SdYQ+8z5F6
	3DHDXJETuMRWODGAHpb0o3wBEqnxjG2nRHQYBdwQPDg+jHtXB9eLmzqn49KZog5pRpTsZF7tOxX
	vUCGlyRFAPCLXzHGlxtFuYGV8UAcSCs7d3Xr/MPxFp5FyLfxoCgghZwt/ZMAzTLL+6WecQJFwUm
	fK0FeEFe68kkGIFA2Qckv2xv1lzuYRCRcoXeDwiuP4I9U3mxWQgacUZEfFmgLfgRGNtR0UxRkgf
	Z4MW5uOZFpKSPGdfP47XRyYnEuuP7Jd8mVG9tm4sg0sk4Dgo54IkhT97JsbasO2nuJMIJV+4JA7
	zqpBYpvC1Z4ocrwM9Yw6A2dRlp8bGr+dTt1Qzp587i1kuBO/occyOyHnSuNT7cNdoaczv3tB+I5
	Os4CKTNiQDBeZ5mh54OBX7z0aIx0haAshrnKsA6wKuxdBhd8zG1UhhGgWW7Q6yDBqLTLq0Pirfu
	+j5vP564J4qnGIgRqtoJqZDxGIlu/HuDrtEemNbMdYAHshwKlt6D2h2QA6AnS5KcnjciJmB5kLk
	z/dfGAPcF7MoyYw==
X-Received: by 2002:a05:693c:2205:10b0:38a:5954:46c0 with SMTP id 5a478bee46e88-38a59544e81mr742683eec.8.1797401497039;
        Tue, 15 Dec 2026 22:11:37 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm2188748eec.18.2026.12.15.22.11.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:36 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:29 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Nanzhe Zhao <zhaonanzhe@xiaomi.com>, linux-mm@kvack.org, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jens Axboe <axboe@kernel.dk>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Yosry Ahmed <yosry@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Chris Li <chrisl@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Kanchana P Sridhar <kanchana.p.sridhar@intel.com>, 
	Wajdi K Feghali <wajdi.k.feghali@intel.com>, Bala Seshasayee <bala.seshasayee@linux.intel.com>, 
	Nick Terrell <terrelln@fb.com>, Barry Song <baohua@kernel.org>, 
	Tangquan Zheng <zhengtangquan@oppo.com>, Bo Zhang <zhangbo56@xiaomi.com>
Subject: Re: [RFC PATCH v6 0/4] zram/zsmalloc: multi-page compression for
 large folios
Message-ID: <ayIrAX0SYhv0Uz0A@google.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>

On (26/12/12 19:05), Nanzhe Zhao wrote:
> The first issue is internal fragmentation in zsmalloc. Multi-page
> compression increases the class gap between adjacent size classes,
> and unused memory in partially filled zspages grows by ~1.8 to 2.4 MiB
> across our tested apps. However, because the object count drops by
> ~74%, combined with better compression ratios, total memory
> consumption actually decreases. For a synthetic extreme case
> constructed to maximize class padding, memory overhead can increase
> by up to 5.0% under the default chain size.

Yeah, I honestly don't know.  Maybe zsmalloc is not the right allocator
for this.
