Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592296;
	b=MYumRBI1auic6JU7J0aV256D7n/s8rwnw2LeGASqIg/ZXF8RfTjXIZjKZzN7GJaf7bd2
	 +/WkWhL90lEX9UVl9mEDGHITVoMELdG6Jg0tlM4nrRe4UsV5K/GUL6FGHmP1Cy33ZJ3Ws
	 sS44wOrcrSJBJ5wGJgwnYrbP0r2sRo3VoXracIkbz+i+GHGNk1xrs0QKw7HDIyAhmv/wb
	 JENvZErdQUm/LgZmU3pTliGVYYtF9d9gSiRh/dQ4SUlaWveggg7p28L/4MIxHDRE29Bz2
	 AijL1L2Y/56ExG2z3cgZ8UPYO1ZlZroXK2id+OkhCNlz1wwbo5dIEjBUNJd8XgvmzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=kziilGiHPI+YN2hXTLO7hhDhzFaqRnjqH/FIRM8dupw=;
	b=2rCeXmHSAfBU9XkvrG2lSbcWNIPNzd7BtUFvuiNEsARxSbxHSipwF62IWaavL7PVGFEm
	 WZRp77rlII2plECKYg39mJwiboa0QarkbaJRLDItTw07WsiPwuQx/cp3BYFO1ayXvEUzW
	 8TM0JI+VEzqrQ/2fHcI1yluHGkESoqCUHyyUx9+l8ADqFGTO8GMMFXbsdX3RPddOZXdq+
	 16aUw/zyakXE0MLvYLx/82cI0UubEpU//J/vn0/c2BLz90ps8DKMhKmZTtNEumkzSyxme
	 GGAW9x/LIDPVPhI+rxY61PYdsRFVc4sRAdrL+lIIsE5VuYtg51u6Ws7tH3q5DzN4frA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mM3tMYRa;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7F8606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mM3tMYRa
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b497279c25so992722a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:11:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592295; x=1798197095; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kziilGiHPI+YN2hXTLO7hhDhzFaqRnjqH/FIRM8dupw=;
        b=mM3tMYRaa7zdbIbwvkz20YA0gfN4TvjO0ASciU/jrTbAXJL5GeMVd7oAR8xQJX9zOJ
         E6FusHFqMrPbhVQ3aquOBJfxnHSk6IbLTg+PDpfiLqHtdteMzF/OjqUG+8ynCslquSbt
         DH3vALvtCCUJPaKxc51dMh1DCLmp9uCGNja6Gf4UtthbYPvEUMX30B4mmXwjIxX0aXnl
         TtOt5H9O4sWKmj1cVlJEjP4f2l1eJuX6TICWBF+2T36gUm8DYjFhTzjnKcI7+LqRSW5K
         bBorwOUj0FmdKgsL/WMuATy82KCBZJuerU6Bmouym4yakp2uxQ0z4Yy7VbBlkGWTP2i8
         /Vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592295; x=1798197095;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kziilGiHPI+YN2hXTLO7hhDhzFaqRnjqH/FIRM8dupw=;
        b=FixEZMjy63uD81NmukfGkAqeW6DpxCfoW0MBo9Z501F06c5H0amG4E+Z/0F8dJ+5i7
         H57OsoRge27YEqnIAxttzUv3ICn5JQrROfTpsURSx/j4NhT2AoAA1X10pQ4Cj8550pb9
         RzQ1D75HRU/vfdphPV1fKC1QIZlY61jNtakW1KBlvOoybnnrAc4GD9fQ5tKF+eb6WUzR
         lgSr/3aOfI3MUUgaAlWjV2KJ/6fdltN6qRkXYGu22K+kwwMhbMIKOV/ms2DjyTFGSMVW
         Fv5Wz24x8qs30sV3RnhuS1sOKCNZJBjlJuFYrRU+8YaArRX7qDahaPrg7Qu29D0oZxkI
         Zf2Q==
X-Forwarded-Encrypted: i=1; AL+hErG2j6WRMwP5lD5+Dh4t2bYGo5dOU2/MKjJB8Y2b+oE38jy1M3xEvPXFwPTHcoLWgo4a6WmwS9K/Yr1Fp+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0Qmg47wNBtZz33KypYY9lKHhKawJKW2R2+zVKbuRYtng8BRSW
	E9uMemeBIAotclPBWW81cwuMlRgeL9XRvCCs4dd+jD5tjplWeOQY1UvH
X-Gm-Gg: AZFdTZfT9kdfwl07gYsRJtUvUBzmYlYxzYNd2Ff+Yp5YS+xwaaPC9uASSJKSeD8eYs2
	o+0gEhFNjmebmZ2JJXSkGxFGHAv1D4KBvSKiyLw0wUKm22cGWc/t/TjbYwp2X2cPe6CBzCHjUpr
	MIys3dvPovxIliVEg3WFPMNrokRKtFxYX2M+5TnwhLkO+4xOQ8Yhh+I0ZemGr7HfBDKu16LHCH2
	iLuKXQLTeNIwY/+ADRIlNodLkGHrtl/m+oZXPmuwy1WBJ+BzJTme9mRq6nDqCufdGzWdz3lKC6W
	NDLvF7/5+rU0T9oNCTyCCinsYinuzIJtUr+AZ5HQmZ1sigDqXxG11aO/3ult9fAr1cbeiyw6e/9
	u+k+1xwa+5ndoFQIeXVF79shJYXdDORJNVFrvUx8TfpIa3J6AzXo6ghyCG6MW8KlAQ6LFG1az8C
	pNplWHVsZKinbVOPJXqOOBtcb8q11YDOYpoPFXrnkS5oFr5mUSNrnF4sR4EQ++s7lVtmpQji4Z5
	OQ+NZs1nuEPk9tPtzSvqnQgAL9wnbvQf2MpzHOntOGmTkgHlM39nLX3G+ZHYS+8o3+Nd3FmuSVh
	dK7w4poGI1bop57x4AvPxZ5NEZrB9Fl+igWVrWRr2TO8rYZAvEczvgZYy9wiaJ35qI2Xh02/pT2
	/uV0/9Rb6SLi+oKNaWKvMgBhWKyUxOgRjpQSNyM+MnqmDyQdv/pl0y3HNdYNe+xVEfOQUu1+yOH
	j+ANJ88Vqm/eyA6E4=
X-Received: by 2002:a17:90b:17cd:b0:3b9:31dd:333f with SMTP id 98e67ed59e1d1-3b98f685582mr1628949a91.28.1797592295411;
        Fri, 18 Dec 2026 03:11:35 -0800 (PST)
Received: from [192.168.50.20] (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3fbd512dfsm3317090a12.25.2026.12.18.03.11.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:11:34 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] mm/mglru: skip lru_gen_age_node() during
 boosted reclaim
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 18 Dec 2026 21:17:22 +1100
Message-Id: <179758904263.351640.7755984798697389827.b4-reply@b4>
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Barry Song <baohua@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
 Kairui Song <kasong@tencent.com>, wang lian <lianux.mm@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Sashiko <sashiko-bot@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yu Zhao <yuzhao@google.com>, Bo Zhang <zhangbo56@xiaomi.com>
In-Reply-To: <20261216084713.3037720-2-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <20261216084713.3037720-2-liuxiang.277@bytedance.com>
X-Mailer: b4 0.16.0

Hi Xiang,

On Wed, 16 Dec 2026 16:47:12 +0800 Xiang Liu wrote:

> Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
> when !sc->may_writepage || !sc->may_unmap.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
