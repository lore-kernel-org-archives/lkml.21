Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592570;
	b=C3EylZKhuqV2gqF2FtcHPHVwElrge5oVLz4g7v6bgd/2fj+zGiOr0cY9GG/8EfH8CZqV
	 gMKrEQGd1TDwP+ri7EqnqMNz02NM5Zbgz/P4U9FFWg3fokh6lbOvr4GfIGFjZz4LTMO9d
	 TxOj/oYD2PniGdC6leaVHnaL5FImYkGCeBBGJ9F+jCBV0wjUi7FHO1pdUV1a+L8Se/GwL
	 4lMwRuC/EQ1Q1R3yPcmoyjsddKGXbp5NcrlvWhGYQh3QYC20AUZwOjiaXaqc1ssPSnV1X
	 o9bN20gmwR5xPdDkcDjBmTYBZ67QWgfDknDb6FoaQZh7UjygbhIwQ3tv2L39ysxUegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
	b=XrEQWsK7GEcXB0NIdlva+3G7cvmOYkaaxWwNOjr19gfAq2tvxbKGxIXfhe9ycytqPIou
	 JiRpDmwp0p6V+XvkPSXAg93H2OPaohcQH+KvU+HdV7KWWRB9AacC/R/43s+bmUoXbHeLD
	 tHQbbgNvt5161OhZ2K5/lCVzCFdEMQIOdDRyUlUdUCEoOJnLCS8aB8QLNkEMd+b6mFxZ/
	 gw4QC4G5fgVqsWrvkxKApfrwq04ehby936dsSuRQu7MMqUKHGuGvsizxYx/xNKra9lsn/
	 2F9YVImR/atOIZXt7jXGFchh7b6fdM1P/T7rPYYVzmH07qHOrw1X8ZxuJKeF/IFn7Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fPF0R9KQ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DD4606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fPF0R9KQ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5369405e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:16:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797592568; x=1798197368; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
        b=fPF0R9KQHDZW9ZZzlb82ZN4YhZeQMPazMvoqcneuc45X9D3/xnhKjuv5+yUm1xFTKg
         9dlQ6k7smcy1iwNSm4e0STm5jO3hiiMe/pjhyW1l2/0ELx6JiMUxCEnE1RM2bQhJBwVX
         sgdMyfP2eypEnVLNMEiSGxwAjppsobBoNMOQMJQdPcMyvB5vRvmZyUzcz5XOc1vRATft
         6wYGtYqWqNSD5oNCmD16wb1nKYsZnPH51d7iJOJShxveituVuhBLfPsZ1Vdr1gStncpz
         8nE1ZXwDFV+XlmzT5Y6RJIaT5s5EabSjPrW31T6drqaUPOmHbtjFwgme2Bclg1UQi1QJ
         4PyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592568; x=1798197368;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EHNBPjH/8bvoEwO4R11aKdrqfgMBnKq5wQNiTWhZuYQ=;
        b=jc5CmJ2v1aJL2f7gSb4bOXmzeGqkpNKU4iPV4qZIIP3mvN5DsIp2LT0Gad11/rCSu2
         hqBbKPrFkBvX2xT4PnlXakCSRGaJz4jsW5EQuZzMFZ90my5tMF3JuO4WCDYkY50U/qsB
         39y1dVWhXgS9IGxs4exxnPLrhnZqdXCGHu7taVzNxKQNrRR6h86LFr1vIXJEI+ns+Zzw
         vJ1R5kwoMxiJUs9FutwIWCxujlexJgzP3sqaBk4bglQUgzdrx+XMzcjxsbd/W8DxXWdW
         iAUbAGzq4dmKipcuBjUKRs8BiYWQkxQy4MahjFWKCx/AVSvOQM7RK3ybcbZggM2/ktMw
         TNFw==
X-Forwarded-Encrypted: i=1; AL+hErHM6O7kOcPVC/XLYEpA/KUhqDyLIOJ7gkPJB5q7gcQOxrWDzDI1WYs1z4H3WNMUWcSCqpS2Wt0W3Q0YZKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUeG6ygiNQnwiUPkyRt98V+WKx3Jiv42QTUVq8YmOFW8DD+Ggv
	YEN3Kn3gyLY6GwICl/MnoVgG19ovNM6mXEQBNY9tn1MCz0VOF5XUj5tUgEMz+EK7u64=
X-Gm-Gg: AZFdTZdVUuzPoQd4boNkmzF9wuUKCmTUh/JtPvfWXWLnO3Bh8Ny7WE1R80FD+zyzkAp
	j0z7EbcbiR4Yt6eGcIYDsVZP9PMR4nFd60dm6wV0N5RGXKo+8+FkGe2PT3m58PxkdCu9BAS/d/S
	r+84PkSVMqvI+FWlyHeInlWT9LVH8HOyyuQxnIRfG5xt38UGJA29R0OmxLRnPttEfwneBSgCmS+
	v7Ffeg80ZgwdAeA4ncO7qZqC7sNvcuGkHXsumYsnWbAIxFtXbR3syo8w0iAT74zTfn6Ze90TGm+
	v5Eaf2mHOSqSrO3RZXMoKCvC0mxeXQ7yM+l3O/sX5F1HYhCsy9gz4jPC+MzyflWbwhj8hRkwOu/
	qAgct3tcyh0dR/10+wA7Rnquiw70X9J6WPHsWtqG58ozhEZDzAHRe1RmS/fqo7/VSd/5yAzQP2U
	R0mn2EpzuuGu5uDCTI+5g9cQsYcfEVDT/50STiuLv7In0VptKkBQtkb07Iu0iHPf3FsCiMfepJd
	aQtsvKKuz516xIJzQRmS2Zwwk2fhUbkXOiccvm8Ob6q5ff8E+VgpVmsqlyjuxJVoRUGgRMgT0Ot
	j3Pi2igrw6HjS9q842GOC4ym17g9F/L06QBahdeXQWR/lDwZFvgI+2AZ
X-Received: by 2002:a05:600c:a301:b0:4bd:8fa0:17f3 with SMTP id 5b1f17b1804b1-4bd9902323cmr115357495e9.17.1797592567642;
        Fri, 18 Dec 2026 03:16:07 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm7763819f8f.12.2026.12.18.03.16.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:16:06 -0800 (PST)
Date: Fri, 18 Dec 2026 11:16:05 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 08/10] stackdepot: Remove stack_depot_fetch()
Message-ID: <ayUV3AZzXCac6Wzh@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-9-matt@readmodwrite.com>
 <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>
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
In-Reply-To: <CAG_fn=X_Y1B9Te8AftBi678xYxFphs+R9xoEXQMWOGdOT2Gi0w@mail.gmail.com>

On Thu, Dec 17, 2026 at 03:25:06PM +0100, Alexander Potapenko wrote:
> On Mon, Dec 7, 2026 at 2:38 PM Matt Fleming <matt@readmodwrite.com> wrote:
> >
> > From: Matt Fleming <mfleming@cloudflare.com>
> >
> > All callers now use stack_depot_fetch_into(), stack_depot_print() or
> > stack_depot_snprint(). stack_depot_fetch() hands out a pointer into
> > depot storage, which leaks how frames are stored internally by
> > stackdepot. This will be undesirable when compressed frame support
> > lands in a later patch.
> 
> The stackdepot changes look good to me.
 
Thanks for the review!

> >
> > Add a KUnit test that stack_depot_snprint() output and return value
> > match stack_trace_snprint(), including truncation.
> 
> Sashiko's finding below makes sense, please consider fixing it.
> 
> >
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> 
> With that KUnit fix:
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>

Thanks, will fix the sashiko finding in v6.
