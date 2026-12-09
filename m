Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817309;
	b=Rrt/sM6WQe0ho9FMEFjOgvKHreejNpbw0zG6si7+4p20XHwDACTJNSOfvE3xrWA6Z+z0
	 n1prF9sZdBB2Tv3Pw2/R6u4tiznQf2TGsA+UCv/ZsOeGygA7KcMM0lgbMQ7p0+oja5xAg
	 aqa4zHW3/FfauiRfKSjjyY2VESc6vhyYyim1nzzhLSAOm6Lbd+OxoKP9NBvMszJOFfDP0
	 GWDMxaSfRe45BQ9Wh+4Ppb1cOxfSwuy4YByo2U9wJ9BHZatYBAZnoNKqqs320yyOkcu2n
	 s/Bkgnhdy9n48j6nVQUxQVnGUQDOJ4QH/hBH0MkJ/+Zz2EELbKTiYpU6XGTr1iBjtTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
	b=lqM06XqsoHORwOc9FxTu3g11SJdNjy230+/pnwKcM+2QmX8R7KHgifKCVi9OnuBDRUXK
	 kgJOXSjhxhsjSm7KqSWj8oVRzEESIoIsQJbRBTQrYByUwAlqSlW7uJ9p+iROjJy7zBmxM
	 xpr0Id/3hE2nKwGZ2cRpp3C+mZoYDMzCxRTX4NcFPbrvsBJPSErcAjWv1TKqfZ1OxVW7E
	 1bq4fUacz3t8LyZRYmDgsP1yVT9Qrwg5xJFcCMq6XHfPZ41wo2M0OONZLAz/8+iieuq5X
	 e0dNPQjNcklgcSdoWsm0/fHU2ricCG7tua0rCkA280kRNDnONB+ZRkqByuslxH/4vXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNszosMj;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C863606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C863606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNszosMj
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so408423a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817309; x=1797422109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
        b=jNszosMjq3kWdi2HAxa1krOrYFsusfgizcuU4I0GnglyuGpX1IMomntH4m7W2emF7W
         kIgpmcZm5n+LUzvZUpE68+83DR73NdCZJupMlj+PRjP7ve33Lmvm+QfkbeIGClnRP6c/
         Ok3wetE3XdvWoaShzKT5IFJ7bnicwqHlyxGgp7E67tIWvxeaDCui4FBgVFjyHCW/QlOP
         Radcize4Ghvo+a65RcEdz6GDQpOXsbjUUDmuVq4HFt426OsNTjg/zfEfQMvfVY1xwS8Z
         j1+Apb/A3zNLpPugVFJx5+c2MYaqmbjXFIyLQfkq/yKLXhIdD6NTzeMwJW0i7LbwuuT3
         0gRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817309; x=1797422109;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XdRTH+m0/PDxUF8TnTLIl4ZsNiVDljx8g0ZWuA0vnOs=;
        b=Ka6daUXaNd6awtk8PSpiB3CnNcduMC+WtM0TQRFIJmQvoouTBSVwi21ELIwnEBsh8p
         /WUlcglywwxQ/REVLLsRGxYMFdl95YhgK3sL0SCDx1ebHua4AYoSOzFRWMO2fZLI60ut
         vbRvD8LrIJv1HsTOsRReg7t0/Jej/YvbjF9J+gtJn0fyd11cpr+kHn7Vuk6q5he9PBRR
         QhtL1VNAmJRabWZoQrAhdvEmkSRRe3UTrW7JiMgPO+oZRk7iFOgevu0rEJiQOjKacqjR
         Bhx5IiH2BMmKVyIDyWh5U44dL7EvWZ4pxBWEpC95egjgaMxZax+AfSXI5UUANrEnw3Ay
         n73Q==
X-Forwarded-Encrypted: i=1; AL+hErEdtz3UiHBg+25KygO8UnSAxSm3ygCApz8aFtoabrG81EQWnYtBbG4Pc73FGjHKygo0QSDvVre6pXcWQcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8ecKUv5S5ORC6jZZllN3HZ7OESeuizu+JZsIv0mi3m40a+O63
	v3A+S8MUwEop/xos5uGBH2eOEPr5XtpSyLsGlEWXXkJGhNNNbm/H7dTC
X-Gm-Gg: AZFdTZe9rrdhPrIXGXcfEhYWQ9VLcWCwPSEvl/7C/gT1vIAQGmWS088Bk8aCxebp/JM
	E00TWv4dwjGNYadLxyzfeCMNsiS6g86xaikDIL3aNJsvBq7CL7pJ9HhMpzwjxKQ2Xte72wHd+Op
	1qz8abhUdGDdVxnsGuUlBlZKmO9I+XVCPld/rNvtHRnxxjXigs1vxhUJe0+KlE05HEK2uXrUphd
	04f9iXWqXzapfCvYt5XgYbEqPUSasADEogXmmXGAMHLke7geWy3x+Fw3nqqM3sdJgKMM+SS5kT3
	RG7uYO/V2m5hLgBUXj6TvYnsJhn4+iRtkCyc+f1u/qAKjdR999j+Vb8GGCvz/LfsswpXuQnM6AZ
	kXl0/la576UB1AhgnI4wx1AIi9QWzkB15ICJ9SQRZEe3ER6Y6sRTQ/Rj8ZEM1WYJZ1p6yaJqRB1
	9dFLZ0r2Je/2DVk303q/3nzMXIqVYJJj3gUhNao3AJuGUDhNMSn5ub7AHxxtKxFrYlImIJ8Kh+1
	h95fRoiUJSaBM8PtY1lu2roFERP1CexqWBivTutXCnIKsOVrqEim79ymQsPysk92NZIkdJ9enCV
	XfdSSIcVH80g57xK5BItljT0q3P0GP7ySO0eM+A7KTTnRGw+Uobrtkyn/4+o
X-Received: by 2002:a17:90a:ec86:b0:3b1:3598:f881 with SMTP id 98e67ed59e1d1-3b86f4e7ec0mr2839061a91.53.1796817308772;
        Wed, 09 Dec 2026 03:55:08 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cd9fedsm1886921a91.16.2026.12.09.03.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:55:08 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: daejun7.park@samsung.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	willy@infradead.org,
	ziy@nvidia.com,
	kas@kernel.org,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeel.butt@linux.dev,
	muchun.song@linux.dev,
	harry@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	nico.pache@linux.dev,
	ryan.roberts@arm.com,
	dev.jain@arm.com,
	baohua@kernel.org,
	usama.arif@linux.dev,
	surenb@google.com,
	brendan.jackman@linux.dev,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mm: fix /proc/kpagecgroup oops during large folio allocation
Date: Wed,  9 Dec 2026 20:54:53 +0900
Message-ID: <20261209115453.8-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209114409.17166-1-lance.yang@linux.dev>
References: <20261209-kpagecgroup-alloc-v3-1-980183a117c8@samsung.com> <20261209114409.17166-1-lance.yang@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 07:44:09PM +0800, Lance Yang wrote:
>
> On Wed, Dec 09, 2026 at 11:08:23AM +0900, Daejun Park wrote:
> [...]
> >+static inline struct obj_cgroup *
> >+memcg_data_lockless_objcg(unsigned long memcg_data)
> >+{
> >+	if (memcg_data & MEMCG_DATA_OBJEXTS)
> >+		return NULL;
> >+
> >+	if (is_power_of_2(memcg_data) &&
>
> Could we start the range at
>
> memcg_data >= (2UL << MEMCG_DATA_NR_PAGES_SHIFT) &&
>
> The smallest large folio has two pages.

Thanks, agreed. folio_set_order() never sets order 0, and
folio_reset_order() writes 0, so _nr_pages is 0 or at least 2. v4 will
add this lower bound to memcg_data_lockless_objcg() and change its
comment to match.

The result changes only on 64-bit big endian, where an objcg at
1UL << 32 no longer reads as uncharged. Elsewhere that value is 1,
which the MEMCG_DATA_OBJEXTS check already handles.

Best regards,
Daejun
