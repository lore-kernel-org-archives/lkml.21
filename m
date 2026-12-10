Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934803;
	b=o/Ts8fL3aPDGP1DGKGX74wdbZKL7zZoTVYzDrZ8yHXLHgMC7blLTiutF8g2PbzQUAdI/
	 ascUy0FVa9zTBhX8iLkdZ60D/pBv87yDn8sjqKhW2CIh9Mhy3kuG2mQ8mX9DE/friq5L2
	 +RW2BTo0jRcl0ygcgBEdUlEqauNphMHxF8zbVoKClhlpYshK7f+g17xr1PzqsTm8sNX6P
	 l5eii3WCTrsJzqyRyLiztKQOYtXlLPVbjJl9RKgUkFPWKOKy0Z5XBpmuNx9i90d40xj5M
	 TE+iss6JDTvXG+zTKy9j6fQl9rtqinnhuIiSdejP3jsrAwsLouTTfDlGiVJ/qSg1UGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
	b=Iv0DwWoKYKGp2XVbMZkfHK8NUKkFoFqfdvc8P/4iNkFwq0OS2rCEEx8JSOurYG61CyYR
	 U9zNNXd5ZZvNd868Z3pTsWOV1fH2TaySNdXUkj5A/Iknr6oYlBjqjsd+KJiLEC9CYI2mn
	 jocsPYUEy+BntQ70axm7np1aXAW9MNG61EBWfAd5ar2gOtZmcA1qH9+JTK3txqzBihldr
	 RJzLsIArsZtrdS3rgQQye+g4HinfiivtZaMQJI7XAj6YTWdyvz/rGyG4p5nyxg0zpwhiK
	 VSAD/gZR0y8UUEm1fOx51qL/PyLEtK6ehA0zjfj8gpBzPeZGg9v3Pyexu1I9t5SbqEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnfEi2ki;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CB9606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CB9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnfEi2ki
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so75734a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934802; x=1797539602; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=cnfEi2kiFvisCYiCus/XR1br7HMPLDJgeJAocchsqGGub3II0w+Ku47hm0Ihn/A7ny
         RDz9sya7rUJLJUW5KhHZOVCDCrW7z7VdUrW5yKAjCmJSK9bgRpqYgFlNFwYxv50B/I8i
         Gn9KVi184vFZ5it/MZCI30t7X4eJMp4Op/gQ8kpwe0mgKkXDdFQ2c4IezUvk7T+VgE2v
         tBW6GpRda66/+q+OXC2+JH1xTUMr0bXHzT3Qz0tKUVUtaJ8pIArxJwAZf4IAoVnI9lvP
         ux/GLHly0nrwWET46YodyjELShcmPYoHiv7mMzByPMCJdAZdKHl3ep9K0BgW9NADFJO0
         18dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934802; x=1797539602;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nThykjzkZSF3etFZh+C8pTGkmss13UR5iVmr947HgI8=;
        b=Rer9c9Rc983pep/Wa3zeyCcCl8q7koIRIXQvU0daLf81IFVDnMbzRhmtOVLNkoDt7U
         d7+FgbO3sKSyDBLq+DM+Bj5/3cECh75xtrIsggWI3kCdXF/q315JSyheutOVptRS/xw5
         hk+4HRai1OZuYDLbuTiixy64ctV3Yh4c/+mvEOt7xwGsNEi9nxdjtqg7FOJKfe4APfm6
         kSDyXx5qmFg3ODjA4LTH+NQFR6pNX6/WDjUzklj8dNEKy5OZ34wT8q1TRJmvmOVCEQSm
         gwmSiFuyYiwCYcW0GhTa7bFbRLx8cJPrbhzboowClN2Gs5QMhA2yXhbJG6Qa7/909/Le
         p3Hg==
X-Forwarded-Encrypted: i=1; AL+hErG2/SigyJWCrsORF7brk8dNBxArr6O9uaTHL8qzPAvZdqREshMe5D7mlQzEPiSFZSu6qAFnbbJl4nA6Ga8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRWPIbS6lxEglmapKpaErOoXS7euGpLDPPQNkrs/lJoW7uQyra
	fkHnmj1YZYPsSb1YPwwdSYERWGlZXZHv1Q4uvlE2ZxLwnYHVdyhH0WnU
X-Gm-Gg: AZFdTZcf9MSePvmANROA/Cf1Gq30ODkQ1l0kX6+djzE/p1J14Pj+yXy0AbUMEvY2rbV
	EY//Y2nAyu6esU4DtnQ1bAkC7FiGIjOQT0V8xR2E1NQXavSFmGQV0v6bhvUCX05K1HTn2Uv3fJ7
	sbj3aQMn5Or9bbfAmbigf+OwOfl3JxJAvGfR3qc7/c9t7xWUZufVavhCPSVd2OzJbtNmvSWP4m6
	7s+oU/VvmfQo3ZLihVsa6rKa5F+EJ59eg5i3DgXuDRb0YMJvymtJaNOryqczAbwbt4/RsWUa9+n
	SUrFDEPbkxuYOEnX1acqvngxbDysgdWO8nH6cPIpLYVqyPeoYMBn7yiAodfUuNz0tCpDwqMVKSn
	YQ7QNqhYma8e80OfNz9fQ64+PpTyqHOSr+QOrQcwIpZlSOqQwwoMFHdhP1TUbW6gGzZ99QU1ETF
	nnXOTB8kU2qYE0MTaCx3POARN+HfRWZSs10MUGPCadzC50eA8Y6DCLz1cbRZ8mUHsBcG6gF9aHu
	G6ePAY1Ji+AqTBUpHfF+NTW+Uea1PkBfRNiXXAzRKcNADg49x+zYI/eISWTIj6GvDU1yU0wztc2
	3anSGoSmTrEQ1yXiqBXH/TLNMw+16GyR4/ZqblWO3uKwEP+CMp9oJx40N6GHvCp3tLqiBqR0MTk
	xWDSgxBd4SKF/wjSLpcRbyZJM0DqpAXsI5YJ8GOOG3XYb0/MJdG8QDByr64G6jJ3h
X-Received: by 2002:a17:90b:390e:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b8ba6daadbmr212437a91.21.1796934802141;
        Thu, 10 Dec 2026 12:33:22 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f293ad99sm115453b3a.53.2026.12.10.12.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:33:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio
 accesses
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 07:30:18 +1100
Message-Id: <179693461861.2.10788659130882113571.b4-reply@b4>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>, 
 damon@lists.linux.dev, "David Hildenbrand (Arm)" <david@kernel.org>, 
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, 
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, 
 Oleksandr Natalenko <oleksandr@natalenko.name>, 
 Qi Zheng <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>, 
 Steven Barrett <steven@liquorix.net>, 
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com>
 <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org>
 <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com>
X-Mailer: b4 0.16.0

Hi Kairui,

On Fri, 11 Dec 2026 02:27:03 +0800 Kairui Song wrote:

> Hi, Aveline, I think we might still have missed the page table walking
> part?

Ah, I missed that. Thanks Kairui :)

> I'm thinking that with FG, will we be able to simply get rid of the
> idle bit, set idle will be just a folio_inc_lru_refs with a special
> flag as parameter (lazy promote that folio directly), just an idea,
> will that work?

One case I’m unsure about is an unmapped file folio that’s already in
the youngest gen with refs at LRU_REFS_MAX. If I mark it idle and then
do a buffered read, gen and refs both stay the same. I think I’d still
need the idle bit, or something equivalent, to tell that it was read.

Thanks,
Aveline Noir
