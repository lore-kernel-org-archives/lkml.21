Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386945;
	b=NrpQeOATW+kP+F7ocyDwBvuWgktzLLMtrk3kNY/jVgiqQ1AsjUPSRMcHgXYX/3XHOGS7
	 niOeiFAvTjB5F/RkWjinPkCE9OWImh3l7WkCxmpM7GbRP72YlC9dYy3kfeO2xKcEyC1g+
	 Lrk7a1ivJ6/jqM8nQVOY0Pob+QF9KBv1sCQD4ghb8lX5iAeNoA2vdLO3ExbYghYVDKMdw
	 5c7eSPHIouMyGuifkY5Z2x3gQaQuPhh/1GHM464P6PTR1lq9T5sf1CqL6zURYM48A/lyA
	 Rczqki7dfK8CzWIT/BNcdA/Lsf3sJZ5IVN+QopK9nm9C+WtuIlJ9v17yzCfouqovaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HKb7aW5/33gXogEdUbXurMck+y9OP1mdVGe/LESh6t8=;
	b=rtdr3DAr4Ms6UlhB6WBWrdZb6rYbCm8YjBOW6ApmalxQrLOgy3oEqjnR1GbYJ/Q0YJIu
	 pYg1WZS8ltzEi3QWtFWit1J+fswG1m08ENVjBVStIp1YtxP4WDJ4debgCnRZMZKRp7TnA
	 UTVhkEEGpDw234M7j8j00aGLLugwcdVeVlAAM3DJLJtVtnq2cRkmKGKjGSrObP+C8A0Cz
	 HRFHOj6n7aX1mH1blTlAw+Nh73S/OXw4yQML1+SBayfrsiSD+xPQ/wQKy8a9g9AObiFhD
	 ApYx0wOSO/CdzuC+b0JS/AmLDyxYg5C8HCBQDIBwVqVMo7YaIM5z78A1hPgVGNaazmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFuySkE8;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD58606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFuySkE8
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so284438a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386944; x=1797991744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HKb7aW5/33gXogEdUbXurMck+y9OP1mdVGe/LESh6t8=;
        b=qFuySkE8VS/9o1ID439ZOGW4ahsAjkekiLNm9LjVJaiPqh/IgTEwtmLpycYR0B329r
         DU9Eix9+SHmVLgQzZFhLKTMdP8dP31hA8TWBgsVVMiTci1YXNgDI7hpjE27W4tPDKM7H
         iZ85nbieTi/4u5HGOH+hloiM1iBLY73MchRbqOksCSw0OM27JEY9dzZ2iWqK/oKoBBf/
         5Plm/3ADkrC2wYQp56IHup6zF4ysC37vfCsS2gDyIP1G109pS1I3amXpFss7sacjmI38
         BZbAL+izGLAfl1lzmHc7q5e01bT1ACbYRrvHIZC5tUcNzL3QFhi4BhdmqzUW9ofeYdhq
         +QHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386944; x=1797991744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HKb7aW5/33gXogEdUbXurMck+y9OP1mdVGe/LESh6t8=;
        b=pvqDWUr9r/4cHaghBLUz4biI+y3bgDwOF3rukLIAGeyQcEZgTf07HpKNGQTPuyOASH
         bbjpnbS/zh4c/iCRCZW67bOQTqkOdW5bg185kBqB1zjt0CIBGlRteWBo7dHqD+yWkbfm
         WvzHen3/YNGMek8wGEzWQScwKziD9YWP384jebcHl5L0hkqur17STDiyDPvbsAJpquKJ
         EPJjVE5lx/RQF1STIaqVxmSv4F0R02t0wJWcI0d15p1bR/ZG9aU2ihc0UEETuMW8H+4m
         xPKMEo182pxiAglFmOCocuSFTHZMwNjP6uOdLpYCNkGZZegNfT/VI3VBlhP6o7OgnSKr
         bntA==
X-Forwarded-Encrypted: i=1; AL+hErGZnBhzBu6I1zNeoViw0wbVW8jTv7COFb2MzLVNNBKPwtEG0Msi/u1TzxK2fJvSg0Y4xdmwIaw6coVqR0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2w+TBZ6+ZyhBPXl/xN4FtDuXBuqDVJLL+sFEmUIUtEt6NewMT
	dXJokC0v9o+whbgJjK/TGZ1kzVvFAOZXczs0pfnRnxdd5DODFCyRq33t
X-Gm-Gg: AZFdTZebLhHlbCGse08d7ALq/1osTNT+tlL/pXv5LCZqCwJ9NrLvDeewnf6gtknN6aP
	GMd6cnaFfBjgGDDdKLOOTDsK5og1rH8ywLGzLNmxl61wK9uIDjwXUcn6M4K4si2J/6FGngflOGL
	QzHztxu8plkWshrgOlNSZNvKI1wxHarruIK9vBDjH62ryT+Cpa9RyA/V+7ElZYKs8cq+tRe2C9Z
	aR/JI5LqneANIeObHL4Lm5Fb7V1OHNn5UiZyQFLSszdFPFFQI9Ge/c5eiMyNTQ+gJeUZSkrkVTD
	2V7NpvFkgBx8/4lFNg6LLPX/Q1CJSmWC+mj3uEdgKuQluKIW0Xh3zO5uSUgx7jI69JZ7ViKC5Nd
	jh7i7lA+oGmdzTIVA5blqXwqSuPhruvRVTzJW0cjcrZ2AaenyY34Qb/fLc9k/dSBOxmj7O/LJKj
	djuZEheSmhtwux1F6sxx8uQ5N/ZYrMQdwAlcAdVgvxGvWsP3douO8sD6StePfFhZeSi+F8BL/Ki
	HEi5tafu8em1/B27xZ3TglNsYs0qsRgQjPn7nNj3+CppZT2Xe6co2wY8Zk2y24Kdla02k4jbZLZ
	MXJZBxGelCx0emEJ5Js5LzzQALVoxkc9HS9lwEHN+QpVrgJk
X-Received: by 2002:a17:90b:2e46:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b9462e903dmr1812604a91.6.1797386944578;
        Tue, 15 Dec 2026 18:09:04 -0800 (PST)
Received: from elitemini ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm726347a12.24.2026.12.15.18.09.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:09:04 -0800 (PST)
Date: Wed, 16 Dec 2026 11:08:58 +0900
From: Masaharu Noguchi <nogunix@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Kairui Song <ryncsn@gmail.com>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
Message-ID: <ayHx5u4qhw0LuxxQ@elitemini>
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
 <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
 <ayHUhENJadzUReA3@linux.dev>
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
In-Reply-To: <ayHUhENJadzUReA3@linux.dev>

On Tue, Dec 15, 2026 at 04:44:52PM -0800, Shakeel Butt wrote:
> I think you are asking if __memcg1_swapout() is the reason we have to disable
> IRQs and yes that is the reason. However we can fix it with the following:

I tested this in QEMU+KVM with lockdep (racing memory.reclaim vs
MADV_DONTNEED with a temporary udelay(500) in __remove_mapping() to
widen the window): baseline hits the exact syzbot WARNING via
__zswap_pool_empty(), and with this patch it passes cleanly.
Also checked the other swap_cluster_get_and_lock_irq() callers
(mm/migrate.c and mm/shmem.c) and neither reaches zswap_invalidate().
