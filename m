Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706287;
	b=brJ6dnoM55C/vBjtMVNgsXJjUBDGYJYz24DqGJAr7qaBVyc+7usfrgq01bWrrsPOBT8Z
	 aVaxAmtzzmPRbEpLEpb8cT94DD1Jgq7CZXQRWK38eQ0HyTlFxDs2ImESmp1AyH3CLLoli
	 wolKnj3Ld6bYliura75FvrE0x4b2sSqaWzNjn4bgERMVU92cIcDQCWGB1EVPr5SzITFet
	 UhevT6gR6fa3nrNERvhxtow+ddzTS8LhkLAciCYRJb+hbwc+/ld2/JUDxQRzfpEQdbJwI
	 NaRmKv5PrVg7XDTCG4bTOtdxmHJ0/LsigGBm3Oke42RZQHOjDvQq/AoCbzlrgNs/9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
	b=HKjGMv3IZGepiZi+5aRg9miiJdgC3Wr7s/nG0NATFzf+WhM/o1CWCBgNEukX3hXtCpYL
	 wZB+5xE2XGEelS+T+RwKwolktjJkqlH660rhnvYPsrHUVb5AHI6QQT0+3p27d0A3czq5s
	 q0mnEsVRkK47cxMF8dIRAvaH76Xfovx3M+4Rvge6/x8QU5Y1TSz6RLyCZ0ZskelvVTnl0
	 ja08snNxh253x7LnJkaoRWAj86VFbC6mQKeflm9+VT0DOwTHXjvMUzLnS76TeSJruq2pS
	 d4SOOhd3a8WFYlX76rclDPsNktAc7VnjhdSEy49s+9hVikZ6DClj6bf0jtfMy7FODGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=c9sCLC7B;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA47606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA47606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=c9sCLC7B
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so72353995e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798706285; x=1799311085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
        b=c9sCLC7BZzDyJH/VjJ1KaUY4r1n6IC0glXGWTDmqXl8WnC9BhIbyatBTN1wzKWKyvb
         OeswVsCpuGAzaGiOQPPfE1RrOmLvQmBfr6s0ERG8YI6dn3l18QD/1JAnZT1+2gV3IVvT
         07zwP19pCIsb+dtq80Va6bnqu5GpbRSuTWGLXjuluKC+y74xALWHSzFb+jrYtcAU4+5u
         mR9bAhYl23/A1Nfdk33xtefle/IeiVjRRW+maZUxEXmUd6qPE0A8DsfrLTD7XpWF+/i/
         G0QBSeQA6IVrsjQwWsA6lgNrofSrgAxidosf1RDwj6wpQSDYgZUujdO+vjRIkpfiMWeq
         KtZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706285; x=1799311085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QjH/WBPpjDAwlN0zVYNzdYH66Fnjwsr92jIxgIiNtnY=;
        b=gQ3MERx25vEBAU8R1LBmTPUd2jtLfcB+lDFuqRgYHV4YzA7dbPoJ5cL3BXc7tYPLFo
         Bh/t3pUNcc+ULmknu9AbKsTmcPKE5gR7A/SuVdzBHvDB/hVc1at8EtiT12a17RD/WVbf
         x8sv2R5QgNtwbGGPGyxYvtyMUSn0G2vamqTW+6QfTj60eu5CAxF+G2vbbl43JZkljNAv
         P5L0UrhouhAAqghPyYiBG3kZhWZFY0nPTU2qS0fIapiwXO3dBvwmzl5cNvcnDWHh2xSJ
         pmGrU4p4cBDg30xBSaxVV+IUm7q8JpYqZf6/pmvLqMymR2SGHTjyvuT7oSost372nint
         5anQ==
X-Forwarded-Encrypted: i=1; AL+hErGzsrJX6VOcbUfCym4APpSQa177P8+oHop4pn6zSP87uBN/1rjdahLy4zy+iJDJ1UtMFhlCeHbIe6XVutA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqYO53EBhapEp6nGcxlsALgi9m/gQlF68qmCLHgBpBwnHrna/h
	yTe+xPi28PDPKwTgttB803J68eFWg0v+Zt1rCekHlCtzCPkiNl4cu1d8Y7y1Up4pTgw=
X-Gm-Gg: AZFdTZcTFN3vZlyi83Ws56XFDfsZbVn2Ivkkco/FvcwuStpiCqTyAIfJE5wdlGPpMXw
	1tEbOIaVOwISSuXh+FiJhypjS8ShxLN1Hw3sNXV3X3GzrzqCwpLYJUuT44DSAEwx00KNx+UtCAC
	ylS/XmR6t5x+aDLO33hr8DWeJBxXgU9Xu0pyRuBS8lK9DWY5eE/BCC9xsEG/r/ouVGhJre7g+t6
	rAXVjBFdbL91PWocnw52Zyt8y2A3RZpPR6UcUGBl+p0tF73RehjYks2DjKA8ld1Adn7OC8pLwes
	Gx2VELeNLtYCaINf+fctDTnqGi0BkdzqvcA50W9xBwvzpYKdqnb1u0uKpEBohsWCBXT37uzbRjJ
	HjAOLbUs99QHE4BLM53m7F+B8n+nbkK+PVLa3aR1VDXTKw8zNK7Rgc3vLqg9BM5B2Ed4WduxPSK
	+Ed7UE1JLJ7FKNKDuXMxdVU6/ZY+TfZy4va1z/jozuaSSLfV85uKwPpJ8EEiOCmcfKBW3MG7I1k
	Mgr5pL5Qv3tS+GM28bhXekZ8452mqe1C/kdEu1KucFXkRnRTUzCLf2+QNjt50gg0BSqterDtpFg
	DHWV10XfJHRZNoDNEU8EkYwF/P3PzKI+72DPGFXjjWvVY9tiWqr0dI8somU4uQ==
X-Received: by 2002:a05:600c:e546:b0:4bd:8494:a60a with SMTP id 5b1f17b1804b1-4bdcf8b1a80mr321519675e9.23.1798706284829;
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm538944975e9.9.2026.12.31.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:38:04 -0800 (PST)
Date: Thu, 31 Dec 2026 09:38:03 +0100
From: Michal Hocko <mhocko@suse.com>
To: linux-mm@kvack.org, Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Message-ID: <azYUa0VRsYN8Z1gg@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <20261230095927.237372-1-mhocko@kernel.org>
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
In-Reply-To: <20261230095927.237372-1-mhocko@kernel.org>

I have updated the changelog after Robert's confirmation this alone
fixes his issue as follows:

memcg: make MEMCG_CHARGE_BATCH page size aware

Robert has noticed that their arm64 systems with many cpus cache
excessively and this is especially noticeable with smaller memcgs. This
causes a bigger discrepancies between memory.current and memory.stat as
well as cause early OOMs.

: Environment & workload
: ----------------------
: - High-CPU ARM64 nodes (72 to 352 CPUs) running 64K page kernels
: - Standard Kubernetes containers under cgroup v2 with small memory limits
:
: Before / after observations (6.12 vs. 6.18)
: -------------------------------------------
: 1. Higher memory.current without a matching change in memory.stat:
:    On identical hardware and workloads, system containers reported a mean
:    memory.current of ~78 MiB on 6.12 versus ~282 MiB on 6.18, while
:    memory.stat remained unchanged.
:
: 2. OOM kills on small-limit containers:
:    - In production, a container with memory.max=50M was OOM-killed on ~96% of
:      nodes over 24 hours on 6.18, compared to 0 OOM kills on 6.12.
:    - In a local repro on a 72-CPU ARM64 64K page machine running 6.18, a
:      container with memory.max=50M was OOM-killed while actual memory usage
:      was ~29 MiB.
:
: Reproducer
: ----------
: On a 72+ CPU 64K page host, run a long-lived process in a cgroup v2 with
: memory.max=50M using ~25-30 MiB of memory while scheduled across CPUs on a
: lightly loaded system. memory.current climbs to 50 MiB and triggers OOM while
: memory.stat stays near actual usage.

They have noticed this happening especiall after f735eebe55f8 ("memcg:
multi-memcg percpu charge cache") which allows to cache multiple memcgs
at the same time so the cumulative effect is larger.

There is no specific reason to cache 64 pages. This turned out to work
quite well on typical 4kB page size systems. With 64kB pages this is 4MB
which is a lot even for systems with moderate number of CPUs.

Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
current 256kB size so there is no difference on 4kB page size systems.
Long term we likely want to make this more dynamic.

Cc: stable
Reported-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
-- 
Michal Hocko
SUSE Labs
